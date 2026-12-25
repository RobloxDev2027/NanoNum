# NanoNum changelog

## 3.2.0-rc.4
- Restore stock new-solver compatibility through explicit local typing; keep strict/native/optimize directives.
- Reject invalid explicit packed lengths, trailing bytes, dirty final padding and impossible structural layer coordinates.
- Return false/nil consistently for failed checked compile; reject false or invalid packed length arguments.
- Cancel exactly matching opposite-sign and reciprocal promoted terms before lossy summation/multiplication in aggregates.
- Preserve existing format-6 records, LB2/LB3, and formatting/API compatibility.
- Include separate Studio persistence QA script; live Roblox/DataStore testing still required.

## 3.2.0-rc.3
- Optimize Unicode superscripts with bounded immutable digit-pair tables; reduce common decimal formatting and grouping work across all profile styles.
- Direct dispatch for reusable unlimited profiles and skip duplicate width checks.
- Avoid temporary buffers for supported finite/log tetration and finite progress/change labels.
- Preserve RC.2 display output, rounding, API, format-6 saves and LB2/LB3; no per-value memoization or new persistence fields.
- Stock new-solver complexity and live Studio validation remain release gates.

## 3.2.0-rc.2
- Correct new formatter EN significant digits, precision, padding, localized tetration heights, single signed changes, and sign-aware width fallback.
- Reject invalid false-valued configuration fields.
- Preserve finite products through subnormal/overflow intermediates and cancel exact opposite finite harmonic-mean terms before reciprocal overflow.
- Prevent clipping distinct layer coordinates during structural normalization near the 1e308 top boundary.
- Retain all 372 prior runtime API entries and format-6 payload layout. Existing saves are readable; use RC.2 writers for newly distinguished layer values.
- Stock new solver complexity budget and live Studio remain release gates.

## 3.2.0-rc.1
- Add configurable formatWith and reusable createFormatter presets, significant digits, compact exponent, Unicode scientific and tetration styles.
- Custom suffixes, locale/group separators, notation thresholds, character budgets, sign and zero-padding control.
- Add formatProgress and formatChange, with undefined percentages shown as N/A.
- Preserve legacy formatting output, EN/EN+ serialization, format-6 records and LB2/LB3.
- Candidate retains the stock new solver complexity-budget and live Studio release gates.

## 3.1.0-rc.1
- Add formatAuto, formatEN, strict EN output, tryToStringEN and named EN table input.
- Fix promoted interpolation cancellation and geometric mean cancellation, intermediate overflow and singleton rounding.
- Preserve format 6, leaderboard encodings and legacy format outputs.
- Candidate status: stock new solver complexity budget and live Studio remain release gates.

## 3.0.1
- Preserve promoted tiny remainders and resolve supported trivial modulo/divmod magnitude relations without native underflow.
- Compensate reciprocal sums in harmonicMean and promote finite overflow results; preserve single-value and single-term series identities.
- Reject malformed trailing packed-record padding and oversized standalone records rather than silently trimming them.
- Binary format 6, LB2/LB3 and existing public API remain unchanged. 99,294,954 counted checks passed (see VERIFICATION.md). 

## 3.0.0
- Parser bounds, immutable parse caching, native arithmetic and comparator fast paths, geometric series improvements and grouped formatting; see Verification-3.0.0.md.
