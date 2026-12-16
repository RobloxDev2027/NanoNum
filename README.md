# NanoNum

**NanoNum v2.6.3** — a performance-oriented number library for Roblox Luau, designed for simulator economies, large-number progression, number formatting, serialization, and exact decimal workflows.

> **Repository status (December 2026):** This repository was empty when this documentation was created. The v2.6.3 source and test harnesses were evaluated separately and have **not** yet been committed here. Upload the matching `NanoNum` ModuleScript before using the examples below. The numbers in this README are historical benchmark observations, not promises for every device or workload.

## Overview

NanoNum exposes a broad numerical API covering:

- **Core arithmetic:** `add`, `sub`, `mul`, `div`, `pow`, `sqrt`, `compare`, plus comparison predicates.
- **Construction and conversion:** `fromNumber`, `fromString`, `fromScientific`, `fromLog10`, `toNumber`, `toString` and others.
- **Exact workflows:** `fromStringExact`, `addExact`, `subExact`, `mulExact`, `divExact`, `powIntExact`, and `compareExact`. Exact operations have distinct costs and limitations from ordinary floating-point operations.
- **Formatting:** standard, scientific, engineering, extended, hybrid, metric, alphabetic and other display formats.
- **Specialized operations:** geometric-series/economy calculations, logarithms, factorial/gamma/beta, hyper-layer functions, and LB codec functions.
- **Fast paths:** the `raw` API and typed `fast` arithmetic variants (for example `fast.addNN`, `fast.addBB`).

These are APIs observed in the v2.6.3 benchmark. Consult the actual source for complete signatures, supported input types, return types, precision guarantees, and error handling. Some large-number operations represent magnitudes approximately rather than preserving every significant digit.

## Installation

1. Add the **matching v2.6.3** `NanoNum` ModuleScript to **ReplicatedStorage**.
2. Require it from a server script or LocalScript:

```luau
--!strict
--!optimize 2

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local NanoNum = require(ReplicatedStorage:WaitForChild("NanoNum"))

local a = NanoNum.fromNumber(1250)
local b = NanoNum.fromNumber(250)
local total = NanoNum.add(a, b)
print(NanoNum.toString(total))
```

### Simple usage

```luau
--!strict
--!optimize 2

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local NanoNum = require(ReplicatedStorage:WaitForChild("NanoNum"))

local coins = NanoNum.fromString("1e30")
local reward = NanoNum.fromString("5e28")
local balance = NanoNum.add(coins, reward)
print(NanoNum.formatScientific(balance))
print(NanoNum.compare(balance, coins) > 0)
```

For significant-digit-sensitive accounting or exact decimal values, use the exact-number APIs with their documented types instead of assuming ordinary number operations are arbitrary precision. Test persistence encoding round trips and invalid input behavior before deploying.

## Roblox Studio performance — v2.6.3

The following figures come from a **user-supplied Roblox Studio Output log** for NanoNum v2.6.3. These are measurements on that test setup, **not** independently verified benchmarks on other machines.

| Property | Result |
| --- | ---: |
| Public callable exports covered | 262 / 262 |
| Benchmark cases completed | 309 / 309 |
| Calls measured per case | 100,000 |
| Samples per case | 5 |
| Reported total measured calls | 30,900,000 |
| Reported benchmark runtime | 21.005 s |
| Benchmark case runtime failures | 0 |

**Method:** reported *mean gross time per call* in nanoseconds or microseconds; warmup, yielding and Output printing excluded from the timed loop. Mean and median can differ substantially when an outlier sample occurs. The Studio log also contained unrelated plugin/asset/network warnings; therefore “0 failures” applies to benchmark cases only, not to the entire Studio session.

### Common operations

| API / input path | Mean | Median |
| --- | ---: | ---: |
| `raw.compare` | 35.78 ns | 34.96 ns |
| `raw.add` | 39.17 ns | 39.11 ns |
| `compare` | 48.18 ns | 48.07 ns |
| `fromString` (baseline input) | 81.06 ns | 79.54 ns |
| `fast.addNN` | 109.56 ns | 109.89 ns |
| `fromNumber` | 112.08 ns | 112.57 ns |
| `div` | 122.58 ns | 121.39 ns |
| `sub` | 126.85 ns | 129.72 ns |
| `add` | 127.67 ns | 131.49 ns |
| `mul` | 147.39 ns | 146.29 ns |
| `pow` | 170.44 ns | 171.70 ns |
| `formatScientific` | 395.19 ns | 385.82 ns |
| `formatStandard` | 411.37 ns | 410.37 ns |
| `format` | 473.17 ns | 475.15 ns |
| `bulkBuyGeometric` | 640.14 ns | 643.81 ns |

### Input-sensitive paths

