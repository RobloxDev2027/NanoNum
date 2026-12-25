# NanoNum 3.0.0 release candidate

Copy NanoNum.luau into a single ModuleScript named NanoNum. No dependencies are required. The optional Studio script expects it in ReplicatedStorage. Use the version number and file hash in the report to identify this candidate.

## What changed

- **High severity**. A NUL inside an input could silently discard later characters. Both parsing and specialized string comparison now reject that input. Decimal pattern matching previously tried overlapping digit runs. The revised parser splits on the exponent separator first, bounds recursive expressions, and normalizes very long ordinary decimal coefficients before they can collapse to zero or infinity.
- **Medium severity**. Double rounding produced incorrect scientific ties, suffixes and thousands carry. Integer scientific rounding now uses the final unit, and standard formatting considers the rounded whole part. Cases include 9995 → 1e4, 999.995 → 1,000 and 1005000 → 1.01m at precision 2. Display strings can change. Canonical toString and the on-wire layout are unchanged.
- **Medium severity**. A single cache miss previously discarded all 512 entries when full. The new policy waits for 64 consecutive eligible misses. Individual misses preserve the hot entries. A sustained scan can still defeat the cache.
- **Low severity and maintenance**. Four copies of the mixed operand decoder, repeated string adapters and superseded LB2 diagnostics were consolidated. LB2 encoding and decoding remain callable. Added type declarations for the new methods. The existing open-ended API table still allows dynamic fields.
- **Performance**. Paired exact f64 records can be read directly. Native geometric sums use a direct formula away from ratios near ±1, with existing logarithmic and promoted paths available. Counters and stricter parsing add work. See the measurements for tradeoffs.

## Representation and precision choices

1. Use native numbers or the typed fast functions for small hot loops. The frozen raw API returns opaque triples. Decode once, keep all three components together and encode at the boundary. Public buffer outputs still allocate unless a method returns an existing input.
2. Ordinary API calls use binary64, compact signed integer records, and logarithmic or layered promotion outside native range. Finite integers through 2^53 − 1 and finite binary64 inputs can round-trip numerically. Negative zero canonicalizes to zero. The layer coordinate, its log10 and its double log10 each have a configured ceiling of 1e308 in their respective representations. These ceilings describe coordinates. They give no guarantee that nearby values remain distinguishable. Use isFinite and compare before converting to a native number. NaN is unordered and neq is true for NaN.
3. Opt in to decimal records with fromStringExact. Use addExact, subExact, mulExact, divExact, sumExact and roundExact. Keep the Approximate flag. Division defaults to 40 digits with a 10,000 digit cap. Addition rejects shifts over 100,000. Significant-digit rounding accepts 1 to 100,000 with halfAway, halfEven or towardZero. Exact operations can be expensive. Do not pass unrestricted user text to the exact API. No global precision dispatch was introduced.

Table and mantissa or logarithm probes in Bench.luau measure a read or conversion only. They do not establish a universally fastest representation. The buffer ABI retains compact integer payloads and native f64 fidelity. Shared mutable result buffers would allow callers to change other calculations. The cache holds immutable byte strings and returns independent buffers. Display-only source metadata uses weak buffer keys. Treat all returned records as immutable, including new(buffer), which reuses its argument.

## Added API

| Call | Result |
|---|---|
| new(value) | Alias of compile. Accepts a number, string, supported EN table or buffer |
| average(values) | Alias of compensated mean. Empty input yields NaN |
| compareBB(a,b), neq(a,b) | Buffer comparison and general inequality |
| formatGrouped(value,places) | Commas and trimmed fractional zeros. Uses scientific fallback for promoted values |
| formatPercent(value,places) | Multiplies by 100, then appends % |
| maxAffordableArithmetic(cash,first,step) | Largest affordable count up to 2^53 − 1 |
| bulkBuyArithmetic(cash,first,step) | Returns count, total cost and remainder as buffers |
| parseCacheInfo() | Returns entries, hits, eligible misses and full-table evictions |
| clearParseCache() | Resets parse entries, admission probe and counters |

