# NanoNum v3.0.0 verification

**Release candidate for Roblox Studio testing** · Baseline v2.7.0 · Native Luau CLI, optimization level 2

All five counted suites passed. The strongest repeatable improvements were geometric series and comparison of two f64 buffers. Parsing cost increased. The evidence covers this CLI and the attached fixtures. Studio timing, mobile performance, live DataStore migration and production uptime remain unverified.

## Tests and accuracy

| Final run | Seed or reference | Checks | Failed |
|---|---|---:|---:|
| Precision, 144 categories | 2632026, native arithmetic and exact fixtures | 84,905,513 | 0 |
| Regression | 261, v2.7.0 and EN conversions | 6,009,423 | 0 |
| Streaming, truncation, bit isolation and LB3 | 2702026 | 6,984,414 | 0 |
| Decimal rounding and loss flags | 2702026, Python Decimal | 12,000 | 0 |
| New API, rounding, purchases and LB parity | 3012026 | 623,604 | 0 |
| **Total** | **One run of each suite** | **98,534,954** | **0** |

Counts represent assertions, including distinct properties on shared inputs. Earlier runs, stress loops, benchmark calls and additional spot checks are excluded. Checks.txt has category maxima. Native arithmetic is checked against the same binary64 operation where applicable. Relative tolerance is 2e-12 for approximate tests and 1e-9 absolute log10 for huge coordinates. Huge division reached 2.78e-17 absolute log10 error. This metric does not guarantee individual decimal digits at extreme scales.

A separate 10,000-case Python Decimal comparison used 110 digits and exact conversions of binary64 operands. Near subtraction matched. Square root and natural log matched the nearest reference double on this sample. Geometric sums reached 2 ULP and 3.04e-16 relative error, compound growth 1 ULP and 1.99e-16. The maximum absolute geometric error was about 49,768 at large scale. A million multiplications starting at 1.125 with binary64 factor 1.0000001 accumulated 4.01e-14 relative error. Accuracy.txt records the worst relative inputs. These are sample maxima.

## Median latency in nanoseconds

The table uses the standalone repeat Run2.csv. Run1.csv records the earlier, noisier session. Each alternates the order of the baseline and candidate with four warmup batches and 20 measured batches of 50,000 per operation. Negative change means less elapsed time. The loop row includes a lookup and call. Timings include checksum consumption, with no subtraction of the loop. CSV percentiles describe batch averages. P99 is the slowest of 20 batches. Throughput is the reciprocal of median latency.

| Operation | 2.7.0 | 3.0.0 | Change | Goal |
|---|---:|---:|---:|---:|
| loop | 13.53 | 13.22 | -2.3% | — |
| new | 88.85 | 93.18 | +4.9% | 65 |
| fromNumber | 86.64 | 71.1 | -17.9% | 60 |
| integer | 67.99 | 65.89 | -3.1% | — |
| toNumber | 31.76 | 27.1 | -14.7% | 30 |
| add | 92.92 | 88.62 | -4.6% | 55 |
| sub | 96.85 | 84.38 | -12.9% | 55 |
| mul | 99.13 | 83.07 | -16.2% | 65 |
| div | 93.61 | 84.97 | -9.2% | 75 |
| compare | 62.22 | 36.35 | -41.6% | 25 |
| eq | 82.53 | 58.2 | -29.5% | 25 |
| abs | 100.71 | 80.59 | -20.0% | 20 |
| scientific | 61.86 | 65.71 | +6.2% | 100 |
| grouped | — | 324.66 | — | 200 |
| parseWarm | 106.73 | 117.62 | +10.2% | — |
| parseStream | 147.72 | 158.38 | +7.2% | — |
| series | 752.39 | 147.98 | -80.3% | — |
| game | 270.1 | 270.45 | +0.1% | — |
| pack | 1468.21 | 1466.45 | -0.1% | — |
| unpack | 1397.74 | 1413.1 | +1.1% | — |
| rawAdd | 52.39 | 50.59 | -3.4% | — |
| number | 16.8 | 17.36 | +3.3% | — |
| tableRead | 18.77 | 19.69 | +4.9% | — |
| mantissaRead | 30.06 | 30.5 | +1.5% | — |
| logRead | 29.39 | 28.38 | -3.4% | — |
| mixed | 217.07 | 207.92 | -4.2% | — |

