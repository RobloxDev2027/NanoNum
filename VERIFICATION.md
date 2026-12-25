# NanoNum v3.2.0-rc.4 verification

Baseline: v3.2.0-rc.3, GitHub commit cb872429a3c1a52d6adbe1332665063b197a6fe2. Standalone Roblox Luau ModuleScript; Linux x86-64 Luau CLI 0.750. The binary wire format remains 6, leaderboard encodings remain LB2/LB3, and no public callable entry points were added or removed.

## Fixed release blocker: stock strict analyzer

RC.3 exceeded the stock new solver's generated-constraint budget. The module now uses precise explicit annotations on previously inferred locals (532 retained annotations), and a few explicit refinements in the reliability paths. The standalone module retains strict/native/optimize directives. Both unmodified CLI analyzers (new and old solver) return exit code 0 with no diagnostics, and bytecode/native compilation passes. During investigation a separate expanded-budget diagnostic helped localize the issue; it was not used for the final pass and is not distributed. This resolves the confirmed CLI typechecking blocker without weakening strictness.

## Reproduced reliability defects

| Severity | Reproduction and correction |
|---|---|
| Critical | Explicit packed length could accept extra physical bytes or dirty final padding, including an empty logical message backed by nonempty data. RC.4 requires exactly the enclosing bytes and zero unused bits; checked count and length arguments are validated. |
| Very high | A malformed direct layer of zero or one could pass checked validation. Structural layer records now enforce direct integer depth, minimum logarithmic depth and existing top/depth cap. Legacy valid format-6 records remain accepted. |
| Very high | Exact opposite huge layered values could lose residual terms during sum, mean and harmonic mean, and reciprocal products/geometric means could discard small factors. Cold aggregate paths match equal decoded coordinates before evaluating remaining terms, excluding NaN and infinities and preserving product signs. This does not claim arbitrary precision for unmatched large terms. |
| High | Failed checked compile could return a NaN buffer along with false. It now consistently returns false/nil; explicit NaN values remain supported by the ordinary compile API. |

All 27 focused checks pass, including 19 previously reproduced failures plus invalid false packed length, correct stream, legacy empty stream, and special-value behavior.

## Tests and migration

| Suite | Counted checks |
|---|---:|
| RC.3 inherited full suite | 104,766,069 |
| RC.4 focused math and integrity | 27 |
| RC.4 malformed input and migration fuzz | 2,720,731 |
| RC.4 shuffled extreme cancellation stress | 600,000 |
| Total counted checks | 108,086,827 |

All 108,086,827 counted checks passed. The precision suite reported 84,905,513/84,905,513 and 144/144 clean categories; the new focused, fuzz and cancellation suites also passed in the interpreter. The new fuzz suite exercises 200,000 arbitrary buffers and sampled malformed EN strings/tables; 100,000 valid RC.3 records and binary/leaderboard round trips; explicit extra-byte rejection; checked read/compile/unpack contracts; and byte-for-byte unaffected save compatibility. The cancellation suite shuffles 100,000 cases across logarithmic, direct-layer, log-layer and hyper-layer coordinates. Duplicate VM executions, benchmarks and inventory checks are not included twice.

All 372 prior runtime API entries preserve their types. The standard format-6 payload is still 471 bits / 59 bytes; existing saved records are readable, with no added persistence fields. Previously accepted malformed packed envelopes are deliberately rejected. Applications using larger streaming buffers should use readBufferAt with explicit offsets/limits rather than supplying an overallocated buffer to unpackMany. The previously documented RC.2 layer-boundary writer upgrade caveat still applies.

## Roblox Studio and real storage testing

Live Studio, DataStore and OrderedDataStore were not executed in this environment. StudioPersistence323.server.luau is a syntax-compiled, opt-in QA script for a separate Studio test place. It exercises local record round trips by default and can explicitly enable real test-store writes with unique keys, byte-level verification, leaderboard score round trips and cleanup of only its own keys. Hex transport is for this test envelope, not a suggestion to double production save sizes. Do not enable the test on production data. This is the remaining real-world release gate, so RC status is retained.

Actual EternityNum reader cross-test source: https://github.com/evilbocchi/alyanum/blob/main/bench/EternityNum.luau, SHA256 93639ae0804969feac6d74fd7921dcc37401c648d0eb92e77cc872de939ef471. The source is not redistributed; provide the same file as ENReferenceTemp.luau to rerun the optional reference checks.

## Performance and storage

Alternating paired medians (nine 10,000-call samples per path, same Linux host). Added structural validation deliberately prioritizes data integrity over unchecked throughput. Timings are CLI samples, not real Studio guarantees.

| Workload | RC.3 ns/op | RC.4 ns/op | Time reduction |
|---|---:|---:|---:|
| validate mixed | 812.0 | 917.5 | -13.0% |
| pack 8 | 4699.8 | 4607.3 | 2.0% |
| unpack 8 | 4500.6 | 4878.9 | -8.4% |
| LB encode | 388.8 | 385.7 | 0.8% |
| Unicode mixed | 626.8 | 622.1 | 0.8% |
| native sum | 212.6 | 214.3 | -0.8% |
| native product | 208.4 | 190.3 | 8.7% |
| native harmonic | 222.1 | 205.3 | 7.5% |

The additional record validation cost about 13% in this mixed sample; eight-record checked unpacking took about 8% more time. Unicode and native arithmetic hot paths remained broadly comparable. Decimal oracle relative errors and the 471-bit/59-byte save fixture were unchanged.

## Artifact hashes

- NanoNum.luau: SHA256 0559acea2cca97a11f02a675dc9d8c7f1a35fffd04103a64f647956027fdcbc1
- NanoNum-v3.2.0-rc.4.rbxmx: SHA256 6c0f021c671c51b3e40fbc9209e736208f2be4cc75b68eba30e698aa25191cbc
- StudioPersistence323.server.luau: SHA256 938fcb6b6e0a63c54d314793b6ab3668609b7bb823e8ea85490a65ba2f00365b

The model XML embedded source matches the standalone file. The QA archive includes raw logs, deterministic harnesses, baselines and the opt-in Studio persistence probe.