Use finite nonnegative cash and step, and a positive current price. Invalid purchase parameters produce NaN. A quadratic estimate must pass both price checks. A binary search of at most 53 comparisons handles unsafe estimates. This API uses the rounded arithmeticSeries quote. Use exact accounting when adjacent prices fall below the numerical resolution. For example, bulkBuyArithmetic(100,10,5) buys five items for 100 and leaves zero.

## Compatibility and migration

Format 6 records, packMany bit counts, EN extensions, existing formatter families and LB3 are retained. Use lbdecodeV2 for old leaderboard codes. Leaderboard data is quantized. Never use it as the authoritative balance. Validate external buffers with validateRecord or tryUnpackMany before arithmetic. Preserve record count and totalBits for packed data. Store binary data through an appropriate application transport encoding. Display strings and weak metadata are unsuitable for saves.

The standard fromString entry point rejects embedded NUL, more than 65,536 bytes or more than 64 nested parser calls with NaN. Existing short decimal, suffix, layer and native hexadecimal forms remain. For oversized legacy text, use the old reader offline to convert valid values to format 6 before rollout, and compare the result before replacing any stored data. For long plain decimals requiring exact digits use the exact API separately. No live data was migrated. No format-6 migration is needed.

## Reproduce

Use a compatible Luau CLI with buffer.readbits, buffer.writebits and code generation, luau-analyze, luau-compile and Python 3 on PATH. Run sh verify.sh in a fresh copy. It writes results in that copy. Baseline.luau is the verified v2.7.0 source. Test data are deterministic. The generator and CLI scripts use local file paths and collectgarbage, so run them outside Studio. Studio.server.luau is a separate smoke test and was not run in Roblox. Time and garbage collection measurements depend on the host.

## Configurable UI formatter (3.2)

The standalone module retains its legacy formatting kernels; the additive profile closure snapshots validated options and copies custom suffix maps. Named presets are bounded; callers can retain a formatter to avoid per-call setup. Numeric styles normalize mantissa/exponent, round once at the selected scale, handle notation carry, and localize only rendered numeric punctuation. The common default game range delegates to the existing fast formatter. Unicode character limits choose reduced precision and compact scientific fallbacks rather than truncating number tokens. Tetration displays mark non-reconstructing heights as approximate. These APIs never modify buffers and are not persistence encodings.

## 3.2.0-rc.2 reliability corrections

The profile renderer budgets forced change signs before choosing precision and notation. EN display uses the same normalized coordinates as strict EN serialization, but applies profile precision, locale and padding independently. Approximate tower heights are localized and rounded using the configured precision. The finite product cold path separates mantissa from binary exponent to prevent temporary subnormal rounding; the finite harmonic-mean cold path cancels exact opposite inputs before evaluating scaled remaining reciprocals. Structural normalization must not demote a coordinate when the resulting finite top exceeds the format's 1e308 cap. The format-6 wire layout remains unchanged; older normalization code can re-clip newly distinguished coordinates, so upgrade all writers before relying on them.

## 3.2.0-rc.3 formatting performance

Small immutable superscript and decimal-digit tables eliminate repeated string substitutions and conversions on common labels. The fixed-decimal kernel uses exact pieces only when the already-rounded input reconstructs from safe integer units; all other cases retain the original string.format path. Unbounded formatters dispatch directly, width-constrained profiles skip duplicate precision attempts, and ASCII-length checks safely short-circuit Unicode counting when possible. EN scalar coordinates skip redundant normalization; native finite/log tower heights and native finite progress/change intermediates avoid unnecessary buffer allocation. The specialized paths retain original fallbacks and are checked byte-for-byte against RC.2. No mutable cache of player values or save encoding changes are introduced.

## 3.2.0-rc.4 reliability

Explicit local annotations reduce generated solver constraints without relaxing strictness and keep the standalone source installable as one ModuleScript. The stock CLI new and old solver pass. Checked packed streams with explicit length must contain exactly the enclosing bytes and zero final padding; bit stream readers remain appropriate for larger buffers. Structural scalar validation enforces direct layer integer coordinates, valid logarithmic depths, and top limits on format-6 layer records. Cold aggregate cancellation matches identical decoded numerical coordinates, excluding infinities and NaN, before evaluating the remaining terms in their original order; reciprocal matches preserve product sign. No new format fields or persistent migration table are added. The opt-in Studio persistence QA uses isolated test stores and removes only its own unique keys.
