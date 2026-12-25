# NanoNum v3.0.1 verification

**Patch release candidate for Studio testing.** Built on the published 3.0.0 source at commit `4d87916dc2afe6cd7793f834599b4d1723e50ab1`. The saved 3.0.0 QA module and published source differ only in whitespace; the published indentation is preserved. See [previous verification](Verification-3.0.0.md) for historical 3.0.0 and 2.7.0 measurements.

## Reproduced defects fixed

| Area | Previous result | 3.0.1 |
|---|---|---|
| Tiny modulo/fmod | `fmod(1e-1000, 1)` returned zero | Retains the represented tiny remainder |
| Huge modulo/divmod | `mod(1e1000, 1e2000)` returned NaN | Returns the known remainder; exact trivial quotient 0 or ±1 |
| Harmonic mean | `{1, 1e308, -1}` returned NaN | Compensated reciprocal sum preserves the residual; promotes the approximately 3e308 result |
| Single-term arithmetic series | Infinity in an unused step produced NaN | Count one returns the original first term |
| packMany | Corrupt records with nonzero trailing data could be trimmed silently | Reject invalid trailing padding/oversize records; valid zero padding is still accepted and trimmed |

For promoted values the trivial remainder path uses the represented magnitude comparison, not an underflowing native conversion. General modulo with an unrepresentable remainder is still unsupported and returns NaN rather than inventing precision. Near a representation boundary, a mathematically smaller remainder may round to the divisor in the ordinary approximate representation. Exact decimal arithmetic remains the opt-in path for exact accounting.

## Fresh test evidence

| Suite | Counted checks | Failed |
|---|---:|---:|
| Precision (144 categories) | 84,905,513 | 0 |
| Regression/EN | 6,009,423 | 0 |
| Bit streaming and leaderboard | 6,984,414 | 0 |
| Decimal rounding oracle | 12,000 | 0 |
| Existing v3 API and purchase checks | 623,604 | 0 |
| New 100,000-case patch stress | 760,000 | 0 |
| **Total, one run per suite** | **99,294,954** | **0** |

Five focused reproduced scenarios passed in native and interpreter. The patch stress suite also passed in interpreter with the same seed (not double-counted). 365 prior public/exported entries retained their types. Standalone strict analysis passed without diagnostics; native bytecode and assembly compilation passed. Previous format 6, EN, LB2/LB3 and stream fixtures were rechecked. The 15-record payload is unchanged at 471 bits (59 bytes).

Fresh 10,000 Python Decimal oracle cases found maximum sampled relative error 3.04e-16 for the geometric series and 1.99e-16 for compound growth; near subtraction matched, square root/log reached the nearest reference f64 on the sample. A separate million multiplication run measured 4.01e-14 relative drift. These are measured maxima, not guaranteed decimal precision. Full counted checks are correlated assertions, not 99 million independent random inputs.

## Local patch performance

Luau 0.750 native codegen, median of 20 alternating 20,000-call batches, ns/op. Shared-host timing noise is uncontrolled. The earlier full-function benchmark remains historical.

| Workload | 3.0.0 | 3.0.1 |
|---|---:|---:|
| Native mod | 205.9 | 209.5 |
| Native divmod | 287.2 | 292.9 |
| Reciprocal mean | 201.6 | 185.1 |
| Mixed four-record pack | 1,691.5 | 1,747.1 |

The packed-record preflight is a deliberate integrity cost. The old promoted-fmod fixture returned NaN and the new code returns the represented value, so its 358 → 474 ns timing is different work and not a valid apples-to-apples speed comparison. No universal speed or memory reduction is claimed. The 3.0.1 mixed workload returned to 1,830 KiB after forced collection, with a 6,394 KiB sampled peak; whole-VM heap measurements do not give retained bytes per result.

## Reproduce

Use the native Luau CLI with buffer bit operations and Python, run `sh verify.sh` from the extracted QA archive. `PatchChecks.luau`, `PatchStress.luau`, `APICheck301.luau`, and `PatchBench.luau` exercise this patch. `Baseline3.luau` is the original published source, `Baseline.luau` the historical 2.7 reference. Current logs are in `results-301/`; earlier root logs describe historical releases. Studio import, Roblox engine performance and live DataStore migration remain pending.
