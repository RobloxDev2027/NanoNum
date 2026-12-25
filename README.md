# NanoNum

**High-performance, buffer-based numerical engine for Roblox Luau.**

![NanoNum version](https://img.shields.io/badge/version-3.2.0--rc.4-orange)
![Language](https://img.shields.io/badge/language-Luau-00A2FF)
![Binary format](https://img.shields.io/badge/binary%20format-6-brightgreen)

NanoNum is a standalone numerical library designed for simulator economies, incremental games, large-number progression, compact serialization and precision-sensitive calculations. It combines native binary64 arithmetic, compact integer records, logarithmic and layered representations, and an opt-in exact decimal API.

**Current source:** [NanoNum.lua](NanoNum.lua) · **Version:** 3.2.0-rc.4

> v3.2.0-rc.4 is a runtime-verified release candidate. See [verification](VERIFICATION.md), [changelog](CHANGELOG.md) and [QA archive](qa/NanoNum-v3.2.0-rc.4-QA.zip). Both unmodified Luau 0.750 strict analyzers (new and old solver) now pass. Roblox Studio and live DataStore/OrderedDataStore testing remain pending; an opt-in QA probe is included.

## Contents

- [Installation](#installation)
- [Quick start](#quick-start)
- [What's new in v3.2.0-rc.4](#whats-new-in-v320-rc4)
- [What's new in v3.2.0-rc.3](#whats-new-in-v320-rc3)
- [What's new in v3.2.0-rc.2](#whats-new-in-v320-rc2)
- [What's new in v3.2.0-rc.1](#whats-new-in-v320-rc1)
- [What's new in v3.1.0-rc.1](#whats-new-in-v310-rc1)
- [What's new in v3.0.0](#whats-new-in-v300)
- [API guide](#api-guide)
- [Precision and numerical range](#precision-and-numerical-range)
- [Performance](#performance)
- [Verification](#verification)
- [Storage and migration](#storage-and-migration)
- [Contributing](#contributing)

## Installation

1. Open [NanoNum.lua](NanoNum.lua) and copy the source.
2. Create a ModuleScript named `NanoNum` in `ReplicatedStorage` in Roblox Studio.
3. Paste the source into that ModuleScript and require it from your script.

No external modules are required. NanoNum uses Luau's buffer APIs and includes strict typing, native code generation and optimization directives.

## Quick start

```luau
--!strict
--!optimize 2

local NanoNum = require(game:GetService("ReplicatedStorage"):WaitForChild("NanoNum"))

local balance = NanoNum.new("1e1000")
local reward = NanoNum.new("5e999")
local total = NanoNum.add(balance, reward)

print(NanoNum.formatScientific(total, 2))
print(NanoNum.gt(total, balance))
print(NanoNum.VERSION)
```

Ordinary arithmetic accepts numbers, strings, NanoNum buffers and supported EN tables. Most numerical operations return buffers. Compile frequently reused operands once instead of repeatedly parsing strings.

## What's new in v3.2.0-rc.4

- Stock Luau new and old strict solvers pass without disabling strict checking or increasing the analyzer budget. Explicit local types reduce inference complexity.
- Checked packed messages reject extra physical bytes and nonzero unused final bits when an explicit bit length is supplied; the legacy zero-padded empty representation remains accepted with omitted length.
- Reject impossible structural layer coordinates, malformed layer-top ranges, and invalid packed arguments. A failed tryCompile returns false, nil.
- Preserve smaller residual terms during exact opposite-sign cancellation in sums, means and harmonic means, and exact reciprocal cancellation in products and geometric means.
- Deterministic fuzz checks cover malformed buffers, packed streams, EN tables/strings, leaderboard encodings and old format-6 data.
- Retain the same public API, display profiles, format-6 wire layout and LB2/LB3 encoding. Real Studio DataStore testing remains opt-in in a separate QA place.

## What's new in v3.2.0-rc.3

- Faster Unicode superscript conversion through small immutable digit-pair lookup tables.
- Shared exact decimal-piece rendering for common grouped, suffix, scientific, engineering and EN display paths, including padded decimal profiles.
- Reusable profiles dispatch directly without repeating configuration or unnecessary width checks; bounded labels skip duplicate precision attempts.
- Native finite/logarithmic tetration display and native finite progress/change arithmetic avoid temporary buffers; promoted cases retain the original fallbacks.
- Faster EN scalar, Roman and localized label paths.
- No new public API or save format. Display output is checked byte-for-byte against RC.2, including Unicode, locale, rounding, extreme and width-limited cases.

The final paired CLI benchmark improved all 58 measured workloads. Representative mixed-input formatting:

| Style | RC.2 ns/op | RC.3 ns/op | Less time |
|---|---:|---:|---:|
| auto | 1115 | 653 | 41.4% |
| grouped | 1441 | 737 | 48.9% |
| standard | 989 | 579 | 41.4% |
| scientific | 1865 | 919 | 50.7% |
| engineering | 938 | 598 | 36.3% |
| exponent | 1112 | 682 | 38.6% |
| compactExponent | 1208 | 789 | 34.7% |
| en | 1404 | 724 | 48.4% |
| unicode | 1218 | 644 | 47.1% |
| tetration | 1648 | 917 | 44.4% |
| extended | 900 | 573 | 36.3% |
| hybrid | 1041 | 668 | 35.8% |
| alphabetic | 1180 | 688 | 41.7% |
| metric | 1132 | 565 | 50.1% |
| roman | 1412 | 909 | 35.6% |
| romanextended | 1557 | 1023 | 34.3% |

See [all benchmark results](qa/results-322/bench.tsv) and [verification](VERIFICATION.md). These are sampled CLI timings, not Studio performance guarantees. Module-load allocation increased by 17 KiB in the separate-process measurement; persistent save size is unchanged.


## What's new in v3.2.0-rc.2

- Correct EN scalar and layered-top significant digits, padding and 0–12 decimal precision.
- Localize approximate tetration heights, honor significant digits, and preserve a single sign in change labels.
- Account for the forced positive change sign during character-budget fallback, instead of prematurely returning an ellipsis.
- Reject invalid false-valued numeric and string options instead of silently applying defaults.
- Preserve finite products through temporary subnormal or overflowing intermediates with a scaled binary mantissa and exponent.
- Cancel exact opposite finite inputs before evaluating overflowing harmonic-mean reciprocals.
- Keep distinct layered coordinates at the 308–308.2547 normalization boundary instead of clipping them to 308.
- No new public API or binary record layout. Existing stored buffers remain readable; upgrade all writers before using newly distinguished boundary values.

## What's new in v3.2.0-rc.1

- Configurable `formatWith` and reusable `createFormatter` profiles.
- Significant digits, adjustable suffix/scientific thresholds, compact exponents, custom suffixes, Unicode scientific and tetration displays.
- Localized decimal/grouping separators, sign and zero-padding options, and Unicode character budgets.
- Progress and change labels with signed percentages and explicit undefined-ratio handling.
- Pure display extension: existing format styles, EN/EN+ string serialization, format 6 and leaderboard encodings remain unchanged.

## What's new in v3.1.0-rc.1

- Adaptive display with grouped numbers, compact exponents and normalized EN layer presentation.
- Strict EternityNum strings, including signed zero-layer exponents and signed nonzero layers, plus named EN table imports.
- Existing `toString(value)`, `toStringEN(value)`, EN+ and all legacy format styles remain available unchanged.
- Compensated, overflow-resistant geometric means and stable weighted interpolation for promoted operands.
- Binary format 6 and LB2/LB3 remain compatible; no save migration is required.

## What's new in v3.0.0

| Area | Improvement |
| --- | --- |
| Arithmetic | Direct paired-f64 paths, faster buffer comparison and optimized geometric series calculations |
| Parsing | Rejects embedded NUL bytes, bounds recursive expressions and handles long decimal coefficients more safely |
| Caching | Retains hot entries across isolated misses; exposes cache counters and an explicit reset |
| Formatting | Corrects scientific rounding, suffix transitions and grouped-number carry; adds grouped and percent formats |
| Game economy | Adds arithmetic-series purchase estimation and bulk purchases |
| API | Ten additional callable entries, including `new`, `average`, `compareBB` and `neq` |
| Compatibility | Retains binary format 6, EN+ conversions, LB3 and explicit legacy LB2 decoding |
| Maintainability | Consolidates duplicate decoding and string adapters while retaining existing public API types |

The update favors correctness and measured improvements over changing existing storage formats. Some workloads, notably parsing, are slower in the reported CLI benchmark.

## API guide

The following is a practical overview, not an exhaustive signature reference. See the exported types and implementations in [NanoNum.lua](NanoNum.lua).

### Construction, conversion and inspection

| Function | Purpose |
| --- | --- |
| `new(value)`, `compile(value)` | Convert a supported value into a NanoNum buffer |
| `fromNumber(value)`, `fromString(value, suffixType?)` | Construct from native numbers or text |
| `fromScientific(mantissa, exponent)`, `fromLog10(exponent, negative?)` | Construct using scientific or logarithmic coordinates |
| `fromLayer`, `fromLayerLog10`, `fromLayerLog10Log10` | Construct promoted layered values |
| `toNumber(value)`, `toNumberSafe(value)` | Convert to a native number, using the safe variant when native representation matters |
| `toString(value)`, `toEN(value)`, `toENPlus(value)` | Convert to text or EN representations |
| `fromEN`, `fromENPlus`, `tryFromEN` | Import supported EN representations |
| `components(buffer)`, `inspect(buffer)` | Inspect the numerical record |
| `bitLength(buffer)`, `byteLength(buffer)` | Inspect storage size |
| `engineInfo()` | Inspect engine version and capabilities |

### Arithmetic, comparison and utilities

| Category | Selected functions |
| --- | --- |
| Arithmetic | `add`, `sub`, `mul`, `div`, `pow`, `mulAdd`, `reciprocal` |
| Comparison | `compare`, `compareBB`, `eq`, `neq`, `lt`, `lte`, `gt`, `gte`, `approxEq` |
| Classification | `isFinite`, `isNaN`, `isInfinite`, `isZero`, `isInteger`, `sign` |
| Rounding | `floor`, `ceil`, `trunc`, `round`, `frac`, `mod`, `divmod` |
| Bounds | `abs`, `neg`, `min`, `max`, `clamp` |
| Exponential math | `sqrt`, `cbrt`, `root`, `log10`, `ln`, `log2`, `exp`, `pow10` |
| Aggregates | `sum`, `product`, `mean`, `average`, `geometricMean`, `harmonicMean` |
| Advanced math | `factorial`, `gamma`, `beta`, `tetrate`, `tetrate10`, `slog`, `iteratedExp10`, `iteratedLog10` |

### Number formatting

```luau
local value = NanoNum.new(1234567.89)

print(NanoNum.formatStandard(value, 2))
print(NanoNum.formatScientific(value, 2))
print(NanoNum.formatEngineering(value, 2))
print(NanoNum.formatGrouped(value, 2))
print(NanoNum.formatPercent(0.125, 2))
```

Supported suffix-format names for `format(value, decimalPlaces?, suffixType?)`:

`standard` · `extended` · `hybrid` · `alphabetic` · `metric` · `exponent` · `scientific` · `engineering` · `roman` · `romanextended`

### Configurable formatting profiles (3.2)

```luau
local cash = NanoNum.createFormatter({
    SignificantDigits = 4,
    CustomSuffixes = {[2] = "Million"},
    Locale = "en-US",
    MaxChars = 16,
})

print(cash.format(1234567))         -- 1.235Million
print(cash.progress(12.5e6, 100e6)) -- 12.5Million / 100Million (12.5%)
print(cash.change(100, 115))        -- +15 (+15%)

print(NanoNum.formatWith(1234567, {SignificantDigits = 4})) -- 1.235M
print(NanoNum.formatWith("1.25e3400", "scientific"))         -- 1.25e3400
print(NanoNum.formatWith("1.25e3400", {Style = "compactExponent"})) -- 1.25e3.4K
print(NanoNum.formatWith(NanoNum.tetrate10(1000), "tetration"))     -- 10 ↑↑ 1000
print(NanoNum.formatWith("1.25e999", "unicode"))             -- 1.25 × 10⁹⁹⁹
print(NanoNum.formatWith(1234.56, {Locale = "de-DE"}))       -- 1.234,56
print(NanoNum.formatProgress(12.5e6, 100e6))                -- 12.5M / 100M (12.5%)
print(NanoNum.formatChange(100, 115))                       -- +15 (+15%)
```

`createFormatter(options?)` snapshots the supplied options and suffix table; reuse its dot-call methods `format(value)`, `progress(current,total)`, and `change(previous,current)` for frequently updated UI. `formatWith(value, options?)`, `formatProgress`, and `formatChange` are convenient top-level wrappers. Pass a preset name or an options table. Existing fast formatters are unchanged.

| Option | Meaning / default |
|---|---|
| `Preset` | game, compact, precise, scientific, eternity, unicode, tetration, grouped |
| `Style` | auto (default), grouped, standard, scientific, engineering, exponent, compactExponent, en, unicode, tetration, or existing suffix families |
| `Decimals` | 0–12; default 2; auto may extend fractional precision for tiny nonzero values |
| `SignificantDigits` | 1–12 significant digits; overrides decimal places for numeric/mantissa formatting |
| `SuffixAt` | decimal exponent for suffix transition; default 6 in auto and 3 otherwise |
| `ScientificAt` | decimal exponent to switch to scientific; default 309 in auto and 3000 otherwise |
| `CompactExponent` | compress exponent descriptors (e.g. 3.4K); enabled by default for auto/compactExponent |
| `CustomSuffixes` | keys are powers of 1000 (1 = thousands, 2 = millions, etc.); values are display-only strings |
| `MaxChars` | 1–4096 Unicode codepoints; lowers precision and tries compact scientific before displaying an ellipsis |
| `Locale` | en-US, de-DE, fr-FR; defaults to en-US |
| `GroupSeparator`, `DecimalSeparator` | custom overrides; empty grouping separator disables groups |
| `TrimZeros`, `ShowPlus` | default true and false respectively |

Compact exponent descriptors and rounded values are display approximations, not serialization. Tetration notation emits an approximation marker for heights that do not exactly reconstruct the represented value; tiny reciprocals retain their direction. Character budgets count Unicode codepoints, not screen pixels, and constrain individual value labels (a complete progress/change string can be longer). Progress percentages are current divided by total, and change percentages use the absolute previous value; the forced change sign is included in the individual character budget; undefined ratios display `N/A`. For persistence use existing EN+ or format-6 binary APIs.

### Adaptive and EternityNum-compatible formatting

```luau
print(NanoNum.formatAuto(1234.56))                 -- 1,234.56
print(NanoNum.formatAuto(1e6))                     -- 1M
print(NanoNum.formatAuto("1e1000000"))              -- 1e1M
print(NanoNum.formatAuto("1e-1000"))                -- 1e-1k
print(NanoNum.formatEN("1e999"))                    -- 1e999
print(NanoNum.formatEN("E(3)42"))                   -- E(3)42
print(NanoNum.toString("1e999", "EN"))              -- 1;999
print(NanoNum.toString(-5, "EN"))                   -- 0;-5

local imported = NanoNum.fromEN({Sign = -1, Layer = 1, Exp = 999})
local ok, serialized = NanoNum.tryToStringEN(imported)
if ok then
    print(serialized)                              -- -1;999
end
```

`formatAuto` and `formatEN` are display functions, not save formats. Strict `toString(value, "EN")` emits the signed `layer;exponent` syntax supported by the tested EternityNum reader. It raises an error for unsupported coordinates or negative infinity; `tryToStringEN` returns false, nil instead. Conversion to EN's normalized floating coordinates may round, even when the magnitude and sign are preserved. `toString(value, "EN+")` is the existing NanoNum EN+ serialization and retains extension descriptors, reciprocal flags, and the wider range. Use format-6 buffers for persistent data.

The original EternityNum writer in the tested implementation does not preserve every negative sign; NanoNum's strict writer deliberately emits signed fields that its reader accepts. Other EN forks may use different limits. Named `{Sign, Layer, Exp}` and positional `{sign, layer, exponent}` imports are supported; mixed layouts are rejected.

Additional helpers include `formatGrouped`, `formatPercent`, `formatTime`, `formatClock`, `parseTime`, `formatRate`, `formatBytes`, `formatOrdinal` and `formatSigned`. Formatting is intended for display, not lossless storage.

### Simulator and incremental-game economies

```luau
local cash = NanoNum.new(1000)
local count, cost, remaining = NanoNum.bulkBuyGeometric(cash, 10, 1.15, 0)

print(NanoNum.toString(count))
print(NanoNum.formatStandard(cost, 2))
print(NanoNum.formatStandard(remaining, 2))

local arithmeticCount, arithmeticCost, arithmeticRemaining = NanoNum.bulkBuyArithmetic(100, 10, 5)
```

- **Geometric growth:** `geometricCost`, `geometricSeries`, `nextGeometricCost`, `maxAffordableGeometric`, `bulkBuyGeometric`.
- **Arithmetic growth:** `arithmeticSeries`, `maxAffordableArithmetic`, `bulkBuyArithmetic`.
- **Progression curves:** `compound`, `softcap`, `inverseSoftcap`, `diminishingReturns`, `inverseDiminishingReturns`.

The arithmetic purchasing API expects finite nonnegative cash and price step, and a positive first price. Invalid parameters yield NaN. Verify purchases using the same pricing model and keep authoritative balances and purchase validation on the server.

### Fast paths and raw arithmetic

Use the typed `fast` namespace when input types are known. The suffixes identify number (N), buffer (B) and string (S) operand paths. For example:

```luau
local a = NanoNum.new(1250)
local b = NanoNum.new(250)

local total = NanoNum.fast.addBB(a, b)
local nativeInputs = NanoNum.fast.addNN(1250, 250)
local order = NanoNum.compareBB(total, nativeInputs)
```

The frozen `raw` API exposes opaque numerical triples, useful for computation-heavy loops that do not need a buffer result after every operation.

```luau
local a1, a2, a3 = NanoNum.raw.fromNumber(1250)
local b1, b2, b3 = NanoNum.raw.fromNumber(250)
local c1, c2, c3 = NanoNum.raw.add(a1, a2, a3, b1, b2, b3)
local total = NanoNum.raw.encode(c1, c2, c3)
```

Keep all three components together and encode at the boundary. Treat returned buffers as immutable; `new(buffer)` can reuse the supplied buffer.

### Cache management

```luau
local entries, hits, misses, evictions = NanoNum.parseCacheInfo()
NanoNum.clearParseCache()
```

The bounded parser cache stores immutable byte strings and returns independent buffers. A full cache retains hot entries across isolated misses and clears after sustained eligible misses. Large scans can still be unfavorable; precompile constants for tight loops.

## Precision and numerical range

NanoNum separates range from significant-digit precision:

| Representation | Intended use |
| --- | --- |
| Compact signed integer records | Efficient storage of small and safe-range integers |
| Native binary64 records | Preserve finite Luau numbers on numerical round-trip |
| Logarithmic and layered coordinates | Represent magnitudes beyond native floating-point range |
| ExactDecimal | Explicit decimal-string arithmetic where preserving significant digits matters |

Finite integers through 2^53 − 1 are within the native safe integer range. The layered engine supports layer, log-layer and double-log-layer coordinates, each with a configured coordinate ceiling of 1e308. These are coordinate limits, **not** guarantees that every nearby value or decimal digit at those magnitudes is distinguishable.

Ordinary arithmetic remains approximate where floating-point or promoted representations require it. Negative zero canonicalizes to zero. Check finiteness and compare values before converting huge numbers to native numbers.

### Exact decimal arithmetic

```luau
local a = NanoNum.fromStringExact("0.1")
local b = NanoNum.fromStringExact("0.2")
local sum = NanoNum.addExact(a, b)

print(NanoNum.formatExact(sum))

local rounded = NanoNum.roundExact(sum, 2, "halfEven")
```

Other exact functions include `subExact`, `mulExact`, `divExact`, `powIntExact`, `compareExact`, `sumExact` and exact exponent operations.

The decimal record includes sign, digit string, exponent string and an optional `Approximate` flag. Preserve that flag and do not mix ordinary and exact arithmetic as if they had identical guarantees. Exact division defaults to 40 digits and caps precision at 10,000 digits; exact addition limits alignment shifts to 100,000. Significant-digit rounding supports 1–100,000 digits with `halfAway`, `halfEven` or `towardZero`.

## Performance

The following are **native Luau CLI** benchmark medians from the v3.0.0 candidate verification report, compared with v2.7.0. Lower is better.

| Operation | v2.7.0 | v3.0.0 | Latency change |
| --- | ---: | ---: | ---: |
| `fromNumber` | 86.64 ns | 71.10 ns | −17.9% |
| `toNumber` | 31.76 ns | 27.10 ns | −14.7% |
| `add` | 92.92 ns | 88.62 ns | −4.6% |
| `sub` | 96.85 ns | 84.38 ns | −12.9% |
| `mul` | 99.13 ns | 83.07 ns | −16.2% |
| `div` | 93.61 ns | 84.97 ns | −9.2% |
| `compare` | 62.22 ns | 36.35 ns | −41.6% |
| `eq` | 82.53 ns | 58.20 ns | −29.5% |
| Geometric series | 752.39 ns | 147.98 ns | −80.3% |
| Scientific formatting | 61.86 ns | 65.71 ns | +6.2% |
| Warm parsing | 106.73 ns | 117.62 ns | +10.2% |
| Streaming parsing | 147.72 ns | 158.38 ns | +7.2% |
| Mixed arithmetic | 217.07 ns | 207.92 ns | −4.2% |

**Method:** Luau CLI at optimization level 2; four warmup batches and 20 measured batches of 50,000 calls per operation; alternating baseline/candidate order; checksum consumption included. Binary arithmetic benchmarks used paired f64 buffers. Series pricing used 50 terms at a ratio of 1.05. These are repeat-run medians, not universal worst-case bounds or Roblox Studio timings. Earlier measurements varied, and no performance advantage over other libraries is established.

### Memory and source size

| Measurement | v2.7.0 | v3.0.0 candidate |
| --- | ---: | ---: |
| Source lines | 7,654 | 7,254 |
| CLI compiled binary | 479,012 B | 471,745 B |
| Sampled mixed-workload heap high | 6,395 KiB | 6,212 KiB |
| Heap after forced collection | 1,826 KiB | 1,826 KiB |

Memory figures are whole-VM samples from one million mixed iterations, not allocation counts or instantaneous peak measurements.

## Verification

The 3.2 release candidate was checked against the published 3.1.0-rc.1 baseline. See [current verification](VERIFICATION.md) for runtime, compatibility, performance and type-checker results. Historical results below belong to v3.0.0.

The v3.0.0 candidate's separately recorded CLI verification reported:

| Suite | Assertions | Failures |
| --- | ---: | ---: |
| Precision (144 categories) | 84,905,513 | 0 |
| Regression | 6,009,423 | 0 |
| Streaming, truncation, bit isolation and LB3 | 6,984,414 | 0 |
| Decimal rounding and loss flags | 12,000 | 0 |
| New APIs, rounding, purchasing and LB parity | 623,604 | 0 |
| **Total** | **98,534,954** | **0** |

The report also records a successful strict-analysis run, compatibility checks for prior API types, 282 callable entries across the module, fast and raw namespaces, and a separate 10,000-case Python Decimal comparison.

Approximate tests used a relative tolerance of 2e-12 and huge-coordinate tests used a 1e-9 absolute log10 tolerance. These sampled results are not a proof of universal correctness or arbitrary precision. The QA report and harnesses were evaluated separately; they are not presented as repository CI results, and the published source should be retested on its exact revision.

Historical v2.6.3 measurements are preserved in the [previous README](https://github.com/RobloxDev2027/NanoNum/blob/37042b36a4dbc43c3fda5d8c4c5029bee8fc425c/README.md).

## Storage and migration

### Binary format 6

```luau
local values = {NanoNum.new(1250), NanoNum.new("1e500")}
local packed, totalBits = NanoNum.packMany(values)
local ok, decoded = NanoNum.tryUnpackMany(packed, #values, totalBits)

if ok and decoded then
    print(NanoNum.toString(decoded[1]))
end
```

- Preserve the record count and total bit count when storing packed data. With RC.4, an explicitly supplied bit count requires exactly the enclosing byte length and zero unused final bits. Use readBufferAt for a record within a larger bit stream, not unpackMany on a prefix of an overallocated buffer.
- Validate untrusted records using `validateRecord` or checked unpacking.
- Use an appropriate binary-safe transport encoding for persistence.
- Format 6 remained compatible on tested v2.7.0 records; no new save header is required. RC.2 corrects a narrow layer-normalization boundary: previously clipped values cannot be recovered, and older writers may re-clip newly distinguished values. Upgrade writers together and retain backups.
- The regular parser now rejects embedded NUL, input longer than 65,536 bytes, and expressions exceeding 64 nested parser calls. Convert valid oversized legacy text offline before rollout.

### Leaderboards

```luau
local value = NanoNum.new("1e1000")
local code = NanoNum.lbencode(value)
local decoded = NanoNum.lbdecode(code)
```

LB3 encodes numerical values into quantized leaderboard codes. Use `lbencodeChecked`, `lbdecodeChecked`, `isLBCode` and `lbinfo` for diagnostics and validation. `lbdecodeV2` remains available for legacy LB2 codes.

Leaderboard encodings are not authoritative balances and may lose detail. The QA archive contains StudioPersistence323.server.luau for a separate Studio test place: local round-trip checks run by default; real test-store writes are disabled unless the developer explicitly enables them. Test ordering, quantization, and OrderedDataStore compatibility with representative data before deployment. Back up existing data and verify migrations outside production first.

## Contributing

Please include reproducible inputs, exact source revision, expected behavior and actual results with bug reports. For optimization proposals, provide comparable benchmarks, correctness checks and memory measurements rather than timing alone.

Open an [issue](https://github.com/RobloxDev2027/NanoNum/issues) or review the [source](NanoNum.lua).

**License:** No LICENSE file has been verified in the repository; do not assume permission to redistribute or relicense the source.

---

NanoNum v3.2.0-rc.4 · Roblox Luau · Performance, numerical range and compact storage.
