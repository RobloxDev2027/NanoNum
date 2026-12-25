# NanoNum v3.1.0-rc.1 verification

Baseline: NanoNum 3.0.1, main commit 24ff70b0cff04908b94ad57d51de233e8bf0253f. Target: standalone Roblox Luau ModuleScript. Linux x86-64 Luau CLI 0.750, native code generation and VM.

## Result and release gate

The final RC passed every counted runtime test. The original stock new analyzer reaches its 1,000 forced-constraint complexity budget on the full standalone module, producing cascading blocked-type diagnostics. Stock old strict analyzer produced zero diagnostics. A diagnostic copy of the same new analyzer, with only its forced-constraint budget increased from 1,000 to 10,000, also produced zero diagnostics; this is a budget diagnostic, not an unmodified-new-solver pass. The modified diagnostic executable is not distributed. Bytecode and native compilation succeeded. Roblox Studio/live tests have not been run. The candidate is published on main for evaluation and remains a release candidate until the stock analyzer and Studio gates can be closed. NanoNum 3.0.1 remains the last stable baseline.

## Runtime evidence

| Suite | Checks |
|---|---:|
| Precision (144/144 categories) | 84,905,513 |
| Regression | 6,009,423 |
| Bit and leaderboard stress | 6,984,414 |
| Independent Decimal rounding | 12,000 |
| Extra v3 checks | 623,604 |
| v3.0.1 patch stress | 760,000 |
| New mixed stress (100,000 seeded cases) | 1,200,000 |
| New focused checks | 32 |
| Actual EternityNum reader cross stress (20,000 seeded cases, two checks each) | 40,000 |
| Actual EternityNum reader focused cases | 19 |
| Total (not counting repeated VM or benchmark executions) | 100,535,005 |

All above passed. Five inherited focused patch groups passed; 365 existing API entries retained and three new public functions added. The new mixed suite also passed under the interpreter with the same seed. See results-310/candidate-full-native.txt, vm-final.txt, en-cross-stress.txt, and en-cross.txt. Additional Python Decimal oracle: 10,000 comparisons, maximum relative error 3.04e-16 for geometric series and 1.99e-16 for compound; million-multiply relative drift 4.01e-14.

## Compatibility and formatting

Default toString, toStringEN (EN+), standard/scientific formatting and existing scalar/buffer calls remain. Strict EN mode emits signed layer;exponent, so -5 exports as 0;-5 (not -0;5). Negative infinity, nonrepresentable extended layer coordinates and unrepresentable layer increments are rejected; EN+ remains available. Named EN tables import directly. EN normalization uses floating coordinates and may round representable numbers; this is interoperability, not lossless serialization. Tested actual reader: https://github.com/evilbocchi/alyanum/blob/main/bench/EternityNum.luau (downloaded reference SHA256 93639ae0804969feac6d74fd7921dcc37401c648d0eb92e77cc872de939ef471; third-party source not bundled). Other forks may differ. To reproduce cross tests, supply that exact public reference as ENReferenceTemp.luau, then run ENCross310.luau and ENCrossStress310.luau.

The 100,000-case mixed stress checks format 6 byte-for-byte and LB3 parity against baseline, legacy display strings, strict EN sign/log magnitude, interpolation and compensated geometric means. Packed payload fixture = 471 bits/59 bytes, unchanged. Binary format 6 and LB2/LB3 need no migration. No new save bytes added.

## Performance

Alternating native paired medians, 11 samples of 30,000 operations each; baseline 3.0.1 vs 3.1 code. Shared-host timings are samples, not guarantees.

| Workload | 3.0.1 ns/op | 3.1 ns/op |
|---|---:|---:|
| Geometric mean singleton | 325.5 | 141.5 |
| Geometric mean of 8 finite numbers | 1189.8 | 797.5 |
| Promoted geometric mean | 809.6 | 613.5 |
| Legacy standard formatting | 199.2 | 194.0 |
| Legacy toString | 390.9 | 425.5 |
| Add buffer | 111.2 | 98.9 |
| Standard compile+format vs formatAuto on raw number | 340.7 | 309.4 |
| Positional EN import | 208.1 | 227.4 |

Geometric mean time dropped 23–57%; raw-number adaptive UI formatting was about 9% faster than compile+format for this tested distribution. The additional strict mode branch and mixed EN layout checks cost roughly 9% in the sampled legacy toString and positional EN import paths. The promoted geometric mean also corrects a previously wrong answer, so it is not a pure speed comparison. No universal arithmetic speedup is asserted.

## Math corrections

- Single positive geometric-mean input returns the original numerical value without a log/pow round trip; negative singleton is still invalid.
- Scale logarithms by count before compensated addition, preventing intermediate finite-log overflow and recovering small terms lost in cancellation.
- For 0 < t < 1, promoted lerp computes weighted endpoint contributions rather than subtracting nearly equal enormous values and falsely returning zero. Endpoint behavior and extrapolation remain intact.

## Integrity

Source SHA256 e1171f031d4baf4a97caacfb66f5d55eca8ff99cb9d655e4ffbebd4ca57c4502.
RBXMX SHA256 e40f22b42a37d133083d0bc35061fba5d0a563dc10f9b41d83da636c058e6e55. XML embedded ModuleScript source was verified identical.
