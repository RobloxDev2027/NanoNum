# NanoNum v3.2.0-rc.1 verification

Baseline: NanoNum 3.1.0-rc.1, published main commit 38052bd125ea5d89c97f5bc738dfc4cc58cc3aab. Standalone Roblox Luau ModuleScript; Linux x86-64 Luau CLI 0.750. Binary format 6, EN/EN+ strings and LB2/LB3 are unchanged.

## New formatting API

Four additive public entry points: formatWith, createFormatter, formatProgress, formatChange. All nine requested capabilities are implemented: significant digits; compact exponents; tetration; custom suffixes; Unicode scientific notation; progress labels; signed change labels; Unicode character limits; localized separators. Presets snapshot options/custom suffix maps; no global value cache and no save format change. Auto uses configurable suffix/scientific thresholds; explicit scientific styles retain a nonzero mantissa. Tetration uses an approximation marker when the displayed height does not reconstruct the represented value exactly. Character limits use an ellipsis rather than cutting digits, signs or exponent tokens. Combined progress/change strings can exceed the individual value-label budget; undefined percentages display N/A.

## Runtime evidence

| Suite | Checks |
|---|---:|
| Precision (144/144 categories) | 84,905,513 |
| Regression | 6,009,423 |
| Bit and leaderboard stress | 6,984,414 |
| Independent Decimal rounding | 12,000 |
| Extra v3 checks | 623,604 |
| v3.0.1 patch stress | 760,000 |
| v3.1 mixed stress | 1,200,000 |
| v3.1 focused checks | 32 |
| v3.2 mixed stress (100,000 seeded cases) | 1,500,000 |
| v3.2 focused checks | 256 |
| Actual EternityNum reader cross stress | 40,000 |
| Actual EternityNum reader focused cases | 19 |
| Total counted checks (not counting duplicate VM runs or benchmarks) | 102,035,261 |

All counted tests passed. The v3.2 tests exercise signed scientific significant-digit accuracy against an independently computed base-10 logarithm of the represented value, locale equivalence, Unicode budget, fast game profile parity, configuration snapshot, notation transitions, small values, extreme layers, custom suffixes, UI percentage and byte-for-byte storage/legacy display parity. The v3.2 focused and mixed suites also passed in the interpreter. The independent Decimal oracle maintained the inherited 3.04e-16 series and 1.99e-16 compound maximum relative errors; million-multiply drift is 4.01e-14. Packed payload fixture remains 471 bits/59 bytes.

The actual EN reference is https://github.com/evilbocchi/alyanum/blob/main/bench/EternityNum.luau (SHA256 93639ae0804969feac6d74fd7921dcc37401c648d0eb92e77cc872de939ef471). The external code is not bundled; to reproduce the optional EN cross tests, provide that exact file as ENReferenceTemp.luau. Display formatting is not a lossless save encoding; values near the native subnormal boundary may round if display strings are later parsed back into binary64.

## Performance

Alternating native paired medians, 11 batches of 20,000 calls per path, same machine. Shared-host timings are samples, not guarantees.

| Workload | First path ns/op | Second path ns/op |
|---|---:|---:|
| Legacy auto 3.1 vs 3.2 | 267.1 | 265.0 |
| Legacy scientific 3.1 vs 3.2 | 370.5 | 359.3 |
| Legacy auto vs reusable game profile | 262.5 | 297.9 |
| Reusable game vs rebuilding options each call | 276.3 | 1785.1 |
| Legacy scientific vs reusable configurable scientific | 363.9 | 947.1 |

Reusable game profile takes about 6.5x less time than constructing a fresh options table and formatter each call on the tested workload. New configurable scientific formatting has extra work compared with the legacy specialized path. Common game numbers delegate to the legacy fast kernel; older public formatters are unchanged. The new formatter is additive, not an assertion of a universal speedup.

## Static checking and release status

Bytecode and native compilation pass. The old strict analyzer produces zero diagnostics; the same new analyzer with only its forced-constraint budget expanded from 1,000 to 10,000 produces zero diagnostics. The stock new analyzer reaches the inherited complexity limit and reports cascading blocked-type diagnostics. This is not a stock-new-solver pass. The altered analyzer diagnostic copy is not distributed. Roblox Studio/live tests remain pending. This build remains a release candidate even if published to main.

## Hashes

Source SHA256 236ea4a6db1c34917cb82ab5dab03149190e96318705599cafc8fdd17fa852fb
RBXMX SHA256 925272610ce36d69c0ff8ea201878d5014f3456354fed16d2d0e2c3a6293f037
The model XML embedded source matches the standalone module.
