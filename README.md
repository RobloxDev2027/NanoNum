# NanoNum

**Fast, compact large-number arithmetic for Roblox Luau.**

![Version](https://img.shields.io/badge/version-3.2.0--rc.4-orange)
![Luau](https://img.shields.io/badge/Luau-strict%20%7C%20native-00A2FF)
![Binary format](https://img.shields.io/badge/binary%20format-6-brightgreen)

NanoNum is a standalone numerical engine for simulator economies, incremental games, large-number progression and compact persistence. It combines native binary64 arithmetic, compact integer buffers, logarithmic and layered numbers, exact decimal operations, and configurable UI formatting.

**Current version: 3.2.0-rc.4**

[Module source](NanoNum.lua) · [Roblox ModuleScript](NanoNum-v3.2.0-rc.4.rbxmx) · [QA archive](qa/NanoNum-v3.2.0-rc.4-QA.zip) · [Verification](VERIFICATION.md) · [Changelog](CHANGELOG.md)

[Install](#installation) · [Quick start](#quick-start) · [Formats](#number-formats) · [Economy](#game-economy-examples) · [Saving](#saving-and-loading) · [API](#api-at-a-glance)

## Installation

1. Copy the contents of [NanoNum.lua](NanoNum.lua) into a ModuleScript named `NanoNum` in `ReplicatedStorage`, or import the [Roblox ModuleScript](NanoNum-v3.2.0-rc.4.rbxmx).
2. Require the module from your Script or LocalScript.

```luau
--!strict
local N = require(game:GetService("ReplicatedStorage"):WaitForChild("NanoNum") :: ModuleScript)
```

No external dependencies are required. All examples below use this `N` reference.

## Quick start

```luau
local balance = N.new("1e1000")
local reward = N.new("5e999")

local total = N.add(balance, reward)

print(N.formatWith(total, "scientific")) -- 1.5e1000
print(N.gt(total, balance))              -- true
print(N.VERSION)                        -- 3.2.0-rc.4
```

Arithmetic accepts native numbers, numerical strings, NanoNum buffers and supported EN tables. Most operations return **buffers**, not Luau numbers.

- Use `N.new(value)` or `N.compile(value)` to prepare reusable values.
- Use NanoNum's arithmetic and comparison functions rather than Lua operators on buffers.
- Treat returned buffers as immutable. `new(buffer)` can reuse the same buffer.
- Use `toNumberSafe` when you need a native number; keep large balances in NanoNum.

## Number formats

Use `formatWith(value, options?)` for configurable labels, or create a reusable formatter for frequently updated UI.

### All 16 styles

The following are verified RC.4 outputs using `{Style = style, Decimals = 2}`.

| Style | Example input | Output |
|---|---|---|
| `auto` | 1234567.89 | 1.23M |
| `grouped` | 1234.56 | 1,234.56 |
| `standard` | 1234567.89 | 1.23M |
| `scientific` | 1234567.89 | 1.23e6 |
| `engineering` | 12345678.9 | 12.35e6 |
| `exponent` | 1234567.89 | 1.23E6 |
| `compactExponent` | "1.25e3400" | 1.25e3.4K |
| `en` | "E(3)12.3456789" | E(3)12.35 |
| `unicode` | "1.25e999" | 1.25 × 10⁹⁹⁹ |
| `tetration` | N.tetrate10(1000) | 10 ↑↑ 1000 |
| `extended` | 1234567.89 | 1.23m |
| `hybrid` | 1234567.89 | 1.23m |
| `alphabetic` | 1234567.89 | 1.23ab |
| `metric` | 1234567.89 | 1.23M |
| `roman` | 42 | XLII |
| `romanextended` | 12000 | (XII) |

```luau
print(N.formatWith(1234567, {SignificantDigits = 4})) -- 1.235M
print(N.formatWith("1.25e999", "unicode"))            -- 1.25 × 10⁹⁹⁹
print(N.formatWith(N.tetrate10(1000), "tetration"))   -- 10 ↑↑ 1000
print(N.formatWith("E(3)12.3456789", {
    Style = "en",
    SignificantDigits = 3,
}))                                                  -- E(3)12.3
```

### Reusable UI formatter

Create the formatter once, then reuse it when a balance or other value changes. Use dot calls, not colon calls.

```luau
local Cash = N.createFormatter({
    Style = "auto",
    SignificantDigits = 4,
    CustomSuffixes = {[2] = "Million"},
    Locale = "en-US",
    MaxChars = 16,
})

print(Cash.format(1234567))             -- 1.235Million
print(Cash.progress(12.5e6, 100e6))     -- 12.5Million / 100Million (12.5%)
print(Cash.change(100, 115))            -- +15 (+15%)
```

For a TextLabel, assign `CashLabel.Text = Cash.format(balance)` whenever the balance changes. The formatter snapshots the options and suffix map; it does not cache player balances.

### Options

| Option | Description |
|---|---|
| `Style` | Any of the 16 styles above; default `"auto"` |
| `Preset` | game, compact, precise, scientific, eternity, unicode, tetration, grouped |
| `Decimals` | 0–12 decimal places; default 2 |
| `SignificantDigits` | 1–12 significant digits; overrides decimal places for numeric/mantissa formatting |
| `SuffixAt` | Decimal exponent for suffix transition; auto defaults to 6, other styles to 3 |
| `ScientificAt` | Decimal exponent for scientific fallback; auto defaults to 309, other styles to 3000 |
| `CompactExponent` | Shortens large exponent descriptors; enabled by default in auto and compactExponent |
| `CustomSuffixes` | Group index to display suffix; 1 = thousands, 2 = millions, 3 = billions |
| `MaxChars` | 1–4096 Unicode codepoints per value label; reduces precision or returns an ellipsis |
| `Locale` | en-US, de-DE, fr-FR |
| `GroupSeparator` | Override grouping separator; empty string disables grouping |
| `DecimalSeparator` | Override decimal separator |
| `TrimZeros` | Trim trailing decimal zeros; default true |
| `ShowPlus` | Show positive signs; default false |

```luau
print(N.formatWith(1234.56, {Locale = "de-DE"})) -- 1.234,56
print(N.formatWith(12345.678, {
    Style = "scientific",
    SignificantDigits = 8,
    MaxChars = 8,
})) -- 1.2346e4

print(N.formatProgress(12.5e6, 100e6)) -- 12.5M / 100M (12.5%)
print(N.formatChange(100, 115))         -- +15 (+15%)
```

Approximate tetration heights contain an approximation marker. Character limits count codepoints, not rendered pixel width. Complete progress/change strings can exceed the individual label budget. Undefined percentages display `N/A`.

**Formatting is for display only.** Rounded labels, compact exponents and suffixes are not lossless save formats.

Legacy formatters such as `formatStandard`, `formatScientific`, `formatEngineering`, `formatAuto` and `formatEN` remain available. Their precision arguments follow their existing behavior.

## Game economy examples

### Bulk purchasing

Let the module calculate the amount a player can afford, the total price and the remaining balance.

```luau
local count, cost, remaining = N.bulkBuyGeometric(100, 10, 2, 0)

print(N.toString(count))     -- 3
print(N.toString(cost))      -- 70
print(N.toString(remaining)) -- 30

local amount, price, leftover = N.bulkBuyArithmetic(100, 10, 5)

print(N.toString(amount))   -- 5
print(N.toString(price))    -- 100
print(N.toString(leftover)) -- 0
```

Geometric arguments are cash, base price, growth multiplier and existing owned count. Arithmetic arguments are cash, first price and price increment. Keep authoritative balances, purchase validation and reward calculations on the server.

### Very large numbers

```luau
local tower = N.tetrate10(1000)
print(N.formatWith(tower, "tetration")) -- 10 ↑↑ 1000

local a = N.new("E(3)42")
local total = N.sum({a, 1, N.neg(a)})
print(N.toString(total)) -- 1
```

RC.4 preserves residual terms when exactly matching opposite-sign or reciprocal promoted values cancel in aggregates. It does not guarantee arbitrary precision for all nearby layered values.

## Precision and numerical range

| Representation | Purpose |
|---|---|
| Compact integers | Efficient safe-range integer records |
| Native binary64 | Round-trip finite Luau numbers |
| Logarithmic | Magnitudes outside native floating-point range |
| Layered / log-layer / hyper-layer | Much larger finite coordinate ranges |
| ExactDecimal | Explicit decimal-string arithmetic |

Safe integers extend through 2^53 − 1. Layer, log-layer and double-log-layer coordinates each have a configured ceiling of 1e308. Coordinate range is not significant-digit precision: adjacent large values may be indistinguishable.

### Exact decimals

Use the separate exact API when decimal digits matter rather than combining it with ordinary approximate buffer arithmetic.

```luau
local a = N.fromStringExact("9007199254740991")
local b = N.fromStringExact("2")
local total = N.addExact(a, b)

print(total.Digits)             -- 9007199254740993
print(N.formatExact(total, 15)) -- 9.007199254740993e15

local third = N.divExact(N.fromStringExact("1"), N.fromStringExact("3"), 12)
print(N.formatExact(third, 11)) -- 3.33333333333e-1
print(third.Approximate)        -- true
```

Exact operations include addition, subtraction, multiplication, division, integer powers, comparison, summation and significant-digit rounding. Respect the configured exponent-alignment and precision limits; validate untrusted input.

## EternityNum interoperability

```luau
local imported = N.fromEN({Sign = -1, Layer = 1, Exp = 999})

local ok, encoded = N.tryToStringEN(imported)
assert(ok and encoded == "-1;999")

print(N.toString("1e999", "EN")) -- 1;999
print(N.toString(-5, "EN"))      -- 0;-5
```

- `formatEN` and the `en` profile are display functions.
- `toString(value, "EN")` emits compatible signed layer/exponent text for supported values. Use `tryToStringEN` when the value may be outside strict EN's range.
- `toString(value, "EN+")` retains NanoNum's extended representation.
- Strict EN conversion can round normalized floating coordinates. Compatibility was tested against one reference EternityNum reader; other forks may differ.

## Saving and loading

Format 6 stores compact numerical records. Keep the record count and exact bit length with a packed payload.

```luau
local values = {
    N.new(1250),
    N.new("1e500"),
}

local packed, bits = N.packMany(values)

print(buffer.len(packed), bits) -- 6, 43

local ok, restored = N.tryUnpackMany(packed, #values, bits)
assert(ok and restored ~= nil)
assert(N.eq(restored[1], values[1]))
assert(N.eq(restored[2], values[2]))
```

For persistence:

- Retain the binary-format version, count and total bit length.
- Use a binary-safe transport compatible with your storage system; do not assume arbitrary buffer bytes are UTF-8 text.
- Validate untrusted records with `validateRecord` or `tryUnpackMany`.
- RC.4 rejects extra physical bytes and nonzero final padding for explicit packed lengths. Use `readBufferAt` for records embedded in a larger stream.
- Existing valid format-6 records remain readable. Upgrade older writers together before relying on corrected RC.2 layer-boundary precision.

The representative QA fixture remains **471 bits / 59 bytes**; actual sizes depend on the values being saved.

### Leaderboards

```luau
local balance = N.new("1e1000")
local ok, score = N.tryLBEncode(balance)

assert(ok and N.isLBCode(score))

local decoded = N.lbdecode(score)
print(N.formatAuto(decoded))
```

LB3 provides signed, safe-integer, quantized leaderboard scores. LB2 compatibility remains available through `lbencodeV2` and `lbdecodeV2`. Never use a quantized leaderboard score as the authoritative saved balance.

For real storage testing, use the [opt-in Studio persistence QA script](qa/StudioPersistence323.server.luau) in a separate test place. Its live write path is disabled by default.

## Performance tips

Compile frequently reused values once, reuse formatting profiles, and avoid repeated string parsing in hot loops.

```luau
local a = N.new(1250)
local b = N.new(250)
local total = N.fast.addBB(a, b)

print(N.toString(total)) -- 1500
```

Typed fast functions distinguish buffers (B), native numbers (N) and strings (S). For advanced computation-heavy loops, the raw API keeps three opaque numerical components together:

```luau
local ak, aa, ab = N.raw.fromNumber(1250)
local bk, ba, bb = N.raw.fromNumber(250)
local rk, ra, rb = N.raw.add(ak, aa, ab, bk, ba, bb)

print(N.toString(N.raw.encode(rk, ra, rb))) -- 1500
```

### Measured performance

Final RC.4 native CLI benchmarks, compared with RC.3:

| Workload | RC.3 | RC.4 |
|---|---:|---:|
| Mixed Unicode formatting | 627 ns | 622 ns |
| Native sum | 213 ns | 214 ns |
| Native product | 208 ns | 190 ns |
| Native harmonic mean | 222 ns | 205 ns |
| LB encode | 389 ns | 386 ns |
| Pack 8 records | 4700 ns | 4607 ns |
| Checked unpack 8 records | 4501 ns | 4879 ns |
| Validate mixed record | 812 ns | 917 ns |

RC.4 prioritizes data integrity; the additional structural checks have a measured validation cost. RC.3 improved all 58 measured formatting workloads over RC.2. See [RC.4 benchmark results](qa/results-323/bench.tsv) and [the complete formatting benchmark](qa/results-322/bench.tsv). Timings are paired Linux CLI samples, not Roblox Studio guarantees.

## API at a glance

| Area | Functions |
|---|---|
| Construction | new, compile, fromNumber, fromString, fromLog10, fromLayer |
| Arithmetic | add, sub, mul, div, pow, mulAdd, reciprocal |
| Comparisons | eq, neq, lt, lte, gt, gte, compare, approxEq |
| Aggregates | sum, product, mean, geometricMean, harmonicMean |
| Math | round, floor, ceil, mod, sqrt, root, log10, ln, exp, tetrate10, slog10 |
| Economy | compound, geometricSeries, arithmeticSeries, bulkBuyGeometric, bulkBuyArithmetic |
| Formatting | formatWith, createFormatter, formatProgress, formatChange, formatTime, formatBytes |
| Storage | packMany, unpackMany, tryUnpackMany, readBufferAt, writeBufferAt, validateRecord |
| Conversion | toString, toNumberSafe, toEN, fromEN, toENPlus, tryToStringEN |
| Diagnostics | engineInfo, components, inspect, bitLength, byteLength, parseCacheInfo |

See the [full API inventory](API.tsv), [exported signatures in the module](NanoNum.lua) and [architecture notes](Architecture.md) for more details.

## RC.4 verification and release status

| Check | Result |
|---|---|
| Counted runtime checks | 108,086,827 passed; 0 failed |
| Precision categories | 144 / 144 passed |
| Stock Luau 0.750 new strict solver | Passed; 0 diagnostics |
| Stock Luau 0.750 old strict solver | Passed; 0 diagnostics |
| Native and bytecode compilation | Passed |
| Existing runtime API entries | 372 preserved |
| Format-6 save fixture | 471 bits / 59 bytes |
| Roblox Studio/live DataStore tests | Pending |

RC.4 fixes the strict analyzer complexity blocker, hardens packed-record validation and preserves exact cancellation in promoted aggregates. Full results, limits and remaining release gates are documented in [VERIFICATION.md](VERIFICATION.md). Extract the [QA archive](qa/NanoNum-v3.2.0-rc.4-QA.zip) to reproduce the deterministic CLI tests.

## Contributing

Report issues with the module version, minimal reproduction, expected output and actual output. Include comparative test results with performance changes.

[Open an issue](https://github.com/RobloxDev2027/NanoNum/issues) · [Changelog](CHANGELOG.md)

No license file is currently published in this repository.