FromNumber uses fractional inputs. Integer uses compact positives. New compares compile against its alias. Binary arithmetic uses two f64 buffers. Abs takes a negative number. Scientific uses warm compact integers. Grouped uses two places on fractional buffers. Series prices 50 terms at 1.05. Game finds a geometric purchase count. Mixed multiplies, adds, divides and converts back. Pack and unpack handle four records per call. The representation probes have different work per row and cannot substitute for an end-to-end comparison.

Only toNumber and scientific met their respective goals in the repeat. Scientific was slower than baseline. Allocation of public results, tag checks, function calls and string construction remain costs. Raw triples avoid per-step output buffers. The first run showed addition slowing from 135.17 to 154.95 ns, while the repeat showed a modest improvement. Construction and fromNumber also varied in direction. Avoid inferring a universal speedup. Next priorities are profiling the parser counters, grouped string assembly and mixed operands on representative Roblox devices.

## Memory and caching

One million mixed iterations per version parsed, multiplied, formatted, packed and unpacked records. Heap was sampled every 500 iterations and after forced collections. The baseline moved from 1,826 KiB to a sampled high of 6,395, ended at 4,308 and returned to 1,826. The candidate started at 1,826, reached 6,212, ended at 4,215 and returned to 1,826. One million paired read iterations showed 1,726 KiB before, immediately after and after collection. Sampled drops indicate collection activity. These are whole-VM readings with KiB resolution. Neither allocation counts nor true instantaneous peaks were available.

| Cyclic keys | Lookup hits | Full clears | Measured retained delta |
|---|---:|---:|---:|
| 1 | ~100% | 0 | 1 KiB |
| 32 | ~100% | 0 | 2 KiB |
| 512 | 99.95% | 0 | 32 KiB |
| 513 | 99.75% | 0 | 17 KiB |
| 768 | 0.02% | 744 | 2 KiB |
| 2,048 | 0% | 0 | 0 KiB |

Each row starts after an explicit reset. The hit denominator excludes bypasses while probing. The 513-key case previously scored 0.03% with 975 clears in the pre-change candidate. The 768-key pattern remains unfavorable. Table capacity can survive clears, so later deltas are incremental. A scan of 2,048 keys rarely qualifies for admission. See Memory.txt and BeforeCache.txt. Use precompiled constants in tight loops.

## Compatibility, architecture and limits

The v2.7.0 source matched the saved file byte for byte. All previous top-level and fast export types were checked. API.tsv lists 282 callable entries across the module, fast and raw namespaces, including 10 added methods. Format 6 remained byte-compatible on tested records. Payload.csv includes subnormals, maximum finite f64, large logs and layer values. The 15-record example packed into 471 bits in 59 bytes. No new save header is required. Legacy LB2 and current LB3 parity were tested. Read Architecture.md for parser limits, migration, precision selection, severity findings and the changelog.

Strict analysis passed. Source fell from 7,654 to 7,254 lines. CLI binary output fell from 479,012 to 471,745 bytes. The compiler emitted 404 bytecode function headings and 372 native assembly headings, including arithmetic and comparison. This does not establish complete native coverage in Studio. No new heavyweight numerical representation was justified by the limited probes. Existing packed, raw, log, layer and exact paths remain. A full proof of every helper, an exhaustive comparison of potential storage designs and all formatting combinations are outside the verified results.

Candidate SHA-256 `9565a17d1c146c8143b179f252c59bbb6acb4ecc1881215a24df988cf055dcbd`

Baseline SHA-256 `44a12d9bab466ffe81b92477d253552c226e363e1992054101736e7b9ee8a84a`

Luau executable SHA-256 `672bf03aaff8a944d0f8a9fa68e131027ac3de97b1a6a29ce82fe22aab884562`
