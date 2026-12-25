# NanoNum changelog

## 3.0.1
- Preserve promoted tiny remainders and resolve supported trivial modulo/divmod magnitude relations without native underflow.
- Compensate reciprocal sums in harmonicMean and promote finite overflow results; preserve single-value and single-term series identities.
- Reject malformed trailing packed-record padding and oversized standalone records rather than silently trimming them.
- Binary format 6, LB2/LB3 and existing public API remain unchanged. 99,294,954 counted checks passed (see VERIFICATION.md). 

## 3.0.0
- Parser bounds, immutable parse caching, native arithmetic and comparator fast paths, geometric series improvements and grouped formatting; see Verification-3.0.0.md.
