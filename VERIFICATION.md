# NanoNum v3.2.0-rc.3 verification

Baseline: v3.2.0-rc.2, GitHub commit b97473bb79a8902cba7b5cf82bdf8493d1df7d5a. Standalone Roblox Luau ModuleScript; Linux x86-64 Luau CLI 0.750. The update is restricted to display formatting performance; no binary format or leaderboard codec changes.

## Performance changes

- Unicode integer exponents use a small immutable digit/pair lookup rather than generating a decimal exponent and replacing each digit on every label. Larger and compact descriptors retain appropriate fallbacks.
- Fixed decimals use already-rounded safe integer units for direct digit assembly, with a reconstruction guard and original string.format fallback. Grouped output avoids unnecessary pattern matching and intermediate tables for common label sizes.
- EN scalar paths skip redundant coordinate decoding; default locale conversion is a no-op; Roman paths no longer compute unused mantissa/exponent information.
- Unlimited reusable formatters dispatch directly. Limited-width profiles avoid identical precision retries and count Unicode only when the byte length does not already prove a label fits.
- Native finite/logarithmic tetration heights, and finite progress/change math, avoid temporary buffers where the original arithmetic behavior is preserved. Cold/promoted cases retain the original fallbacks.
- Lookup tables are bounded and module-local; no mutable cache of player values is introduced.

## Runtime and compatibility

| Suite | Counted checks |
|---|---:|
| RC.2 inherited full suite, including actual EN reader | 102,965,303 |
| RC.3 output parity (16 styles × 8 configs, 12,000 seeded cases plus boundaries) | 1,545,712 |
| RC.3 extreme display/output parity | 255,054 |
| Total counted checks | 104,766,069 |

All 104,766,069 counted checks passed, including all 144 precision categories and the 1,800,766 new output parity checks. The new parity suites also passed in the interpreter. Parity compares RC.3 text byte-for-byte against the exact RC.2 source, including significant digits, decimals 0–12, padding, locale, custom suffixes, special values, Unicode, huge exponents/layers, character limits and progress/change signs. The edge suite includes native and buffer operands, subnormals, promoted values, infinities, NaN and zero denominators. Duplicate interpreted checks and benchmarks are not counted twice.

All 372 previous runtime API entries retain their types. The binary format remains 6; the standard packed fixture is still 471 bits / 59 bytes. Existing RC.2 structural normalization and persistence corrections remain in place; no data migration is performed. Display strings are not suitable for authoritative saves.

The optional actual EternityNum reader reference is https://github.com/evilbocchi/alyanum/blob/main/bench/EternityNum.luau, SHA256 93639ae0804969feac6d74fd7921dcc37401c648d0eb92e77cc872de939ef471. It is not redistributed; provide the exact file as ENReferenceTemp.luau for the cross tests.

## Memory tradeoff

Separate fresh CLI processes, five repetitions: module-load allocation delta was 1034 KiB for RC.2 and 1051 KiB for RC.3 (17 KiB additional measured allocation, approximately 1.6%). This includes compilation/load effects, is not a retained-heap guarantee, and is not a per-player cache. Format-6 save sizes remain unchanged.

## Release gates

Native and bytecode compilation passed. The stock Luau 0.750 new solver still reaches its complexity budget. The old strict solver and the expanded-budget diagnostic new solver both produced zero diagnostics; the latter is not an unmodified stock-solver pass and is not distributed. Roblox Studio/live testing remains pending; this is a release candidate.

## Performance benchmark

Alternating paired medians, nine batches of 10,000 calls per implementation, same host, with warmups. All 58 measured workloads took less time in the final sample; median reduction across the 16 mixed-style workloads was 41.4%. These timings are shared-host samples, not Roblox Studio guarantees, and do not claim every possible input is faster. "Less time" is calculated as 100 × (1 − RC.3/RC.2).

