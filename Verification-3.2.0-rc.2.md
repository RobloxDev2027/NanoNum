# NanoNum v3.2.0-rc.2 verification

Baseline: v3.2.0-rc.1, main commit cd385c9ab174a125ff1d4d1644ac9d05d428b43b. Standalone ModuleScript, Linux x86-64 Luau CLI 0.750. Binary record format remains 6; no new public API, header, or leaderboard encoding version.

## Reproduced defects and corrections

| Area | Reproduction / correction |
|---|---|
| Formatter validation | False-valued style, precision, thresholds, locale, separators and custom suffix options previously fell through to defaults. Explicit false now reaches normal validation. |
| EN profiles | EN scalar formatting rounded using legacy decimal places instead of significant digits. EN layered tops ignored significant digits and requested padding; legacy precision capped at eight. Profile EN now applies its own 0–12 decimal precision, significant digits, trim control and locale using shared EN coordinates. |
| Tetration and change | Approximate tower heights ignored requested significant digits and decimal punctuation. Positive tower change labels could contain two plus signs. Width fallback previously counted the forced sign only after selecting a label, even producing an ellipsis with a larger budget. Signs now participate in rendering and fallback. |
| Finite products | A temporary subnormal (e.g. 1e-300 × 1e-23 × 1e300 × 1e23) prematurely rounded the intermediate to about 98.8% of the correct result. Cold finite multiplication accumulates a binary mantissa and exponent and rounds only on conversion to the final representation. |
| Harmonic mean | Overflowing equal/opposite reciprocals lost the cancellation and small residual (e.g. {5e-324, 5e-324, -5e-324, -5e-324, 1} returned a tiny negative number instead of 5). The cold finite path cancels exact opposite inputs then sums scaled reciprocals with compensation. |
| Structural normalization | E(295)308.01 and E(295)308.25 formerly collapsed into E(295)308 because demotion could produce a top beyond the structural 1e308 cap. Keep the higher coordinate when demotion would clip it; exact upward normalization is supported where the layer increment is representable. |

The original minimal tests reproduced 31 failures (20 formatter, five arithmetic, four structural, two forced-sign fallback); the corrected candidate passes them and additional checks. No claim is made that every possible bug is eliminated.

## Verification scope

| Suite | Counted checks |
|---|---:|
| Precision (144 categories) | 84,905,513 |
| Regression | 6,009,423 |
| Bit and leaderboard stress | 6,984,414 |
| Independent Decimal rounding | 12,000 |
| Extra v3 checks | 623,604 |
| v3.0.1 patch stress | 760,000 |
| v3.1 mixed stress | 1,200,000 |
| v3.1 focused | 32 |
| v3.2-rc.1 mixed stress | 1,500,000 |
| v3.2-rc.1 focused | 256 |
| v3.2-rc.2 focused formatter, arithmetic, layer | 42 |
| v3.2-rc.2 new mixed stress (100,000 cases) | 930,000 |
| Actual EternityNum reader cross stress | 40,000 |
| Actual EternityNum reader focused | 19 |
| Total counted checks | 102,965,303 |

All counted checks passed; Precision reported 84,905,513/84,905,513 and 144/144 clean categories. New focused/mixed suites passed in the interpreter as well. Count excludes duplicate VM runs, benchmark iterations, compile checks and API inventory checks. The new randomized workload covers shuffled extreme harmonic cancellation, overflow/subnormal product recovery, scalar and layered EN precision, localization, signs, Unicode budgets, old record/EN+/LB parity and the corrected boundary. The focused persistence checks cover strict EN/EN+, valid canonical records and packMany/unpackMany round trips. The same actual reader source used in RC.1 was retrieved and SHA256-verified (93639ae0804969feac6d74fd7921dcc37401c648d0eb92e77cc872de939ef471, https://github.com/evilbocchi/alyanum/blob/main/bench/EternityNum.luau). It is not redistributed; provide the exact file as ENReferenceTemp.luau to run the optional cross tests.

## Save compatibility and rollout

- All 372 prior runtime API entries retain their types. Existing format-6 saves and EN+ data are readable. The standard packed fixture is still 471 bits / 59 bytes.
- New layer-boundary values use existing format-6 records, not a new header. Older normalizers can still clip those values when reconstructing them, so update all writers and retain backups before depending on the corrected precision. Previously clipped numbers cannot be recovered.
- LB2/LB3 remain quantized, and may map distinct nearby values to the same score. Existing representative unaffected records retain byte-for-byte encoding and leaderboard parity. Do not use leaderboard scores or UI display strings as authoritative saves.
- The new precision formatting is display-only, and does not increase save size.

## Release gates

Standalone native and bytecode compilation passed, and both the old strict solver and the diagnostic expanded-budget new solver produced zero diagnostics. The unmodified stock new solver still hits its complexity limit; the expanded-budget diagnostic is not a stock analyzer pass and is not shipped. Roblox Studio/live DataStore testing remains pending. The build remains a release candidate.

## Performance samples

Alternating paired medians on the same Linux x86-64 host (11 batches of 20,000 calls per path). Shared-host results are samples, not production guarantees.

| Workload | RC.1 ns/op | RC.2 ns/op |
|---|---:|---:|
| reusable game | 296.2 | 317.2 |
| reusable EN | 1071.7 | 875.6 |
| reusable tower | 933.9 | 984.6 |
| harmonic common | 216.6 | 232.7 |
| product common | 213.9 | 191.8 |

EN formatting improved on the tested workload; reusable game/tower and common harmonic workloads have a small measured overhead. Finite cold-path correctness takes precedence over preserving the old inaccurate intermediates. The Decimal oracle retained 3.04e-16 maximum relative series error and 1.99e-16 compound error; the million-multiply drift was 4.01e-14.

## Artifact hashes

- NanoNum.luau: SHA256 d8e3bb8be361341c1cd3ed09aae0861dc493ca70ffb9f8f932f30bbb248b2af9
- NanoNum-v3.2.0-rc.2.rbxmx: SHA256 63a86d58dc63902e87e8ac6d8e6359d18fec01a99e010241ec438889399ec42c

The model XML embedded source matches the standalone file. Full logs, deterministic tests and historical verification reports are in the QA archive.
