# NanoNum

**High-performance, buffer-based numerical engine for Roblox Luau.**

![NanoNum version](https://img.shields.io/badge/version-3.0.1-blue)
![Language](https://img.shields.io/badge/language-Luau-00A2FF)
![Binary format](https://img.shields.io/badge/binary%20format-6-brightgreen)

NanoNum is a standalone numerical library designed for simulator economies, incremental games, large-number progression, compact serialization and precision-sensitive calculations. It combines native binary64 arithmetic, compact integer records, logarithmic and layered representations, and an opt-in exact decimal API.

**Current source:** [NanoNum.lua](NanoNum.lua) · **Version:** 3.0.1

> v3.0.1 is a verified patch candidate. See [verification](VERIFICATION.md), [changelog](CHANGELOG.md) and the [complete QA archive](qa/NanoNum-v3.0.1-QA.zip). The accompanying verification report establishes native Luau CLI results; Roblox Studio performance, live DataStore migration and production behavior still require validation.

## Contents

- [Installation](#installation)
- [Quick start](#quick-start)
- [What's new in v3.0.1](#whats-new-in-v301)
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

## What's new in v3.0.1

- Preserves promoted tiny remainders and computes known trivial division/remainder cases for huge operands without collapsing them through binary64.
- Compensated harmonic means recover small reciprocal residuals, even when the result must promote beyond the native range.
- One-term arithmetic series preserve the first value. Packed saves reject corrupted trailing data rather than silently truncating it.
- All existing format-6 encodings and public APIs remain compatible. **99,294,954 counted checks passed** across the inherited and new stress suites.

```luau
local NanoNum = require(game.ReplicatedStorage.NanoNum)
local tiny = NanoNum.fromString("1e-1000")
assert(NanoNum.eq(NanoNum.fmod(tiny, 1), tiny))

local quotient, remainder = NanoNum.divmod("1e1000", "1e2000")
assert(NanoNum.eq(quotient, 0))
assert(NanoNum.eq(remainder, "1e1000"))

local h = NanoNum.harmonicMean({1, 1e308, -1})
assert(NanoNum.isFinite(h))
```

Promoted approximate coordinates do not guarantee arbitrary exact remainders for unrepresentable division. Unsupported cases still return NaN. Use the exact decimal API when game economy accounting requires exact digits. Existing wire and leaderboard formats are unchanged.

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

The v3.0.1 patch was checked against the published 3.0.0 baseline. [Current verification](VERIFICATION.md) records the 99.29 million counted checks, focused regressions, checked packed payloads, sampled Decimal oracle and patch timings. The historical results below belong to v3.0.0.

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

- Preserve the record count and total bit count when storing packed data.
- Validate untrusted records using `validateRecord` or checked unpacking.
- Use an appropriate binary-safe transport encoding for persistence.
- Format 6 remained compatible on tested v2.7.0 records; no new save header is required.
- The regular parser now rejects embedded NUL, input longer than 65,536 bytes, and expressions exceeding 64 nested parser calls. Convert valid oversized legacy text offline before rollout.

### Leaderboards

```luau
local value = NanoNum.new("1e1000")
local code = NanoNum.lbencode(value)
local decoded = NanoNum.lbdecode(code)
```

LB3 encodes numerical values into quantized leaderboard codes. Use `lbencodeChecked`, `lbdecodeChecked`, `isLBCode` and `lbinfo` for diagnostics and validation. `lbdecodeV2` remains available for legacy LB2 codes.

Leaderboard encodings are not authoritative balances and may lose detail. Test ordering, quantization, and OrderedDataStore compatibility with representative data before deployment. Back up existing data and verify migrations outside production first.

## Contributing

Please include reproducible inputs, exact source revision, expected behavior and actual results with bug reports. For optimization proposals, provide comparable benchmarks, correctness checks and memory measurements rather than timing alone.

Open an [issue](https://github.com/RobloxDev2027/NanoNum/issues) or review the [source](NanoNum.lua).

**License:** No LICENSE file has been verified in the repository; do not assume permission to redistribute or relicense the source.

---

NanoNum v3.0.1 · Roblox Luau · Performance, numerical range and compact storage.