| Workload | RC.2 ns/op | RC.3 ns/op | Less time |
|---|---:|---:|---:|
| auto/ordinary | 391.7 | 339.8 | 13.3% |
| auto/log | 1325.1 | 860.0 | 35.1% |
| auto/mixed | 1115.3 | 653.5 | 41.4% |
| grouped/ordinary | 1343.9 | 556.3 | 58.6% |
| grouped/log | 1074.6 | 578.0 | 46.2% |
| grouped/mixed | 1441.2 | 736.7 | 48.9% |
| standard/ordinary | 777.4 | 406.1 | 47.8% |
| standard/log | 1037.7 | 584.2 | 43.7% |
| standard/mixed | 989.1 | 579.4 | 41.4% |
| scientific/ordinary | 769.7 | 476.0 | 38.2% |
| scientific/log | 1252.2 | 648.7 | 48.2% |
| scientific/mixed | 1865.4 | 919.0 | 50.7% |
| engineering/ordinary | 934.3 | 567.9 | 39.2% |
| engineering/log | 1011.0 | 568.9 | 43.7% |
| engineering/mixed | 938.3 | 597.8 | 36.3% |
| exponent/ordinary | 786.0 | 497.0 | 36.8% |
| exponent/log | 1046.2 | 660.4 | 36.9% |
| exponent/mixed | 1111.9 | 682.3 | 38.6% |
| compactExponent/ordinary | 779.4 | 449.3 | 42.4% |
| compactExponent/log | 1160.2 | 775.0 | 33.2% |
| compactExponent/mixed | 1208.0 | 789.0 | 34.7% |
| en/ordinary | 1355.7 | 528.8 | 61.0% |
| en/log | 1331.5 | 702.1 | 47.3% |
| en/mixed | 1403.5 | 723.7 | 48.4% |
| unicode/ordinary | 968.9 | 455.0 | 53.0% |
| unicode/log | 1504.0 | 690.4 | 54.1% |
| unicode/mixed | 1217.7 | 644.0 | 47.1% |
| tetration/ordinary | 1005.0 | 385.1 | 61.7% |
| tetration/log | 2500.2 | 645.0 | 74.2% |
| tetration/mixed | 1648.5 | 916.8 | 44.4% |
| extended/ordinary | 691.7 | 400.4 | 42.1% |
| extended/log | 970.8 | 614.9 | 36.7% |
| extended/mixed | 899.8 | 573.3 | 36.3% |
| hybrid/ordinary | 742.2 | 428.9 | 42.2% |
| hybrid/log | 910.9 | 605.0 | 33.6% |
| hybrid/mixed | 1040.6 | 668.0 | 35.8% |
| alphabetic/ordinary | 1087.7 | 593.1 | 45.5% |
| alphabetic/log | 1379.6 | 771.3 | 44.1% |
| alphabetic/mixed | 1180.0 | 687.6 | 41.7% |
| metric/ordinary | 752.2 | 458.3 | 39.1% |
| metric/log | 1234.6 | 779.4 | 36.9% |
| metric/mixed | 1132.3 | 564.7 | 50.1% |
| roman/ordinary | 1295.9 | 821.4 | 36.6% |
| roman/log | 1621.8 | 1229.9 | 24.2% |
| roman/mixed | 1411.8 | 908.9 | 35.6% |
| romanextended/ordinary | 1374.2 | 705.7 | 48.6% |
| romanextended/log | 1819.3 | 1211.7 | 33.4% |
| romanextended/mixed | 1557.5 | 1023.4 | 34.3% |
| unicode/sig4 | 1271.9 | 678.4 | 46.7% |
| unicode/budget | 7084.5 | 3459.8 | 51.2% |
| auto/locale | 1328.3 | 700.9 | 47.2% |
| scientific/padded | 1005.2 | 742.6 | 26.1% |
| en/sig4 | 1409.1 | 638.5 | 54.7% |
| auto/budget | 2796.6 | 1554.6 | 44.4% |
| progress | 2664.6 | 1332.7 | 50.0% |
| change | 2289.6 | 885.3 | 61.3% |
| formatWith/preset | 1406.7 | 761.9 | 45.8% |
| formatWith/options | 5028.4 | 3572.4 | 29.0% |

The ordinary inputs are signed finite numbers; log inputs are promoted logarithmic buffers; mixed inputs contain ordinary, logarithmic, layered and finite buffers. Each style is tested through its reusable profile. The option-table row deliberately reconstructs the profile each call. Reuse a formatter for best throughput.

## Artifact hashes

- NanoNum.luau: SHA256 50dfd68eef263819a3f516b6baa5cd6ad76d8cf63ba0c320cde5ecf48556954f
- NanoNum-v3.2.0-rc.3.rbxmx: SHA256 b987ac5ca93727362783c4d889ccbed773638adad548c61f3ca88869b354a029

The model XML embedded source matches the standalone file. The archive includes the complete test harness and raw benchmark and verification logs.