| API / workload | Mean |
| --- | ---: |
| `fromNumber` (small integer) | 74.53 ns |
| `fromNumber` (wide integer) | 140.89 ns |
| `fromString` (suffix) | 80.51 ns |
| `fromString` (scientific finite) | 86.83 ns |
| `fromString` (huge scientific) | 2.209 µs |
| `fromString` (long exponent) | 6.782 µs |
| `add` (buffers) | 226.85 ns |
| `add` (huge buffers) | 1.183 µs |
| `add` (strings) | 578.62 ns |
| `mul` (buffers) | 259.88 ns |
| `mul` (strings) | 601.48 ns |
| `compare` (huge buffers) | 728.43 ns |
| `formatScientific` (huge) | 568.35 ns |

### Exact arithmetic and serialization

| API / workload | Mean |
| --- | ---: |
| `addExact` (baseline) | 2.130 µs |
| `mulExact` (baseline) | 2.658 µs |
| `divExact` (baseline) | 5.423 µs |
| `powIntExact` (baseline) | 6.696 µs |
| `addExact` (101-digit operands) | 8.612 µs |
| `mulExact` (101-digit operands) | 14.186 µs |
| `divExact` (101-digit operands) | 15.366 µs |
| `packMany` | 2.848 µs |
| `unpackMany` | 3.055 µs |
| `tryUnpackMany` | 3.131 µs |
| `digitCount` | 1.490 µs |

### Interpreting benchmark numbers

- These are **specific measured paths**, not per-function worst-case upper bounds or an instruction-count guarantee.
- Comparisons between number/buffer/string variants are **not** apples-to-apples unless inputs and representations are controlled.
- Some samples were noisy: `fast.compareNN` had a 643.51 ns mean versus 34.59 ns median; `fast.compareBN` had a 584.64 ns mean versus 129.28 ns median. For regressions, compare stable medians and rerun in a quiet Studio session.
- Small differences below the measurement variance should not be treated as meaningful improvements.
- No comparison against competing Roblox libraries is established by these measurements.

## Precision and correctness testing

A separately performed **native-Luau** extended test for v2.6.3 reported:

| Test property | Recorded result |
| --- | ---: |
| Checks | 84,905,513 |
| Test categories | 144 / 144 |
| Mismatches reported | 0 |
| Runtime | 65.059 seconds |

The test covered ordinary arithmetic, floating-point comparison and conversion, large-exponent edge cases, NaN/Infinity handling, buffer serialization, hyper-layer conversion, and selected exact decimal operations. Independent reference integer/fraction values were used for some exact-decimal fixtures.

**Scope limitation:** zero reported mismatches demonstrates only that the sampled inputs passed the harness's expected-value and tolerance checks. It does **not** prove formal arbitrary precision for all operations, error-free floating-point results, or correctness over all possible magnitudes. This is a native-Luau result, **not** a completed 84.9-million-check Roblox Studio precision run. Retest on the exact source revision being shipped.

## Reproducing speed measurements

1. Open Roblox Studio and use the exact v2.6.3 module.
2. Add a dedicated benchmark Script to `ServerScriptService`.
3. Run a warmup, then at least five samples per case using `os.clock()`, without logging inside the timed section.
4. Use constant, representative workloads; keep number, string, and buffer paths separate.
5. Report mean, median, fastest sample, sample size, machine details, Studio version, and test date.
6. Repeat in a quiet server session and compare equivalent inputs and module revisions.

The original full-coverage speed harness tested 309 cases across 262 exports and reported the numbers above. The reproducible source harness and full result log should be checked into `benchmarks/` with the matching tested module before presenting the suite as CI-backed.

## Optimization targets (proposals, not measured improvements)

| Operation | Observed Studio mean | Candidate target |
| --- | ---: | ---: |
| `fromNumber` | 112.08 ns | 80 ns |
| `add` | 127.67 ns | 90 ns |
| `add` (buffers) | 226.85 ns | 150 ns |
| `fromString` (huge scientific) | 2.209 µs | 1.0 µs |
| `packMany` | 2.848 µs | 1.5 µs |
| `unpackMany` | 3.055 µs | 1.5 µs |
| `divExact` | 5.423 µs | 3.0 µs |
| `powIntExact` | 6.696 µs | 4.0 µs |
| `format` | 473.17 ns | 300 ns |
| `digitCount` | 1.490 µs | 500 ns |

Any optimization should preserve documented behavior and precision. Rerun correctness, allocations/GC, latency percentiles, and representative workloads after each code change. Avoid changing numerical semantics solely to hit performance targets.

## Versioning and contribution status

- **Documented/tested version:** v2.6.3
- **Source code:** not yet published in this repository at the time of this README's creation.
- **License:** not specified; do not assume redistribution rights until a LICENSE is added.
- **Public API details:** verify exported signatures in the exact matching source revision.

Contributions should include reproducible Lua/Luau tests, a baseline, full benchmark methodology and clearly identified behavior changes. Do not report “precision verified” without stating oracle, tolerance, and coverage.

---

*Benchmark inputs and timing values are historical records supplied in the user's test log. Updated results should always identify the NanoNum revision and environment.*
