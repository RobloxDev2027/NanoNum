--!strict
--!native
--!optimize 2
-- NanoNum v3.2.0-rc.4 - full-range EN+, checked bit streams, precision and performance.
-- One standalone ModuleScript. Binary buffer format 6 remains compatible.

export type EngineInfo = {
	Version: string,
	BinaryFormatVersion: number,
	CanonicalVersion: number,
	RangePromotionVersion: number,
	PowerVersion: number,
	CanonicalApiVersion: number,
	ScientificApiVersion: number,
	FastUnaryVersion: number,
	CompactKernelVersion: number,
	LegacyNormalRecords: boolean,
	MaxLayer: number,
	MaxLayerLog10: number,
	MaxLayerLog10Log10: number,
	HyperLayer: boolean,
	HyperLayerVersion: number,
	StringParserVersion: number,
	InlineMathVersion: number,
	ColdFallbackVersion: number,
	ExactFinite: boolean,
	HugePowerPromotion: boolean,
	HugeFactorialApproximation: boolean,
}

export type ExactDecimal = {Sign: number, Digits: string, Exponent: string, Approximate: boolean?}
export type RawBinary = (number, number, number, number, number, number) -> (number, number, number)
export type RawUnary = (number, number, number) -> (number, number, number)
export type RawAPI = {
	decode: (MathValue) -> (number, number, number),
	fromNumber: (number) -> (number, number, number),
	encode: (number, number, number) -> buffer,
	toNumber: (number, number, number) -> number,
	add: RawBinary, sub: RawBinary, mul: RawBinary, div: RawBinary, pow: RawBinary,
	compare: (number, number, number, number, number, number) -> number,
	reciprocal: RawUnary, log10: RawUnary, pow10: RawUnary,
}
export type NanoNumAPI = {
	raw: RawAPI,
	new: (MathValue) -> buffer,
	average: (MathValueArray) -> buffer,
	compareBB: (buffer, buffer) -> number,
	neq: (MathValue, MathValue) -> boolean,
	clearParseCache: () -> (),
	parseCacheInfo: () -> (number, number, number, number),
	formatGrouped: (MathValue, number?) -> string,
	formatPercent: (MathValue, number?) -> string,
	maxAffordableArithmetic: (MathValue, MathValue, MathValue) -> buffer,
	bulkBuyArithmetic: (MathValue, MathValue, MathValue) -> (buffer, buffer, buffer),
	toENPlus: (MathValue) -> ENPlus,
	fromENPlus: (ENPlus) -> buffer,
	tryFromEN: (any) -> (boolean, buffer?),
	lbdecodeEN: (number) -> ENPlus,
	lbencodeEN: (ENPlus) -> number,
	writeBufferAt: (buffer, number, buffer) -> number?,
	readBufferAt: (buffer, number, number?) -> (buffer?, number?),
	validateRecord: (buffer) -> boolean,
	roundExact: (ExactDecimal, number, ExactRounding?) -> ExactDecimal,
	sumExact: ({ExactDecimal}) -> ExactDecimal,
	mulAdd: (MathValue, MathValue, MathValue) -> buffer,
	fromStringExact: (string) -> ExactDecimal,
	formatExact: (ExactDecimal, number?) -> string,
	addExact: (ExactDecimal, ExactDecimal) -> ExactDecimal,
	subExact: (ExactDecimal, ExactDecimal) -> ExactDecimal,
	mulExact: (ExactDecimal, ExactDecimal) -> ExactDecimal,
	divExact: (ExactDecimal, ExactDecimal, number?) -> ExactDecimal,
	powIntExact: (ExactDecimal, number) -> ExactDecimal,
	compareExact: (ExactDecimal, ExactDecimal) -> number,
	exponentAddExact: (string, string) -> string,
	exponentCompareExact: (string, string) -> number,
	lbencodeChecked: (MathValue) -> (number, boolean),
	lbdecodeChecked: (number) -> (boolean, buffer?),
	lbencodeV2: (MathValue) -> number,
	lbdecodeV2: (number) -> buffer,
	[string]: any,
	fromNumber: (value: number) -> buffer,
	fromLog10: (exponent: number, negative: boolean?) -> buffer,
	fromLayer: (layer: number, top: number, negative: boolean?, reciprocal: boolean?) -> buffer,
	fromLayerLog10: (layerLog10: number, top: number, negative: boolean?, reciprocal: boolean?) -> buffer,
	fromLayerLog10Log10: (layerLog10Log10: number, top: number, negative: boolean?, reciprocal: boolean?) -> buffer,
	fromHyperLayerLog10: (layerLog10Log10: number, top: number, negative: boolean?, reciprocal: boolean?) -> buffer,
	isSuffixType: (suffixType: string) -> boolean,
	setDefaultSuffixType: (suffixType: string) -> boolean,
	getSuffix: (index: number, suffixType: string?) -> string?,
	suffixIndex: (suffix: string, suffixType: string?) -> number?,
	fromString: (value: string, suffixType: SuffixName?) -> buffer,
	decodeAt: (data: buffer, bitOffset: number) -> (DecodedValue, number),
	tryDecodeAt: (data: buffer, bitOffset: number?) -> (boolean, DecodedValue?, number?),
	isValid: (value: buffer) -> boolean,
	components: (value: buffer) -> DecodedValue,
	bitLength: (value: buffer) -> number,
	byteLength: (value: buffer) -> number,
	add: (a: MathValue, b: MathValue) -> buffer,
	sub: (a: MathValue, b: MathValue) -> buffer,
	mul: (a: MathValue, b: MathValue) -> buffer,
	div: (a: MathValue, b: MathValue) -> buffer,
	pow: (a: MathValue, b: MathValue) -> buffer,
	compare: (a: MathValue, b: MathValue) -> number,
	eq: (a: MathValue, b: MathValue) -> boolean,
	lt: (a: MathValue, b: MathValue) -> boolean,
	lte: (a: MathValue, b: MathValue) -> boolean,
	gt: (a: MathValue, b: MathValue) -> boolean,
	gte: (a: MathValue, b: MathValue) -> boolean,
	sign: (value: MathValue) -> number,
	neg: (value: MathValue) -> buffer,
	abs: (value: MathValue) -> buffer,
	reciprocal: (value: MathValue) -> buffer,
	copySign: (value: MathValue, signSource: MathValue) -> buffer,
	toNumber: (value: MathValue) -> number,
	toNumberSafe: (value: MathValue) -> number?,
	isNaN: (value: MathValue) -> boolean,
	isInfinite: (value: MathValue) -> boolean,
	isFinite: (value: MathValue) -> boolean,
	isZero: (value: MathValue) -> boolean,
	isInteger: (value: MathValue) -> boolean,
	isOdd: (value: MathValue) -> boolean,
	isEven: (value: MathValue) -> boolean,
	isPositive: (value: MathValue) -> boolean,
	isNegative: (value: MathValue) -> boolean,
	min: (a: MathValue, b: MathValue) -> buffer,
	max: (a: MathValue, b: MathValue) -> buffer,
	clamp: (value: MathValue, low: MathValue, high: MathValue) -> buffer,
	clamp01: (value: MathValue) -> buffer,
	floor: (value: MathValue) -> buffer,
	ceil: (value: MathValue) -> buffer,
	trunc: (value: MathValue) -> buffer,
	round: (value: MathValue, decimals: number?) -> buffer,
	frac: (value: MathValue) -> buffer,
	mod: (a: MathValue, b: MathValue) -> buffer,
	fmod: (a: MathValue, b: MathValue) -> buffer,
	divmod: (a: MathValue, b: MathValue) -> (buffer, buffer),
	log10: (value: MathValue) -> buffer,
	ln: (value: MathValue) -> buffer,
	log: (value: MathValue, base: MathValue?) -> buffer,
	log2: (value: MathValue) -> buffer,
	log1p: (value: MathValue) -> buffer,
	exp: (value: MathValue) -> buffer,
	exp2: (value: MathValue) -> buffer,
	expm1: (value: MathValue) -> buffer,
	pow10: (value: MathValue) -> buffer,
	powInt: (base: MathValue, exponent: MathValue) -> buffer,
	sqrt: (value: MathValue) -> buffer,
	cbrt: (value: MathValue) -> buffer,
	root: (value: MathValue, degree: MathValue) -> buffer,
	square: (value: MathValue) -> buffer,
	cube: (value: MathValue) -> buffer,
	hypot: (a: MathValue, b: MathValue) -> buffer,
	lerp: (a: MathValue, b: MathValue, t: MathValue) -> buffer,
	inverseLerp: (a: MathValue, b: MathValue, value: MathValue) -> buffer,
	remap: (value: MathValue, inMin: MathValue, inMax: MathValue, outMin: MathValue, outMax: MathValue) -> buffer,
	moveTowards: (current: MathValue, target: MathValue, maxDelta: MathValue) -> buffer,
	distance: (a: MathValue, b: MathValue) -> buffer,
	ratio: (a: MathValue, b: MathValue) -> buffer,
	relativeDifference: (a: MathValue, b: MathValue) -> buffer,
	approxEq: (a: MathValue, b: MathValue, relativeTolerance: MathValue?, absoluteTolerance: MathValue?) -> boolean,
	orderOfMagnitude: (value: MathValue) -> buffer,
	digitCount: (value: MathValue) -> buffer,
	smoothstep: (edge0: MathValue, edge1: MathValue, value: MathValue) -> buffer,
	smootherstep: (edge0: MathValue, edge1: MathValue, value: MathValue) -> buffer,
	sum: (values: MathValueArray) -> buffer,
	product: (values: MathValueArray) -> buffer,
	mean: (values: MathValueArray) -> buffer,
	geometricMean: (values: MathValueArray) -> buffer,
	harmonicMean: (values: MathValueArray) -> buffer,
	factorial: (value: MathValue) -> buffer,
	gammaSign: (value: MathValue) -> number,
	logGamma: (value: MathValue) -> buffer,
	gamma: (value: MathValue) -> buffer,
	factorialReal: (value: MathValue) -> buffer,
	permutation: (nValue: MathValue, rValue: MathValue) -> buffer,
	combination: (nValue: MathValue, rValue: MathValue) -> buffer,
	gcd: (a: MathValue, b: MathValue) -> buffer,
	lcm: (a: MathValue, b: MathValue) -> buffer,
	arithmeticSeries: (first: MathValue, difference: MathValue, countValue: MathValue) -> buffer,
	geometricSeries: (first: MathValue, ratioValue: MathValue, countValue: MathValue) -> buffer,
	compound: (principal: MathValue, rate: MathValue, periods: MathValue) -> buffer,
	softcap: (value: MathValue, start: MathValue, power: MathValue) -> buffer,
	inverseSoftcap: (value: MathValue, start: MathValue, power: MathValue) -> buffer,
	diminishingReturns: (value: MathValue, scale: MathValue) -> buffer,
	inverseDiminishingReturns: (value: MathValue, scale: MathValue) -> buffer,
	sigmoid: (value: MathValue) -> buffer,
	logit: (value: MathValue) -> buffer,
	geometricCost: (baseCost: MathValue, growth: MathValue, owned: MathValue, amount: MathValue) -> buffer,
	maxAffordableGeometric: (currency: MathValue, baseCost: MathValue, growth: MathValue, owned: MathValue?) -> buffer,
	bulkBuyGeometric: (currency: MathValue, baseCost: MathValue, growth: MathValue, owned: MathValue?) -> (buffer, buffer, buffer),
	nextGeometricCost: (baseCost: MathValue, growth: MathValue, owned: MathValue) -> buffer,
	iteratedExp10: (value: MathValue, timesValue: MathValue) -> buffer,
	iteratedLog10: (value: MathValue, timesValue: MathValue) -> buffer,
	tetrate10: (heightValue: MathValue, payload: MathValue?) -> buffer,
	tetrate: (baseValue: MathValue, heightValue: MathValue, payload: MathValue?) -> buffer,
	tetrateInteger: (baseValue: MathValue, heightValue: MathValue, payload: MathValue?) -> buffer,
	tetrate10Integer: (heightValue: MathValue, payload: MathValue?) -> buffer,
	slog10: (value: MathValue) -> buffer,
	slog: (value: MathValue, baseValue: MathValue?) -> buffer,
	betaSign: (a: MathValue, b: MathValue) -> number,
	logBeta: (a: MathValue, b: MathValue) -> buffer,
	beta: (a: MathValue, b: MathValue) -> buffer,
	compile: (value: MathValue) -> buffer,
	toEN: (value: MathValue) -> EN,
	fromEN: (value: EN | NamedEN) -> buffer,
	toString: (value: MathValue, mode: StringMode?) -> string,
	tryToStringEN: (value: MathValue) -> (boolean, string?),
	formatAuto: (value: MathValue, decimalPlaces: number?) -> string,
	createFormatter: (options: FormatOptions | FormatPreset?) -> Formatter,
	formatWith: (value: MathValue, options: FormatOptions | FormatPreset?) -> string,
	formatProgress: (current: MathValue, total: MathValue, options: FormatOptions | FormatPreset?) -> string,
	formatChange: (previous: MathValue, current: MathValue, options: FormatOptions | FormatPreset?) -> string,
	formatEN: (value: MathValue, decimalPlaces: number?) -> string,
	toStringEN: (value: MathValue) -> string,
	canonicalize: (value: MathValue) -> buffer,
	isCanonical: (value: MathValue) -> boolean,
	log10Abs: (value: MathValue) -> buffer,
	scale10: (value: MathValue, exponent: MathValue) -> buffer,
	fromScientific: (mantissa: MathValue, exponent: MathValue) -> buffer,
	layerDepth: (value: MathValue) -> buffer,
	rangeClass: (value: MathValue) -> string,
	bindBinary: (operation: BindOperation, leftType: DirectValueType, rightType: DirectValueType) -> BoundBinaryFunction?,
	bindRight: (operation: MathBinaryOperation, constant: MathValue, leftType: DirectValueType?) -> BoundUnaryFunction?,
	isMathValue: (value: any) -> boolean,
	tryCompile: (value: any) -> (boolean, buffer?),
	tryMath: (operation: MathBinaryOperation, a: any, b: any) -> (boolean, buffer?),
	tryCompare: (a: any, b: any) -> (boolean, number?),
	engineInfo: () -> EngineInfo,
	mathPerfInfo: () -> MathPerfInfo,
	callPerfInfo: () -> CallPerfInfo,
	format: (value: buffer, decimalPlaces: number?, suffixType: SuffixName?) -> string,
	formatStandard: (value: buffer, decimalPlaces: number?) -> string,
	formatExtended: (value: buffer, decimalPlaces: number?) -> string,
	formatExponent: (value: buffer, decimalPlaces: number?) -> string,
	formatHybrid: (value: buffer, decimalPlaces: number?) -> string,
	formatAlphabetic: (value: buffer, decimalPlaces: number?) -> string,
	formatMetric: (value: buffer, decimalPlaces: number?) -> string,
	formatScientific: (value: buffer, decimalPlaces: number?) -> string,
	formatEngineering: (value: buffer, decimalPlaces: number?) -> string,
	formatRoman: (value: buffer, decimalPlaces: number?) -> string,
	formatRomanExtended: (value: buffer, decimalPlaces: number?) -> string,
	formatTime: (value: MathValue, style: TimeStyle?, precision: number?, maxParts: number?) -> string,
	formatClock: (value: MathValue, precision: number?) -> string,
	parseTime: (text: string) -> buffer,
	formatRate: (value: MathValue, unit: string?, decimalPlaces: number?, suffixType: SuffixName?) -> string,
	formatBytes: (value: MathValue, precision: number?, binary: boolean?) -> string,
	formatOrdinal: (value: MathValue) -> string,
	formatSigned: (value: MathValue, precision: number?, suffixType: SuffixName?) -> string,
	packMany: (values: {buffer}) -> (buffer, number),
	unpackMany: (packed: buffer, count: number, totalBits: number?) -> {buffer},
	tryUnpackMany: (packed: buffer, count: number, totalBits: number?) -> (boolean, {buffer}?),
	inspect: (value: buffer) -> InspectInfo,
	isLBCode: (encoded: number) -> boolean,
	tryLBEncode: (value: any) -> (boolean, number),
	lbencode: (value: MathValue) -> number,
	lbdecode: (encoded: number) -> buffer,
	lbcodecVersion: () -> number,
	lbinfo: (value: MathValue) -> LBInfo,
	lbquantize: (value: MathValue) -> buffer,
	lbSameBucket: (a: MathValue, b: MathValue) -> boolean,
	lbRoundTripStable: (value: MathValue) -> boolean,
	lbCompare: (a: MathValue, b: MathValue) -> number,
}

local NanoNum: {[string]: any} = {}

export type EN = {number}
export type ENPlus = EN
export type NamedEN = {Sign: number, Layer: number, Exp: number}
export type StringMode = "NanoNum" | "EN" | "EN+"
export type MathValue = number | string | buffer | EN | NamedEN
export type ExactRounding = "halfAway" | "halfEven" | "towardZero"
export type MathBinaryOperation = "add" | "sub" | "mul" | "div" | "pow"
export type MathCompareOperation = "compare" | "eq" | "lt" | "lte" | "gt" | "gte"
export type BindOperation = MathBinaryOperation | "compare"
export type DirectValueType = "number" | "buffer" | "string" | "N" | "B" | "S"
export type MathValueArray = {MathValue}
export type SuffixType = "standard" | "extended" | "hybrid" | "alphabetic" | "metric" | "exponent" | "scientific" | "engineering" | "roman" | "romanextended"
export type SuffixName = SuffixType
export type FormatStyle = SuffixType | "auto" | "grouped" | "en" | "tetration" | "unicode" | "compactExponent"
export type FormatPreset = "game" | "compact" | "precise" | "scientific" | "eternity" | "unicode" | "tetration" | "grouped"
export type FormatOptions = {
	Preset: FormatPreset?, Style: FormatStyle?, Decimals: number?, SignificantDigits: number?,
	SuffixAt: number?, ScientificAt: number?, CompactExponent: boolean?, MaxChars: number?,
	TrimZeros: boolean?, ShowPlus: boolean?, Locale: ("en-US" | "de-DE" | "fr-FR")?,
	GroupSeparator: string?, DecimalSeparator: string?, CustomSuffixes: {[number]:string}?,
}
export type Formatter = {
	format: (value: MathValue) -> string,
	progress: (current: MathValue, total: MathValue) -> string,
	change: (previous: MathValue, current: MathValue) -> string,
}
export type TimeStyle = "compact" | "long" | "clock" | "seconds"
export type DecodedInteger = {Kind: "Integer", Value: number, Negative: boolean}
export type DecodedNormal = {Kind: "Normal", Negative: boolean, Exponent: number, Mantissa: number}
export type DecodedExact = {Kind: "Exact", Value: number, Negative: boolean}
export type DecodedLog = {Kind: "Log", Negative: boolean, Reciprocal: boolean, Layer: number, Top: number}
export type DecodedLayer = {Kind: "Layer", Negative: boolean, Reciprocal: boolean, Layer: number?, LayerLog10: number?, LayerLog10Log10: number?, LayerIsLog: boolean, LayerIsHyper: boolean?, Top: number}
export type DecodedInfinity = {Kind: "Infinity", Negative: boolean}
export type DecodedNaN = {Kind: "NaN", Negative: boolean}
export type DecodedReserved = {Kind: "Reserved", Negative: boolean}
export type DecodedValue = DecodedInteger | DecodedNormal | DecodedExact | DecodedLog | DecodedLayer | DecodedInfinity | DecodedNaN | DecodedReserved
export type InspectInfo = {Version: string, Bits: number, Bytes: number, PaddingBits: number, Data: DecodedValue}
export type LBInfo = {version: number, code: number, band: string, negative: boolean, reciprocal: boolean, distanceFromOne: number}
export type MathPerfInfo = {Version: number, PathVersion: number, DefaultPath: number, Path0: string, Path1: string, TemporaryDecodeTablesOnPath0: number}
export type CallPerfInfo = {
	Version: number,
	DirectCallVersion: number,
	BindVersion: number,
	CompileVersion: number,
	MathPerfVersion: number,
	MathPathVersion: number,
	FlexibleTypeChecksPerBinaryCall: number,
	DirectTypeChecksPerBinaryCall: number,
	StringParsingCanBeEliminatedByCompile: boolean,
}
export type MathBinaryFunction = (MathValue, MathValue) -> buffer
export type MathCompareFunction = (MathValue, MathValue) -> number
export type MathPredicateFunction = (MathValue, MathValue) -> boolean
export type BoundBinaryResult = buffer | number
export type BoundBinaryFunction = (MathValue, MathValue) -> BoundBinaryResult
export type BoundUnaryFunction = (MathValue) -> BoundBinaryResult
NanoNum.RAW_VERSION = 1
NanoNum.TYPECHECK_VERSION = 5
NanoNum.VERSION = "3.2.0-rc.4"
NanoNum.REGISTER_SCOPE_VERSION = 6
NanoNum.MAX_LAYER = 1e308
NanoNum.MAX_LAYER_LOG10 = 1e308
NanoNum.MAX_LAYER_LOG10_LOG10 = 1e308
NanoNum.MAX_HYPER_LAYER_LOG10 = NanoNum.MAX_LAYER_LOG10_LOG10
NanoNum.NORMAL_SIGNIFICAND_BITS = 16
NanoNum.SCALAR_SIGNIFICAND_BITS = 14
NanoNum.PARSER_VERSION = 15
NanoNum.NOTATION_VERSION = 28
NanoNum.PERF_VERSION = 27
NanoNum.PATH_VERSION = 6
NanoNum.DEFAULT_PATH = 0
NanoNum.MATH_SCOPE_VERSION = 10
NanoNum.MATH_VERSION = 35
NanoNum.MATH_CLEANUP_VERSION = 17
NanoNum.CALL_VERSION = 12
NanoNum.DIRECT_CALL_VERSION = 12
NanoNum.BIND_VERSION = 7
NanoNum.COMPILE_VERSION = 8
NanoNum.MATH_PERF_VERSION = 20
NanoNum.MATH_PATH_VERSION = 10
NanoNum.MATH_DEFAULT_PATH = 0
NanoNum.MATH_CORRECTNESS_VERSION = 48
NanoNum.TETRATION_VERSION = 10
NanoNum.SLOG_VERSION = 6
NanoNum.GAMMA_VERSION = 7
NanoNum.MATH_SAFETY_VERSION = 20
NanoNum.BINARY_FORMAT_VERSION = 6
NanoNum.BIT_STREAM_API_VERSION = 2
NanoNum.CANONICAL_VERSION = 5
NanoNum.RANGE_PROMOTION_VERSION = 2
NanoNum.POWER_VERSION = 4
NanoNum.CANONICAL_API_VERSION = 2
NanoNum.EN_VERSION = 5
NanoNum.SCIENTIFIC_API_VERSION = 6
NanoNum.FAST_UNARY_VERSION = 4
NanoNum.COMPACT_KERNEL_VERSION = 10
NanoNum.HYPER_LAYER_VERSION = 1
NanoNum.STRING_PARSER_VERSION = 10
NanoNum.INLINE_MATH_VERSION = 3
NanoNum.COLD_FALLBACK_VERSION = 1
NanoNum.REGISTER_FRAME_VERSION = 2
NanoNum.SOURCE_STYLE_VERSION = 2
local floor: (number) -> number = math.floor
local ceil: (number) -> number = math.ceil
local abs: (number) -> number = math.abs
local min: (...number) -> number = math.min
local max: (...number) -> number = math.max
local clamp: (number, number, number) -> number = math.clamp
local log: (number, number?) -> number = math.log
local log10: (number) -> number = math.log10
local sqrt: (number) -> number = math.sqrt
local exp: (number) -> number = math.exp
local sin: (number) -> number = math.sin
local huge = math.huge
local pi = math.pi
local format: (string, ...any) -> string = string.format
local byte: (string, number?, number?) -> ...number = string.byte
local sub: (string, number, number?) -> string = string.sub
local lower: (string) -> string = string.lower
local find = string.find
local gsub = string.gsub
local match = string.match
local split = string.split
local rep = string.rep
local char = string.char
local concat = table.concat
local tableCreate = table.create
local bufferCreate: (number) -> buffer = buffer.create
local bufferReadBits: (buffer, number, number) -> number = buffer.readbits
local bufferWriteBits: (buffer, number, number, number) -> () = buffer.writebits
local bufferWriteU8: (buffer, number, number) -> () = buffer.writeu8
local bufferReadU8: (buffer, number) -> number = buffer.readu8
local bufferReadF64: (buffer, number) -> number = buffer.readf64
local bufferWriteF64: (buffer, number, number) -> () = buffer.writef64
local bufferLen: (buffer) -> number = buffer.len
local bufferCopy: (buffer, number, buffer, number?, number?) -> () = buffer.copy
local band: (...number) -> number = bit32.band
local countlz: (number) -> number = bit32.countlz
local toNumber = tonumber
local toString = tostring
local fastPcall = pcall
local LN10: number = 2.302585092994046
local LOG10_2: number = 0.3010299956639812
local LOG10_E: number = 0.4342944819032518
local TWO_PI: number = 6.283185307179586
local SAFE_INTEGER: number = 9007199254740991
local DIRECT_LOG_MAX: number = 308.25471555991675
local DIRECT_LOG_MIN: number = -323.3062153431158
local NAN = 0 / 0
local POW10_DECIMAL = {1, 10, 100, 1e3, 1e4, 1e5, 1e6, 1e7, 1e8, 1e9, 1e10, 1e11, 1e12, 1e13, 1e14, 1e15, 1e16, 1e17, 1e18, 1e19, 1e20, 1e21, 1e22}
local function oneMinusPow10Neg(distance: number): number
	local x = -distance * LN10
	if x <= -1e-4 then return 1 - 10 ^ (-distance) end
	local x2 = x * x
	return -(x + x2 * 0.5 + x2 * x / 6 + x2 * x2 / 24 + x2 * x2 * x / 120 + x2 * x2 * x2 / 720)
end
local SPECIAL_POS_INF: number = 0
local SPECIAL_NEG_INF: number = 1
local SPECIAL_NAN: number = 2
local SPECIAL_RESERVED: number = 3
local HYPER_LAYER_PREFIX: number = 23
local SCALAR_EXP_BITS: number = 10
local SCALAR_EXP_BIAS: number = 324
local SCALAR_EXP_MIN: number = -324
local SCALAR_EXP_MAX: number = 308
local SCALAR_MANT_BITS: number = 14
local SCALAR_MANT_MAX: number = 16383
local SCALAR_APPROX_BITS: number = 25
local SCALAR_SAFE_EXACT_BITS: number = 60
local EXACT_LEN_BITS: number = 6
local INTEGER_LEN_BITS: number = 5
local MAX_INTEGER_MODE_BITS: number = 53
local MAX_STANDALONE_BYTES: number = 19
local EXACT_F64_BITS: number = 72
local EXACT_F64_BYTES: number = 9
local SCALAR_F64_SENTINEL = 124 -- bit0=0, n=62: lossless structural scalar f64
local EXACT_LOG_SENTINEL = 126 -- legacy v2.3.4-v2.3.6 exact-log sentinel; decode-only compatibility
local EXACT_LOG_BITS = 80 -- 7-bit log header + 7-bit sentinel + 2 pad bits + exact f64 magnitude
local DIRECT_LAYER_LOG10_MAX: number = 308
local K_NUM: number = 1
local K_LOG: number = 2
local K_LAYER: number = 3
local K_LAYER_LOG: number = 4
local K_HYPER_LAYER: number = 5
local K_INF: number = 6
local K_NAN: number = 7
NanoNum.SUFFIX_VERSION = 7
NanoNum.ROMAN_VERSION = 2
NanoNum.TIME_VERSION = 4
NanoNum.UTILITY_FORMAT_VERSION = 11
NanoNum.FORMAT_SCOPE_VERSION = 15
NanoNum.UTILITY_SCOPE_VERSION = 2
NanoNum.PACK_SCOPE_VERSION = 4
NanoNum.LB_SCOPE_VERSION = 2
NanoNum.ROMAN_CLASSICAL_MAX = 3999
NanoNum.ROMAN_EXTENDED_MAX = SAFE_INTEGER
NanoNum.STANDARD_SUFFIX_MAX_INDEX = 999
NanoNum.HYBRID_STANDARD_MAX_INDEX = 101
NanoNum.METRIC_SUFFIX_MAX_INDEX = 10
NanoNum.DEFAULT_SUFFIX_TYPE = "standard"
NanoNum.DEFAULT_PRECISION = 2
NanoNum.MAX_PRECISION = 8
NanoNum.FORMAT_PRECISION_MODE = "decimal-places"
NanoNum.E_NOTATION_START = 3000
NanoNum.E_LAYER_TOP_MAX = NanoNum.STANDARD_SUFFIX_MAX_INDEX * 3 -- E-descriptor ceiling before true L2 display
NanoNum.SUFFIX_TYPES = {
	standard = true,
	extended = true,
	hybrid = true,
	alphabetic = true,
	metric = true,
	exponent = true,
	scientific = true,
	engineering = true,
	roman = true,
	romanextended = true,
}
local STANDARD_BEGINNING = {"k", "m", "b"}
local STANDARD_FIRST = {"", "U","D","T","Qd","Qn","Sx","Sp","Oc","No"}
local STANDARD_SECOND = {"", "De","Vt","Tg","qg","Qg","sg","Sg","Og","Ng"}
local STANDARD_THIRD = {"", "Ce", "Du","Tr","Qa","Qi","Se","Si","Ot","Ni"}
local STANDARD_SUFFIXES = tableCreate(NanoNum.STANDARD_SUFFIX_MAX_INDEX) :: {string}
for index = 1, NanoNum.STANDARD_SUFFIX_MAX_INDEX do
	if index <= 3 then STANDARD_SUFFIXES[index] = STANDARD_BEGINNING[index]
	else
		local n = index - 1
		local hundred: number = floor(n / 100)
		local rem = n - hundred * 100
		local ten: number = floor(rem / 10)
		local one = rem - ten * 10
		STANDARD_SUFFIXES[index] = (STANDARD_FIRST[one + 1] or "") .. (STANDARD_SECOND[ten + 1] or "") .. (STANDARD_THIRD[hundred + 1] or "")
	end
end
local METRIC_SUFFIXES = {"k", "M", "G", "T", "P", "E", "Z", "Y", "R", "Q"}
local STANDARD_SUFFIX_TO_INDEX: {[string]: number} = {}
local METRIC_SUFFIX_TO_INDEX: {[string]: number} = {}
local STANDARD_SUFFIX_HASH: {[number]: number} = {}
local METRIC_SUFFIX_HASH: {[number]: number} = {}
local ALPHABETIC_SUFFIX_CACHE: {[number]: string} = {}
local function suffixHashLiteral(text: string): number
	local h = #text
	for i = 1, #text do h = (h * 131 + byte(text, i)) % 4294967291 end
	return h
end
for i, suffix in STANDARD_SUFFIXES do
	STANDARD_SUFFIX_TO_INDEX[suffix] = i
	STANDARD_SUFFIX_HASH[suffixHashLiteral(suffix)] = i
end
for i, suffix in METRIC_SUFFIXES do
	METRIC_SUFFIX_TO_INDEX[suffix] = i
	METRIC_SUFFIX_HASH[suffixHashLiteral(suffix)] = i
end
STANDARD_SUFFIX_TO_INDEX.K = 1
STANDARD_SUFFIX_TO_INDEX.M = 2
STANDARD_SUFFIX_TO_INDEX.B = 3
STANDARD_SUFFIX_TO_INDEX.t = 4
METRIC_SUFFIX_TO_INDEX.K = 1
local function bitsRequired(value: number): number
	if value <= 0 then return 0 end
	if value < 4294967296 then return 32 - countlz(value) end
	return 64 - countlz(floor(value / 4294967296))
end
local function isSafeInteger(value: number): boolean
	return value >= 0 and value <= SAFE_INTEGER and value == floor(value)
end
local function ceilBytes(bits: number): number
	return max(1, floor((bits + 7) / 8))
end
local function quantizeMantissa(mantissa: number, maxCode: number): number
	return clamp(floor(((mantissa - 1) / 9) * maxCode + 0.001), 0, maxCode)
end
local function decodeMantissa(code: number, maxCode: number): number
	return 1 + code / maxCode * 9
end
local function scalarExactBits(value: number): number
	if not isSafeInteger(value) then return huge end
	local n: number = bitsRequired(value)
	if n > 53 then return huge end
	return 1 + EXACT_LEN_BITS + n
end
local function scalarBits(value: number, exactSafe: boolean?, exactFloat: boolean?): number
	local exact: number = scalarExactBits(value)
	local limit = (exactSafe or exactFloat) and SCALAR_SAFE_EXACT_BITS or SCALAR_APPROX_BITS
	if exact <= limit then return exact end
	if exactFloat then return 71 end
	return SCALAR_APPROX_BITS
end
local function integerLengthFieldBits(bitLength: number): number
	if bitLength <= 31 then return INTEGER_LEN_BITS end
	return INTEGER_LEN_BITS + 5
end
local function exactIntegerRecordBits(value: number): number
	local magnitude: number = abs(value)
	if not isSafeInteger(magnitude) then return huge end
	local n: number = bitsRequired(magnitude)
	if n == 0 or n > MAX_INTEGER_MODE_BITS then return huge end
	return 3 + 1 + integerLengthFieldBits(n) + n
end
-- Private per-module bit cast. Each write/read sequence uses only non-yielding
-- buffer primitives. Never return this scratch buffer or hold data across calls.
local codecScratch = bufferCreate(8)
-- Luau buffer.readbits/writebits support all 32 bits. Two chunks cover a 53-bit integer.
local function writeUIntExactAtFast(data: buffer, bitOffset: number, value: number, count: number)
	if count <= 32 then bufferWriteBits(data, bitOffset, count, value); return end
	bufferWriteBits(data, bitOffset, 32, value % 4294967296)
	bufferWriteBits(data, bitOffset + 32, count - 32, floor(value / 4294967296))
end
local function readUIntExactAtFast(data: buffer, bitOffset: number, count: number): number
	if count <= 32 then return bufferReadBits(data, bitOffset, count) end
	return bufferReadBits(data, bitOffset, 32) + bufferReadBits(data, bitOffset + 32, count - 32) * 4294967296
end
local function writeScalarAtFast(data: buffer, bitOffset: number, value: number, exactSafe: boolean?, exactFloat: boolean?)
	value = abs(value)
	local exactBits: number = scalarExactBits(value)
	local exactLimit = (exactSafe or exactFloat) and SCALAR_SAFE_EXACT_BITS or SCALAR_APPROX_BITS
	if exactBits <= exactLimit then
		local n: number = bitsRequired(value)
		bufferWriteBits(data, bitOffset, 7, n * 2)
		writeUIntExactAtFast(data, bitOffset + 7, value, n)
		return
	end
	if exactFloat then
		bufferWriteBits(data, bitOffset, 7, SCALAR_F64_SENTINEL)
		local payloadOffset = bitOffset + 7
		if band(payloadOffset, 7) == 0 then bufferWriteF64(data, payloadOffset / 8, value)
		else
			local temp = codecScratch
			bufferWriteF64(temp, 0, value)
			bufferWriteBits(data, payloadOffset, 32, bufferReadBits(temp, 0, 32))
			bufferWriteBits(data, payloadOffset + 32, 32, bufferReadBits(temp, 32, 32))
		end
		return
	end
	local lg: number = log10(value)
	local exponent: number = clamp(floor(lg), SCALAR_EXP_MIN, SCALAR_EXP_MAX)
	local mantissa = 10 ^ (lg - exponent)
	local mantCode = quantizeMantissa(mantissa, SCALAR_MANT_MAX)
	local expCode = exponent + SCALAR_EXP_BIAS
	local packed = 1 + expCode * 2 + mantCode * 2048
	bufferWriteBits(data, bitOffset, SCALAR_APPROX_BITS, packed)
end
local function readScalarAtFast(data: buffer, bitOffset: number): (number, number)
	local header: number = bufferReadBits(data, bitOffset, 7)
	if band(header, 1) == 0 then
		if header == SCALAR_F64_SENTINEL then
			local payloadOffset = bitOffset + 7
			local value
			if band(payloadOffset, 7) == 0 then value = bufferReadF64(data, payloadOffset / 8)
			else
				local temp = codecScratch
				bufferWriteBits(temp, 0, 32, bufferReadBits(data, payloadOffset, 32))
				bufferWriteBits(temp, 32, 32, bufferReadBits(data, payloadOffset + 32, 32))
				value = bufferReadF64(temp, 0)
			end
			if value ~= value or value < 0 or value == huge then error("NanoNum: invalid exact structural scalar") end
			return value, bitOffset + 71
		end
		local n: number = floor(header / 2)
		if n > 53 then error("NanoNum: invalid exact scalar bit length") end
		return readUIntExactAtFast(data, bitOffset + 7, n), bitOffset + 7 + n
	end
	local expCode: number = bufferReadBits(data, bitOffset + 1, SCALAR_EXP_BITS)
	if expCode > SCALAR_EXP_MAX + SCALAR_EXP_BIAS then error("NanoNum: invalid scalar exponent code") end
	local mantCode: number = bufferReadBits(data, bitOffset + 1 + SCALAR_EXP_BITS, SCALAR_MANT_BITS)
	local exponent = expCode - SCALAR_EXP_BIAS
	local mantissa = decodeMantissa(mantCode, SCALAR_MANT_MAX)
	local value = if exponent == -324 then (mantissa * 1e-308) * 1e-16 else mantissa * (10 ^ exponent)
	if value == huge then error("NanoNum: overflowing legacy structural scalar") end
	return value, bitOffset + SCALAR_APPROX_BITS
end
local function readExactF64At(data: buffer, bitOffset: number): number
	if band(bitOffset, 7) == 0 then
		return bufferReadF64(data, bitOffset / 8 + 1)
	end
	local temp = codecScratch
	bufferWriteBits(temp, 0, 32, bufferReadBits(data, bitOffset + 8, 32))
	bufferWriteBits(temp, 32, 32, bufferReadBits(data, bitOffset + 40, 32))
	return bufferReadF64(temp, 0)
end
local function makeSpecial(code: number): buffer
	local data: buffer = bufferCreate(1)
	bufferWriteU8(data, 0, 63 + code * 64)
	return data
end
local function isExactLogAt(data: buffer, bitOffset: number, limit: number?): boolean
	local endLimit = limit or bufferLen(data) * 8
	return bitOffset + 16 <= endLimit
		and bufferReadBits(data, bitOffset + 7, 7) == EXACT_LOG_SENTINEL
		and bufferReadBits(data, bitOffset + 14, 2) == 0
end
local function readExactLogMagnitudeAt(data: buffer, bitOffset: number): number
	local payloadOffset = bitOffset + 16
	if band(payloadOffset, 7) == 0 then return bufferReadF64(data, payloadOffset / 8) end
	local temp = codecScratch
	bufferWriteBits(temp, 0, 32, bufferReadBits(data, payloadOffset, 32))
	bufferWriteBits(temp, 32, 32, bufferReadBits(data, payloadOffset + 32, 32))
	return bufferReadF64(temp, 0)
end
local function makeLog(exponent: number, negative: boolean): buffer
	local reciprocal = exponent < 0
	local magnitude: number = abs(exponent)
	local header = 15 + (negative and 32 or 0) + (reciprocal and 64 or 0)
	-- Format 6 fits a compact integer coordinate in 25 scalar bits (7 + 18).
	if magnitude < 262144 and magnitude == floor(magnitude) then
		local n = 32 - countlz(magnitude)
		local data = bufferCreate(floor((21 + n) / 8))
		bufferWriteBits(data, 0, 14 + n, header + n * 256 + magnitude * 16384)
		return data
	end
	-- The format 6 length field also supports 19 through 53 exact bits.
	if isSafeInteger(magnitude) then
		local n=bitsRequired(magnitude)
		local data=bufferCreate(ceilBytes(14+n))
		buffer.writeu16(data,0,header+n*256)
		writeUIntExactAtFast(data,14,magnitude,n)
		return data
	end
	local data = bufferCreate(10)
	bufferWriteF64(codecScratch,0,magnitude)
	local lo,hi=buffer.readu32(codecScratch,0),buffer.readu32(codecScratch,4)
	buffer.writeu16(data,0,header+SCALAR_F64_SENTINEL*128+band(lo,3)*16384)
	buffer.writeu32(data,2,bit32.rshift(lo,2)+band(hi,3)*1073741824)
	buffer.writeu32(data,6,bit32.rshift(hi,2))
	return data
end
local function layerFieldBits(layer: number, layerIsLog: boolean): number
	if not layerIsLog and layer == floor(layer) and layer >= 2 and layer <= 33 then return 6 end
	return 2 + scalarBits(layer, layerIsLog, true)
end
local function makeLayer(layer: number, top: number, negative: boolean, reciprocal: boolean, layerIsLog: boolean): buffer
	if top < 0 then top = 0 end
	if layerIsLog then
		layer = clamp(layer, 0, NanoNum.MAX_LAYER_LOG10)
	else
		layer = clamp(layer, 2, NanoNum.MAX_LAYER)
	end
	top = clamp(top, 0, 1e308)
	local bits = 8 + layerFieldBits(layer, layerIsLog) + scalarBits(top, false, true)
	local data: buffer = bufferCreate(ceilBytes(bits))
	bufferWriteU8(data, 0, 31 + (negative and 64 or 0) + (reciprocal and 128 or 0))
	local bitOffset: number = 8
	if not layerIsLog and layer == floor(layer) and layer >= 2 and layer <= 33 then
		bufferWriteBits(data, bitOffset, 6, (layer - 2) * 2)
		bitOffset += 6
	else
		bufferWriteBits(data, bitOffset, 2, 1 + (layerIsLog and 2 or 0))
		bitOffset += 2
		writeScalarAtFast(data, bitOffset, layer, layerIsLog, true)
		bitOffset += scalarBits(layer, layerIsLog, true)
	end
	writeScalarAtFast(data, bitOffset, top, false, true)
	return data
end
local function makeHyperLayer(layerLog10Log10: number, top: number, negative: boolean, reciprocal: boolean): buffer
	if top < 0 then top = 0 end
	layerLog10Log10 = clamp(layerLog10Log10, 0, NanoNum.MAX_LAYER_LOG10_LOG10)
	top = clamp(top, 0, 1e308)
	local hyperBits: number = scalarBits(layerLog10Log10, true, true)
	local bits = 8 + hyperBits + scalarBits(top, false, true)
	local data: buffer = bufferCreate(ceilBytes(bits))
	bufferWriteU8(data, 0, HYPER_LAYER_PREFIX + (negative and 32 or 0) + (reciprocal and 64 or 0))
	writeScalarAtFast(data, 8, layerLog10Log10, true, true)
	writeScalarAtFast(data, 8 + hyperBits, top, false, true)
	return data
end
local function readLayerFieldAtFast(data: buffer, bitOffset: number): (number, boolean, number)
	if bufferReadBits(data, bitOffset, 1) == 0 then
		return bufferReadBits(data, bitOffset + 1, 5) + 2, false, bitOffset + 6
	end
	local layerIsLog = bufferReadBits(data, bitOffset + 1, 1) == 1
	local layer, nextBit = readScalarAtFast(data, bitOffset + 2)
	return layer, layerIsLog, nextBit
end
local function normalizeLayerInput(layer: number, top: number, layerIsLog: boolean): (number, number, boolean)
	if layerIsLog and layer <= DIRECT_LAYER_LOG10_MAX then
		layer = 10 ^ layer
		if layer < 2 then layer = 2 end
		if layer > NanoNum.MAX_LAYER then layer = NanoNum.MAX_LAYER end
		layerIsLog = false
	end
	if not layerIsLog then
		if layer < 0 then layer = 0 end
		layer = floor(layer + 0.001)
		-- A structural top is capped at 1e308, not the binary64 maximum.
		-- Keep the next layer when demotion would otherwise clamp the top.
		if layer>=2 and layer<SAFE_INTEGER and top>1e308 then
			layer+=1
			top=log10(top)
		end
		while layer>=2 and layer<=SAFE_INTEGER and top<=(if layer==2 then DIRECT_LOG_MAX else 308) do
			top = top < -324 and 0 or 10 ^ top
			layer -= 1
		end
	end
	return layer, top, layerIsLog
end
-- The one-byte cases are handled by the caller. Preserve zero padding for
-- bit-packed streams and the extended length field at 32 bits.
local function encodeInteger(magnitude: number, negative: boolean): buffer
	local prefix = if negative then 11 else 3
	if magnitude < 2147483648 then
		local n = 32 - countlz(magnitude)
		if n >= 24 then
			local data = bufferCreate(5)
			bufferWriteU8(data, 0, prefix + (n - 16) * 16)
			buffer.writeu32(data, 1, magnitude * 2 + 1)
			return data
		end
		if n >= 16 then
			local data = bufferCreate(4)
			buffer.writeu32(data, 0, prefix + n * 16 + magnitude * 512)
			return data
		elseif n >= 8 then
			local data = bufferCreate(3)
			bufferWriteU8(data, 0, prefix + n * 16)
			buffer.writeu16(data, 1, magnitude * 2)
			return data
		end
		local data = bufferCreate(2)
		buffer.writeu16(data, 0, prefix + n * 16 + magnitude * 512)
		return data
	end
	-- The first aligned word stores the header plus the low 18 payload bits.
	local high=floor(magnitude*(1/262144))
	local low=magnitude-high*262144
	local extra=32-countlz(floor(magnitude*(1/4294967296)))
	local data=bufferCreate(floor((53+extra)*0.125))
	buffer.writeu32(data,0,prefix+extra*512+low*16384)
	if extra<=10 then
		buffer.writeu16(data,4,band(high,65535))
		if extra>2 then bufferWriteU8(data,6,bit32.rshift(high,16)) end
	elseif extra<=18 then
		buffer.writeu32(data,4,high)
	else
		local upper=floor(high*(1/4294967296))
		buffer.writeu32(data,4,high-upper*4294967296)
		bufferWriteU8(data,8,upper)
	end
	return data
end
function NanoNum.fromNumber(value: number): buffer
	if value~=floor(value) and value==value then
		local out=bufferCreate(9)
		bufferWriteU8(out,0,255)
		bufferWriteF64(out,1,value)
		return out
	end
	if value>=128 and value<32768 then
		local out=bufferCreate(3)
		buffer.writeu8(out,0,515-countlz(value)*16)
		buffer.writeu16(out,1,value*2)
		return out
	end
	if value>=0 and value<128 then
		local tiny=bufferCreate(1)
		bufferWriteU8(tiny,0,value*2)
		return tiny
	end
	if value>=4398046511104 and value<=SAFE_INTEGER then
		-- The header and first 18 payload bits occupy one aligned word.
		local high=floor(value*(1/262144))
		local low=value-high*262144
		if high<4294967296 then
			local data=bufferCreate(8)
			buffer.writeu32(data,0,3+(18-countlz(high))*512+low*16384)
			buffer.writeu32(data,4,high)
			return data
		end
		local upper=floor(high*(1/4294967296))
		local data=bufferCreate(9)
		buffer.writeu32(data,0,3+(50-countlz(upper))*512+low*16384)
		buffer.writeu32(data,4,high-upper*4294967296)
		bufferWriteU8(data,8,upper)
		return data
	end
	if not (abs(value) < huge) then
		return makeSpecial(if value ~= value then SPECIAL_NAN elseif value > 0 then SPECIAL_POS_INF else SPECIAL_NEG_INF)
	end
	if value==floor(value) then
		if value < 0 and value >= -64 then
			local data: buffer = bufferCreate(1); bufferWriteU8(data, 0, 1 + (-value - 1) * 4); return data
		end
		local negative = value < 0
		local magnitude = negative and -value or value
		if magnitude <= SAFE_INTEGER then
			return encodeInteger(magnitude, negative)
		end
	end
	local data: buffer = bufferCreate(EXACT_F64_BYTES)
	bufferWriteU8(data, 0, 255)
	bufferWriteF64(data, 1, value)
	return data
end
local encodeNumber: (number) -> buffer = NanoNum.fromNumber
function NanoNum.fromLog10(exponent: number, negative: boolean?): buffer
	if exponent ~= exponent then local data = bufferCreate(1); bufferWriteU8(data, 0, 191); return data end
	if exponent == huge then local data = bufferCreate(1); bufferWriteU8(data, 0, negative and 127 or 63); return data end
	if exponent == -huge then local data = bufferCreate(1); bufferWriteU8(data, 0, 0); return data end
	if exponent == 0 then local data = bufferCreate(1); bufferWriteU8(data, 0, negative and 1 or 2); return data end
	if exponent >= DIRECT_LOG_MIN and exponent <= DIRECT_LOG_MAX then
		local magnitude = 10 ^ exponent
		if magnitude ~= 0 and magnitude ~= huge then return NanoNum.fromNumber(negative and -magnitude or magnitude) end
	end
	return makeLog(exponent, negative == true)
end
function NanoNum.fromLayer(layer: number, top: number, negative: boolean?, reciprocal: boolean?): buffer
	if layer ~= layer or top ~= top then return makeSpecial(SPECIAL_NAN) end
	if top == huge then return reciprocal and NanoNum.fromNumber(0) or makeSpecial(negative and SPECIAL_NEG_INF or SPECIAL_POS_INF) end
	if layer == huge then return reciprocal and NanoNum.fromNumber(0) or makeSpecial(negative and SPECIAL_NEG_INF or SPECIAL_POS_INF) end
	if layer > NanoNum.MAX_LAYER then return NanoNum.fromLayerLog10(log10(layer), top, negative, reciprocal) end
	local normalizedLayer, normalizedTop = normalizeLayerInput(layer, top, false)
	if normalizedLayer <= 0 then
		local value = normalizedTop
		if reciprocal then
			if value == 0 then return makeSpecial(negative and SPECIAL_NEG_INF or SPECIAL_POS_INF) end
			local inverse = 1 / value
			if inverse == huge or inverse == -huge then return NanoNum.fromLog10(-log10(abs(value)), (value < 0) ~= (negative == true)) end
			value = inverse
		end
		if negative then value = -value end
		return NanoNum.fromNumber(value)
	end
	if normalizedLayer < 2 then
		return NanoNum.fromLog10(reciprocal and -normalizedTop or normalizedTop, negative)
	end
	return makeLayer(normalizedLayer, normalizedTop, negative == true, reciprocal == true, false)
end
function NanoNum.fromLayerLog10(layerLog10: number, top: number, negative: boolean?, reciprocal: boolean?): buffer
	if layerLog10 ~= layerLog10 or top ~= top then return makeSpecial(SPECIAL_NAN) end
	if top == huge then return reciprocal and NanoNum.fromNumber(0) or makeSpecial(negative and SPECIAL_NEG_INF or SPECIAL_POS_INF) end
	if layerLog10 == huge then return reciprocal and NanoNum.fromNumber(0) or makeSpecial(negative and SPECIAL_NEG_INF or SPECIAL_POS_INF) end
	if layerLog10 > NanoNum.MAX_LAYER_LOG10 then return NanoNum.fromLayerLog10Log10(log10(layerLog10), top, negative, reciprocal) end
	local normalizedLayer, normalizedTop, layerIsLog = normalizeLayerInput(max(layerLog10, 0), top, true)
	if not layerIsLog then return NanoNum.fromLayer(normalizedLayer, normalizedTop, negative, reciprocal) end
	return makeLayer(normalizedLayer, normalizedTop, negative == true, reciprocal == true, true)
end
function NanoNum.fromLayerLog10Log10(layerLog10Log10: number, top: number, negative: boolean?, reciprocal: boolean?): buffer
	if layerLog10Log10 ~= layerLog10Log10 or top ~= top then return makeSpecial(SPECIAL_NAN) end
	if top == huge then return reciprocal and NanoNum.fromNumber(0) or makeSpecial(negative and SPECIAL_NEG_INF or SPECIAL_POS_INF) end
	if layerLog10Log10 == huge or layerLog10Log10 > NanoNum.MAX_LAYER_LOG10_LOG10 then return reciprocal and NanoNum.fromNumber(0) or makeSpecial(negative and SPECIAL_NEG_INF or SPECIAL_POS_INF) end
	layerLog10Log10 = max(layerLog10Log10, 0)
	if layerLog10Log10 <= DIRECT_LAYER_LOG10_MAX then
		local layerLog10 = 10 ^ layerLog10Log10
		if layerLog10 ~= huge then return NanoNum.fromLayerLog10(layerLog10, top, negative, reciprocal) end
	end
	return makeHyperLayer(layerLog10Log10, top, negative == true, reciprocal == true)
end
NanoNum.fromHyperLayerLog10 = NanoNum.fromLayerLog10Log10
local function normalizeSuffixType(suffixType: string?): string
	if suffixType == nil then return NanoNum.DEFAULT_SUFFIX_TYPE end
	if NanoNum.SUFFIX_TYPES[suffixType] then return suffixType end
	local kind = lower(suffixType)
	if NanoNum.SUFFIX_TYPES[kind] then return kind end
	return NanoNum.DEFAULT_SUFFIX_TYPE
end
local function alphabeticSuffix(index: number): string?
	if index < 1 or index ~= floor(index) or index > SAFE_INTEGER then return nil end
	local cached = ALPHABETIC_SUFFIX_CACHE[index]
	if cached ~= nil then return cached end
	local n = index - 1
	local length: number = 2
	local block = 26 ^ length
	while n >= block do
		n -= block
		length += 1
		if length > 11 then return nil end
		block = 26 ^ length
	end
	local chars = tableCreate(length, "a")
	for pos = length, 1, -1 do
		local digit = n % 26
		chars[pos] = char(97 + digit)
		n = floor(n / 26)
	end
	local result = concat(chars)
	if index <= 4096 then ALPHABETIC_SUFFIX_CACHE[index] = result end
	return result
end
local function alphabeticSuffixIndex(suffix: string): number?
	local text = lower(suffix)
	local length = #text
	if length < 2 or length > 11 then return nil end
	local n: number = 0
	for i = 1, length do
		local c = byte(text, i)
		if c < 97 or c > 122 then return nil end
		n = n * 26 + c - 97
	end
	local offset: number = 0
	for l = 2, length - 1 do
		offset += 26 ^ l
	end
	local index = offset + n + 1
	if index > SAFE_INTEGER then return nil end
	return index
end
local function suffixForIndex(index: number, suffixType: string): string?
	if index < 1 or index ~= floor(index) then return nil end
	if suffixType == "standard" then return STANDARD_SUFFIXES[index] end
	if suffixType == "metric" then return METRIC_SUFFIXES[index] end
	if suffixType == "alphabetic" then return alphabeticSuffix(index) end
	if suffixType == "extended" then
		if index <= NanoNum.STANDARD_SUFFIX_MAX_INDEX then return STANDARD_SUFFIXES[index] end
		if index < 1000 then return alphabeticSuffix(index - NanoNum.STANDARD_SUFFIX_MAX_INDEX) end
		return nil
	end
	if suffixType == "hybrid" then
		if index <= NanoNum.HYBRID_STANDARD_MAX_INDEX then return STANDARD_SUFFIXES[index] end
		return alphabeticSuffix(index - NanoNum.HYBRID_STANDARD_MAX_INDEX)
	end
	return nil
end
function NanoNum.isSuffixType(suffixType: string): boolean
	return NanoNum.SUFFIX_TYPES[suffixType] == true or NanoNum.SUFFIX_TYPES[lower(suffixType)] == true
end
function NanoNum.setDefaultSuffixType(suffixType: string): boolean
	local kind = normalizeSuffixType(suffixType)
	if NanoNum.SUFFIX_TYPES[kind] ~= true then return false end
	NanoNum.DEFAULT_SUFFIX_TYPE = kind
	return true
end
function NanoNum.getSuffix(index: number, suffixType: string?): string?
	return suffixForIndex(floor(index), normalizeSuffixType(suffixType))
end
function NanoNum.suffixIndex(suffix: string, suffixType: string?): number?
	local kind = normalizeSuffixType(suffixType)
	if kind == "standard" then return STANDARD_SUFFIX_TO_INDEX[suffix] end
	if kind == "metric" then return METRIC_SUFFIX_TO_INDEX[suffix] end
	if kind == "alphabetic" then return alphabeticSuffixIndex(suffix) end
	if kind == "extended" then
		local standard = STANDARD_SUFFIX_TO_INDEX[suffix]
		if standard ~= nil then return standard end
		local alpha = alphabeticSuffixIndex(suffix)
		if alpha == nil then return nil end
		local index = alpha + NanoNum.STANDARD_SUFFIX_MAX_INDEX
		if index >= 1000 then return nil end
		return index
	end
	if kind == "hybrid" then
		local standard = STANDARD_SUFFIX_TO_INDEX[suffix]
		if standard ~= nil and standard <= NanoNum.HYBRID_STANDARD_MAX_INDEX then return standard end
		local alpha = alphabeticSuffixIndex(suffix)
		if alpha == nil then return nil end
		return alpha + NanoNum.HYBRID_STANDARD_MAX_INDEX
	end
	return nil
end
-- Parser internals use a dedicated function frame to stay below Luau's local-register ceiling.
(function()
	local function isSpaceByte(c: number): boolean
		return c == 32 or c == 9 or c == 10 or c == 13
	end
	local function trimRange(text: string, first: number, last: number): (number, number)
		while first <= last and isSpaceByte(byte(text, first)) do first += 1 end
		while last >= first and isSpaceByte(byte(text, last)) do last -= 1 end
		return first, last
	end
	local function rangeEqualsCI(text: string, first: number, last: number, literal: string): boolean
		local n = last - first + 1
		if n ~= #literal then return false end
		for i = 1, n do
			local a = byte(text, first + i - 1)
			local b = byte(literal, i)
			if a >= 65 and a <= 90 then a += 32 end
			if b >= 65 and b <= 90 then b += 32 end
			if a ~= b then return false end
		end
		return true
	end
	local function rangeEquals(text: string, first: number, last: number, literal: string): boolean
		local n = last - first + 1
		if n ~= #literal then return false end
		for i = 1, n do
			if byte(text, first + i - 1) ~= byte(literal, i) then return false end
		end
		return true
	end
	local function parsePlainRange(text: string, first: number, last: number): number?
		if first > last then return nil end
		local negative: boolean = false
		local c = byte(text, first)
		if c == 45 then negative = true; first += 1
		elseif c == 43 then first += 1 end
		if first > last then return nil end
		local sawDigit: boolean = false
		local sawDot: boolean = false
		local grouped: boolean = false
		local groupDigits: number = 0
		for i = first, last do
			c = byte(text, i)
			if c >= 48 and c <= 57 then
				sawDigit = true
				if not sawDot then groupDigits += 1 end
			elseif c == 44 then
				-- Commas are grouping separators, not ignorable characters. Reject 1,2 / 12,34 / 1,234.5,6.
				if sawDot or groupDigits == 0 then return nil end
				if grouped then
					if groupDigits ~= 3 then return nil end
				else
					if groupDigits > 3 then return nil end
					grouped = true
				end
				groupDigits = 0
			elseif c == 46 and not sawDot then
				if grouped and groupDigits ~= 3 then return nil end
				sawDot = true
			else
				return nil
			end
		end
		if not sawDigit then return nil end
		if grouped and not sawDot and groupDigits ~= 3 then return nil end
		local textValue = sub(text, first, last)
		if grouped then textValue = gsub(textValue, ",", "") end
		local parsed = toNumber(textValue)
		if parsed == nil then return nil end
		return negative and -parsed or parsed
	end
	local function parsePositiveIntegerDescriptor(text: string, first: number, last: number): (number?, number?, boolean)
		if first > last then return nil, nil, false end
		local value: number = 0
		local overflow: boolean = false
		local significantDigits: number = 0
		local leading: number = 0
		local leadingDigits: number = 0
		local seenNonZero: boolean = false
		local sawDigit: boolean = false
		local grouped: boolean = false
		local groupDigits: number = 0
		for i = first, last do
			local c = byte(text, i)
			if c >= 48 and c <= 57 then
				local digit = c - 48
				sawDigit = true
				groupDigits += 1
				if digit ~= 0 or seenNonZero then
					seenNonZero = true
					significantDigits += 1
					if leadingDigits < 15 then
						leading = leading * 10 + digit
						leadingDigits += 1
					end
				end
				if not overflow then
					value = value * 10 + digit
					if value == huge then overflow = true end
				end
			elseif c == 44 then
				if groupDigits == 0 then return nil, nil, false end
				if grouped then
					if groupDigits ~= 3 then return nil, nil, false end
				else
					if groupDigits > 3 then return nil, nil, false end
					grouped = true
				end
				groupDigits = 0
			else
				return nil, nil, false
			end
		end
		if not sawDigit or (grouped and groupDigits ~= 3) then return nil, nil, false end
		if not seenNonZero then return 0, -huge, true end
		local lg = log10(leading) + significantDigits - leadingDigits
		if overflow then return nil, lg, true end
		return value, lg, true
	end
	local function suffixRangeIndex(text: string, first: number, last: number, list: {string}, hashMap: {[number]: number}): number?
		if list == STANDARD_SUFFIXES and last == first then
			local c = byte(text, first)
			if c == 75 or c == 107 then return 1 elseif c == 77 or c == 109 then return 2 elseif c == 66 or c == 98 then return 3 elseif c == 84 or c == 116 then return 4 end
		elseif last == first and (byte(text, first) == 75 or byte(text, first) == 107) then return 1 end
		local h = last - first + 1
		for i = first, last do h = (h * 131 + byte(text, i)) % 4294967291 end
		local index = hashMap[h]
		if index ~= nil and rangeEquals(text, first, last, list[index]) then return index end
		return nil
	end
	local function alphabeticRangeIndex(text: string, first: number, last: number): number?
		local length = last - first + 1
		if length < 2 or length > 11 then return nil end
		local n: number = 0
		for i = first, last do
			local c = byte(text, i)
			if c >= 65 and c <= 90 then c += 32 end
			if c < 97 or c > 122 then return nil end
			n = n * 26 + c - 97
		end
		local offset: number = 0
		local power: number = 676
		for _ = 2, length - 1 do offset += power; power *= 26 end
		local index = offset + n + 1
		return index <= SAFE_INTEGER and index or nil
	end
	local function parseCanonicalScalarRange(text: string, first: number, last: number): number?
		first, last = trimRange(text, first, last)
		if first > last then return nil end
		local plain = parsePlainRange(text, first, last)
		if plain ~= nil and plain == plain and plain ~= huge and plain ~= -huge then return plain end
		local direct = toNumber(sub(text, first, last))
		if direct ~= nil and direct == direct and direct ~= huge and direct ~= -huge then return direct end
		return nil
	end
	local function parseDisplayScalarRange(text: string, first: number, last: number, suffixType: string?): number?
		first, last = trimRange(text, first, last)
		if first > last then return nil end
		local plain = parseCanonicalScalarRange(text, first, last)
		if plain ~= nil then return plain end
		local suffixStart: number = 0
		for i = first + 1, last do
			local c: number = byte(text, i)
			if (c >= 65 and c <= 90) or (c >= 97 and c <= 122) then suffixStart = i; break end
		end
		if suffixStart == 0 then return nil end
		local mantissa: number? = parsePlainRange(text, first, suffixStart - 1)
		if mantissa == nil or mantissa ~= mantissa or mantissa == huge or mantissa == -huge then return nil end
		local kind = normalizeSuffixType(suffixType)
		local index
		if kind == "metric" then
			index = suffixRangeIndex(text, suffixStart, last, METRIC_SUFFIXES, METRIC_SUFFIX_HASH)
		elseif kind == "alphabetic" then
			index = alphabeticRangeIndex(text, suffixStart, last)
		else
			index = suffixRangeIndex(text, suffixStart, last, STANDARD_SUFFIXES, STANDARD_SUFFIX_HASH)
			if kind == "hybrid" and index ~= nil and index > NanoNum.HYBRID_STANDARD_MAX_INDEX then index = nil end
			if index == nil and (kind == "extended" or kind == "hybrid") then
				local alpha: number? = alphabeticRangeIndex(text, suffixStart, last)
				if alpha ~= nil then
					index = alpha + (kind == "hybrid" and NanoNum.HYBRID_STANDARD_MAX_INDEX or NanoNum.STANDARD_SUFFIX_MAX_INDEX)
					if kind == "extended" and index >= 1000 then index = nil end
				end
			end
		end
		if index == nil then return nil end
		local exponent = index * 3
		if exponent > 308 then return nil end
		local result = mantissa * 10 ^ exponent
		if result ~= result or result == huge or result == -huge then return nil end
		return result
	end
	-- Returns mode 0=direct layer count, 1=log10(layer), 2=log10(log10(layer)).
	local function parseLayerCountRange(text: string, first: number, last: number): (number?, number?, boolean)
		first, last = trimRange(text, first, last)
		if first > last then return nil, nil, false end
		local direct: number? = parsePlainRange(text, first, last)
		if direct ~= nil and direct == direct and direct ~= huge and direct ~= -huge and direct >= 0 then return 0, direct, true end
		local ePos: number = 0
		for i = first + 1, last do
			local c: number = byte(text, i)
			if c == 101 or c == 69 then ePos = i; break end
		end
		if ePos == 0 then return nil, nil, false end
		local mantissa: number? = parsePlainRange(text, first, ePos - 1)
		if mantissa == nil or mantissa <= 0 or mantissa == huge then return nil, nil, false end
		local expFirst: number = ePos + 1
		if expFirst > last then return nil, nil, false end
		-- Nested scientific layer counts such as 1e1e3000 promote directly to hyper-layer.
		if expFirst + 1 <= last and byte(text, expFirst) == 49 and (byte(text, expFirst + 1) == 101 or byte(text, expFirst + 1) == 69) then
			local nested, _, valid = parsePositiveIntegerDescriptor(text, expFirst + 2, last)
			if valid and nested ~= nil then return 2, clamp(nested, 0, NanoNum.MAX_LAYER_LOG10_LOG10), true end
		end
		local exponentNegative: boolean = false
		local c: number = byte(text, expFirst)
		if c == 45 then exponentNegative = true; expFirst += 1
		elseif c == 43 then expFirst += 1 end
		if exponentNegative then return nil, nil, false end
		local exponent, exponentLog10, valid = parsePositiveIntegerDescriptor(text, expFirst, last)
		if not valid then return nil, nil, false end
		if exponent ~= nil then
			local layerLog10: number = exponent + log10(mantissa)
			if layerLog10 <= NanoNum.MAX_LAYER_LOG10 then return 1, max(0, layerLog10), true end
			return 2, min(log10(layerLog10), NanoNum.MAX_LAYER_LOG10_LOG10), true
		end
		if exponentLog10 == nil or exponentLog10 ~= exponentLog10 then return nil, nil, false end
		return 2, min(max(exponentLog10, 0), NanoNum.MAX_LAYER_LOG10_LOG10), true
	end
	local parseStringRange: (string, number, number, SuffixName?, number) -> buffer
	local function finishParsed(result: buffer, negative: boolean, reciprocal: boolean): buffer
		if reciprocal then result = NanoNum.reciprocal(result) end
		if negative then result = NanoNum.neg(result) end
		return result
	end
	parseStringRange = function(text: string, first: number, last: number, suffixType: SuffixName?, nesting: number): buffer
		if nesting>64 then return makeSpecial(SPECIAL_NAN) end
		first, last = trimRange(text, first, last)
		if first > last then return makeSpecial(SPECIAL_NAN) end
		local negative: boolean = false
		local reciprocal: boolean = false
		local c: number = byte(text, first)
		if c == 45 then negative = true; first += 1
		elseif c == 43 then first += 1 end
		if first > last then return makeSpecial(SPECIAL_NAN) end
		if first + 1 <= last and byte(text, first) == 49 and byte(text, first + 1) == 47 then
			reciprocal = true
			first += 2
			if first > last then return makeSpecial(SPECIAL_NAN) end
		end
		first, last = trimRange(text, first, last)
		if first > last then return makeSpecial(SPECIAL_NAN) end
		-- One sign is consumed above. A second sign here is malformed input, not another negation.
		c = byte(text, first)
		if c == 43 or c == 45 then return makeSpecial(SPECIAL_NAN) end
		if rangeEqualsCI(text, first, last, "nan") then return makeSpecial(SPECIAL_NAN) end
		if rangeEqualsCI(text, first, last, "inf") or rangeEqualsCI(text, first, last, "infinity") then
			local result: buffer = makeSpecial(SPECIAL_POS_INF)
			return finishParsed(result, negative, reciprocal)
		end
		-- NanoNum EN extensions preserve values whose EN layer cannot fit in a Lua number.
		local extensionMode: number = 0
		local extensionFirst: number = 0
		if first + 4 <= last and (byte(text, first) == 69 or byte(text, first) == 101) and (byte(text, first + 1) == 78 or byte(text, first + 1) == 110) and (byte(text, first + 2) == 76 or byte(text, first + 2) == 108) then
			if (byte(text, first + 3) == 76 or byte(text, first + 3) == 108) and byte(text, first + 4) == 59 then extensionMode = 2; extensionFirst = first + 5
			elseif byte(text, first + 3) == 59 then extensionMode = 1; extensionFirst = first + 4 end
		end
		if extensionMode ~= 0 and extensionFirst <= last then
			local semi: number = 0
			for i = extensionFirst, last do if byte(text, i) == 59 then if semi ~= 0 then semi = -1; break end; semi = i end end
			if semi > extensionFirst and semi < last then
				local descriptor: number? = parseCanonicalScalarRange(text, extensionFirst, semi - 1)
				local top: number? = parseCanonicalScalarRange(text, semi + 1, last)
				if descriptor ~= nil and top ~= nil and descriptor >= 0 then
					local result = extensionMode == 1 and NanoNum.fromLayerLog10(descriptor, abs(top), false, top < 0) or NanoNum.fromLayerLog10Log10(descriptor, abs(top), false, top < 0)
					return finishParsed(result, negative, reciprocal)
				end
			end
		end
		-- EternityNum canonical serialization: layer;exponent (for example 2;20 or -0;5).
		local semi: number = 0
		for i = first, last do if byte(text, i) == 59 then if semi ~= 0 then semi = -1; break end; semi = i end end
		if semi > first and semi < last then
			local layer: number? = parseCanonicalScalarRange(text, first, semi - 1)
			local top: number? = parseCanonicalScalarRange(text, semi + 1, last)
			if layer ~= nil and top ~= nil and layer >= 0 and layer == floor(layer) then
				local result
				if layer == 0 then result = NanoNum.fromNumber(top)
				elseif layer == 1 then result = NanoNum.fromLog10(top)
				else result = NanoNum.fromLayer(layer, abs(top), false, top < 0) end
				return finishParsed(result, negative, reciprocal)
			end
		end
		-- 10^(...) recursive power syntax. No substring is allocated: only the index range changes.
		if first + 2 <= last and byte(text, first) == 49 and byte(text, first + 1) == 48 then
			local p: number = first + 2
			while p <= last and isSpaceByte(byte(text, p)) do p += 1 end
			if p <= last and byte(text, p) == 94 then
				p += 1
				while p <= last and isSpaceByte(byte(text, p)) do p += 1 end
				local exponentFirst, exponentLast = p, last
				if p <= last and byte(text, p) == 40 and byte(text, last) == 41 then
					local depth: number = 0
					local wraps: boolean = true
					for i = p, last do
						local ch: number = byte(text, i)
						if ch == 40 then depth += 1
						elseif ch == 41 then
							depth -= 1
							if depth < 0 or (depth == 0 and i < last) then wraps = false; break end
						end
					end
					if wraps and depth == 0 then exponentFirst = p + 1; exponentLast = last - 1 end
				end
				if exponentFirst <= exponentLast then
					local exponentValue: buffer = parseStringRange(text, exponentFirst, exponentLast, suffixType,nesting+1)
					return finishParsed(NanoNum.pow10(exponentValue), negative, reciprocal)
				end
			end
		end
		c = byte(text, first)
		if c == 108 or c == 76 then
			local p: number = first + 1
			while p <= last and isSpaceByte(byte(text, p)) do p += 1 end
			-- Legacy explicit L(10^x) top remains readable.
			if p <= last and byte(text, p) == 40 then
				local close: number = p + 1
				local depth: number = 1
				while close <= last and depth > 0 do
					local ch: number = byte(text, close)
					if ch == 40 then depth += 1 elseif ch == 41 then depth -= 1 end
					close += 1
				end
				if depth == 0 then
					local insideFirst: number = p + 1
					local insideLast: number = close - 2
					local q: number = insideFirst
					if q + 2 <= insideLast and byte(text, q) == 49 and byte(text, q + 1) == 48 and byte(text, q + 2) == 94 then
						q += 3
						if q <= insideLast and byte(text, q) == 40 and byte(text, insideLast) == 41 then q += 1; insideLast -= 1 end
						local layerExponent: number? = parseDisplayScalarRange(text, q, insideLast, suffixType)
						local topFirst: number = close
						while topFirst <= last and isSpaceByte(byte(text, topFirst)) do topFirst += 1 end
						local top: number? = parseDisplayScalarRange(text, topFirst, last, suffixType)
						if layerExponent ~= nil and top ~= nil then return finishParsed(NanoNum.fromLayerLog10(layerExponent, top), negative, reciprocal) end
					end
				end
			end
			local tokenFirst: number = p
			while p <= last and not isSpaceByte(byte(text, p)) do p += 1 end
			local tokenLast: number = p - 1
			while p <= last and isSpaceByte(byte(text, p)) do p += 1 end
			if tokenFirst <= tokenLast then
				if p <= last then
					local top: number? = parseDisplayScalarRange(text, p, last, suffixType)
					if top ~= nil then
						local firstCode: number = byte(text, tokenFirst)
						local secondCode: number = tokenFirst + 1 <= tokenLast and byte(text, tokenFirst + 1) or 0
						if (firstCode == 101 or firstCode == 69) and (secondCode == 101 or secondCode == 69) then
							local descriptor: number? = parseDisplayScalarRange(text, tokenFirst + 2, tokenLast, suffixType)
							if descriptor ~= nil and descriptor >= 0 then return finishParsed(NanoNum.fromLayerLog10Log10(descriptor, top), negative, reciprocal) end
						elseif firstCode == 101 or firstCode == 69 then
							local descriptor: number? = parseDisplayScalarRange(text, tokenFirst + 1, tokenLast, suffixType)
							if descriptor ~= nil and descriptor >= 0 then return finishParsed(NanoNum.fromLayerLog10(descriptor, top), negative, reciprocal) end
						else
							local layer: number? = parseDisplayScalarRange(text, tokenFirst, tokenLast, suffixType)
							if layer ~= nil and layer >= 0 then return finishParsed(NanoNum.fromLayer(layer, top), negative, reciprocal) end
							local mode, descriptor, valid = parseLayerCountRange(text, tokenFirst, tokenLast)
							if valid and descriptor ~= nil then
								if mode == 2 then return finishParsed(NanoNum.fromLayerLog10Log10(descriptor, top), negative, reciprocal) end
								if mode == 1 then return finishParsed(NanoNum.fromLayerLog10(descriptor, top), negative, reciprocal) end
								return finishParsed(NanoNum.fromLayer(descriptor, top), negative, reciprocal)
							end
						end
					end
					-- Read legacy v2.1.0-v2.1.2 top-first L<top> E<descriptor> / EE<descriptor> strings.
					local legacyTop: number? = parseDisplayScalarRange(text, tokenFirst, tokenLast, suffixType)
					if legacyTop ~= nil then
						local firstDepth: number = byte(text, p)
						local secondDepth: number = p + 1 <= last and byte(text, p + 1) or 0
						if (firstDepth == 101 or firstDepth == 69) and (secondDepth == 101 or secondDepth == 69) then
							local descriptor: number? = parseDisplayScalarRange(text, p + 2, last, suffixType)
							if descriptor ~= nil then return finishParsed(NanoNum.fromLayerLog10Log10(descriptor, legacyTop), negative, reciprocal) end
						elseif firstDepth == 101 or firstDepth == 69 then
							local descriptor: number? = parseDisplayScalarRange(text, p + 1, last, suffixType)
							if descriptor ~= nil then return finishParsed(NanoNum.fromLayerLog10(descriptor, legacyTop), negative, reciprocal) end
						end
					end
				else
					-- Legacy shorthand L<top> remains readable as layer 2, but is never emitted.
					local legacyTop: number? = parseDisplayScalarRange(text, tokenFirst, tokenLast, suffixType)
					if legacyTop ~= nil then return finishParsed(NanoNum.fromLayer(2, legacyTop), negative, reciprocal) end
				end
			end
		end
		-- EternityNum clean layer notation: E(layer)top.
		if (c == 101 or c == 69) and first + 3 <= last and byte(text, first + 1) == 40 then
			local close: number = first + 2
			while close <= last and byte(text, close) ~= 41 do close += 1 end
			if close < last then
				local layer: number? = parsePlainRange(text, first + 2, close - 1)
				local top: number? = parsePlainRange(text, close + 1, last)
				if layer ~= nil and top ~= nil and layer >= 1 and layer == floor(layer) then
					return finishParsed(NanoNum.fromLayer(layer, abs(top), false, top < 0), negative, reciprocal)
				end
			end
		end
		-- E/EE/EEE parser. E3k -> 10^3000, EE3k -> 10^(10^3000).
		if c == 101 or c == 69 then
			local p: number = first
			local repeated: number = 0
			while p <= last and (byte(text, p) == 101 or byte(text, p) == 69) do repeated += 1; p += 1 end
			if repeated == 1 and p <= last and byte(text, p) == 94 then
				p += 1
				local tokenFirst: number = p
				while p <= last and not isSpaceByte(byte(text, p)) do p += 1 end
				local tokenLast: number = p - 1
				while p <= last and isSpaceByte(byte(text, p)) do p += 1 end
				if tokenFirst <= tokenLast and p <= last then
					local mode, descriptor, valid = parseLayerCountRange(text, tokenFirst, tokenLast)
					local top: number? = parseDisplayScalarRange(text, p, last, suffixType)
					if valid and descriptor ~= nil and top ~= nil then
						if mode == 2 then return finishParsed(NanoNum.fromLayerLog10Log10(descriptor, top), negative, reciprocal) end
						if mode == 1 then return finishParsed(NanoNum.fromLayerLog10(descriptor, top), negative, reciprocal) end
						return finishParsed(NanoNum.fromLayer(descriptor, top), negative, reciprocal)
					end
				end
			end
			if repeated > 0 and p <= last then
				local seed: buffer = parseStringRange(text, p, last, suffixType,nesting+1)
				local result = NanoNum.iteratedExp10(seed, repeated)
				return finishParsed(result, negative, reciprocal)
			end
		end
		-- Scientific decimal path. The exponent is scanned in-place and can promote into layer space.
		local ePos: number = 0
		for i = first + 1, last do
			local ch: number = byte(text, i)
			if ch == 101 or ch == 69 then ePos = i; break end
			if (ch >= 65 and ch <= 90) or (ch >= 97 and ch <= 122) then break end
		end
		if ePos > first and ePos < last then
			local mantissa: number? = parsePlainRange(text, first, ePos - 1)
			if mantissa ~= nil and mantissa == mantissa and mantissa ~= huge and mantissa ~= -huge then
				local expFirst: number = ePos + 1
				local exponentNegative: boolean = false
				local ch: number = byte(text, expFirst)
				if ch == 45 then exponentNegative = true; expFirst += 1 elseif ch == 43 then expFirst += 1 end
				-- Never accept a second exponent sign: 1e--3 / 1e+-3 must be NaN, not a different value.
				local exponentSignValid: boolean = expFirst <= last and byte(text, expFirst) ~= 43 and byte(text, expFirst) ~= 45
				if exponentSignValid then
					-- Grouped/fractional E exponents are valid display input too:
					-- 1.23E3,000.03 round-trips through fromString.
					local directExponent: number? = parsePlainRange(text, expFirst, last)
					if directExponent ~= nil and directExponent == directExponent and directExponent ~= huge and directExponent ~= -huge then
						if mantissa == 0 then return finishParsed(NanoNum.fromNumber(0), negative, reciprocal) end
						if exponentNegative then directExponent = -directExponent end
						local totalLog: number = directExponent + log10(abs(mantissa))
						local result = NanoNum.fromLog10(totalLog, mantissa < 0)
						return finishParsed(result, negative, reciprocal)
					end
					local exponent, exponentLog10, valid = parsePositiveIntegerDescriptor(text, expFirst, last)
					if valid then
						if mantissa == 0 then return finishParsed(NanoNum.fromNumber(0), negative, reciprocal) end
						if exponent ~= nil then
							if exponentNegative then exponent = -exponent end
							local totalLog: number = exponent + log10(abs(mantissa))
							local result = NanoNum.fromLog10(totalLog, mantissa < 0)
							return finishParsed(result, negative, reciprocal)
						end
						if exponentLog10 ~= nil then
							local result = NanoNum.fromLayer(2, exponentLog10, mantissa < 0, exponentNegative)
							return finishParsed(result, negative, reciprocal)
						end
					end
				end
			end
		end
		local plain: number? = parsePlainRange(text, first, last)
		if plain ~= nil and plain == plain and plain ~= huge and plain ~= -huge then return finishParsed(NanoNum.fromNumber(plain), negative, reciprocal) end
		-- Suffix path, also range-based: no substring allocation.
		local suffixStart: number = 0
		for i = first + 1, last do
			local ch: number = byte(text, i)
			if (ch >= 65 and ch <= 90) or (ch >= 97 and ch <= 122) then suffixStart = i; break end
		end
		if suffixStart > first then
			local mantissa: number? = parsePlainRange(text, first, suffixStart - 1)
			if mantissa ~= nil and mantissa > 0 and mantissa ~= huge then
				local kind = normalizeSuffixType(suffixType)
				if kind ~= "scientific" and kind ~= "engineering" and kind ~= "exponent" and kind ~= "roman" and kind ~= "romanextended" then
					local index
					if kind == "metric" then index = suffixRangeIndex(text, suffixStart, last, METRIC_SUFFIXES, METRIC_SUFFIX_HASH)
					elseif kind == "alphabetic" then index = alphabeticRangeIndex(text, suffixStart, last)
					else
						index = suffixRangeIndex(text, suffixStart, last, STANDARD_SUFFIXES, STANDARD_SUFFIX_HASH)
						if kind == "hybrid" and index ~= nil and index > NanoNum.HYBRID_STANDARD_MAX_INDEX then index = nil end
						if index == nil and (kind == "extended" or kind == "hybrid") then
							local alpha: number? = alphabeticRangeIndex(text, suffixStart, last)
							if alpha ~= nil then
								index = alpha + (kind == "hybrid" and NanoNum.HYBRID_STANDARD_MAX_INDEX or NanoNum.STANDARD_SUFFIX_MAX_INDEX)
								if kind == "extended" and index >= 1000 then index = nil end
							end
						end
					end
					if index ~= nil then
						local result = NanoNum.fromLog10(log10(mantissa) + index * 3)
						return finishParsed(result, negative, reciprocal)
					end
				end
			end
		end
		return makeSpecial(SPECIAL_NAN)
	end

	function NanoNum.fromString(value: string, suffixType: SuffixName?): buffer
		local direct: number?=toNumber(value)
		if direct and abs(direct)<huge and (direct~=0 or not find(value,"[eE]")) then return encodeNumber(direct) end
		return parseStringRange(value,1,#value,suffixType,0)
	end
end)()
-- Display-only precision sidecar. Existing format-6 buffer bytes are unchanged.
-- Weak keys avoid retaining buffers after callers release them.
local COMPACT_DISPLAY = setmetatable({} :: {[buffer]: {mantissa: string, exponent: string, negative: boolean}}, {__mode = "k"})
local legacyFromString = NanoNum.fromString
local function parseNonNative(value: string, suffixType: SuffixName?, direct: number?): buffer
	-- Round decimal suffixes once, after applying the power of ten.
	local size: number = #value
	if direct == nil and size >= 2 and size <= 32 and byte(value,size) >= 65 and (suffixType or NanoNum.DEFAULT_SUFFIX_TYPE) == "standard" then
		local tail: number = bit32.bor(byte(value, size), 32)
		local index: number = if tail == 107 then 1 elseif tail == 109 then 2 elseif tail == 98 then 3 elseif tail == 116 then 4 else 0
		if index ~= 0 then
			local start: number = byte(value, 1)
			local pos: number = if start == 45 or start == 43 then 2 else 1
			local dot: boolean = false
			while pos < size do
				local ch: number = byte(value, pos)
				if ch == 46 and not dot then dot = true
				elseif ch < 48 or ch > 57 then break end
				pos += 1
			end
			if pos == size then
				local m: number?=toNumber(sub(value,1,size-1).."e"..tostring(index*3))
				if m then return encodeNumber(m) end
			end
		end
	end

	-- Exact decimal exponents with >15 digits are kept as source text for display.
	-- Split at literal separators before validating. Adjacent optional digit
	-- runs previously backtracked quadratically on long malformed inputs.
	local function decimal(part: string): boolean
		return find(part,"^[+-]?%d+$")~=nil or find(part,"^[+-]?%d+%.%d*$")~=nil
	end
	local mark: number?=find(value,"[eE]")
	if not mark then return legacyFromString(value,suffixType) end
	local mant,exp=sub(value,1,mark-1),sub(value,mark+1)
	if not decimal(mant) then return legacyFromString(value,suffixType) end
	if find(exp,"^[+-]?%d+$") then
		local coefficient: number? = tonumber(mant)
		local exponentValue: number? = tonumber(exp)
		if coefficient and exponentValue and exponentValue>308 and exponentValue<=1e14 and #exp<=15 and #mant<=16 and abs(coefficient)>=10 and not find(mant,".",1,true) then
			local sign: number=byte(mant,1)
			if #mant<=15 or sign==43 or sign==45 then return makeLog(exponentValue+log10(abs(coefficient)),sign==45) end
		end
		local magnitude: number = if coefficient then math.abs(coefficient) else 0
		-- Scientific buffers encode a logarithmic coordinate, which is not able to
		-- reconstruct the input coefficient exactly for e.g. 2e1053. A weak-key
		-- sidecar preserves the text only for direct formatting of parsed values.
		-- Computed results never inherit this sidecar; arithmetic stays approximate.
		local preserve: boolean = #exp >= 16 or (exponentValue ~= nil and exponentValue == exponentValue
			and (exponentValue > 308 or exponentValue < -324) and magnitude >= 1 and magnitude < 10 and magnitude ~= 1)
		if preserve then
			local out = legacyFromString(value, suffixType)
			if coefficient ~= nil and coefficient ~= 0 and NanoNum.isValid(out) then
				COMPACT_DISPLAY[out] = {mantissa = mant, exponent = exp, negative = string.byte(mant, 1) == 45}
			end
			return out
		end
		return legacyFromString(value, suffixType)
	end
	-- Accept compressed scientific input, e.g. 2e1.5e32, using approximate
	-- exponent arithmetic; metadata preserves the original display coefficient.
	local cm: string=mant
	local ce,power=string.match(exp,"^([^eE]+)[eE]%+?(%d+)$")
	if ce and power and decimal(ce) then
		local m, c, pow = tonumber(cm), tonumber(ce), tonumber(power)
		if m ~= nil and c ~= nil and pow ~= nil and m ~= 0 and c > 0 and pow <= 307 then
			local exponent: number = c * 10 ^ pow
			if exponent < math.huge then
				local out = NanoNum.fromLog10(exponent + math.log10(math.abs(m)), m < 0)
				COMPACT_DISPLAY[out] = {mantissa = cm, exponent = ce .. "e" .. power, negative = m < 0}
				return out
			end
		end
	end
	return legacyFromString(value, suffixType)
end
-- Probe for repetition before caching. One-pass imports stay on the
-- scanner. Cache immutable bytes only and clear in batches to avoid churn.
do
	local encoded: {[string]: string}={}
	local probe: string=""
	local countdown,size=0,0
	local hits,misses,evictions,stale=0,0,0,0
	function NanoNum.clearParseCache()
		table.clear(encoded)
		probe,countdown,size="",0,0
		hits,misses,evictions,stale=0,0,0,0
	end
	function NanoNum.parseCacheInfo(): (number,number,number,number)
		return size,hits,misses,evictions
	end
	local function parseString(value: string, suffixType: SuffixName?): buffer
		if #value>65536 then return makeSpecial(SPECIAL_NAN) end
		if size==0 and countdown>0 and value~=probe then
			countdown-=1
		elseif suffixType==nil and #value<=16 and NanoNum.DEFAULT_SUFFIX_TYPE=="standard" then
			if size>0 then
				local hit: string=encoded[value]
				if hit then hits+=1; stale=0; return buffer.fromstring(hit) end
			end
			misses+=1
			if size>=512 then
				-- Isolated misses leave the working set intact. Relearn on a sustained change.
				stale+=1
				if stale<64 then return parseString(value,"standard") end
				stale=0
				evictions+=1
				table.clear(encoded)
				size,countdown=0,0
			end
			if size==0 and countdown==0 then
				probe=value
				countdown=1024
			else
				-- Explicit mode bypasses this branch on the single nested call.
				local result: buffer=parseString(value,"standard")
				if not COMPACT_DISPLAY[result] then
					encoded[value]=buffer.tostring(result)
					size+=1
				elseif size==0 then countdown=0 end
				return result
			end
		end
		-- Parse ungrouped short integer coefficients directly. Preserve metadata-sensitive cases.
		local n: number=#value
		-- Up to 15 digits fit in binary64. A single division rounds the decimal.
		if n>0 and n<=16 then
			local m,dot=0,0
			local pos=1
			while pos<=n do
				local ch=string.byte(value,pos)
				if ch>=48 and ch<=57 then m=m*10+(ch-48)
				elseif ch==46 and dot==0 then dot=pos
				else break end
				pos+=1
			end
			if pos>n then
				if dot==0 and n<=15 then
					if m<128 then
						local out=buffer.create(1)
						buffer.writeu8(out,0,m*2)
						return out
					elseif m<32768 then
						local out=buffer.create(3)
						buffer.writeu8(out,0,3+(32-bit32.countlz(m))*16)
						buffer.writeu16(out,1,m*2)
						return out
					end
					return encodeInteger(m,false)
				elseif dot>0 and n>1 and n-dot<=12 then
					local v=m/POW10_DECIMAL[n-dot+1]
					if v==math.floor(v) then return encodeNumber(v) end
					local out=buffer.create(9)
					buffer.writeu8(out,0,255)
					buffer.writef64(out,1,v)
					return out
				end
			elseif pos>1 and dot==0 and m>0 then
				local tail=bit32.bor(string.byte(value,pos),32)
				if tail==101 and n-pos==2 then
					local a,b=string.byte(value,pos+1)-48,string.byte(value,n)-48
					if a>=0 and a<=2 and b>=0 and b<=9 and a*10+b<=22 then
						local v=m*POW10_DECIMAL[a*10+b+1]
						if v<=SAFE_INTEGER then return encodeNumber(v) end
						local out=buffer.create(9)
						buffer.writeu8(out,0,255)
						buffer.writef64(out,1,v)
						return out
					end
				elseif tail==101 and n-pos==3 and m>=10 then
					local a,b,c=string.byte(value,pos+1)-48,string.byte(value,pos+2)-48,string.byte(value,n)-48
					if a>=3 and a<=9 and b>=0 and b<=9 and c>=0 and c<=9 then
						local power=a*100+b*10+c
						if power>308 then return makeLog(power+log10(m),false) end
					end
				elseif tail==101 and n-pos>=3 and (m==1 or m>=10) then
					local first=pos+1
					if string.byte(value,first)==43 then first+=1 end
					local power=0
					local valid=true
					for i=first,n do
						local d=string.byte(value,i)-48
						if d<0 or d>9 then valid=false;break end
						power=power*10+d
					end
					if valid and power>308 and power<=1e14 and pos<=16 then
						return makeLog(if m==1 then power else power+log10(m),false)
					end
				elseif pos==n and (suffixType or NanoNum.DEFAULT_SUFFIX_TYPE)=="standard" then
					local factor=if tail==107 then 1000 elseif tail==109 then 1e6 elseif tail==98 then 1e9 elseif tail==116 then 1e12 else 0
					if factor>0 then
						local v=m*factor
						if v>=2147483648 and v<17179869184 then
							local high=math.floor(v*(1/262144))
							local data=buffer.create(6)
							buffer.writeu32(data,0,3+(18-bit32.countlz(high))*512+(v-high*262144)*16384)
							buffer.writeu16(data,4,high)
							return data
						end
						if v<=SAFE_INTEGER then return encodeInteger(v,false) end
						return encodeNumber(v)
					end
				end
			end
		end
		if find(value,"\0",1,true) then return makeSpecial(SPECIAL_NAN) end
		-- The native parser handles signs, long mantissas and uncommon shapes.
		local direct=toNumber(value)
		if n>308 and (direct==0 or (direct and abs(direct)==huge)) then
			-- Normalize long decimal literals before converting their leading digits.
			local mark=find(value,"[eE]")
			local coeff=if mark then sub(value,1,mark-1) else value
			local shift=if mark then tonumber(sub(value,mark+1)) else 0
			if shift and abs(shift)<huge and (find(coeff,"^[+-]?%d+$") or find(coeff,"^[+-]?%d*%.%d*$")) then
				local unsigned=gsub(coeff,"^[+-]","")
				local dot=find(unsigned,".",1,true) or (#unsigned+1)
				local digits=gsub(unsigned,"%.","")
				local pos=find(digits,"[1-9]")
				if not pos then return encodeNumber(0) end
				local lead=tonumber(sub(digits,pos,pos).."."..sub(digits,pos+1,pos+17)) :: number
				return NanoNum.fromLog10((dot-1-pos)+shift+log10(lead),byte(value,1)==45)
			end
		end
		if direct and math.abs(direct)<huge and ((direct~=0 and n<17) or not find(value,"[eE]")) then
			return encodeNumber(direct)
		end
		return parseNonNative(value, suffixType, direct)
	end
	NanoNum.fromString=parseString
end
local function trimText(value: string): string
	local first: number = 1
	local last = #value
	while first <= last do
		local c = byte(value, first)
		if c ~= 32 and c ~= 9 and c ~= 10 and c ~= 13 then break end
		first += 1
	end
	while last >= first do
		local c = byte(value, last)
		if c ~= 32 and c ~= 9 and c ~= 10 and c ~= 13 then break end
		last -= 1
	end
	if first == 1 and last == #value then return value end
	if first > last then return "" end
	return sub(value, first, last)
end
local function validStructuralScalar(value: number,mode: number): boolean
	if value>1e308 then return false end
	if mode==1 then return value>=2 and value==floor(value) end
	if mode==2 then return value>=LOG10_2 end
	return true
end
local function scalarEndChecked(data: buffer, bitOffset: number, limit: number, structuralMode: number?): number?
	if bitOffset < 0 or bitOffset + 1 > limit then return nil end
	local headerBits: number = min(7, limit - bitOffset)
	local header: number = bufferReadBits(data, bitOffset, headerBits)
	if band(header, 1) == 0 then
		if headerBits < 7 then return nil end
		if header == SCALAR_F64_SENTINEL then
			local nextBit = bitOffset + 71
			if nextBit > limit then return nil end
			local payloadOffset = bitOffset + 7
			local value
			if band(payloadOffset, 7) == 0 then value = bufferReadF64(data, payloadOffset / 8)
			else
				local temp = codecScratch
				bufferWriteBits(temp, 0, 32, bufferReadBits(data, payloadOffset, 32))
				bufferWriteBits(temp, 32, 32, bufferReadBits(data, payloadOffset + 32, 32))
				value = bufferReadF64(temp, 0)
			end
			if value~=value or value<0 or value==huge or (structuralMode~=nil and not validStructuralScalar(value,structuralMode)) then return nil end
			return nextBit
		end
		local n: number = floor(header / 2)
		if n > 53 then return nil end
		local nextBit=bitOffset+7+n
		if nextBit>limit then return nil end
		if structuralMode==1 or structuralMode==2 then
			local value=readUIntExactAtFast(data,bitOffset+7,n)
			if not validStructuralScalar(value,structuralMode :: number) then return nil end
		end
		return nextBit
	end
	local nextBit = bitOffset + SCALAR_APPROX_BITS
	if nextBit > limit then return nil end
	local expCode: number = floor(bufferReadBits(data, bitOffset, 11) / 2)
	if expCode > SCALAR_EXP_MAX + SCALAR_EXP_BIAS then return nil end
	if expCode == SCALAR_EXP_MAX + SCALAR_EXP_BIAS then
		local mant = decodeMantissa(bufferReadBits(data, bitOffset + 11, SCALAR_MANT_BITS), SCALAR_MANT_MAX)
		if mant * 1e308 == huge then return nil end
	end
	if structuralMode~=nil then
		local value=readScalarAtFast(data,bitOffset)
		if not validStructuralScalar(value,structuralMode) then return nil end
	end
	return nextBit
end
local function recordEndChecked(data: buffer, bitOffset: number, limit: number?): number?
	local physicalLimit = bufferLen(data) * 8
	local endLimit = limit or physicalLimit
	if endLimit > physicalLimit or bitOffset < 0 or bitOffset + 6 > endLimit then return nil end
	local raw: number = bufferReadBits(data, bitOffset, 6)
	if band(raw, 1) == 0 or band(raw, 3) == 1 then
		local nextBit = bitOffset + 8
		return nextBit <= endLimit and nextBit or nil
	end
	if band(raw, 7) == 3 then
		if bitOffset + 9 > endLimit then return nil end
		local header9: number = bufferReadBits(data, bitOffset, 9)
		local n: number = floor(header9 / 16)
		local headerEnd = bitOffset + 9
		if n == 0 then
			if bitOffset + 14 > endLimit then return nil end
			local header14: number = bufferReadBits(data, bitOffset, 14)
			n = 32 + floor(header14 / 512)
			headerEnd = bitOffset + 14
			if n > MAX_INTEGER_MODE_BITS then return nil end
		end
		local nextBit = headerEnd + n
		return nextBit <= endLimit and nextBit or nil
	end
	if bitOffset + 8 <= endLimit then
		local first8: number = bufferReadBits(data, bitOffset, 8)
		if band(first8, 31) == HYPER_LAYER_PREFIX and band(first8, 128) == 0 then
			local topStart = scalarEndChecked(data, bitOffset+8, endLimit,3)
			if topStart==nil then return nil end
			return scalarEndChecked(data,topStart :: number,endLimit,3)
		end
	end
	if band(raw, 15) == 7 then return nil end
	if band(raw, 31) == 15 then
		if isExactLogAt(data, bitOffset, endLimit) then
			local nextBit = bitOffset + EXACT_LOG_BITS
			if nextBit > endLimit then return nil end
			local magnitude = readExactLogMagnitudeAt(data, bitOffset)
			if magnitude ~= magnitude or magnitude < 0 or magnitude == huge then return nil end
			return nextBit
		end
		return scalarEndChecked(data, bitOffset + 7, endLimit)
	end
	if band(raw, 63) == 31 then
		local fieldStart = bitOffset + 8
		if fieldStart + 1 > endLimit then return nil end
		local topStart: number?
		if bufferReadBits(data, fieldStart, 1) == 0 then
			topStart = fieldStart + 6
			if (topStart :: number) > endLimit then return nil end
		else
			if fieldStart + 2 > endLimit then return nil end
			local mode=if bufferReadBits(data,fieldStart+1,1)==0 then 1 else 2
			topStart=scalarEndChecked(data,fieldStart+2,endLimit,mode)
			if topStart==nil then return nil end
		end
		return scalarEndChecked(data,topStart :: number,endLimit,3)
	end
	if bitOffset+8>endLimit then return nil end
	local special: number = bufferReadBits(data, bitOffset + 6, 2)
	local nextBit = bitOffset + (special == SPECIAL_RESERVED and EXACT_F64_BITS or 8)
	if special==SPECIAL_RESERVED and nextBit<=endLimit then
		local x=readExactF64At(data,bitOffset)
		if not (abs(x)<huge) then return nil end
	end
	return nextBit <= endLimit and nextBit or nil
end
local function decodeAt(data: buffer, bitOffset: number): (DecodedValue, number)
	local totalBits = bufferLen(data) * 8
	if bitOffset < 0 or bitOffset + 6 > totalBits then error("NanoNum: truncated record") end
	local raw: number = bufferReadBits(data, bitOffset, 6)
	if band(raw, 1) == 0 then
		local nextBit = bitOffset + 8
		if nextBit > totalBits then error("NanoNum: truncated tiny") end
		return {Kind = "Integer", Value = bufferReadBits(data, bitOffset + 1, 7), Negative = false} :: DecodedInteger, nextBit
	end
	if band(raw, 3) == 1 then
		local nextBit = bitOffset + 8
		if nextBit > totalBits then error("NanoNum: truncated negative small") end
		return {Kind = "Integer", Value = -(bufferReadBits(data, bitOffset + 2, 6) + 1), Negative = true} :: DecodedInteger, nextBit
	end
	if band(raw, 7) == 3 then
		local negative = bufferReadBits(data, bitOffset + 3, 1) == 1
		local n: number = bufferReadBits(data, bitOffset + 4, INTEGER_LEN_BITS)
		local payloadOffset = bitOffset + 9
		if n == 0 then
			n = 32 + bufferReadBits(data, payloadOffset, 5)
			payloadOffset += 5
		end
		if n > MAX_INTEGER_MODE_BITS then error("NanoNum: invalid integer length") end
		local nextBit = payloadOffset + n
		if nextBit > totalBits then error("NanoNum: truncated integer") end
		local magnitude = readUIntExactAtFast(data, payloadOffset, n)
		return {Kind = "Integer", Value = negative and -magnitude or magnitude, Negative = negative} :: DecodedInteger, nextBit
	end
	if bitOffset + 8 <= totalBits then
		local first8: number = bufferReadBits(data, bitOffset, 8)
		if band(first8, 31) == HYPER_LAYER_PREFIX and band(first8, 128) == 0 then
			local negative = band(first8, 32) ~= 0
			local reciprocal = band(first8, 64) ~= 0
			local layerLog10Log10, topOffset = readScalarAtFast(data, bitOffset + 8)
			local top, nextBit = readScalarAtFast(data, topOffset)
			return {
				Kind = "Layer",
				Negative = negative,
				Reciprocal = reciprocal,
				Layer = nil,
				LayerLog10 = nil,
				LayerLog10Log10 = layerLog10Log10,
				LayerIsLog = false,
				LayerIsHyper = true,
				Top = top,
			} :: DecodedLayer, nextBit
		end
	end
	if band(raw, 15) == 7 then error("NanoNum: legacy normal record is not supported") end
	if band(raw, 31) == 15 then
		local negative = bufferReadBits(data, bitOffset + 5, 1) == 1
		local reciprocal = bufferReadBits(data, bitOffset + 6, 1) == 1
		if isExactLogAt(data, bitOffset, totalBits) then
			local nextBit = bitOffset + EXACT_LOG_BITS
			if nextBit > totalBits then error("NanoNum: truncated exact log") end
			local top = readExactLogMagnitudeAt(data, bitOffset)
			if top ~= top or top < 0 or top == huge then error("NanoNum: invalid exact log") end
			return {Kind = "Log", Negative = negative, Reciprocal = reciprocal, Layer = 1, Top = top} :: DecodedLog, nextBit
		end
		local top, nextBit = readScalarAtFast(data, bitOffset + 7)
		return {Kind = "Log", Negative = negative, Reciprocal = reciprocal, Layer = 1, Top = top} :: DecodedLog, nextBit
	end
	if band(raw, 63) == 31 then
		local negative = bufferReadBits(data, bitOffset + 6, 1) == 1
		local reciprocal = bufferReadBits(data, bitOffset + 7, 1) == 1
		local layer, layerIsLog, topOffset = readLayerFieldAtFast(data, bitOffset + 8)
		local top, nextBit = readScalarAtFast(data, topOffset)
		return {
			Kind = "Layer",
			Negative = negative,
			Reciprocal = reciprocal,
			Layer = if layerIsLog then nil else layer,
			LayerLog10 = layerIsLog and layer or nil,
			LayerLog10Log10 = nil,
			LayerIsLog = layerIsLog,
			LayerIsHyper = false,
			Top = top,
		} :: DecodedLayer, nextBit
	end
	local special: number = bufferReadBits(data, bitOffset + 6, 2)
	if special == SPECIAL_RESERVED then
		local nextBit = bitOffset + EXACT_F64_BITS
		if nextBit > totalBits then error("NanoNum: truncated exact finite") end
		local value = readExactF64At(data, bitOffset)
		if value ~= value then return {Kind = "NaN", Negative = false} :: DecodedNaN, nextBit end
		if value == huge then return {Kind = "Infinity", Negative = false} :: DecodedInfinity, nextBit end
		if value == -huge then return {Kind = "Infinity", Negative = true} :: DecodedInfinity, nextBit end
		return {Kind = "Exact", Value = value, Negative = value < 0} :: DecodedExact, nextBit
	end
	local nextBit = bitOffset + 8
	if special == SPECIAL_POS_INF then return {Kind = "Infinity", Negative = false} :: DecodedInfinity, nextBit end
	if special == SPECIAL_NEG_INF then return {Kind = "Infinity", Negative = true} :: DecodedInfinity, nextBit end
	if special == SPECIAL_NAN then return {Kind = "NaN", Negative = false} :: DecodedNaN, nextBit end
	return {Kind = "Reserved", Negative = false} :: DecodedReserved, nextBit
end
NanoNum.decodeAt = decodeAt
function NanoNum.tryDecodeAt(data: buffer, bitOffset: number?): (boolean, DecodedValue?, number?)
	if typeof(data) ~= "buffer" then return false, nil, nil end
	local offset: any = bitOffset == nil and 0 or bitOffset
	if typeof(offset) ~= "number" or offset ~= offset or offset ~= floor(offset) or offset < 0 or offset >= bufferLen(data) * 8 then return false, nil, nil end
	if recordEndChecked(data,offset,nil)==nil then return false,nil,nil end
	local ok, decoded, nextBit = fastPcall(decodeAt, data, offset)
	if not ok then return false, nil, nil end
	return true, decoded, nextBit
end
function NanoNum.isValid(value: buffer): boolean
	if typeof(value) ~= "buffer" then return false end
	local bytes: number = bufferLen(value)
	if bytes < 1 or bytes > MAX_STANDALONE_BYTES then return false end
	local limit = bytes * 8
	local nextBit = recordEndChecked(value, 0, limit)
	if nextBit == nil then return false end
	local offset = nextBit
	while offset < limit do
		local count: number = min(32, limit - offset)
		if bufferReadBits(value, offset, count) ~= 0 then return false end
		offset += count
	end
	return true
end
function NanoNum.components(value: buffer): DecodedValue
	local decoded = decodeAt(value, 0)
	return decoded
end
function NanoNum.bitLength(value: buffer): number
	local limit = bufferLen(value) * 8
	local nextBit = recordEndChecked(value, 0, limit)
	if nextBit == nil then error("NanoNum: invalid record") end
	return nextBit
end
NanoNum.byteLength = bufferLen
-- Use a byte-aligned read of the smallest enclosing word. Extract only
-- the field bits so that padding never becomes part of the magnitude.
local function wideMagnitude(data: buffer, head: number): number?
	local extra = bit32.extract(head, 9, 5)
	if extra > 21 then return nil end
	local payload = buffer.readu32(data, 2)
	if extra < 2 then payload = bit32.extract(payload, 0, 30 + extra) end
	local low = payload * 4 + bit32.rshift(head, 14)
	if extra <= 2 then return low end
	local top: number
	if extra <= 10 then top = bufferReadU8(data, 6)
	elseif extra <= 18 then top = buffer.readu16(data, 6)
	else top = buffer.readu16(data, 6) + bufferReadU8(data, 8) * 65536 end
	return low + bit32.extract(top, 0, extra - 2) * 17179869184
end
local function packedMagnitude(data: buffer): number?
	local head = buffer.readu16(data, 0)
	local n = bit32.extract(head, 4, 5)
	if n >= 16 then
		if n <= 23 then return bit32.extract(buffer.readu32(data, 0), 9, n) end
		return bit32.extract(buffer.readu32(data, 1), 1, n)
	end
	if n >= 8 then return bit32.extract(buffer.readu16(data, 1), 1, n) end
	if n > 0 then return bit32.extract(head, 9, n) end
	return wideMagnitude(data, head)
end
local function decodeRegBuffer(value: buffer): (number, number, number)
	local first: number = bufferReadU8(value, 0)
	if first == 255 then
		local exact: number = bufferReadF64(value, 1)
		if exact ~= exact then return K_NAN, 0, 0 end
		if exact == huge then return K_INF, 0, 0 end
		if exact == -huge then return -K_INF, 0, 0 end
		if exact == 0 then return 0, 0, 0 end
		return exact < 0 and -K_NUM or K_NUM, exact < 0 and -exact or exact, 0
	end
	if band(first, 1) == 0 then
		local magnitude: number = floor(first / 2)
		if magnitude == 0 then return 0, 0, 0 end
		return K_NUM, magnitude, 0
	end
	if band(first, 3) == 1 then return -K_NUM, floor(first / 4) + 1, 0 end
	local raw: number = band(first, 63)
	if band(raw, 7) == 3 then
		local negative = band(first, 8) ~= 0
		local magnitude: number? = packedMagnitude(value)
		if magnitude == nil then return K_NAN, 0, 0 end
		return negative and -K_NUM or K_NUM, magnitude, 0
	end
	if band(first, 31) == HYPER_LAYER_PREFIX and band(first, 128) == 0 then
		local negative = band(first, 32) ~= 0
		local reciprocal = band(first, 64) ~= 0
		local layerLog10Log10, nextBit = readScalarAtFast(value, 8)
		local top = readScalarAtFast(value, nextBit)
		local signedLayer = reciprocal and -layerLog10Log10 or layerLog10Log10
		return negative and -K_HYPER_LAYER or K_HYPER_LAYER, signedLayer, top
	end
	if band(raw, 15) == 7 then return K_NAN, 0, 0 end
	if band(raw, 31) == 15 then
		local negative = band(first, 32) ~= 0
		local reciprocal = band(first, 64) ~= 0
		local top
		local tag = bufferReadBits(value, 7, 7)
		if tag == SCALAR_F64_SENTINEL then
			buffer.writeu32(codecScratch, 0, bufferReadBits(value, 14, 32))
			buffer.writeu32(codecScratch, 4, bufferReadBits(value, 46, 32))
			top = bufferReadF64(codecScratch, 0)
			if top ~= top or top < 0 or top == huge then error("NanoNum: invalid exact structural scalar") end
		elseif tag <= 64 and band(tag, 1) == 0 then
			top = bufferReadBits(value, 14, tag / 2)
		elseif tag == EXACT_LOG_SENTINEL and isExactLogAt(value, 0) then
			top = readExactLogMagnitudeAt(value, 0)
			if top ~= top or top < 0 or top == huge then return K_NAN, 0, 0 end
		else top = readScalarAtFast(value, 7) end
		return negative and -K_LOG or K_LOG, reciprocal and -top or top, 0
	end
	if raw == 31 then
		local negative = band(first, 64) ~= 0
		local reciprocal = band(first, 128) ~= 0
		local layer, layerIsLog, nextBit = readLayerFieldAtFast(value, 8)
		local top = readScalarAtFast(value, nextBit)
		local signedLayer = reciprocal and -layer or layer
		local kind = layerIsLog and K_LAYER_LOG or K_LAYER
		return negative and -kind or kind, signedLayer, top
	end
	if first == 63 then return K_INF, 0, 0 end
	if first == 127 then return -K_INF, 0, 0 end
	return K_NAN, 0, 0
end
local function regFromNumber(value: number): (number, number, number)
	if value ~= value then return K_NAN, 0, 0 end
	if value == huge then return K_INF, 0, 0 end
	if value == -huge then return -K_INF, 0, 0 end
	if value == 0 then return 0, 0, 0 end
	return value < 0 and -K_NUM or K_NUM, abs(value), 0
end
local function regFromSignedLog(logMagnitude: number, negative: boolean): (number, number, number)
	if logMagnitude ~= logMagnitude then return K_NAN, 0, 0 end
	if logMagnitude == huge then return negative and -K_INF or K_INF, 0, 0 end
	if logMagnitude == -huge then return 0, 0, 0 end
	if logMagnitude >= DIRECT_LOG_MIN and logMagnitude <= DIRECT_LOG_MAX then
		local magnitude = 10 ^ logMagnitude
		if magnitude ~= 0 and magnitude ~= huge then return negative and -K_NUM or K_NUM, magnitude, 0 end
	end
	return negative and -K_LOG or K_LOG, logMagnitude, 0
end
local function regFromSignedLogSum(left: number, right: number, negative: boolean): (number, number, number)
	if left ~= left or right ~= right then return K_NAN, 0, 0 end
	local value = left + right
	if value ~= huge and value ~= -huge then return regFromSignedLog(value, negative) end
	if left == huge or right == huge then
		if left == -huge or right == -huge then return K_NAN, 0, 0 end
		return negative and -K_INF or K_INF, 0, 0
	end
	if left == -huge or right == -huge then return 0, 0, 0 end
	local leftNegative = left < 0
	local rightNegative = right < 0
	if leftNegative ~= rightNegative then return regFromSignedLog(value, negative) end
	local al: number = abs(left)
	local ar: number = abs(right)
	local hi: number = max(al, ar)
	local lo: number = min(al, ar)
	if hi == 0 then return regFromSignedLog(0, negative) end
	local top: number = log10(hi) + log10(1 + lo / hi)
	return negative and -K_LAYER or K_LAYER, leftNegative and -2 or 2, top
end
local function regFromSignedLogProduct(left: number, right: number, negative: boolean): (number, number, number)
	if left ~= left or right ~= right then return K_NAN, 0, 0 end
	if left == 0 or right == 0 then return regFromSignedLog(0, negative) end
	local value = left * right
	if value ~= huge and value ~= -huge then return regFromSignedLog(value, negative) end
	if left == huge or left == -huge or right == huge or right == -huge then
		local reciprocal = (left < 0) ~= (right < 0)
		if reciprocal then return 0, 0, 0 end
		return negative and -K_INF or K_INF, 0, 0
	end
	local reciprocal = (left < 0) ~= (right < 0)
	local top: number = log10(abs(left)) + log10(abs(right))
	return negative and -K_LAYER or K_LAYER, reciprocal and -2 or 2, top
end
local function decodeReg(value: any): (number, number, number)
	local kind = typeof(value)
	if kind == "number" then return regFromNumber(value) end
	if kind == "buffer" then return decodeRegBuffer(value) end
	if kind == "string" then return decodeRegBuffer(NanoNum.fromString(value)) end
	if kind == "table" then return decodeRegBuffer(NanoNum.fromEN(value)) end
	return K_NAN, 0, 0
end
local function encodeReg(kind: number, a: number, b: number): buffer
	if kind ~= kind or a ~= a or b ~= b then return makeSpecial(SPECIAL_NAN) end
	if kind == 0 then return NanoNum.fromNumber(0) end
	local absoluteKind: number = abs(kind)
	local negative = kind < 0
	if absoluteKind == K_NUM then
		if a == huge then return makeSpecial(negative and SPECIAL_NEG_INF or SPECIAL_POS_INF) end
		if a < 0 then return NanoNum.fromNumber(negative and a or -a) end
		return NanoNum.fromNumber(negative and -a or a)
	end
	if absoluteKind == K_LOG then return NanoNum.fromLog10(a, negative) end
	if absoluteKind == K_LAYER then return NanoNum.fromLayer(abs(a), b, negative, a < 0) end
	if absoluteKind == K_LAYER_LOG then return NanoNum.fromLayerLog10(abs(a), b, negative, a < 0) end
	if absoluteKind == K_HYPER_LAYER then return NanoNum.fromLayerLog10Log10(abs(a), b, negative, a < 0) end
	if absoluteKind == K_INF then return makeSpecial(negative and SPECIAL_NEG_INF or SPECIAL_POS_INF) end
	return makeSpecial(SPECIAL_NAN)
end
local function regSign(kind: number): number
	if abs(kind) == K_NAN then return NAN end
	if kind < 0 then return -1 end
	if kind > 0 then return 1 end
	return 0
end
local function regLogAbs(kind: number, a: number): number?
	local absoluteKind: number = abs(kind)
	if absoluteKind == K_NUM then return log10(a) end
	if absoluteKind == K_LOG then return a end
	return nil
end
local function regToNumber(kind: number, a: number, b: number): number
	if kind == 0 then return 0 end
	local absoluteKind: number = abs(kind)
	local negative = kind < 0
	if absoluteKind == K_NUM then return negative and -a or a end
	if absoluteKind == K_LOG then
		if a > DIRECT_LOG_MAX then return negative and -huge or huge end
		if a < DIRECT_LOG_MIN then return negative and -0 or 0 end
		local magnitude = 10 ^ a
		return negative and -magnitude or magnitude
	end
	if absoluteKind == K_LAYER or absoluteKind == K_LAYER_LOG or absoluteKind == K_HYPER_LAYER then
		if a < 0 then return negative and -0 or 0 end
		return negative and -huge or huge
	end
	if absoluteKind == K_INF then return negative and -huge or huge end
	return NAN
end
local function regReciprocal(kind: number, a: number, b: number): (number, number, number)
	local absoluteKind: number = abs(kind)
	if absoluteKind == K_NAN then return K_NAN, 0, 0 end
	if kind == 0 then return K_INF, 0, 0 end
	if absoluteKind == K_INF then return 0, 0, 0 end
	if absoluteKind == K_NUM then
		local result = 1 / a
		if result ~= huge and result ~= 0 then return kind, result, 0 end
		return regFromSignedLog(-log10(a), kind < 0)
	end
	if absoluteKind == K_LOG then return kind, -a, 0 end
	if absoluteKind == K_LAYER or absoluteKind == K_LAYER_LOG or absoluteKind == K_HYPER_LAYER then return kind, -a, b end
	return K_NAN, 0, 0
end
local function regLayerCompare(ak: number, aa: number, ab: number, bk: number, ba: number, bb: number): number
	local aKind: number = abs(ak)
	local bKind: number = abs(bk)
	local aReciprocal = aa < 0
	local bReciprocal = ba < 0
	if aReciprocal ~= bReciprocal then return aReciprocal and -1 or 1 end
	local cmp: number = 0
	if aKind ~= bKind then
		cmp = aKind < bKind and -1 or 1
	else
		local al: number = abs(aa)
		local bl: number = abs(ba)
		if al < bl then cmp = -1 elseif al > bl then cmp = 1 elseif ab < bb then cmp = -1 elseif ab > bb then cmp = 1 end
	end
	return aReciprocal and -cmp or cmp
end
local function regAbsCompare(ak: number, aa: number, ab: number, bk: number, ba: number, bb: number): number
	if ak == 0 then return bk == 0 and 0 or -1 end
	if bk == 0 then return 1 end
	local aKind: number = abs(ak)
	local bKind: number = abs(bk)
	if aKind == K_NUM and bKind == K_NUM then return aa < ba and -1 or (aa > ba and 1 or 0) end
	local aLayer = aKind == K_LAYER or aKind == K_LAYER_LOG or aKind == K_HYPER_LAYER
	local bLayer = bKind == K_LAYER or bKind == K_LAYER_LOG or bKind == K_HYPER_LAYER
	if not aLayer and not bLayer then
		local la = regLogAbs(ak, aa)
		local lb = regLogAbs(bk, ba)
		if la == nil or lb == nil then return 0 end
		if la < lb then return -1 end
		if la > lb then return 1 end
		return 0
	end
	if aLayer and not bLayer then return aa < 0 and -1 or 1 end
	if bLayer and not aLayer then return ba < 0 and 1 or -1 end
	return regLayerCompare(ak, aa, ab, bk, ba, bb)
end
local function regCompare(ak: number, aa: number, ab: number, bk: number, ba: number, bb: number): number
	if ak==K_NUM and bk==K_NUM then return if aa<ba then -1 elseif aa>ba then 1 else 0 end
	local aKind: number = abs(ak)
	local bKind: number = abs(bk)
	if aKind == K_NAN or bKind == K_NAN then return NAN end
	if ak == bk and (aKind == K_NUM or aKind == K_LOG) then
		if aa == ba then return 0 end
		return (aa < ba) == (ak > 0) and -1 or 1
	end
	if aKind == K_INF or bKind == K_INF then
		if aKind == K_INF and bKind == K_INF then
			if ak == bk then return 0 end
			return ak < bk and -1 or 1
		end
		if aKind == K_INF then return ak < 0 and -1 or 1 end
		return bk < 0 and 1 or -1
	end
	local sa = regSign(ak)
	local sb = regSign(bk)
	if sa ~= sb then return sa < sb and -1 or 1 end
	if sa == 0 then return 0 end
	local cmp: number = regAbsCompare(ak, aa, ab, bk, ba, bb)
	return sa < 0 and -cmp or cmp
end
local function regAdd(ak: number, aa: number, ab: number, bk: number, ba: number, bb: number): (number, number, number)
	if ak==K_NUM and bk==K_NUM and aa+ba<huge then return K_NUM,aa+ba,0 end
	local aKind: number = abs(ak)
	local bKind: number = abs(bk)
	if aKind == K_NAN or bKind == K_NAN then return K_NAN, 0, 0 end
	if aKind == K_INF or bKind == K_INF then
		if aKind == K_INF and bKind == K_INF and (ak < 0) ~= (bk < 0) then return K_NAN, 0, 0 end
		if aKind == K_INF then return ak, aa, ab end
		return bk, ba, bb
	end
	if ak == 0 then return bk, ba, bb end
	if bk == 0 then return ak, aa, ab end
	if aKind == K_NUM and bKind == K_NUM then
		local x = ak < 0 and -aa or aa
		local y = bk < 0 and -ba or ba
		local value = x + y
		if abs(value) < huge then
			if value == 0 then return 0, 0, 0 end
			return if value < 0 then -K_NUM else K_NUM, abs(value), 0
		end
	end
	local aLayer = aKind == K_LAYER or aKind == K_LAYER_LOG or aKind == K_HYPER_LAYER
	local bLayer = bKind == K_LAYER or bKind == K_LAYER_LOG or bKind == K_HYPER_LAYER
	if aLayer or bLayer then
		local cmp: number = regAbsCompare(ak, aa, ab, bk, ba, bb)
		if (ak < 0) ~= (bk < 0) and cmp == 0 then return 0, 0, 0 end
		if cmp >= 0 then return ak, aa, ab end
		return bk, ba, bb
	end
	local la = regLogAbs(ak, aa)
	local lb = regLogAbs(bk, ba)
	if la == nil or lb == nil then return K_NAN, 0, 0 end
	local negativeA = ak < 0
	local negativeB = bk < 0
	if negativeA == negativeB then
		local hi: number = max(la, lb)
		local lo: number = min(la, lb)
		local delta = hi - lo
		if delta > 18 then return regFromSignedLog(hi, negativeA) end
		return regFromSignedLog(hi + log10(1 + 10 ^ (-delta)), negativeA)
	end
	if la == lb then return 0, 0, 0 end
	local hi = max(la, lb)
	local lo = min(la, lb)
	local negative = if la > lb then negativeA else negativeB
	local delta = hi - lo
	if delta > 18 then return regFromSignedLog(hi, negative) end
	local term = oneMinusPow10Neg(delta)
	if term <= 0 then return 0, 0, 0 end
	return regFromSignedLog(hi + log10(term), negative)
end
local function regSub(ak: number, aa: number, ab: number, bk: number, ba: number, bb: number): (number, number, number)
	if ak==K_NUM and bk==K_NUM then
		local v=aa-ba
		if v==0 then return 0,0,0 end
		return if v<0 then -K_NUM else K_NUM,abs(v),0
	end
	if bk ~= 0 and abs(bk) ~= K_NAN then bk = -bk end
	return regAdd(ak, aa, ab, bk, ba, bb)
end
local function regMul(ak: number, aa: number, ab: number, bk: number, ba: number, bb: number): (number, number, number)
	local aKind: number = abs(ak)
	local bKind: number = abs(bk)
	if aKind == K_NAN or bKind == K_NAN then return K_NAN, 0, 0 end
	if ak == 0 or bk == 0 then
		if aKind == K_INF or bKind == K_INF then return K_NAN, 0, 0 end
		return 0, 0, 0
	end
	local negative = (ak < 0) ~= (bk < 0)
	if aKind == K_INF or bKind == K_INF then return negative and -K_INF or K_INF, 0, 0 end
	if aKind == K_NUM and bKind == K_NUM then
		local value = aa * ba
		if value ~= huge and value ~= 0 then return negative and -K_NUM or K_NUM, value, 0 end
	end
	local aLayer = aKind == K_LAYER or aKind == K_LAYER_LOG or aKind == K_HYPER_LAYER
	local bLayer = bKind == K_LAYER or bKind == K_LAYER_LOG or bKind == K_HYPER_LAYER
	if aLayer and bLayer and aKind == bKind and aa == -ba and ab == bb then
		return negative and -K_NUM or K_NUM, 1, 0
	end
	if not aLayer and not bLayer then
		local la = regLogAbs(ak, aa)
		local lb = regLogAbs(bk, ba)
		if la == nil or lb == nil then return K_NAN, 0, 0 end
		return regFromSignedLogSum(la, lb, negative)
	end
	if aLayer ~= bLayer then
		local lk = aLayer and ak or bk
		local la = aLayer and aa or ba
		local lb = aLayer and ab or bb
		local ok = aLayer and bk or ak
		local oa = aLayer and ba or aa
		local otherLog: number? = regLogAbs(ok, oa)
		if otherLog == nil then return K_NAN, 0, 0 end
		if abs(lk) == K_LAYER and abs(la) == 2 then
			if otherLog == 0 then return negative and -K_LAYER or K_LAYER, la, lb end
			local layerSign: number = la < 0 and -1 or 1
			local otherSign: number = otherLog < 0 and -1 or 1
			local otherTop: number = log10(abs(otherLog))
			local top, resultSign
			if layerSign == otherSign then
				local hi, lo = max(lb, otherTop), min(lb, otherTop)
				top = hi + log10(1 + 10 ^ (lo - hi))
				resultSign = layerSign
			else
				if lb == otherTop then return negative and -K_NUM or K_NUM, 1, 0 end
				local hi, lo = max(lb, otherTop), min(lb, otherTop)
				local term: number = oneMinusPow10Neg(hi - lo)
				if term <= 0 then return negative and -K_NUM or K_NUM, 1, 0 end
				top = hi + log10(term)
				resultSign = lb > otherTop and layerSign or otherSign
			end
			if top <= DIRECT_LOG_MAX then return regFromSignedLog((resultSign < 0 and -1 or 1) * 10 ^ top, negative) end
			return negative and -K_LAYER or K_LAYER, resultSign < 0 and -2 or 2, top
		end
		return negative and -abs(lk) or abs(lk), la, lb
	end
	if aKind == K_LAYER and bKind == K_LAYER and abs(aa) == 2 and abs(ba) == 2 then
		local sa: number = aa < 0 and -1 or 1
		local sb: number = ba < 0 and -1 or 1
		if sa == sb then
			local hi: number = max(ab, bb)
			local lo: number = min(ab, bb)
			return negative and -K_LAYER or K_LAYER, sa < 0 and -2 or 2, hi + log10(1 + 10 ^ (lo - hi))
		end
		if ab == bb then return negative and -K_NUM or K_NUM, 1, 0 end
		local hi: number = ab > bb and ab or bb
		local lo: number = ab > bb and bb or ab
		local reciprocal: boolean = if ab > bb then sa < 0 else sb < 0
		local term: number = oneMinusPow10Neg(hi - lo)
		if term <= 0 then return negative and -K_NUM or K_NUM, 1, 0 end
		return negative and -K_LAYER or K_LAYER, reciprocal and -2 or 2, hi + log10(term)
	end
	local cmp: number = regLayerCompare(ak, abs(aa), ab, bk, abs(ba), bb)
	if cmp == 0 then
		if (aa < 0) ~= (ba < 0) then return negative and -K_NUM or K_NUM, 1, 0 end
		return negative and -aKind or aKind, aa, ab
	end
	if cmp > 0 then return negative and -aKind or aKind, aa, ab end
	return negative and -bKind or bKind, ba, bb
end
local function regDiv(ak: number, aa: number, ab: number, bk: number, ba: number, bb: number): (number, number, number)
	if abs(ak) == K_NAN or abs(bk) == K_NAN then return K_NAN, 0, 0 end
	if abs(ak) == K_INF and abs(bk) == K_INF then return K_NAN, 0, 0 end
	if abs(ak) == K_NUM and abs(bk) == K_NUM then
		local result: number = aa / ba
		if result ~= huge and result ~= 0 then return (ak < 0) ~= (bk < 0) and -K_NUM or K_NUM, result, 0 end
		return regFromSignedLog(log10(aa) - log10(ba), (ak < 0) ~= (bk < 0))
	end
	local rk: number, ra: number, rb: number = regReciprocal(bk, ba, bb)
	return regMul(ak, aa, ab, rk, ra, rb)
end
local function regLog10(kind: number, a: number, b: number): (number, number, number)
	local absoluteKind: number = abs(kind)
	if absoluteKind == K_NAN or kind < 0 then return K_NAN, 0, 0 end
	if kind == 0 then return -K_INF, 0, 0 end
	if absoluteKind == K_INF then return K_INF, 0, 0 end
	if absoluteKind == K_NUM then return regFromNumber(log10(a)) end
	if absoluteKind == K_LOG then return regFromNumber(a) end
	if absoluteKind == K_LAYER then
		local reciprocal: boolean = a < 0
		local layer: number = abs(a)
		if layer == 2 then return reciprocal and -K_LOG or K_LOG, b, 0 end
		return reciprocal and -K_LAYER or K_LAYER, layer - 1, b
	end
	if absoluteKind == K_LAYER_LOG then return a < 0 and -K_LAYER_LOG or K_LAYER_LOG, abs(a), b end
	if absoluteKind == K_HYPER_LAYER then return a < 0 and -K_HYPER_LAYER or K_HYPER_LAYER, abs(a), b end
	return K_NAN, 0, 0
end
local function regPow10(kind: number, a: number, b: number): (number, number, number)
	local absoluteKind: number = abs(kind)
	if absoluteKind == K_NAN then return K_NAN, 0, 0 end
	if kind == 0 then return K_NUM, 1, 0 end
	if absoluteKind == K_INF then return kind < 0 and 0 or K_INF, 0, 0 end
	if absoluteKind == K_NUM then return regFromSignedLog(kind < 0 and -a or a, false) end
	if absoluteKind == K_LOG then
		local direct: number = regToNumber(kind, a, b)
		if direct ~= huge and direct ~= -huge then return regFromSignedLog(direct, false) end
		return K_LAYER, kind < 0 and -2 or 2, abs(a)
	end
	if absoluteKind == K_LAYER then
		if a < 0 then return K_NUM, 1, 0 end
		local layer: number = min(abs(a) + 1, NanoNum.MAX_LAYER)
		return K_LAYER, kind < 0 and -layer or layer, b
	end
	if absoluteKind == K_LAYER_LOG then
		if a < 0 then return K_NUM, 1, 0 end
		return K_LAYER_LOG, kind < 0 and -abs(a) or abs(a), b
	end
	if absoluteKind == K_HYPER_LAYER then
		if a < 0 then return K_NUM, 1, 0 end
		return K_HYPER_LAYER, kind < 0 and -abs(a) or abs(a), b
	end
	return K_NAN, 0, 0
end
local function regIsInteger(kind: number, a: number, b: number): boolean
	local absoluteKind: number = abs(kind)
	if kind == 0 then return true end
	if absoluteKind == K_NUM then return a == floor(a) end
	-- Log/layer records do not retain arbitrary integer provenance. Stay conservative:
	-- only return true when the stored canonical coordinates themselves prove integrality.
	if absoluteKind == K_LOG then return a >= 0 and a == floor(a) end
	if absoluteKind == K_LAYER then return a > 0 and a == floor(a) and b >= 0 and b == floor(b) end
	-- A layer-log/hyper-layer descriptor is logarithmic. A fractional descriptor does not
	-- prove that the represented layer count is an integer, so do not invent parity/domain
	-- information from the top coordinate alone.
	if absoluteKind == K_LAYER_LOG or absoluteKind == K_HYPER_LAYER then
		return a > 0 and a == floor(a) and b >= 0 and b == floor(b)
	end
	return false
end
local function regIsOdd(kind: number, a: number, b: number): boolean
	local absoluteKind: number = abs(kind)
	if absoluteKind == K_NUM then return a == floor(a) and a % 2 == 1 end
	if absoluteKind == K_LOG then return a == 0 end
	return false
end
local function regPow(bk: number, ba: number, bb: number, ek: number, ea: number, eb: number): (number, number, number)
	local baseKind: number = abs(bk)
	local exponentKind: number = abs(ek)
	if ek == 0 then return K_NUM, 1, 0 end
	if bk == K_NUM and ba == 1 then return K_NUM, 1, 0 end
	if baseKind == K_NAN or exponentKind == K_NAN then return K_NAN, 0, 0 end
	if bk == 0 then return ek > 0 and 0 or K_INF, 0, 0 end
	if exponentKind == K_INF then
		-- A negative base raised to an infinite exponent has no real-valued parity to resolve.
		if bk < 0 then return K_NAN, 0, 0 end
		if baseKind == K_INF then return ek < 0 and 0 or K_INF, 0, 0 end
		local baseCmpOne: number = regCompare(abs(bk), ba, bb, K_NUM, 1, 0)
		if baseCmpOne == 0 then return K_NUM, 1, 0 end
		if ek > 0 then return baseCmpOne > 0 and K_INF or 0, 0, 0 end
		return baseCmpOne > 0 and 0 or K_INF, 0, 0
	end
	if baseKind == K_INF then
		-- Check the real-domain restriction before the negative-exponent shortcut.
		-- Otherwise (-Inf)^(-0.5) incorrectly becomes 0 instead of NaN.
		if bk < 0 and not regIsInteger(ek, ea, eb) then return K_NAN, 0, 0 end
		if ek < 0 then return 0, 0, 0 end
		local negativeResult: boolean = bk < 0 and regIsOdd(ek, ea, eb)
		return negativeResult and -K_INF or K_INF, 0, 0
	end
	local negativeResult: boolean = false
	if bk < 0 then
		if not regIsInteger(ek, ea, eb) then return K_NAN, 0, 0 end
		negativeResult = regIsOdd(ek, ea, eb)
		bk = -bk
	end
	if ek == K_NUM and ea == 1 then
		if negativeResult and bk ~= 0 then bk = -bk end
		return bk, ba, bb
	end
	if bk == K_NUM and ba == 10 then
		local rk: number, ra: number, rb: number = regPow10(ek, ea, eb)
		if negativeResult and rk ~= 0 and abs(rk) ~= K_NAN then rk = -rk end
		return rk, ra, rb
	end
	if abs(bk) == K_NUM and abs(ek) == K_NUM then
		local exponent: number = ek < 0 and -ea or ea
		local native: number = ba ^ exponent
		if native == native and native ~= huge and native ~= 0 then return negativeResult and -K_NUM or K_NUM, native, 0 end
	end
	local baseLog: number? = regLogAbs(bk, ba)
	if baseLog ~= nil then
		local exponent: number = regToNumber(ek, ea, eb)
		if exponent == exponent and exponent ~= huge and exponent ~= -huge then return regFromSignedLogProduct(baseLog, exponent, negativeResult) end
	end
	local lk: number, la: number, lb: number = regLog10(bk, ba, bb)
	local mk: number, ma: number, mb: number = regMul(ek, ea, eb, lk, la, lb)
	local rk: number, ra: number, rb: number = regPow10(mk, ma, mb)
	if negativeResult and rk ~= 0 and abs(rk) ~= K_NAN then rk = -rk end
	return rk, ra, rb
end
-- FastME-style direct finite bridge for higher-level APIs.
-- Returns nil for log/layer/hyper/special/string inputs so the canonical NanoNum kernel stays the fallback.
local function compactFinite(data: buffer, first: number): number?
	if band(first, 1) == 0 then return floor(first / 2) end
	if band(first, 3) == 1 then return -(floor(first / 4) + 1) end
	if band(first, 7) ~= 3 then return nil end
	local head: number = buffer.readu16(data, 0)
	local width: number = bit32.extract(head, 4, 5)
	local magnitude: number?
	if width >= 8 and width <= 15 then magnitude = bit32.extract(buffer.readu16(data, 1), 1, width)
	elseif width == 0 then magnitude = wideMagnitude(data, head)
	elseif width < 8 then magnitude = bit32.extract(head, 9, width)
	elseif width <= 23 then magnitude = bit32.extract(buffer.readu32(data, 0), 9, width)
	else magnitude = bit32.extract(buffer.readu32(data, 1), 1, width) end
	if magnitude == nil then return nil end
	return if band(first, 8) == 0 then magnitude else -magnitude
end
local function finiteBuffer(data: buffer): number?
	local tag: number=bufferReadU8(data,0)
	if band(tag,1)==0 then return tag*0.5 end
	if tag ~= 255 then return compactFinite(data, tag) end
	local x: number = bufferReadF64(data, 1)
	return abs(x) < huge and x or nil
end
local function directFiniteNumber(value: MathValue): number?
	local kind = type(value)
	if kind == "number" then
		local x: number = value :: number
		return abs(x) < huge and x or nil
	end
	if kind ~= "buffer" then return nil end
	return finiteBuffer(value :: buffer)
end
local function nativeInverseLerp(a: number, b: number, value: number): number?
	local span: number = b - a
	if span == 0 then return nil end
	local numerator: number = value - a
	if span ~= huge and span ~= -huge and numerator ~= huge and numerator ~= -huge then return numerator / span end
	local scale: number = max(max(abs(a), abs(b)), abs(value))
	if scale == 0 then return nil end
	return (value / scale - a / scale) / (b / scale - a / scale)
end
local function nativeLerp(a: number, b: number, t: number): number
	if t == 1 then return b end
	if t == 0 or a == b then return a end
	if t > 0 and t < 1 then return a * (1 - t) + b * t end
	return a + (b - a) * t
end
local function coldAdd(a: MathValue, b: MathValue): buffer
	if a == b then
		local k: number, x: number, y: number = decodeReg(a)
		local rk: number, rx: number, ry: number = regAdd(k, x, y, k, x, y)
		return encodeReg(rk, rx, ry)
	end
	local ak: number, aa: number, ab: number = decodeReg(a)
	local bk: number, ba: number, bb: number = decodeReg(b)
	local k: number, x: number, y: number = regAdd(ak, aa, ab, bk, ba, bb)
	return encodeReg(k, x, y)
end
local function coldSub(a: MathValue, b: MathValue): buffer
	local ak: number, aa: number, ab: number = decodeReg(a)
	local bk: number, ba: number, bb: number = decodeReg(b)
	local k: number, x: number, y: number = regSub(ak, aa, ab, bk, ba, bb)
	return encodeReg(k, x, y)
end
local function coldMul(a: MathValue, b: MathValue): buffer
	if a == b then
		local k: number, x: number, y: number = decodeReg(a)
		local rk: number, rx: number, ry: number = regMul(k, x, y, k, x, y)
		return encodeReg(rk, rx, ry)
	end
	local ak: number, aa: number, ab: number = decodeReg(a)
	local bk: number, ba: number, bb: number = decodeReg(b)
	local k: number, x: number, y: number = regMul(ak, aa, ab, bk, ba, bb)
	return encodeReg(k, x, y)
end
local function coldDiv(a: MathValue, b: MathValue): buffer
	local ak: number, aa: number, ab: number = decodeReg(a)
	local bk: number, ba: number, bb: number = decodeReg(b)
	local k: number, x: number, y: number = regDiv(ak, aa, ab, bk, ba, bb)
	return encodeReg(k, x, y)
end
local function coldPow(a: MathValue, b: MathValue): buffer
	local ak: number, aa: number, ab: number = decodeReg(a)
	local bk: number, ba: number, bb: number = decodeReg(b)
	local k: number, x: number, y: number = regPow(ak, aa, ab, bk, ba, bb)
	return encodeReg(k, x, y)
end
local function coldCompare(a: MathValue, b: MathValue): number
	if a == b then
		local k: number = decodeReg(a)
		if abs(k) == K_NAN then return NAN end
		return 0
	end
	local ak: number, aa: number, ab: number = decodeReg(a)
	local bk: number, ba: number, bb: number = decodeReg(b)
	return regCompare(ak, aa, ab, bk, ba, bb)
end
local function coldSign(value: MathValue): number
	local k: number = decodeReg(value)
	if abs(k) == K_NAN then return NAN end
	if k == 0 then return 0 end
	return k < 0 and -1 or 1
end
local function coldNeg(value: MathValue): buffer
	local k: number, a: number, b: number = decodeReg(value)
	if k ~= 0 and abs(k) ~= K_NAN then k = -k end
	return encodeReg(k, a, b)
end
local function coldAbs(value: MathValue): buffer
	local k: number, a: number, b: number = decodeReg(value)
	return encodeReg(abs(k), a, b)
end
local function coldReciprocal(value: MathValue): buffer
	local k: number, a: number, b: number = decodeReg(value)
	k, a, b = regReciprocal(k, a, b)
	return encodeReg(k, a, b)
end
local function coldToNumber(value: MathValue): number
	local k: number, a: number, b: number = decodeReg(value)
	return regToNumber(k, a, b)
end
local function coldLog10(value: MathValue): buffer
	local k: number, a: number, b: number = decodeReg(value)
	k, a, b = regLog10(k, a, b)
	return encodeReg(k, a, b)
end
local function coldLn(value: MathValue): buffer
	local k: number, a: number, b: number = decodeReg(value)
	k, a, b = regLog10(k, a, b)
	local ck: number, ca: number, cb: number = regFromNumber(LN10)
	k, a, b = regMul(k, a, b, ck, ca, cb)
	return encodeReg(k, a, b)
end
local function coldLog2(value: MathValue): buffer
	local k: number, a: number, b: number = decodeReg(value)
	k, a, b = regLog10(k, a, b)
	local ck: number, ca: number, cb: number = regFromNumber(LOG10_2)
	k, a, b = regDiv(k, a, b, ck, ca, cb)
	return encodeReg(k, a, b)
end
local function coldExp(value: MathValue): buffer
	local k: number, a: number, b: number = decodeReg(value)
	local ck: number, ca: number, cb: number = regFromNumber(LOG10_E)
	k, a, b = regMul(k, a, b, ck, ca, cb)
	k, a, b = regPow10(k, a, b)
	return encodeReg(k, a, b)
end
local function coldExp2(value: MathValue): buffer
	local k: number, a: number, b: number = decodeReg(value)
	local ck: number, ca: number, cb: number = regFromNumber(LOG10_2)
	k, a, b = regMul(k, a, b, ck, ca, cb)
	k, a, b = regPow10(k, a, b)
	return encodeReg(k, a, b)
end
local function coldSqrt(value: MathValue): buffer
	local k: number, a: number, b: number = decodeReg(value)
	if k < 0 then return makeSpecial(SPECIAL_NAN) end
	k, a, b = regPow(k, a, b, K_NUM, 0.5, 0)
	return encodeReg(k, a, b)
end
-- Treat triples as opaque. Decode constants once and encode only at the boundary.
NanoNum.raw = table.freeze({
	decode = decodeReg, fromNumber = regFromNumber, encode = encodeReg, toNumber = regToNumber,
	add = regAdd, sub = regSub, mul = regMul, div = regDiv, pow = regPow, compare = regCompare,
	reciprocal = regReciprocal, log10 = regLog10, pow10 = regPow10,
})

-- Same two rounding steps as add(mul(a, b), c), including range promotion.
function NanoNum.mulAdd(a: MathValue, b: MathValue, c: MathValue): buffer
	local x, y, z = directFiniteNumber(a), directFiniteNumber(b), directFiniteNumber(c)
	if x ~= nil and y ~= nil and z ~= nil then
		local product: number = x * y
		if product ~= 0 or x == 0 or y == 0 then
			local result: number = product + z
			if abs(result) < huge then return encodeNumber(result) end
		end
	end
	return NanoNum.add(NanoNum.mul(a, b), c)
end
local function wideOperand(data: buffer,first: number): number?
	if first==3 and band(bufferReadU8(data,1),63)==0 then
		return bit32.rshift(buffer.readu32(data,0),14)+band(buffer.readu16(data,4),16383)*262144
	end
	return compactFinite(data,first)
end
local function operand(v: MathValue): number?
	if type(v)=="number" then return v :: number end
	if type(v)~="buffer" then return nil end
	local data: buffer=v :: buffer
	local tag: number=bufferReadU8(data,0)
	if tag==255 then return bufferReadF64(data,1) end
	if band(tag,1)==0 then return tag*0.5 end
	return wideOperand(data,tag)
end
-- Resolve both payload widths before arithmetic, avoiding a second decode for mixed pairs.
-- The tag selects width bits 0..3. Payload bit zero supplies width bit 4.
function NanoNum.add(a: MathValue, b: MathValue): buffer
	local ax: number?,bx: number?
	local at,bt=type(a),type(b)
	if at=="buffer" and bt=="buffer" then
		local ha,hb=bufferReadU8(a :: buffer,0),bufferReadU8(b :: buffer,0)
		if ha==255 and hb==255 then
			ax,bx=bufferReadF64(a :: buffer,1),bufferReadF64(b :: buffer,1)
		elseif band(ha,143)==131 and band(hb,143)==131 then
			local wa,wb=buffer.readu16(a :: buffer,1),buffer.readu16(b :: buffer,1)
			if band(wa,1)~=0 then wa=buffer.readu32(a :: buffer,1);ha+=256 end
			if band(wb,1)~=0 then wb=buffer.readu32(b :: buffer,1);hb+=256 end
			local x: number=bit32.extract(wa,1,bit32.rshift(ha,4))
			local y: number=bit32.extract(wb,1,bit32.rshift(hb,4))
			local v: number=x+y
			if v>=128 and v<32768 then
				local out: buffer=bufferCreate(3)
				bufferWriteU8(out,0,515-countlz(v)*16)
				buffer.writeu16(out,1,v*2)
				return out
			end
			if v>=32768 and v<8388608 then
				local out: buffer=bufferCreate(4)
				buffer.writeu32(out,0,515-countlz(v)*16+v*512)
				return out
			end
			if v>=128 and v<=SAFE_INTEGER then return encodeInteger(v,false) end
			return encodeNumber(v)
		elseif band(bit32.bor(ha,hb),1)==0 then
			return encodeNumber((ha+hb)*0.5)
		end
	end
	if ax==nil then ax,bx=operand(a),operand(b) end
	if ax ~= nil and bx ~= nil then
		local value: number = ax + bx
		if abs(value) < huge then
			if value ~= floor(value) then
				local data: buffer = bufferCreate(EXACT_F64_BYTES)
				bufferWriteU8(data, 0, 255)
				bufferWriteF64(data, 1, value)
				return data
			end
			if value>=128 and value<32768 then
				local out: buffer=bufferCreate(3)
				bufferWriteU8(out,0,3+(32-countlz(value))*16)
				buffer.writeu16(out,1,value*2)
				return out
			end
			if value>=32768 and value<=SAFE_INTEGER then return encodeInteger(value,false) end
			if value < -64 and value>=-SAFE_INTEGER then return encodeInteger(-value,true) end
			return encodeNumber(value)
		end
	end
	return coldAdd(a, b)
end
function NanoNum.sub(a: MathValue, b: MathValue): buffer
	local ax: number?,bx: number?
	local at,bt=type(a),type(b)
	if at=="buffer" and bt=="buffer" then
		local ha,hb=bufferReadU8(a :: buffer,0),bufferReadU8(b :: buffer,0)
		if ha==255 and hb==255 then
			ax,bx=bufferReadF64(a :: buffer,1),bufferReadF64(b :: buffer,1)
		elseif band(ha,143)==131 and band(hb,143)==131 then
			local wa,wb=buffer.readu16(a :: buffer,1),buffer.readu16(b :: buffer,1)
			if band(wa,1)~=0 then wa=buffer.readu32(a :: buffer,1);ha+=256 end
			if band(wb,1)~=0 then wb=buffer.readu32(b :: buffer,1);hb+=256 end
			local x: number=bit32.extract(wa,1,bit32.rshift(ha,4))
			local y: number=bit32.extract(wb,1,bit32.rshift(hb,4))
			local v: number=x-y
			local magnitude: number=abs(v)
			if magnitude>=128 and magnitude<32768 then
				local out: buffer=bufferCreate(3)
				bufferWriteU8(out,0,(if v<0 then 11 else 3)+(32-countlz(magnitude))*16)
				buffer.writeu16(out,1,magnitude*2)
				return out
			end
			if v>=128 and v<=SAFE_INTEGER then return encodeInteger(v,false) end
			return encodeNumber(v)
		elseif band(bit32.bor(ha,hb),1)==0 then
			return encodeNumber((ha-hb)*0.5)
		end
	end
	if ax==nil then ax,bx=operand(a),operand(b) end
	if ax ~= nil and bx ~= nil then
		local value: number = ax - bx
		if abs(value) < huge then
			if value ~= floor(value) then
				local data: buffer = bufferCreate(EXACT_F64_BYTES)
				bufferWriteU8(data, 0, 255)
				bufferWriteF64(data, 1, value)
				return data
			end
			if value>=128 and value<32768 then
				local out: buffer=bufferCreate(3)
				bufferWriteU8(out,0,3+(32-countlz(value))*16)
				buffer.writeu16(out,1,value*2)
				return out
			end
			if value>=32768 and value<=SAFE_INTEGER then return encodeInteger(value,false) end
			if value < -64 and value>=-SAFE_INTEGER then return encodeInteger(-value,true) end
			return encodeNumber(value)
		end
	end
	return coldSub(a, b)
end
function NanoNum.mul(a: MathValue, b: MathValue): buffer
	local ax: number?,bx: number?
	local at,bt=type(a),type(b)
	if at=="buffer" and bt=="buffer" then
		local ha,hb=bufferReadU8(a :: buffer,0),bufferReadU8(b :: buffer,0)
		if ha==255 and hb==255 then
			ax,bx=bufferReadF64(a :: buffer,1),bufferReadF64(b :: buffer,1)
		elseif band(ha,143)==131 and band(hb,143)==131 then
			local wa,wb=buffer.readu16(a :: buffer,1),buffer.readu16(b :: buffer,1)
			if band(wa,1)~=0 then wa=buffer.readu32(a :: buffer,1);ha+=256 end
			if band(wb,1)~=0 then wb=buffer.readu32(b :: buffer,1);hb+=256 end
			local v: number=bit32.extract(wa,1,bit32.rshift(ha,4))*bit32.extract(wb,1,bit32.rshift(hb,4))
			if v>=32768 and v<2147483648 then
				if v>=8388608 then
					local out: buffer=bufferCreate(5)
					bufferWriteU8(out,0,259-countlz(v)*16)
					buffer.writeu32(out,1,v*2+1)
					return out
				end
				local out: buffer=bufferCreate(4)
				buffer.writeu32(out,0,515-countlz(v)*16+v*512)
				return out
			end
			if v>=128 and v<=SAFE_INTEGER then return encodeInteger(v,false) end
			return encodeNumber(v)
		elseif band(bit32.bor(ha,hb),1)==0 then
			return encodeNumber(ha*hb*0.25)
		end
	end
	if ax==nil then ax,bx=operand(a),operand(b) end
	if ax ~= nil and bx ~= nil then
		local value: number = ax * bx
		if abs(value) < huge and (value ~= 0 or ax == 0 or bx == 0) then
			if value ~= floor(value) then
				local data: buffer = bufferCreate(EXACT_F64_BYTES)
				bufferWriteU8(data, 0, 255)
				bufferWriteF64(data, 1, value)
				return data
			end
			if value>=128 and value<32768 then
				local out: buffer=bufferCreate(3)
				bufferWriteU8(out,0,3+(32-countlz(value))*16)
				buffer.writeu16(out,1,value*2)
				return out
			end
			if value>=32768 and value<=SAFE_INTEGER then return encodeInteger(value,false) end
			if value < -64 and value>=-SAFE_INTEGER then return encodeInteger(-value,true) end
			return encodeNumber(value)
		end
	end
	return coldMul(a, b)
end
function NanoNum.div(a: MathValue, b: MathValue): buffer
	local ax: number?,bx: number?
	local at,bt=type(a),type(b)
	if at=="buffer" and bt=="buffer" then
		local ha,hb=bufferReadU8(a :: buffer,0),bufferReadU8(b :: buffer,0)
		if ha==255 and hb==255 then
			ax,bx=bufferReadF64(a :: buffer,1),bufferReadF64(b :: buffer,1)
		elseif band(ha,143)==131 and band(hb,143)==131 then
			local wa,wb=buffer.readu16(a :: buffer,1),buffer.readu16(b :: buffer,1)
			if band(wa,1)~=0 then wa=buffer.readu32(a :: buffer,1);ha+=256 end
			if band(wb,1)~=0 then wb=buffer.readu32(b :: buffer,1);hb+=256 end
			local x: number=bit32.extract(wa,1,bit32.rshift(ha,4))
			local y: number=bit32.extract(wb,1,bit32.rshift(hb,4))
			if y==0 then return coldDiv(a,b) end
			local v: number=x/y
			if v~=floor(v) then
				local out: buffer=bufferCreate(9)
				bufferWriteU8(out,0,255)
				bufferWriteF64(out,1,v)
				return out
			end
			return encodeNumber(v)
		elseif band(bit32.bor(ha,hb),1)==0 and hb~=0 then
			return encodeNumber(ha/hb)
		end
	end
	if ax==nil then ax,bx=operand(a),operand(b) end
	if ax ~= nil and bx ~= nil and bx ~= 0 and abs(bx) < huge then
		local value: number = ax / bx
		if abs(value) < huge and (value ~= 0 or ax == 0) then
			if value ~= floor(value) then
				local data: buffer = bufferCreate(EXACT_F64_BYTES)
				bufferWriteU8(data, 0, 255)
				bufferWriteF64(data, 1, value)
				return data
			end
			return encodeNumber(value)
		end
	end
	return coldDiv(a, b)
end
function NanoNum.pow(a: MathValue, b: MathValue): buffer
	local ax: number?, bx: number? = directFiniteNumber(a), directFiniteNumber(b)
	if ax ~= nil and bx ~= nil then
		if bx == 0 or ax == 1 then return encodeNumber(1) end
		if ax >= 0 or bx == floor(bx) then
			local value: number = ax ^ bx
			if abs(value) < huge and (value ~= 0 or ax == 0) then
				return encodeNumber(value)
			end
		end
	end
	return coldPow(a, b)
end
function NanoNum.compare(a: MathValue, b: MathValue): number
	local at,bt=type(a),type(b)
	if at=="buffer" and bt=="buffer" then
		local ha,hb = bufferReadU8(a :: buffer,0),bufferReadU8(b :: buffer,0)
		if ha==255 and hb==255 then
			local x,y=bufferReadF64(a :: buffer,1),bufferReadF64(b :: buffer,1)
			if x~=x or y~=y then return NAN end
			return if x<y then -1 elseif x>y then 1 else 0
		end
		if band(ha,143)==131 and band(hb,143)==131 then
			local wa,wb = buffer.readu16(a :: buffer,1),buffer.readu16(b :: buffer,1)
			if band(wa,1)~=0 then wa=buffer.readu32(a :: buffer,1);ha+=256 end
			if band(wb,1)~=0 then wb=buffer.readu32(b :: buffer,1);hb+=256 end
			local x: number=bit32.extract(wa,1,bit32.rshift(ha,4))
			local y: number=bit32.extract(wb,1,bit32.rshift(hb,4))
			return if x<y then -1 elseif x>y then 1 else 0
		end
		if band(bit32.bor(ha,hb),1)==0 then return if ha<hb then -1 elseif ha>hb then 1 else 0 end
	elseif at == "number" and bt == "number" then
		local x,y=a :: number,b :: number
		if x ~= x or y ~= y then return NAN end
		return x < y and -1 or (x > y and 1 or 0)
	end
	local x: number?, y: number? = directFiniteNumber(a), directFiniteNumber(b)
	if x ~= nil and y ~= nil then return x < y and -1 or (x > y and 1 or 0) end
	return coldCompare(a, b)
end
NanoNum.compareBB=NanoNum.compare
function NanoNum.neq(a: MathValue,b: MathValue): boolean return NanoNum.compare(a,b)~=0 end
function NanoNum.eq(a: MathValue, b: MathValue): boolean
	if type(a)=="number" and type(b)=="number" then return a == b end
	return NanoNum.compare(a,b) == 0
end
function NanoNum.lt(a: MathValue, b: MathValue): boolean
	if type(a)=="number" and type(b)=="number" then return a < b end
	return NanoNum.compare(a,b) < 0
end
function NanoNum.lte(a: MathValue, b: MathValue): boolean
	if type(a)=="number" and type(b)=="number" then return a <= b end
	return NanoNum.compare(a,b) <= 0
end
function NanoNum.gt(a: MathValue, b: MathValue): boolean
	if type(a)=="number" and type(b)=="number" then return a > b end
	return NanoNum.compare(a,b) > 0
end
function NanoNum.gte(a: MathValue, b: MathValue): boolean
	if type(a)=="number" and type(b)=="number" then return a >= b end
	return NanoNum.compare(a,b) >= 0
end
function NanoNum.sign(value: MathValue): number
	local x: number?=directFiniteNumber(value)
	if x then return math.sign(x) end
	return coldSign(value)
end
function NanoNum.neg(value: MathValue): buffer
	local x: number?=directFiniteNumber(value)
	if x then return encodeNumber(-x) end
	return coldNeg(value)
end
function NanoNum.abs(value: MathValue): buffer
	if type(value)=="number" then return encodeNumber(abs(value :: number)) end
	local x: number?=directFiniteNumber(value)
	if x then return encodeNumber(abs(x)) end
	return coldAbs(value)
end
function NanoNum.reciprocal(value: MathValue): buffer
	local x: number? = directFiniteNumber(value)
	if x ~= nil then
		if x == 0 then return makeSpecial(SPECIAL_POS_INF) end
		local result: number = 1 / x
		if result ~= 0 and result ~= huge and result ~= -huge then
			return encodeNumber(result)
		end
	end
	return coldReciprocal(value)
end
function NanoNum.copySign(value: MathValue, signSource: MathValue): buffer
	local k: number, a: number, b: number = decodeReg(value)
	local sk: number = decodeReg(signSource)
	if abs(k) == K_NAN or abs(sk) == K_NAN then return makeSpecial(SPECIAL_NAN) end
	if sk < 0 then k = -abs(k) else k = abs(k) end
	return encodeReg(k, a, b)
end
function NanoNum.toNumber(value: MathValue): number
	if type(value)=="buffer" then
		local data: buffer=value :: buffer
		local first: number=bufferReadU8(data,0)
		if first==255 then return bufferReadF64(data,1) end
		if band(first,143)==131 then
			local word: number=buffer.readu16(data,1)
			if band(word,1)==0 then return bit32.extract(word,1,bit32.rshift(first,4)) end
			return bit32.extract(buffer.readu32(data,1),1,16+bit32.rshift(first,4))
		end
		if band(first,1)==0 then return first*0.5 end
		if band(first,3)==1 then return -1-bit32.rshift(first,2) end
		if band(first,7)==3 then
			if first==3 then
				local head: number=buffer.readu16(data,0)
				local width: number=bit32.extract(head,9,5)
				if band(head,256)==0 and width>10 and width<=18 then
					return buffer.readu32(data,2)*4+bit32.rshift(head,14)+bit32.extract(buffer.readu16(data,6),0,width-2)*17179869184
				end
			end
			local magnitude: number?=packedMagnitude(data)
			if magnitude then return if band(first,8)==0 then magnitude else -magnitude end
		end
	elseif type(value)=="number" then return value :: number end
	return coldToNumber(value)
end
function NanoNum.toNumberSafe(value: MathValue): number?
	local k: number, a: number, b: number = decodeReg(value)
	local n: number = regToNumber(k, a, b)
	if n ~= n or n == huge or n == -huge or (n == 0 and k ~= 0) then return nil end
	return n
end
function NanoNum.isNaN(value: MathValue): boolean
	-- v2.4.2 primitive fast path: zero allocations and no decoder calls.
	if typeof(value) == "number" then return value ~= value end
	local k: number = decodeReg(value)
	return abs(k) == K_NAN
end
function NanoNum.isInfinite(value: MathValue): boolean
	-- v2.4.2 primitive fast path: zero allocations and no decoder calls.
	if typeof(value) == "number" then return value == huge or value == -huge end
	local k: number = decodeReg(value)
	return abs(k) == K_INF
end
function NanoNum.isFinite(value: MathValue): boolean
	-- v2.4.2 primitive fast path: zero allocations and no decoder calls.
	if typeof(value) == "number" then return abs(value) < huge end
	local k: number = decodeReg(value)
	return abs(k) ~= K_NAN and abs(k) ~= K_INF
end
function NanoNum.isZero(value: MathValue): boolean
	-- v2.4.2 primitive fast path: zero allocations and no decoder calls.
	if typeof(value) == "number" then return value == 0 end
	local k: number = decodeReg(value)
	return k == 0
end
function NanoNum.isInteger(value: MathValue): boolean
	-- v2.4.2 primitive fast path: zero allocations and no decoder calls.
	if typeof(value) == "number" then return abs(value) < huge and value == floor(value) end
	local k: number, a: number, b: number = decodeReg(value)
	return regIsInteger(k, a, b)
end
function NanoNum.isOdd(value: MathValue): boolean
	-- v2.4.2 primitive fast path: zero allocations and no decoder calls.
	if typeof(value) == "number" then if abs(value) <= SAFE_INTEGER then return value == floor(value) and value % 2 ~= 0 end end
	local k: number, a: number, b: number = decodeReg(value)
	return regIsOdd(k, a, b)
end
function NanoNum.isEven(value: MathValue): boolean
	-- v2.4.2 primitive fast path: zero allocations and no decoder calls.
	if typeof(value) == "number" then if abs(value) <= SAFE_INTEGER then return value == floor(value) and value % 2 == 0 end end
	local k: number, a: number, b: number = decodeReg(value)
	return regIsInteger(k, a, b) and not regIsOdd(k, a, b)
end
function NanoNum.isPositive(value: MathValue): boolean
	-- v2.4.2 primitive fast path: zero allocations and no decoder calls.
	if typeof(value) == "number" then return value > 0 and value == value end
	local k: number = decodeReg(value)
	return k > 0 and abs(k) ~= K_NAN
end
function NanoNum.isNegative(value: MathValue): boolean
	-- v2.4.2 primitive fast path: zero allocations and no decoder calls.
	if typeof(value) == "number" then return value < 0 and value == value end
	local k: number = decodeReg(value)
	return k < 0 and abs(k) ~= K_NAN
end
function NanoNum.min(a: MathValue, b: MathValue): buffer
	if type(a)=="buffer" and type(b)=="buffer" then
		local x,y=bufferReadU8(a,0),bufferReadU8(b,0)
		if band(bit32.bor(x,y),1)==0 then
			local out: buffer=bufferCreate(1)
			bufferWriteU8(out,0,if x<y then x else y)
			return out
		end
	end
	if type(a)=="number" and type(b)=="number" then
		if a~=a or b~=b then return makeSpecial(SPECIAL_NAN) end
		return encodeNumber(math.min(a,b))
	end
	local ax: number?, bx: number? = directFiniteNumber(a), directFiniteNumber(b)
	if ax ~= nil and bx ~= nil then
		local value: number = ax <= bx and ax or bx
		return encodeNumber(value)
	end
	local ak: number, aa: number, ab: number = decodeReg(a)
	local bk: number, ba: number, bb: number = decodeReg(b)
	if abs(ak) == K_NAN or abs(bk) == K_NAN then return makeSpecial(SPECIAL_NAN) end
	if regCompare(ak, aa, ab, bk, ba, bb) <= 0 then return encodeReg(ak, aa, ab) end
	return encodeReg(bk, ba, bb)
end
function NanoNum.max(a: MathValue, b: MathValue): buffer
	if type(a)=="buffer" and type(b)=="buffer" then
		local x,y=bufferReadU8(a,0),bufferReadU8(b,0)
		if band(bit32.bor(x,y),1)==0 then
			local out: buffer=bufferCreate(1)
			bufferWriteU8(out,0,if x>y then x else y)
			return out
		end
	end
	if type(a)=="number" and type(b)=="number" then
		if a~=a or b~=b then return makeSpecial(SPECIAL_NAN) end
		return encodeNumber(math.max(a,b))
	end
	local ax: number?, bx: number? = directFiniteNumber(a), directFiniteNumber(b)
	if ax ~= nil and bx ~= nil then
		local value: number = ax >= bx and ax or bx
		return encodeNumber(value)
	end
	local ak: number, aa: number, ab: number = decodeReg(a)
	local bk: number, ba: number, bb: number = decodeReg(b)
	if abs(ak) == K_NAN or abs(bk) == K_NAN then return makeSpecial(SPECIAL_NAN) end
	if regCompare(ak, aa, ab, bk, ba, bb) >= 0 then return encodeReg(ak, aa, ab) end
	return encodeReg(bk, ba, bb)
end
function NanoNum.clamp(value: MathValue, low: MathValue, high: MathValue): buffer
	local vk: number, va: number, vb: number = decodeReg(value)
	local lk: number, la: number, lb: number = decodeReg(low)
	local hk: number, ha: number, hb: number = decodeReg(high)
	if abs(vk) == K_NAN or abs(lk) == K_NAN or abs(hk) == K_NAN then return makeSpecial(SPECIAL_NAN) end
	if regCompare(lk, la, lb, hk, ha, hb) > 0 then return makeSpecial(SPECIAL_NAN) end
	if regCompare(vk, va, vb, lk, la, lb) < 0 then return encodeReg(lk, la, lb) end
	if regCompare(vk, va, vb, hk, ha, hb) > 0 then return encodeReg(hk, ha, hb) end
	return encodeReg(vk, va, vb)
end
function NanoNum.clamp01(value: MathValue): buffer return NanoNum.clamp(value, 0, 1) end
function NanoNum.floor(value: MathValue): buffer
	-- Direct finite number kernel: one-byte or exact-f64 encoding without register decoding.
	if typeof(value) == "number" and abs(value) < huge then
		local n: number = floor(value)
		if n >= 0 and n <= 127 then local data = bufferCreate(1); bufferWriteU8(data, 0, n * 2); return data end
		if n < 0 and n >= -64 then local data = bufferCreate(1); bufferWriteU8(data, 0, 1 + (-n - 1) * 4); return data end
		return encodeNumber(n)
	end
	local k: number, a: number, b: number = decodeReg(value)
	if abs(k) >= K_LOG and abs(k) <= K_HYPER_LAYER and a < 0 then return NanoNum.fromNumber(k < 0 and -1 or 0) end
	local n: number = regToNumber(k, a, b)
	if n == n and n ~= huge and n ~= -huge then return NanoNum.fromNumber(floor(n)) end
	if abs(k) == K_LOG or abs(k) == K_LAYER or abs(k) == K_LAYER_LOG or abs(k) == K_HYPER_LAYER then
		if a < 0 then return NanoNum.fromNumber(k < 0 and -1 or 0) end
		return encodeReg(k, a, b)
	end
	return encodeReg(k, a, b)
end
function NanoNum.ceil(value: MathValue): buffer
	-- Direct finite number kernel: one-byte or exact-f64 encoding without register decoding.
	if typeof(value) == "number" and abs(value) < huge then
		local n: number = ceil(value)
		if n >= 0 and n <= 127 then local data = bufferCreate(1); bufferWriteU8(data, 0, n * 2); return data end
		if n < 0 and n >= -64 then local data = bufferCreate(1); bufferWriteU8(data, 0, 1 + (-n - 1) * 4); return data end
		return encodeNumber(n)
	end
	local k: number, a: number, b: number = decodeReg(value)
	if abs(k) >= K_LOG and abs(k) <= K_HYPER_LAYER and a < 0 then return NanoNum.fromNumber(k < 0 and 0 or 1) end
	local n: number = regToNumber(k, a, b)
	if n == n and n ~= huge and n ~= -huge then return NanoNum.fromNumber(ceil(n)) end
	if abs(k) == K_LOG or abs(k) == K_LAYER or abs(k) == K_LAYER_LOG or abs(k) == K_HYPER_LAYER then
		if a < 0 then return NanoNum.fromNumber(k < 0 and 0 or 1) end
		return encodeReg(k, a, b)
	end
	return encodeReg(k, a, b)
end
function NanoNum.trunc(value: MathValue): buffer
	-- Direct finite number kernel: one-byte or exact-f64 encoding without register decoding.
	if typeof(value) == "number" and abs(value) < huge then
		local n: number = value < 0 and ceil(value) or floor(value)
		if n >= 0 and n <= 127 then local data = bufferCreate(1); bufferWriteU8(data, 0, n * 2); return data end
		if n < 0 and n >= -64 then local data = bufferCreate(1); bufferWriteU8(data, 0, 1 + (-n - 1) * 4); return data end
		return encodeNumber(n)
	end
	local k: number, a: number, b: number = decodeReg(value)
	local n: number = regToNumber(k, a, b)
	if n == n and n ~= huge and n ~= -huge then return NanoNum.fromNumber(n < 0 and ceil(n) or floor(n)) end
	if abs(k) == K_NAN then return makeSpecial(SPECIAL_NAN) end
	if abs(k) == K_INF then return encodeReg(k, a, b) end
	if abs(k) == K_LOG or abs(k) == K_LAYER or abs(k) == K_LAYER_LOG or abs(k) == K_HYPER_LAYER then
		if a < 0 then return NanoNum.fromNumber(0) end
		return encodeReg(k, a, b)
	end
	return encodeReg(k, a, b)
end
-- Use the shortest round-trip decimal spelling for halfway decisions.
-- Cutting decimal digits avoids a second binary rounding during scaling.
function NanoNum.round(value: MathValue, decimals: number?): buffer
	local places: number=decimals or 0
	if places~=floor(places) or places< -308 or places>308 then return makeSpecial(SPECIAL_NAN) end
	if type(value)=="string" or type(value)=="table" then value=NanoNum.compile(value) end
	local n: number?=directFiniteNumber(value)
	if n then
		if places==0 then return encodeNumber(math.round(n)) end
		if n==0 or (places>0 and n==floor(n)) then return encodeNumber(n) end
		-- Below 1e13, input and product rounding together move scaled
		-- values by less than .01. Confirm ties by converting them back.
		if places>0 and places<=12 then
			local scale: number=POW10_DECIMAL[places+1]
			local scaled: number=abs(n)*scale
			if scaled<1e13 then
				local fraction: number=scaled-floor(scaled)
				if abs(fraction-0.5)>0.01 or (fraction==0.5 and scaled/scale==abs(n)) then
					local result: number=math.round(scaled)/scale
					return encodeNumber(if n<0 then -result else result)
				end
			end
		end
		local text: string=tostring(abs(n))
		local mark: number?=find(text,"e",1,true)
		local exponent: number=0
		if mark then
			exponent=tonumber(sub(text,mark+1)) :: number
			text=sub(text,1,mark-1)
		end
		local dot: number?=find(text,".",1,true)
		local cut: number=(if dot then dot-1 else #text)+places+exponent
		if dot then text=sub(text,1,dot-1)..sub(text,dot+1) end
		if cut>=#text then return encodeNumber(n) end
		if cut<0 then return encodeNumber(0) end
		local up: boolean=byte(text,cut+1)>=53
		local digits: string=sub(text,1,cut)
		if up then
			local i: number=cut
			while i>0 and byte(text,i)==57 do i-=1 end
			digits=(if i==0 then "1" else sub(text,1,i-1)..string.char(byte(text,i)+1))..string.rep("0",cut-i)
		elseif cut==0 then return encodeNumber(0) end
		local result: number=tonumber(digits.."e"..tostring(-places)) :: number
		if result==huge then return NanoNum.fromLog10(log10(tonumber(digits) :: number)-places,n<0) end
		return encodeNumber(if n<0 then -result else result)
	end
	local k: number, a: number, b: number = decodeReg(value)
	if abs(k) == K_LOG or abs(k) == K_LAYER or abs(k) == K_LAYER_LOG or abs(k) == K_HYPER_LAYER then
		if a < 0 then return NanoNum.fromNumber(0) end
		return encodeReg(k, a, b)
	end
	return encodeReg(k, a, b)
end
function NanoNum.frac(value: MathValue): buffer
	local k: number, a: number, b: number = decodeReg(value)
	if abs(k) == K_NAN or abs(k) == K_INF then return makeSpecial(SPECIAL_NAN) end
	local n: number = regToNumber(k, a, b)
	if n == n and n ~= huge and n ~= -huge then
		if n == 0 and k ~= 0 and (abs(k) == K_LOG or abs(k) == K_LAYER or abs(k) == K_LAYER_LOG or abs(k) == K_HYPER_LAYER) and a < 0 then return encodeReg(k, a, b) end
		return NanoNum.fromNumber(n - (n < 0 and ceil(n) or floor(n)))
	end
	if regIsInteger(k, a, b) then return NanoNum.fromNumber(0) end
	if (abs(k) == K_LOG or abs(k) == K_LAYER or abs(k) == K_LAYER_LOG or abs(k) == K_HYPER_LAYER) and a < 0 then return encodeReg(k, a, b) end
	return makeSpecial(SPECIAL_NAN)
end
local function exactInteger(value: MathValue): number?
	if typeof(value) == "string" or typeof(value) == "table" then value = NanoNum.compile(value) end
	local x: number? = directFiniteNumber(value)
	if x ~= nil and x == floor(x) and abs(x) <= SAFE_INTEGER then return x end
	return nil
end
function NanoNum.mod(a: MathValue, b: MathValue): buffer
	local ak: number, aa: number, ab: number = decodeReg(a)
	local bk: number, ba: number, bb: number = decodeReg(b)
	if abs(ak) == K_NAN or abs(bk) == K_NAN or bk == 0 or abs(ak) == K_INF or abs(bk) == K_INF then return makeSpecial(SPECIAL_NAN) end
	if ak == 0 then return encodeNumber(0) end
	if abs(ak) ~= K_NUM or abs(bk) ~= K_NUM then
		local cmp: number = regAbsCompare(ak, aa, ab, bk, ba, bb)
		if cmp == 0 then return encodeNumber(0) end
		if cmp < 0 then
			if (ak < 0) == (bk < 0) then return encodeReg(ak, aa, ab) end
			local k, a0, b0 = regAdd(ak, aa, ab, bk, ba, bb)
			return encodeReg(k, a0, b0)
		end
	end
	local x: number = regToNumber(ak, aa, ab)
	local y: number = regToNumber(bk, ba, bb)
	if x == x and y == y and x ~= huge and x ~= -huge and y ~= huge and y ~= -huge and y ~= 0 then
		local r: number=math.fmod(x,y)
		if r~=0 and (r<0)~=(y<0) then r+=y end
		return encodeNumber(r)
	end
	return makeSpecial(SPECIAL_NAN)
end
function NanoNum.fmod(a: MathValue, b: MathValue): buffer
	local ak: number, aa: number, ab: number = decodeReg(a)
	local bk: number, ba: number, bb: number = decodeReg(b)
	if abs(ak) == K_NAN or abs(bk) == K_NAN or bk == 0 or abs(ak) == K_INF then return makeSpecial(SPECIAL_NAN) end
	if abs(bk) == K_INF then return encodeReg(ak, aa, ab) end
	if ak == 0 then return encodeNumber(0) end
	if abs(ak) ~= K_NUM or abs(bk) ~= K_NUM then
		local cmp: number = regAbsCompare(ak, aa, ab, bk, ba, bb)
		if cmp == 0 then return encodeNumber(0) end
		if cmp < 0 then return encodeReg(ak, aa, ab) end
	end
	local x: number = regToNumber(ak, aa, ab)
	local y: number = regToNumber(bk, ba, bb)
	if x == x and y == y and x ~= huge and x ~= -huge and y ~= huge and y ~= -huge and y ~= 0 then
		local r: number = math.fmod(x, y)
		return NanoNum.fromNumber(r)
	end
	return makeSpecial(SPECIAL_NAN)
end
function NanoNum.divmod(a: MathValue, b: MathValue): (buffer, buffer)
	local ak: number, aa: number, ab: number = decodeReg(a)
	local bk: number, ba: number, bb: number = decodeReg(b)
	if abs(ak) == K_NAN or abs(bk) == K_NAN or bk == 0 or abs(ak) == K_INF or abs(bk) == K_INF then
		return makeSpecial(SPECIAL_NAN),makeSpecial(SPECIAL_NAN)
	end
	if ak == 0 then return encodeNumber(0), encodeNumber(0) end
	if abs(ak) ~= K_NUM or abs(bk) ~= K_NUM then
		local cmp: number = regAbsCompare(ak, aa, ab, bk, ba, bb)
		local opposite: boolean = (ak < 0) ~= (bk < 0)
		if cmp == 0 then return encodeNumber(if opposite then -1 else 1), encodeNumber(0) end
		if cmp < 0 then
			if not opposite then return encodeNumber(0), encodeReg(ak, aa, ab) end
			local k, a0, b0 = regAdd(ak, aa, ab, bk, ba, bb)
			return encodeNumber(-1), encodeReg(k, a0, b0)
		end
	end
	local x: number = regToNumber(ak, aa, ab)
	local y: number = regToNumber(bk, ba, bb)
	if x == x and y == y and x ~= huge and x ~= -huge and y ~= huge and y ~= -huge and y ~= 0 then
		local r: number=math.fmod(x,y)
		local adjust: boolean=r~=0 and (r<0)~=(y<0)
		local quotient: number=x/y
		local ratio: number=abs(quotient)
		if ratio<=9007199254740992 then
			-- When division rounds up to an integer, fmod still retains the lost fraction.
			local whole: number=floor(ratio)
			if ratio==whole and abs(r)>abs(y)*0.5 then whole-=1 end
			quotient=if (x<0)~=(y<0) then -whole else whole
			if adjust then quotient-=1 end
		end
		if adjust then r+=y end
		if quotient == huge or quotient == -huge then return NanoNum.floor(NanoNum.div(a, b)), encodeNumber(r) end
		return encodeNumber(floor(quotient)), encodeNumber(r)
	end
	return makeSpecial(SPECIAL_NAN),makeSpecial(SPECIAL_NAN)
end
function NanoNum.log10(value: MathValue): buffer
	local x: number? = directFiniteNumber(value)
	if x ~= nil and (x > 0) then
		local result: number = log10(x)
		if result == result and result ~= huge and result ~= -huge and (result ~= 0 or x == 1) then
			return encodeNumber(result)
		end
	end
	return coldLog10(value)
end
function NanoNum.ln(value: MathValue): buffer
	local x: number?=directFiniteNumber(value)
	if x and x>0 then
		local v: number=log(x)
		if v==floor(v) then return encodeNumber(v) end
		local out: buffer=bufferCreate(9)
		bufferWriteU8(out,0,255)
		bufferWriteF64(out,1,v)
		return out
	end
	return coldLn(value)
end
function NanoNum.log(value: MathValue, base: MathValue?): buffer
	if base == nil then return NanoNum.ln(value) end
	local vk: number, va: number, vb: number = decodeReg(value)
	local bk: number, ba: number, bb: number = decodeReg(base)
	if abs(bk) == K_NAN or abs(bk) == K_INF or regCompare(bk, ba, bb, 0, 0, 0) <= 0 or regCompare(bk, ba, bb, K_NUM, 1, 0) == 0 then return makeSpecial(SPECIAL_NAN) end
	local lk: number, la: number, lb: number = regLog10(vk, va, vb)
	local rk: number, ra: number, rb: number = regLog10(bk, ba, bb)
	lk, la, lb = regDiv(lk, la, lb, rk, ra, rb)
	return encodeReg(lk, la, lb)
end
function NanoNum.log2(value: MathValue): buffer
	local x: number? = directFiniteNumber(value)
	if x ~= nil and (x > 0) then
		local result: number = log(x, 2)
		if result == result and result ~= huge and result ~= -huge and (result ~= 0 or x == 1) then
			return encodeNumber(result)
		end
	end
	return coldLog2(value)
end
function NanoNum.log1p(value: MathValue): buffer
	local k: number, a: number, b: number = decodeReg(value)
	local n: number = regToNumber(k, a, b)
	if n == 0 and k ~= 0 and (abs(k) == K_LOG or abs(k) == K_LAYER or abs(k) == K_LAYER_LOG or abs(k) == K_HYPER_LAYER) and a < 0 then return encodeReg(k, a, b) end
	if n == n and n ~= huge and n ~= -huge then
		if n < -1 then return makeSpecial(SPECIAL_NAN) end
		if n == -1 then return makeSpecial(SPECIAL_NEG_INF) end
		-- Recover the rounding error of 1+n near zero.
		if abs(n) <= 0.001 then return encodeNumber(n + n*n*(-1/2 + n*(1/3 + n*(-1/4 + n*(1/5 - n/6))))) end
		local u: number = 1 + n
		if abs(n) < 0.5 then return encodeNumber(log(u) + (n - (u - 1)) / u) end
		return encodeNumber(log(u))
	end
	return NanoNum.ln(NanoNum.add(1, value))
end
function NanoNum.exp(value: MathValue): buffer
	local x: number? = directFiniteNumber(value)
	if x ~= nil then
		local result: number = exp(x)
		if result == result and result ~= huge and result ~= -huge and result ~= 0 then
			return encodeNumber(result)
		end
	end
	return coldExp(value)
end
function NanoNum.exp2(value: MathValue): buffer
	local x: number? = directFiniteNumber(value)
	if x ~= nil then
		local result: number = 2 ^ x
		if result == result and result ~= huge and result ~= -huge and result ~= 0 then
			return encodeNumber(result)
		end
	end
	return coldExp2(value)
end
function NanoNum.expm1(value: MathValue): buffer
	local k: number, a: number, b: number = decodeReg(value)
	local n: number = regToNumber(k, a, b)
	if n == 0 and k ~= 0 and (abs(k) == K_LOG or abs(k) == K_LAYER or abs(k) == K_LAYER_LOG or abs(k) == K_HYPER_LAYER) and a < 0 then return encodeReg(k, a, b) end
	if n == n and n ~= huge and n ~= -huge then
		-- Taylor through degree 12, evaluated in Horner form.
		if abs(n) <= 0.25 then
			local q: number = 1/479001600
			q = 1/39916800 + n*q
			q = 1/3628800 + n*q
			q = 1/362880 + n*q
			q = 1/40320 + n*q
			q = 1/5040 + n*q
			q = 1/720 + n*q
			q = 1/120 + n*q
			q = 1/24 + n*q
			q = 1/6 + n*q
			q = 1/2 + n*q
			return encodeNumber(n + n*(n*q))
		end
		local native: number = exp(n) - 1
		if native == native and native ~= huge and native ~= -huge then return NanoNum.fromNumber(native) end
	end
	local ck: number, ca: number, cb: number = regFromNumber(LOG10_E)
	k, a, b = regMul(k, a, b, ck, ca, cb)
	k, a, b = regPow10(k, a, b)
	local oneK, oneA, oneB = K_NUM, 1, 0
	k, a, b = regSub(k, a, b, oneK, oneA, oneB)
	return encodeReg(k, a, b)
end
function NanoNum.pow10(value: MathValue): buffer
	local k: number, a: number, b: number = decodeReg(value)
	k, a, b = regPow10(k, a, b)
	return encodeReg(k, a, b)
end
function NanoNum.powInt(base: MathValue, exponent: MathValue): buffer
	local ek: number, ea: number, eb: number = decodeReg(exponent)
	if not regIsInteger(ek, ea, eb) then return makeSpecial(SPECIAL_NAN) end
	local bk: number, ba: number, bb: number = decodeReg(base)
	bk, ba, bb = regPow(bk, ba, bb, ek, ea, eb)
	return encodeReg(bk, ba, bb)
end
function NanoNum.sqrt(value: MathValue): buffer
	local x: number? = directFiniteNumber(value)
	if x ~= nil and (x >= 0) then
		local result: number = sqrt(x)
		if result == result and result ~= huge and result ~= -huge and (result ~= 0 or x == 0) then
			return encodeNumber(result)
		end
	end
	return coldSqrt(value)
end
local function finiteCubeRoot(x: number): number
	if x==0 then return 0 end
	-- Work on a small mantissa so that the Newton correction cannot overflow.
	local mantissa,exponent=math.frexp(abs(x))
	local power: number=floor(exponent/3)
	local scaled: number=math.ldexp(mantissa,exponent-power*3)
	local y: number=scaled^(1/3)
	y+=(scaled-y*y*y)/(3*y*y)
	local result: number=math.ldexp(y,power)
	if abs(x)<=SAFE_INTEGER and x==floor(x) then
		local nearest: number=math.round(result)
		if nearest*nearest*nearest==abs(x) then result=nearest end
	end
	return if x<0 then -result else result
end
function NanoNum.cbrt(value: MathValue): buffer
	local x: number?=directFiniteNumber(value)
	if x then return encodeNumber(finiteCubeRoot(x)) end
	return NanoNum.root(value,3)
end
function NanoNum.root(value: MathValue, degree: MathValue): buffer
	local vk: number, va: number, vb: number = decodeReg(value)
	local dk: number, da: number, db: number = decodeReg(degree)
	if abs(vk) == K_NAN or abs(dk) == K_NAN or dk == 0 then return makeSpecial(SPECIAL_NAN) end
	if abs(dk) == K_INF then
		if vk < 0 then return makeSpecial(SPECIAL_NAN) end
		if dk > 0 then
			if vk == 0 then return NanoNum.fromNumber(0) end
			if abs(vk) == K_INF then return makeSpecial(SPECIAL_POS_INF) end
			return NanoNum.fromNumber(1)
		end
		if vk == 0 then return makeSpecial(SPECIAL_POS_INF) end
		if abs(vk) == K_INF then return NanoNum.fromNumber(0) end
		return NanoNum.fromNumber(1)
	end
	if vk < 0 and not regIsOdd(dk, da, db) then return makeSpecial(SPECIAL_NAN) end
	if abs(vk)==K_NUM and abs(dk)==K_NUM and da==floor(da) then
		local exact: number?=nil
		if da==1 then exact=va
		elseif da==2 then exact=sqrt(va)
		elseif da==3 then exact=finiteCubeRoot(va)
		elseif va==1 then exact=1
		elseif da<=52 and va<=SAFE_INTEGER and va==floor(va) then
			local candidate: number=math.round(va^(1/da))
			local check: number=1
			for _=1,da do
				check*=candidate
				if check>va then break end
			end
			if check==va then exact=candidate end
		end
		if exact then
			local result: number=if dk<0 then 1/exact else exact
			if result<huge and result~=0 then return encodeNumber(if vk<0 then -result else result) end
		end
	end
	local oneK, oneA, oneB = K_NUM, 1, 0
	dk, da, db = regDiv(oneK, oneA, oneB, dk, da, db)
	local negative: boolean = vk < 0
	if negative then vk = -vk end
	vk, va, vb = regPow(vk, va, vb, dk, da, db)
	if negative and vk ~= 0 and abs(vk) ~= K_NAN then vk = -vk end
	return encodeReg(vk, va, vb)
end
function NanoNum.square(value: MathValue): buffer
	local x: number? = directFiniteNumber(value)
	if x ~= nil then
		local result: number = x * x
		if result ~= huge and (result ~= 0 or x == 0) then return NanoNum.fromNumber(result) end
	end
	local k: number, a: number, b: number = decodeReg(value)
	k, a, b = regMul(k, a, b, k, a, b)
	return encodeReg(k, a, b)
end
function NanoNum.cube(value: MathValue): buffer
	local x: number? = directFiniteNumber(value)
	if x ~= nil then
		local result: number = x * x * x
		if result ~= huge and result ~= -huge and (result ~= 0 or x == 0) then return NanoNum.fromNumber(result) end
	end
	local k: number, a: number, b: number = decodeReg(value)
	local k2: number, a2: number, b2: number = regMul(k, a, b, k, a, b)
	k, a, b = regMul(k2, a2, b2, k, a, b)
	return encodeReg(k, a, b)
end
function NanoNum.hypot(a: MathValue, b: MathValue): buffer
	local x: number? = directFiniteNumber(a)
	local y: number? = directFiniteNumber(b)
	if x ~= nil and y ~= nil then
		x = abs(x); y = abs(y)
		local m: number = max(x, y)
		if m == 0 then return NanoNum.fromNumber(0) end
		local sx: number = x / m
		local sy: number = y / m
		local result: number = m * sqrt(sx * sx + sy * sy)
		if result ~= huge then return NanoNum.fromNumber(result) end
	end
	local ak: number, aa: number, ab: number = decodeReg(a)
	local bk: number, ba: number, bb: number = decodeReg(b)
	if abs(ak) == K_INF or abs(bk) == K_INF then return makeSpecial(SPECIAL_POS_INF) end
	if abs(ak) == K_NAN or abs(bk) == K_NAN then return makeSpecial(SPECIAL_NAN) end
	local a2k: number, a2a: number, a2b: number = regMul(ak, aa, ab, ak, aa, ab)
	local b2k: number, b2a: number, b2b: number = regMul(bk, ba, bb, bk, ba, bb)
	local sk: number, sa: number, sb: number = regAdd(a2k, a2a, a2b, b2k, b2a, b2b)
	sk, sa, sb = regPow(sk, sa, sb, K_NUM, 0.5, 0)
	return encodeReg(sk, sa, sb)
end
function NanoNum.lerp(a: MathValue, b: MathValue, t: MathValue): buffer
	local x: number? = directFiniteNumber(a)
	local y: number? = directFiniteNumber(b)
	local f: number? = directFiniteNumber(t)
	if x ~= nil and y ~= nil and f ~= nil then
		local result: number = nativeLerp(x, y, f)
		if result == result and result ~= huge and result ~= -huge then return NanoNum.fromNumber(result) end
	end
	local ak: number, aa: number, ab: number = decodeReg(a)
	local bk: number, ba: number, bb: number = decodeReg(b)
	local tk: number, ta: number, tb: number = decodeReg(t)
	if abs(ak) == K_NAN or abs(bk) == K_NAN or abs(tk) == K_NAN then return makeSpecial(SPECIAL_NAN) end
	if tk == 0 then return encodeReg(ak, aa, ab) end
	if regCompare(tk, ta, tb, K_NUM, 1, 0) == 0 then return encodeReg(bk, ba, bb) end
	if regCompare(ak, aa, ab, bk, ba, bb) == 0 then return encodeReg(ak, aa, ab) end
	if tk > 0 and regCompare(tk, ta, tb, K_NUM, 1, 0) < 0 then
		local uk,ua,ub = regSub(K_NUM,1,0,tk,ta,tb)
		local lk,la,lb = regMul(ak,aa,ab,uk,ua,ub)
		local rk,ra,rb = regMul(bk,ba,bb,tk,ta,tb)
		lk,la,lb = regAdd(lk,la,lb,rk,ra,rb)
		return encodeReg(lk,la,lb)
	end
	local dk: number, da: number, db: number = regSub(bk, ba, bb, ak, aa, ab)
	dk, da, db = regMul(dk, da, db, tk, ta, tb)
	ak, aa, ab = regAdd(ak, aa, ab, dk, da, db)
	return encodeReg(ak, aa, ab)
end
function NanoNum.inverseLerp(a: MathValue, b: MathValue, value: MathValue): buffer
	local x: number? = directFiniteNumber(a)
	local y: number? = directFiniteNumber(b)
	local v: number? = directFiniteNumber(value)
	if x ~= nil and y ~= nil and v ~= nil then
		local result: number? = nativeInverseLerp(x, y, v)
		if result == nil then return makeSpecial(SPECIAL_NAN) end
		if result == result and result ~= huge and result ~= -huge then return NanoNum.fromNumber(result) end
	end
	local ak: number, aa: number, ab: number = decodeReg(a)
	local bk: number, ba: number, bb: number = decodeReg(b)
	local vk: number, va: number, vb: number = decodeReg(value)
	local dk: number, da: number, db: number = regSub(bk, ba, bb, ak, aa, ab)
	if dk == 0 then return makeSpecial(SPECIAL_NAN) end
	vk, va, vb = regSub(vk, va, vb, ak, aa, ab)
	vk, va, vb = regDiv(vk, va, vb, dk, da, db)
	return encodeReg(vk, va, vb)
end
function NanoNum.remap(value: MathValue, inMin: MathValue, inMax: MathValue, outMin: MathValue, outMax: MathValue): buffer
	local v: number? = directFiniteNumber(value)
	local a: number? = directFiniteNumber(inMin)
	local b: number? = directFiniteNumber(inMax)
	local c: number? = directFiniteNumber(outMin)
	local d: number? = directFiniteNumber(outMax)
	if v ~= nil and a ~= nil and b ~= nil and c ~= nil and d ~= nil then
		local t: number? = nativeInverseLerp(a, b, v)
		if t == nil then return makeSpecial(SPECIAL_NAN) end
		local result: number = nativeLerp(c, d, t)
		if result == result and result ~= huge and result ~= -huge then return NanoNum.fromNumber(result) end
	end
	local t = NanoNum.inverseLerp(inMin, inMax, value)
	if NanoNum.isNaN(t) then return t end
	return NanoNum.lerp(outMin, outMax, t)
end
function NanoNum.moveTowards(current: MathValue, target: MathValue, maxDelta: MathValue): buffer
	local x,y,step = directFiniteNumber(current),directFiniteNumber(target),directFiniteNumber(maxDelta)
	if x~=nil and y~=nil and step~=nil and step>=0 then
		local gap: number = y-x
		if abs(gap)<=step then return NanoNum.compile(target) end
		local result: number = if gap<0 then x-step else x+step
		if abs(gap)<huge and abs(result)<huge then return encodeNumber(result) end
	end
	if NanoNum.isNaN(maxDelta) or NanoNum.lt(maxDelta, 0) then return makeSpecial(SPECIAL_NAN) end
	if NanoNum.eq(current, target) then return NanoNum.compile(target) end
	local delta = NanoNum.sub(target, current)
	if NanoNum.lte(NanoNum.abs(delta), maxDelta) then return NanoNum.compile(target) end
	return NanoNum.add(current, NanoNum.mul(maxDelta, NanoNum.sign(delta)))
end
function NanoNum.distance(a: MathValue, b: MathValue): buffer
	local x: number? = directFiniteNumber(a)
	local y: number? = directFiniteNumber(b)
	if x ~= nil and y ~= nil then
		local result: number = abs(x - y)
		if result ~= huge then return NanoNum.fromNumber(result) end
	end
	local ak: number, aa: number, ab: number = decodeReg(a)
	local bk: number, ba: number, bb: number = decodeReg(b)
	if abs(ak) == K_NAN or abs(bk) == K_NAN then return makeSpecial(SPECIAL_NAN) end
	if regCompare(ak, aa, ab, bk, ba, bb) == 0 then return NanoNum.fromNumber(0) end
	ak, aa, ab = regSub(ak, aa, ab, bk, ba, bb)
	ak = abs(ak)
	return encodeReg(ak, aa, ab)
end
function NanoNum.ratio(a: MathValue, b: MathValue): buffer return NanoNum.div(a, b) end
function NanoNum.relativeDifference(a: MathValue, b: MathValue): buffer
	local diff = NanoNum.distance(a, b)
	local scale = NanoNum.max(NanoNum.abs(a), NanoNum.abs(b))
	if NanoNum.isZero(scale) then return NanoNum.fromNumber(0) end
	return NanoNum.div(diff, scale)
end
function NanoNum.approxEq(a: MathValue, b: MathValue, relativeTolerance: MathValue?, absoluteTolerance: MathValue?): boolean
	if NanoNum.isNaN(a) or NanoNum.isNaN(b) then return false end
	if NanoNum.eq(a, b) then return true end
	if NanoNum.isInfinite(a) or NanoNum.isInfinite(b) then return false end
	local rel = relativeTolerance or 1e-9
	local absTol = absoluteTolerance or 0
	if NanoNum.isNaN(rel) or NanoNum.isNaN(absTol) or NanoNum.lt(rel, 0) or NanoNum.lt(absTol, 0) then return false end
	local diff = NanoNum.distance(a, b)
	if NanoNum.lte(diff, absTol) then return true end
	local scale = NanoNum.max(NanoNum.abs(a), NanoNum.abs(b))
	return NanoNum.lte(diff, NanoNum.mul(scale, rel))
end
function NanoNum.orderOfMagnitude(value: MathValue): buffer
	local x: number?=directFiniteNumber(value)
	if x then
		if x==0 then return makeSpecial(SPECIAL_NAN) end
		local v: number=abs(x)
		local e: number=log10(v)
		local p: number=floor(e)
		-- log10 can round up at the predecessor of a power of ten.
		if e==p and p>=-307 and p<=308 and v<10^p then p-=1 end
		return encodeNumber(p)
	end
	if NanoNum.isZero(value) or NanoNum.isNaN(value) then return makeSpecial(SPECIAL_NAN) end
	return NanoNum.floor(NanoNum.log10(NanoNum.abs(value)))
end
function NanoNum.digitCount(value: MathValue): buffer
	local direct: number? = directFiniteNumber(value)
	if direct ~= nil then
		local v: number = abs(direct)
		if v < 1 then return encodeNumber(1) end
		local e: number = log10(v)
		local p: number = floor(e)
		if e == p and v < 10 ^ p then p -= 1 end
		if p < 308 and e > p + 0.999999999999 and v >= 10 ^ (p + 1) then p += 1 end
		return encodeNumber(p + 1)
	end
	local k, a, b = decodeReg(value)
	local kind: number = abs(k)
	if kind == K_NAN or kind == K_INF then return makeSpecial(SPECIAL_NAN) end
	if k == 0 or (kind == K_NUM and a < 1) or (kind >= K_LOG and a < 0) then return encodeNumber(1) end
	if kind == K_NUM then
		local e: number = log10(a)
		local p: number = floor(e)
		if e == p and a < 10 ^ p then p -= 1 end
		return encodeNumber(p + 1)
	end
	if kind == K_LOG then return encodeNumber(floor(a) + 1) end
	local lk, la, lb = regLog10(kind, a, b)
	-- For layered magnitudes the integer floor is represented by the same
	-- coordinate, but the log may normalize to a finite value.
	local n: number = regToNumber(lk, la, lb)
	if n < huge then return encodeNumber(floor(n) + 1) end
	lk, la, lb = regAdd(lk, la, lb, K_NUM, 1, 0)
	return encodeReg(lk, la, lb)
end
function NanoNum.smoothstep(edge0: MathValue, edge1: MathValue, value: MathValue): buffer
	local a: number? = directFiniteNumber(edge0)
	local b: number? = directFiniteNumber(edge1)
	local v: number? = directFiniteNumber(value)
	if a ~= nil and b ~= nil and v ~= nil and a ~= b then
		local raw: number? = nativeInverseLerp(a, b, v)
		if raw ~= nil then local t: number = clamp(raw, 0, 1); return NanoNum.fromNumber(t * t * (3 - 2 * t)) end
	end
	local t = NanoNum.clamp01(NanoNum.inverseLerp(edge0, edge1, value))
	return NanoNum.mul(NanoNum.mul(t, t), NanoNum.sub(3, NanoNum.mul(2, t)))
end
function NanoNum.smootherstep(edge0: MathValue, edge1: MathValue, value: MathValue): buffer
	local a: number? = directFiniteNumber(edge0)
	local b: number? = directFiniteNumber(edge1)
	local v: number? = directFiniteNumber(value)
	if a ~= nil and b ~= nil and v ~= nil and a ~= b then
		local raw: number? = nativeInverseLerp(a, b, v)
		if raw ~= nil then
			local t: number = clamp(raw, 0, 1)
			local t2: number = t * t
			local t3: number = t2 * t
			return NanoNum.fromNumber(t3 * (t * (t * 6 - 15) + 10))
		end
	end
	local t = NanoNum.clamp01(NanoNum.inverseLerp(edge0, edge1, value))
	local t2 = NanoNum.mul(t, t)
	local t3 = NanoNum.mul(t2, t)
	return NanoNum.mul(t3, NanoNum.add(NanoNum.mul(t, NanoNum.sub(NanoNum.mul(6, t), 15)), 10))
end
-- Cold overflow path: cancel opposite signs before adding same-sign magnitudes.
-- Keep subtraction residuals so large cancellation does not discard small terms.
local function cancellationMask(values: MathValueArray,reciprocal: boolean): {[number]:boolean}?
	local positive,negative=false,false
	for i=1,#values do
		local k,a,_b=decodeReg(values[i])
		local kind=abs(k)
		if kind~=K_NAN and kind~=K_INF and k~=0 and (not reciprocal or (kind~=K_NUM and a~=0)) then
			local direction=if reciprocal then a<0 else k<0
			if direction then negative=true else positive=true end
			if positive and negative then break end
		end
	end
	if not positive or not negative then return nil end
	-- Match identical decoded coordinates, not rounded display strings or LB scores.
	local keyBuffer=bufferCreate(17)
	local pending: {[string]:{number}}={}
	local cancelled: {[number]:boolean}?=nil
	for i=1,#values do
		local k,a,b=decodeReg(values[i])
		local kind=abs(k)
		if k~=0 and kind~=K_NAN and kind~=K_INF and (not reciprocal or (kind~=K_NUM and a~=0)) then
			local direction=if reciprocal then a<0 else k<0
			local coordinate=if reciprocal then abs(a) elseif a==0 then 0 else a
			bufferWriteU8(keyBuffer,0,kind)
			bufferWriteF64(keyBuffer,1,coordinate)
			bufferWriteF64(keyBuffer,9,if b==0 then 0 else b)
			local key=buffer.tostring(keyBuffer)
			local stack=pending[key]
			if stack==nil then stack={};pending[key]=stack end
			local last=#stack
			local j=stack[last]
			if last>0 and (j<0)~=direction then
				table.remove(stack,last)
				local mask: {[number]:boolean}=cancelled or {}
				mask[i]=true
				mask[abs(j)]=true
				cancelled=mask
			else stack[last+1]=if direction then -i else i end
		end
	end
	return cancelled
end
local function finiteCancellationSum(values: MathValueArray): buffer?
	local positives, negatives, residuals = {}, {}, {}
	for i = 1, #values do
		local x: number? = directFiniteNumber(values[i])
		if x == nil then return nil end
		if x > 0 then positives[#positives + 1] = x elseif x < 0 then negatives[#negatives + 1] = -x end
	end
	table.sort(positives)
	table.sort(negatives)
	local ip, im = #positives, #negatives
	while ip > 0 and im > 0 do
		local x, y = positives[ip], -negatives[im]
		local sum: number = x + y
		local residual: number = abs(x) >= abs(y) and ((x - sum) + y) or ((y - sum) + x)
		if residual ~= 0 then residuals[#residuals + 1] = residual end
		if sum > 0 then positives[ip] = sum; im -= 1
		elseif sum < 0 then negatives[im] = -sum; ip -= 1
		else ip -= 1; im -= 1 end
	end
	for j = 1, ip do residuals[#residuals + 1] = positives[j] end
	for j = 1, im do residuals[#residuals + 1] = -negatives[j] end
	local total, correction = 0, 0
	for j = 1, #residuals do
		local x: number = residuals[j]
		local nextTotal: number = total + x
		if nextTotal == huge or nextTotal == -huge then
			local rk: number, ra: number, rb: number = regFromNumber(total)
			local ck: number, ca: number, cb: number = regFromNumber(correction)
			rk, ra, rb = regAdd(rk, ra, rb, ck, ca, cb)
			for n = j, #residuals do
				local vk: number, va: number, vb: number = regFromNumber(residuals[n])
				rk, ra, rb = regAdd(rk, ra, rb, vk, va, vb)
			end
			return encodeReg(rk, ra, rb)
		end
		if abs(total) >= abs(x) then correction += (total - nextTotal) + x else correction += (x - nextTotal) + total end
		total = nextTotal
	end
	local result = total + correction
	if result ~= huge and result ~= -huge then return encodeNumber(result) end
	return NanoNum.add(total, correction)
end
function NanoNum.sum(values: MathValueArray): buffer
	local total, correction = 0, 0
	local direct: boolean = true
	for i = 1, #values do
		local x: number? = directFiniteNumber(values[i])
		if x == nil then direct = false; break end
		local nextTotal = total + x
		if nextTotal == huge or nextTotal == -huge then direct = false; break end
		if abs(total) >= abs(x) then correction += (total - nextTotal) + x else correction += (x - nextTotal) + total end
		total = nextTotal
	end
	if direct then
		local corrected = total + correction
		if corrected == corrected and corrected ~= huge and corrected ~= -huge then return NanoNum.fromNumber(corrected) end
	end
	local finite = finiteCancellationSum(values)
	if finite ~= nil then return finite end
	local cancelled=cancellationMask(values,false)
	local rk,ra,rb=0,0,0
	for i=1,#values do
		if cancelled==nil or not cancelled[i] then
			local vk: number,va: number,vb: number=decodeReg(values[i])
			rk,ra,rb=regAdd(rk,ra,rb,vk,va,vb)
		end
	end
	return encodeReg(rk,ra,rb)
end
function NanoNum.product(values: MathValueArray): buffer
	local total: number = 1
	local direct: boolean = true
	for i = 1, #values do
		local x: number? = directFiniteNumber(values[i])
		if x == nil then direct = false; break end
		local nextValue = total * x
		if nextValue ~= nextValue or abs(nextValue) == huge or (abs(nextValue) < 2.2250738585072014e-308 and total ~= 0 and x ~= 0) then direct = false; break end
		total = nextValue
	end
	if direct then return NanoNum.fromNumber(total) end
	-- Accumulate a binary mantissa and exponent on finite overflow/underflow paths,
	-- so a temporary subnormal never rounds away bits needed by later factors.
	local mantissa, exponent = 1, 0
	local finite = true
	local zero = false
	for i = 1, #values do
		local x = directFiniteNumber(values[i])
		if x == nil then
			local k,a,_b = decodeReg(values[i])
			if k==0 then x=0
			elseif abs(k)==K_NUM then x=if k<0 then -a else a
			else finite=false;break end
		end
		if x==0 then zero=true
		else
			local m,e = math.frexp(x :: number)
			mantissa *= m
			exponent += e
			if abs(mantissa)<0.5 then mantissa*=2;exponent-=1 end
		end
	end
	if finite then
		if zero then return encodeNumber(0) end
		if exponent>=-1073 and exponent<=1024 then
			local result=math.ldexp(mantissa,exponent)
			if result~=0 and abs(result)<huge then return encodeNumber(result) end
		end
		return NanoNum.fromLog10(log10(abs(mantissa))+exponent*LOG10_2,mantissa<0)
	end
	local cancelled=cancellationMask(values,true)
	local rk,ra,rb=K_NUM,1,0
	local negativePairs=false
	for i=1,#values do
		local vk: number,va: number,vb: number=decodeReg(values[i])
		if cancelled and cancelled[i] then
			if vk<0 then negativePairs=not negativePairs end
		else rk,ra,rb=regMul(rk,ra,rb,vk,va,vb) end
	end
	return encodeReg(if negativePairs then -rk else rk,ra,rb)
end
function NanoNum.mean(values: MathValueArray): buffer
	local count = #values
	if count == 0 then return makeSpecial(SPECIAL_NAN) end
	local total, correction = 0, 0
	local direct: boolean = true
	for i = 1, count do
		local x: number? = directFiniteNumber(values[i])
		if x == nil then direct = false; break end
		local nextTotal = total + x
		if nextTotal == huge or nextTotal == -huge then direct = false; break end
		if abs(total) >= abs(x) then correction += (total - nextTotal) + x else correction += (x - nextTotal) + total end
		total = nextTotal
	end
	if direct then
		local corrected = total + correction
		local result = corrected / count
		if corrected == corrected and corrected ~= huge and corrected ~= -huge and result == result and result ~= huge and result ~= -huge and (result ~= 0 or corrected == 0) then return NanoNum.fromNumber(result) end
	end
	return NanoNum.div(NanoNum.sum(values), count)
end
function NanoNum.geometricMean(values: MathValueArray): buffer
	local count = #values
	if count == 0 then return makeSpecial(SPECIAL_NAN) end
	if count == 1 then
		local k,a,b = decodeReg(values[1])
		if k < 0 or abs(k) == K_NAN then return makeSpecial(SPECIAL_NAN) end
		return encodeReg(k,a,b)
	end
	local total, correction = 0, 0
	local direct = true
	for i = 1,count do
		local k,a,_b = decodeReg(values[i])
		if k < 0 or abs(k) == K_NAN then return makeSpecial(SPECIAL_NAN) end
		if k == 0 or abs(k) == K_INF then direct = false; break end
		local x: number
		if k == K_NUM then x = log10(a)
		elseif k == K_LOG then x = a
		else direct = false; break end
		x /= count
		local nextTotal = total + x
		if abs(nextTotal) >= huge then direct = false; break end
		if abs(total) >= abs(x) then correction += (total - nextTotal) + x
		else correction += (x - nextTotal) + total end
		total = nextTotal
	end
	if direct then
		local corrected = total + correction
		if corrected == corrected and abs(corrected) < huge then return NanoNum.fromLog10(corrected) end
	end
	local cancelled=cancellationMask(values,true)
	local totalK: number = 0
	local totalA: number = 0
	local totalB: number = 0
	local hasZero: boolean = false
	local hasInfinity: boolean = false
	for i = 1, #values do
		local k: number, a: number, b: number = decodeReg(values[i])
		if abs(k) == K_NAN or k < 0 then return makeSpecial(SPECIAL_NAN) end
		if k == 0 then hasZero = true
		elseif abs(k)==K_INF then hasInfinity=true
		elseif cancelled==nil or not cancelled[i] then
			k,a,b=regLog10(k,a,b)
			totalK, totalA, totalB = regAdd(totalK, totalA, totalB, k, a, b)
		end
	end
	if hasZero then return hasInfinity and makeSpecial(SPECIAL_NAN) or NanoNum.fromNumber(0) end
	if hasInfinity then return makeSpecial(SPECIAL_POS_INF) end
	local ck: number, ca: number, cb: number = regFromNumber(#values)
	totalK, totalA, totalB = regDiv(totalK, totalA, totalB, ck, ca, cb)
	totalK, totalA, totalB = regPow10(totalK, totalA, totalB)
	return encodeReg(totalK, totalA, totalB)
end
function NanoNum.harmonicMean(values: MathValueArray): buffer
	local count = #values
	if count == 0 then return makeSpecial(SPECIAL_NAN) end
	if count == 1 then return NanoNum.compile(values[1]) end
	local reciprocalSum, correction = 0, 0
	local direct: boolean = true
	for i = 1, count do
		local x: number? = directFiniteNumber(values[i])
		if x == nil then direct = false; break end
		if x == 0 then direct = false; break end
		local term = 1 / x
		local nextTotal = reciprocalSum + term
		if abs(nextTotal) >= huge or nextTotal ~= nextTotal then direct = false; break end
		if abs(reciprocalSum) >= abs(term) then correction += (reciprocalSum - nextTotal) + term
		else correction += (term - nextTotal) + reciprocalSum end
		reciprocalSum = nextTotal
	end
	if direct then
		local corrected = reciprocalSum + correction
		if corrected == 0 then return makeSpecial(SPECIAL_NAN) end
		if abs(corrected) < huge then
			local result = count / corrected
			if abs(result) < huge and result ~= 0 then return encodeNumber(result) end
			return NanoNum.div(count, corrected)
		end
		direct = false
	end
	-- Opposite finite inputs have exactly opposite reciprocals. Cancel them
	-- before evaluating reciprocals, which may exceed the native range.
	local counts: {[number]:number} = {}
	local finite = true
	local zero = false
	for i=1,count do
		local x=directFiniteNumber(values[i])
		if x==nil then
			local k,a,_b=decodeReg(values[i])
			if k==0 then x=0
			elseif abs(k)==K_NUM then x=if k<0 then -a else a
			else finite=false;break end
		end
		if x==0 then zero=true
		else
			local magnitude=abs(x :: number)
			counts[magnitude]=(counts[magnitude] or 0)+(if (x :: number)<0 then -1 else 1)
		end
	end
	if finite then
		if zero then return encodeNumber(0) end
		local scale=huge
		for magnitude,n in counts do if n~=0 and magnitude<scale then scale=magnitude end end
		if scale==huge then return makeSpecial(SPECIAL_NAN) end
		local total,compensation=0,0
		for magnitude,n in counts do
			if n~=0 then
				local term=(scale/magnitude)*n
				local nextTotal=total+term
				if abs(total)>=abs(term) then compensation+=(total-nextTotal)+term
				else compensation+=(term-nextTotal)+total end
				total=nextTotal
			end
		end
		local corrected=total+compensation
		if corrected~=0 then
			local factor=count/corrected
			local result=scale*factor
			if abs(result)<huge and result~=0 then return encodeNumber(result) end
			local numerator=scale*count
			if numerator<huge then
				result=numerator/corrected
				if abs(result)<huge and result~=0 then return encodeNumber(result) end
			end
			return NanoNum.div(NanoNum.mul(scale,count),corrected)
		end
	end
	local cancelled=cancellationMask(values,false)
	local totalK, totalA, totalB = 0, 0, 0
	local hasZero: boolean = false
	local onlyInfinite: boolean = true
	local infinitySign: number = 0
	for i = 1, count do
		local k: number, a: number, b: number = decodeReg(values[i])
		if abs(k) == K_NAN then return makeSpecial(SPECIAL_NAN) end
		if k == 0 then hasZero = true end
		if abs(k) == K_INF then
			local sign = k < 0 and -1 or 1
			if infinitySign == 0 then infinitySign = sign elseif infinitySign ~= sign then infinitySign = 2 end
		else
			onlyInfinite = false
		end
		if cancelled==nil or not cancelled[i] then
			k,a,b=regReciprocal(k,a,b)
			totalK,totalA,totalB=regAdd(totalK,totalA,totalB,k,a,b)
		end
	end
	if hasZero then return NanoNum.fromNumber(0) end
	if totalK == 0 then
		if onlyInfinite and infinitySign == 1 then return makeSpecial(SPECIAL_POS_INF) end
		if onlyInfinite and infinitySign == -1 then return makeSpecial(SPECIAL_NEG_INF) end
		return makeSpecial(SPECIAL_NAN)
	end
	local ck: number, ca: number, cb: number = regFromNumber(count)
	ck, ca, cb = regDiv(ck, ca, cb, totalK, totalA, totalB)
	return encodeReg(ck, ca, cb)
end
local FACTORIAL_NUMBER_CACHE = tableCreate(171) :: {number}
local LOG_FACTORIAL_CACHE = tableCreate(257) :: {number}
do
	local factorialValue: number = 1
	local logValue: number = 0
	FACTORIAL_NUMBER_CACHE[1] = 1
	LOG_FACTORIAL_CACHE[1] = 0
	for i = 1, 256 do
		logValue += log10(i)
		LOG_FACTORIAL_CACHE[i + 1] = logValue
		if i <= 170 then factorialValue *= i; FACTORIAL_NUMBER_CACHE[i + 1] = factorialValue end
	end
end
local function factorialLog10(n: number): number
	if n < 2 then return 0 end
	if n <= 256 then return LOG_FACTORIAL_CACHE[n + 1] end
	local inv = 1 / n
	local inv2 = inv * inv
	local inv3: number = inv2 * inv
	local inv5: number = inv3 * inv2
	local correction: number = inv / 12 - inv3 / 360 + inv5 / 1260
	return (n + 0.5) * log10(n) - n * LOG10_E + 0.5 * log10(TWO_PI) + correction * LOG10_E
end
function NanoNum.factorial(value: MathValue): buffer
	local k: number, a: number, b: number = decodeReg(value)
	if abs(k) == K_NAN then return makeSpecial(SPECIAL_NAN) end
	if abs(k) == K_INF then return k > 0 and makeSpecial(SPECIAL_POS_INF) or makeSpecial(SPECIAL_NAN) end
	if k < 0 or not regIsInteger(k, a, b) then return makeSpecial(SPECIAL_NAN) end
	if k == 0 then return NanoNum.fromNumber(1) end
	if abs(k) == K_NUM and a <= SAFE_INTEGER then
		local n: number = a
		if n <= 1 then return NanoNum.fromNumber(1) end
		if n <= 170 then return NanoNum.fromNumber(FACTORIAL_NUMBER_CACHE[n + 1]) end
		return NanoNum.fromLog10(factorialLog10(n))
	end
	return NanoNum.gamma(NanoNum.add(value, 1))
end
local function nativeGCD(a: number, b: number): number
	a = abs(a); b = abs(b)
	while b ~= 0 do a, b = b, a % b end
	return a
end
local function logGammaDirect(x: number): number
	if x <= 0 then return NAN end
	if x == 1 or x == 2 then return 0 end
	-- Recurrence avoids cancellation in x-1 near zero inside Lanczos.
	if x < 0.5 then return logGammaDirect(x + 1) - log(x) end
	local z: number = x - 1
	local a: number = 0.99999999999980993
	a += 676.5203681218851 / (z + 1)
	a -= 1259.1392167224028 / (z + 2)
	a += 771.32342877765313 / (z + 3)
	a -= 176.61502916214059 / (z + 4)
	a += 12.507343278686905 / (z + 5)
	a -= 0.13857109526572012 / (z + 6)
	a += 9.9843695780195716e-6 / (z + 7)
	a += 1.5056327351493116e-7 / (z + 8)
	local t: number = z + 7.5
	return 0.5 * log(TWO_PI) + (z + 0.5) * log(t) - t + log(a)
end
function NanoNum.gammaSign(value: MathValue): number
	local k: number, a: number, b: number = decodeReg(value)
	local absoluteKind: number = abs(k)
	if absoluteKind == K_NAN then return NAN end
	if absoluteKind == K_INF then return k > 0 and 1 or NAN end
	if k == 0 then return 0 end
	if k > 0 then return 1 end
	local n: number = regToNumber(k, a, b)
	if n == n and n ~= -huge and n ~= 0 then
		if n == floor(n) then return 0 end
		return floor(-n) % 2 == 0 and -1 or 1
	end
	if (absoluteKind == K_LOG or absoluteKind == K_LAYER or absoluteKind == K_LAYER_LOG or absoluteKind == K_HYPER_LAYER) and a < 0 then return -1 end
	if regIsInteger(k, a, b) then return 0 end
	return NAN
end
function NanoNum.logGamma(value: MathValue): buffer
	local k: number, a: number, b: number = decodeReg(value)
	local absoluteKind: number = abs(k)
	if absoluteKind == K_NAN then return makeSpecial(SPECIAL_NAN) end
	if absoluteKind == K_INF then return k > 0 and makeSpecial(SPECIAL_POS_INF) or makeSpecial(SPECIAL_NAN) end
	if (absoluteKind == K_LOG or absoluteKind == K_LAYER or absoluteKind == K_LAYER_LOG or absoluteKind == K_HYPER_LAYER) and a < 0 then
		return NanoNum.neg(NanoNum.ln(NanoNum.abs(encodeReg(k, a, b))))
	end
	local n: number = regToNumber(k, a, b)
	if n == n and n ~= huge and n ~= -huge then
		if n == 0 or (n < 0 and n == floor(n)) then return makeSpecial(SPECIAL_POS_INF) end
		if abs(n) < 1e-8 then return encodeNumber(-log(abs(n)) - 0.5772156649015329 * n) end
		if n > 0 then
			local native: number = logGammaDirect(n)
			if native == native and native ~= huge and native ~= -huge then return NanoNum.fromNumber(native) end
		else
			local fraction: number = n - floor(n)
			local reduced: number = min(fraction, 1 - fraction)
			local sine: number = sin(pi * reduced)
			if sine == 0 then return makeSpecial(SPECIAL_POS_INF) end
			local reflected: number = logGammaDirect(1 - n)
			if reflected == reflected and reflected ~= huge then return NanoNum.fromNumber(log(pi) - log(sine) - reflected) end
			return makeSpecial(SPECIAL_NAN)
		end
	end
	if k <= 0 then return makeSpecial(SPECIAL_NAN) end
	local x: buffer = encodeReg(k, a, b)
	local main = NanoNum.sub(NanoNum.mul(NanoNum.sub(x, 0.5), NanoNum.ln(x)), x)
	local result = NanoNum.add(main, 0.5 * log(TWO_PI))
	if NanoNum.lte(x, 1e12) then
		local inv = NanoNum.reciprocal(x)
		local inv2 = NanoNum.mul(inv, inv)
		local inv3 = NanoNum.mul(inv2, inv)
		local inv5 = NanoNum.mul(inv3, inv2)
		result = NanoNum.add(result, NanoNum.sub(NanoNum.div(inv, 12), NanoNum.div(inv3, 360)))
		result = NanoNum.add(result, NanoNum.div(inv5, 1260))
	end
	return result
end
function NanoNum.gamma(value: MathValue): buffer
	local direct: number? = directFiniteNumber(value)
	if direct ~= nil and direct >= 1 and direct <= 171 and direct == floor(direct) then return encodeNumber(FACTORIAL_NUMBER_CACHE[direct]) end
	local sign = NanoNum.gammaSign(value)
	if sign ~= sign or sign == 0 then return makeSpecial(SPECIAL_NAN) end
	local magnitude = NanoNum.exp(NanoNum.logGamma(value))
	return sign < 0 and NanoNum.neg(magnitude) or magnitude
end
function NanoNum.factorialReal(value: MathValue): buffer return NanoNum.gamma(NanoNum.add(value, 1)) end
local function logFactorialRatio(n: number, r: number): number
	if r == 0 then return 0 end
	if r <= 1024 then
		local total: number = 0
		for i = 0, r - 1 do total += log10(n - i) end
		return total
	end
	local remaining: number = n - r
	if remaining < 256 then return factorialLog10(n) - factorialLog10(remaining) end
	local t: number = r / n
	local logRatio: number
	if t < 1e-4 then
		logRatio = t * (1 + t * (0.5 + t * (1 / 3 + t * (0.25 + t / 5))))
	else
		logRatio = -log(1 - t)
	end
	return r * log10(n) + ((remaining + 0.5) * logRatio - r + (1 / n - 1 / remaining) / 12) * LOG10_E
end
function NanoNum.permutation(nValue: MathValue, rValue: MathValue): buffer
	local n: number? = exactInteger(nValue)
	local r: number? = exactInteger(rValue)
	if n == nil or r == nil or n < 0 or r < 0 or r > n then return makeSpecial(SPECIAL_NAN) end
	if r == 0 then return NanoNum.fromNumber(1) end
	local result: number = 1
	for i = 0, r - 1 do
		local factor: number = n - i
		if factor ~= 0 and result > SAFE_INTEGER / factor then
			return NanoNum.fromLog10(logFactorialRatio(n, r))
		end
		result *= factor
	end
	return NanoNum.fromNumber(result)
end
function NanoNum.combination(nValue: MathValue, rValue: MathValue): buffer
	local n: number? = exactInteger(nValue)
	local r: number? = exactInteger(rValue)
	if n == nil or r == nil or n < 0 or r < 0 or r > n then return makeSpecial(SPECIAL_NAN) end
	r = min(r, n - r)
	if r == 0 then return NanoNum.fromNumber(1) end
	local result: number = 1
	local fast: boolean = true
	for i = 1, r do
		local numerator: number = n - r + i
		if result > SAFE_INTEGER / numerator then fast = false; break end
		local product: number = result * numerator
		if product % i ~= 0 then fast = false; break end
		result = product / i
	end
	if fast then return NanoNum.fromNumber(result) end
	result = 1
	for i = 1, r do
		local numerator: number = n - r + i
		local denominator: number = i
		local g: number = nativeGCD(numerator, denominator)
		numerator /= g
		denominator /= g
		local g2: number = nativeGCD(result, denominator)
		result /= g2
		denominator /= g2
		if numerator ~= 0 and result > SAFE_INTEGER / numerator then
			return NanoNum.fromLog10(logFactorialRatio(n, r) - factorialLog10(r))
		end
		result *= numerator
		if denominator ~= 1 then result /= denominator end
		if result > SAFE_INTEGER or result ~= floor(result) then
			return NanoNum.fromLog10(logFactorialRatio(n, r) - factorialLog10(r))
		end
	end
	return NanoNum.fromNumber(result)
end
function NanoNum.gcd(a: MathValue, b: MathValue): buffer
	local x: number? = exactInteger(a)
	local y: number? = exactInteger(b)
	if x == nil or y == nil then return makeSpecial(SPECIAL_NAN) end
	x = abs(x)
	y = abs(y)
	while y ~= 0 do
		x, y = y, x % y
	end
	return NanoNum.fromNumber(x)
end
function NanoNum.lcm(a: MathValue, b: MathValue): buffer
	local x: number? = exactInteger(a)
	local y: number? = exactInteger(b)
	if x == nil or y == nil then return makeSpecial(SPECIAL_NAN) end
	if x == 0 or y == 0 then return NanoNum.fromNumber(0) end
	local g, r = abs(x), abs(y)
	while r ~= 0 do g, r = r, g % r end
	return NanoNum.fromNumber(abs(x / g) * abs(y))
end
function NanoNum.arithmeticSeries(first: MathValue, difference: MathValue, countValue: MathValue): buffer
	local count: number? = exactInteger(countValue)
	if count == nil or count < 0 then return makeSpecial(SPECIAL_NAN) end
	if count == 0 then return NanoNum.fromNumber(0) end
	if count == 1 then return NanoNum.compile(first) end
	local a: number?, d: number? = directFiniteNumber(first), directFiniteNumber(difference)
	if a ~= nil and d ~= nil then
		local total: number = 2 * a + (count - 1) * d
		local result: number = (count / 2) * total
		if abs(result) < huge and (result ~= 0 or total == 0) then return encodeNumber(result) end
	end
	return NanoNum.mul(NanoNum.div(count, 2), NanoNum.add(NanoNum.mul(2, first), NanoNum.mul(count - 1, difference)))
end
-- The first price is the current price. Search a monotone quote in at
-- most 53 comparisons, including when a quadratic discriminant overflows.
function NanoNum.maxAffordableArithmetic(currency: MathValue, first: MathValue, step: MathValue): buffer
	if not NanoNum.isFinite(currency) or not NanoNum.isFinite(first) or not NanoNum.isFinite(step)
		or NanoNum.lt(currency,0) or NanoNum.lte(first,0) or NanoNum.lt(step,0) then return makeSpecial(SPECIAL_NAN) end
	local cash,a,d=directFiniteNumber(currency),directFiniteNumber(first),directFiniteNumber(step)
	local low,high=0,SAFE_INTEGER
	if cash and a and d then
		if cash<a then return encodeNumber(0) end
		local b: number=a-d/2
		local root: number=sqrt(b*b+2*d*cash)
		local n: number=floor(if d==0 then cash/a elseif b>=0 then cash/(0.5*root+0.5*b) else (root-b)/d)
		if n>=1 and n<SAFE_INTEGER then
			local cost: number=n/2*(2*a+(n-1)*d)
			local nextCost: number=(n+1)/2*(2*a+n*d)
			if cost<=cash and nextCost>cash and nextCost<huge then return encodeNumber(n) end
		end
	end
	while low<high do
		local mid: number=low+floor((high-low+1)/2)
		if NanoNum.lte(NanoNum.arithmeticSeries(first,step,mid),currency) then low=mid else high=mid-1 end
	end
	return encodeNumber(low)
end
function NanoNum.bulkBuyArithmetic(currency: MathValue, first: MathValue, step: MathValue): (buffer,buffer,buffer)
	local count=NanoNum.maxAffordableArithmetic(currency,first,step)
	local cost=NanoNum.arithmeticSeries(first,step,count)
	return count,cost,NanoNum.sub(currency,cost)
end
function NanoNum.geometricSeries(first: MathValue, ratioValue: MathValue, countValue: MathValue): buffer
	local count: number? = exactInteger(countValue)
	if count == nil or count < 0 then return makeSpecial(SPECIAL_NAN) end
	if count == 0 then return NanoNum.fromNumber(0) end
	if count == 1 then return NanoNum.compile(first) end
	local a,r=directFiniteNumber(first),directFiniteNumber(ratioValue)
	if a and r then
		if r==1 then return NanoNum.mul(a,count) end
		if a==0 then return encodeNumber(0) end
		if r==0 then return encodeNumber(a) end
		if abs(abs(r)-1)>0.001 then
			local factor: number=(r^count-1)/(r-1)
			local cost: number=a*factor
			if abs(cost)<huge and (cost~=0 or factor==0) then return encodeNumber(cost) end
		end
	end
	if NanoNum.eq(ratioValue, 1) then return NanoNum.mul(first, count) end
	if NanoNum.isInfinite(ratioValue) then
		if NanoNum.isZero(first) then return makeSpecial(SPECIAL_NAN) end
		if NanoNum.isPositive(ratioValue) or count == 2 then return NanoNum.mul(first, ratioValue) end
		return makeSpecial(SPECIAL_NAN)
	end
	if NanoNum.gt(ratioValue, 0) then
		local delta = NanoNum.sub(ratioValue, 1)
		local growthLog = NanoNum.log1p(delta)
		local numerator = NanoNum.expm1(NanoNum.mul(count, growthLog))
		return NanoNum.mul(first, NanoNum.div(numerator, delta))
	end
	return NanoNum.mul(first, NanoNum.div(NanoNum.sub(NanoNum.pow(ratioValue, count), 1), NanoNum.sub(ratioValue, 1)))
end
function NanoNum.compound(principal: MathValue, rate: MathValue, periods: MathValue): buffer
	-- Preserve tiny rates that disappear when added to 1 in binary64.
	local r: number? = directFiniteNumber(rate)
	if r ~= nil and abs(r) < 1e-5 and r ~= 0 then
		return NanoNum.mul(principal, NanoNum.exp(NanoNum.mul(periods, NanoNum.log1p(r))))
	end
	if r ~= nil and r > -1 then
		local p: number?, t: number? = directFiniteNumber(principal), directFiniteNumber(periods)
		if p ~= nil and t ~= nil then
			local factor: number = (1 + r) ^ t
			local result: number = p * factor
			if factor > 0 and abs(result) < huge and (result ~= 0 or p == 0) then return encodeNumber(result) end
		end
	end
	return NanoNum.mul(principal, NanoNum.pow(NanoNum.add(1, rate), periods))
end
function NanoNum.softcap(value: MathValue, start: MathValue, power: MathValue): buffer
	if NanoNum.isNaN(value) or NanoNum.isNaN(start) or NanoNum.isNaN(power) then return makeSpecial(SPECIAL_NAN) end
	if NanoNum.lte(start, 0) or NanoNum.lte(power, 0) then return makeSpecial(SPECIAL_NAN) end
	if NanoNum.lte(value, start) then return NanoNum.compile(value) end
	return NanoNum.mul(start, NanoNum.pow(NanoNum.div(value, start), power))
end
function NanoNum.inverseSoftcap(value: MathValue, start: MathValue, power: MathValue): buffer
	if NanoNum.isNaN(value) or NanoNum.isNaN(start) or NanoNum.isNaN(power) then return makeSpecial(SPECIAL_NAN) end
	if NanoNum.lte(start, 0) or NanoNum.lte(power, 0) then return makeSpecial(SPECIAL_NAN) end
	if NanoNum.lte(value, start) then return NanoNum.compile(value) end
	return NanoNum.mul(start, NanoNum.pow(NanoNum.div(value, start), NanoNum.reciprocal(power)))
end
function NanoNum.diminishingReturns(value: MathValue, scale: MathValue): buffer
	if NanoNum.lte(scale, 0) or NanoNum.lt(value, 0) then return makeSpecial(SPECIAL_NAN) end
	if NanoNum.isInfinite(scale) then
		if NanoNum.isInfinite(value) then return makeSpecial(SPECIAL_NAN) end
		return NanoNum.compile(value)
	end
	return NanoNum.mul(scale, NanoNum.neg(NanoNum.expm1(NanoNum.neg(NanoNum.div(value, scale)))))
end
function NanoNum.inverseDiminishingReturns(value: MathValue, scale: MathValue): buffer
	local x,s=directFiniteNumber(value),directFiniteNumber(scale)
	if x and s then
		if s<=0 or x<0 or x>s then return makeSpecial(SPECIAL_NAN) end
		if x==s then return makeSpecial(SPECIAL_POS_INF) end
		local r: number=x/s
		if r<1e-16 then return encodeNumber(x) end
		-- Near the asymptote subtract before dividing. Else compensate 1-r.
		local u: number=1-r
		local t: number=if r>=0.5 then -log((s-x)/s) else -log(u)+(r-(1-u))/u
		local v: number=s*t
		if v<huge then return encodeNumber(v) end
		return NanoNum.mul(s,t)
	end
	if NanoNum.lte(scale, 0) or NanoNum.lt(value, 0) then return makeSpecial(SPECIAL_NAN) end
	if NanoNum.isInfinite(scale) then
		if NanoNum.isInfinite(value) then return makeSpecial(SPECIAL_NAN) end
		return NanoNum.compile(value)
	end
	if NanoNum.gt(value, scale) then return makeSpecial(SPECIAL_NAN) end
	if NanoNum.eq(value, scale) then return makeSpecial(SPECIAL_POS_INF) end
	return NanoNum.neg(NanoNum.mul(scale, NanoNum.log1p(NanoNum.neg(NanoNum.div(value, scale)))))
end
function NanoNum.sigmoid(value: MathValue): buffer
	local x: number? = directFiniteNumber(value)
	if x ~= nil then
		if x >= 0 then return encodeNumber(1 / (1 + exp(-x))) end
		local t: number = exp(x)
		if t > 0 then return encodeNumber(t / (1 + t)) end
	end
	if NanoNum.gte(value, 0) then return NanoNum.div(1, NanoNum.add(1, NanoNum.exp(NanoNum.neg(value)))) end
	local e = NanoNum.exp(value)
	return NanoNum.div(e, NanoNum.add(1, e))
end
function NanoNum.logit(value: MathValue): buffer
	local x: number? = directFiniteNumber(value)
	if x ~= nil and x > 0 and x < 1 then
		local z: number = x + x - 1
		if abs(z) <= 0.375 then
			local t: number = z*z
			local q: number = 1/3 + t*(1/5 + t*(1/7 + t*(1/9 + t*(1/11 + t*(1/13 + t*(1/15 + t*(1/17 + t*(1/19 + t*(1/21 + t*(1/23 + t*(1/25 + t*(1/27 + t*(1/29 + t*(1/31 + t*(1/33 + t*(1/35 + t*(1/37)))))))))))))))))
			return encodeNumber(2*z + (2*z*t)*q)
		end
		return encodeNumber(log(x / (1 - x)))
	end
	if NanoNum.lt(value, 0) or NanoNum.gt(value, 1) then return makeSpecial(SPECIAL_NAN) end
	if NanoNum.eq(value, 0) then return makeSpecial(SPECIAL_NEG_INF) end
	if NanoNum.eq(value, 1) then return makeSpecial(SPECIAL_POS_INF) end
	return NanoNum.ln(NanoNum.div(value, NanoNum.sub(1, value)))
end
-- Quote and verify using the same rounding rules. A nil quote requires promotion.
local function finiteGeometricQuote(current: number, gr: number, am: number): number?
	if am == 0 then return 0 end
	if am == 1 then return current end
	if gr == 1 then
		local cost: number = current * am
		if cost > 0 and cost < huge then return cost end
		return nil
	end
	if gr == floor(gr) and am == floor(am) and am <= 64 and current == floor(current) and current <= SAFE_INTEGER then
		local power: number = gr ^ am
		if power <= SAFE_INTEGER then
			local series: number = (power - 1) / (gr - 1)
			local exact: number = current * series
			if exact <= SAFE_INTEGER then return exact end
		end
	end
	local d: number = gr - 1
	local gl
	if d < 0.0001 then
		local d2: number = d * d
		gl = d - d2 * 0.5 + d2 * d / 3 - d2 * d2 * 0.25 + d2 * d2 * d * 0.2
	else gl = log(gr) end
	local z: number = am * gl
	local numerator
	if z < 0.0001 then
		local z2: number = z * z
		numerator = z + z2 * 0.5 + z2 * z / 6 + z2 * z2 / 24 + z2 * z2 * z / 120
	else numerator = exp(z) - 1 end
	local cost: number = current * numerator / d
	if cost > 0 and cost < huge then return cost end
	return nil
end
local function finitePurchase(currency: MathValue, baseCost: MathValue, growth: MathValue, owned: MathValue): (number?, number?, number?)
	local cash: number?, base: number? = directFiniteNumber(currency), directFiniteNumber(baseCost)
	local gr: number?, ow: number? = directFiniteNumber(growth), directFiniteNumber(owned)
	if cash == nil or base == nil or gr == nil or ow == nil or cash < 0 or base <= 0 or gr < 1 or ow < 0 then return nil, nil, nil end
	local current: number = base * gr ^ ow
	if current == huge or current <= 0 then return nil, nil, nil end
	if cash < current then return 0, 0, cash end
	local estimate
	if gr == 1 then estimate = floor(cash / current)
	else
		local term: number = cash * (gr - 1) / current
		if term < 1e-5 or term == huge then return nil, nil, nil end
		estimate = floor(log(1 + term) / log(gr))
	end
	if estimate < 0 or estimate >= SAFE_INTEGER then return nil, nil, nil end
	-- A logarithmic estimate can miss by one at a price boundary.
	for _ = 1, 3 do
		local cost: number? = finiteGeometricQuote(current, gr, estimate)
		if cost == nil then break end
		if cost > cash then
			if estimate == 0 then break end
			estimate -= 1
		else
			local nextCost: number? = finiteGeometricQuote(current, gr, estimate + 1)
			if nextCost == nil then break end
			if nextCost > cash then return estimate, cost, cash - cost end
			estimate += 1
			if estimate >= SAFE_INTEGER then break end
		end
	end
	return nil, nil, nil
end
function NanoNum.geometricCost(baseCost: MathValue, growth: MathValue, owned: MathValue, amount: MathValue): buffer
	local bc: number?, gr: number? = directFiniteNumber(baseCost), directFiniteNumber(growth)
	local ow: number?, am: number? = directFiniteNumber(owned), directFiniteNumber(amount)
	if bc ~= nil and gr ~= nil and ow ~= nil and am ~= nil then
		if bc <= 0 or gr < 1 or ow < 0 or am < 0 then return makeSpecial(SPECIAL_NAN) end
		if am == 0 then return encodeNumber(0) end
		local current: number = bc * gr ^ ow
		if current < huge and current > 0 then
			local cost: number? = finiteGeometricQuote(current, gr, am)
			if cost ~= nil then return encodeNumber(cost) end
		end
	elseif NanoNum.isNaN(baseCost) or NanoNum.isNaN(growth) or NanoNum.isNaN(owned) or NanoNum.isNaN(amount) then return makeSpecial(SPECIAL_NAN) end
	if NanoNum.lte(baseCost, 0) or NanoNum.lt(owned, 0) or NanoNum.lt(amount, 0) or NanoNum.lt(growth, 1) then return makeSpecial(SPECIAL_NAN) end
	if NanoNum.isZero(amount) then return NanoNum.fromNumber(0) end
	local currentCost = NanoNum.mul(baseCost, NanoNum.pow(growth, owned))
	if NanoNum.eq(amount, 1) then return currentCost end
	if NanoNum.eq(growth, 1) then return NanoNum.mul(currentCost, amount) end
	if NanoNum.isInfinite(growth) then
		if NanoNum.isZero(currentCost) then return makeSpecial(SPECIAL_NAN) end
		return NanoNum.mul(currentCost, growth)
	end
	local delta = NanoNum.sub(growth, 1)
	local growthLog = NanoNum.log1p(delta)
	local numerator = NanoNum.expm1(NanoNum.mul(amount, growthLog))
	return NanoNum.mul(currentCost, NanoNum.div(numerator, delta))
end
local function promotedPurchase(currency: MathValue, baseCost: MathValue, growth: MathValue, owned: MathValue?): buffer
	if NanoNum.isNaN(currency) or NanoNum.isNaN(baseCost) or NanoNum.isNaN(growth) or NanoNum.isNaN(owned or 0) then return makeSpecial(SPECIAL_NAN) end
	local levelsOwned = owned or 0
	if NanoNum.lt(currency, 0) or NanoNum.lte(baseCost, 0) or NanoNum.lt(levelsOwned, 0) or NanoNum.lt(growth, 1) then return makeSpecial(SPECIAL_NAN) end
	local currentCost = NanoNum.mul(baseCost, NanoNum.pow(growth, levelsOwned))
	if NanoNum.lt(currency, currentCost) then return NanoNum.fromNumber(0) end
	if NanoNum.eq(growth, 1) then return NanoNum.floor(NanoNum.div(currency, currentCost)) end
	if NanoNum.isInfinite(growth) then
		if NanoNum.isInfinite(currentCost) then return NanoNum.isInfinite(currency) and makeSpecial(SPECIAL_POS_INF) or NanoNum.fromNumber(0) end
		return NanoNum.fromNumber(1)
	end
	local delta = NanoNum.sub(growth, 1)
	local term = NanoNum.div(NanoNum.mul(currency, delta), currentCost)
	local estimate = NanoNum.floor(NanoNum.div(NanoNum.log1p(term), NanoNum.log1p(delta)))
	if NanoNum.isNaN(estimate) or NanoNum.lt(estimate, 0) then return NanoNum.fromNumber(0) end
	local amount = estimate
	for _ = 1, 8 do
		local cost = NanoNum.geometricCost(baseCost, growth, levelsOwned, amount)
		if NanoNum.lte(cost, currency) then break end
		if NanoNum.lte(amount, 0) then return NanoNum.fromNumber(0) end
		amount = NanoNum.sub(amount, 1)
	end
	for _ = 1, 8 do
		local nextAmount = NanoNum.add(amount, 1)
		local nextCost = NanoNum.geometricCost(baseCost, growth, levelsOwned, nextAmount)
		if NanoNum.gt(nextCost, currency) then break end
		amount = nextAmount
	end
	return NanoNum.floor(amount)
end
function NanoNum.maxAffordableGeometric(currency: MathValue, baseCost: MathValue, growth: MathValue, owned: MathValue?): buffer
	local count: number? = finitePurchase(currency, baseCost, growth, owned or 0)
	if count ~= nil then return encodeNumber(count) end
	return promotedPurchase(currency, baseCost, growth, owned)
end
function NanoNum.bulkBuyGeometric(currency: MathValue, baseCost: MathValue, growth: MathValue, owned: MathValue?): (buffer, buffer, buffer)
	local count, price, balance = finitePurchase(currency, baseCost, growth, owned or 0)
	if count ~= nil and price ~= nil and balance ~= nil then return encodeNumber(count), encodeNumber(price), encodeNumber(balance) end
	local amount: buffer = promotedPurchase(currency, baseCost, growth, owned)
	if NanoNum.isNaN(amount) then
		local nan: buffer = makeSpecial(SPECIAL_NAN)
		return nan, nan, nan
	end
	local cost = NanoNum.geometricCost(baseCost, growth, owned or 0, amount)
	local remaining = NanoNum.sub(currency, cost)
	if NanoNum.lt(remaining, 0) then
		local error = NanoNum.relativeDifference(cost, currency)
		if NanoNum.lte(error, 1e-10) then remaining = NanoNum.fromNumber(0) end
	end
	return amount, cost, remaining
end
function NanoNum.nextGeometricCost(baseCost: MathValue, growth: MathValue, owned: MathValue): buffer
	if NanoNum.lte(baseCost, 0) or NanoNum.lt(growth, 1) or NanoNum.lt(owned, 0) then return makeSpecial(SPECIAL_NAN) end
	return NanoNum.mul(baseCost, NanoNum.pow(growth, owned))
end
function NanoNum.iteratedExp10(value: MathValue, timesValue: MathValue): buffer
	local times: number? = exactInteger(timesValue)
	if times == nil or times < 0 or times > NanoNum.MAX_LAYER then return makeSpecial(SPECIAL_NAN) end
	local k: number, a: number, b: number = decodeReg(value)
	if times == 0 then return encodeReg(k, a, b) end
	if abs(k) == K_LAYER and k > 0 and a > 0 then
		local layer: number = abs(a)
		local sum: number = layer + times
		if sum ~= huge and sum <= NanoNum.MAX_LAYER then return NanoNum.fromLayer(sum, b) end
		local hi: number = max(layer, times)
		local lo: number = min(layer, times)
		local layerLog10: number = log10(hi) + log10(1 + lo / hi)
		return NanoNum.fromLayerLog10(layerLog10, b)
	end
	if abs(k) == K_LAYER_LOG and k > 0 and a > 0 then return NanoNum.fromLayerLog10(a, b) end
	if abs(k) == K_HYPER_LAYER and k > 0 and a > 0 then return NanoNum.fromLayerLog10Log10(a, b) end
	local remaining: number = times
	while remaining > 0 do
		k, a, b = regPow10(k, a, b)
		remaining -= 1
		if abs(k) == K_NAN or abs(k) == K_INF then break end
		if remaining > 0 and abs(k) == K_LAYER and k > 0 and a > 0 then
			local layer: number = abs(a)
			local sum: number = layer + remaining
			if sum ~= huge and sum <= NanoNum.MAX_LAYER then return NanoNum.fromLayer(sum, b) end
			local hi: number = max(layer, remaining)
			local lo: number = min(layer, remaining)
			return NanoNum.fromLayerLog10(log10(hi) + log10(1 + lo / hi), b)
		end
	end
	return encodeReg(k, a, b)
end
function NanoNum.iteratedLog10(value: MathValue, timesValue: MathValue): buffer
	local times: number? = exactInteger(timesValue)
	if times == nil or times < 0 or times > NanoNum.MAX_LAYER then return makeSpecial(SPECIAL_NAN) end
	local k: number, a: number, b: number = decodeReg(value)
	if times == 0 then return encodeReg(k, a, b) end
	if abs(k) == K_LAYER and k > 0 and a > 0 then
		if times <= a then return NanoNum.fromLayer(a - times, b) end
		times -= a
		k, a, b = regFromNumber(b)
	end
	if (abs(k) == K_LAYER_LOG or abs(k) == K_HYPER_LAYER) and k > 0 and a > 0 then return encodeReg(k, a, b) end
	while times > 0 do
		k, a, b = regLog10(k, a, b)
		times -= 1
		if abs(k) == K_NAN or abs(k) == K_INF then break end
		if times > 0 and abs(k) == K_LAYER and k > 0 and a > 0 then
			if times <= a then return NanoNum.fromLayer(a - times, b) end
			times -= a
			k, a, b = regFromNumber(b)
		end
		if times > 8 and abs(k) == K_NUM then
			local n: number = regToNumber(k, a, b)
			if n <= 0 or n ~= n then break end
		end
	end
	return encodeReg(k, a, b)
end
function NanoNum.tetrate10(heightValue: MathValue, payload: MathValue?): buffer
	local hk: number, ha: number, hb: number = decodeReg(heightValue)
	local heightKind: number = abs(hk)
	if heightKind == K_NAN or heightKind == K_INF then return makeSpecial(SPECIAL_NAN) end
	-- For an enormous positive height H stored as K_LOG, `ha` is log10(H).
	-- The tower result has layer depth H, so storing log10(layerDepth)=ha preserves
	-- arbitrary giant mantissas too (for example 2e1503, not only 1e1503).
	if payload == nil and hk > 0 and heightKind == K_LOG and ha >= 0 and ha <= NanoNum.MAX_LAYER_LOG10 then
		return NanoNum.fromLayerLog10(ha, 1)
	end
	-- A layer-2 height H has log10(log10(H)) = hb. This remains representable as a
	-- hyper-layer depth even when hb is fractional.
	if payload == nil and hk > 0 and heightKind == K_LAYER and ha == 2 and hb >= 0 then
		return NanoNum.fromLayerLog10Log10(hb, 1)
	end
	if payload == nil and hk > 0 and ha > 0 and (heightKind == K_LAYER or heightKind == K_LAYER_LOG or heightKind == K_HYPER_LAYER) then
		return makeSpecial(SPECIAL_POS_INF)
	end
	local height: number = regToNumber(hk, ha, hb)
	if height ~= height or height == huge or height == -huge then return makeSpecial(SPECIAL_NAN) end
	if payload ~= nil then
		if height < 0 or height ~= floor(height) then return makeSpecial(SPECIAL_NAN) end
		return NanoNum.iteratedExp10(payload, height)
	end
	if height < -1 then return makeSpecial(SPECIAL_NAN) end
	if height < 0 then return NanoNum.fromNumber(height + 1) end
	local whole: number = floor(height)
	local fraction = height - whole
	local seed = 10 ^ fraction
	if whole == 0 then return NanoNum.fromNumber(seed) end
	if whole == 1 then return NanoNum.fromLog10(seed) end
	return NanoNum.fromLayer(whole, seed)
end
function NanoNum.tetrate(baseValue: MathValue, heightValue: MathValue, payload: MathValue?): buffer
	if NanoNum.eq(baseValue, 10) then return NanoNum.tetrate10(heightValue, payload) end
	local height = NanoNum.toNumber(heightValue)
	if height ~= height or height < 0 or height > 256 or height ~= floor(height) then return makeSpecial(SPECIAL_NAN) end
	local result = payload == nil and NanoNum.fromNumber(1) or NanoNum.compile(payload)
	local whole = height
	for _ = 1, whole do
		result = NanoNum.pow(baseValue, result)
		if NanoNum.isNaN(result) then return result end
	end
	return result
end
function NanoNum.tetrateInteger(baseValue: MathValue, heightValue: MathValue, payload: MathValue?): buffer
	local height: number? = exactInteger(heightValue)
	if height == nil or height < 0 then return makeSpecial(SPECIAL_NAN) end
	return NanoNum.tetrate(baseValue, height, payload)
end
function NanoNum.tetrate10Integer(heightValue: MathValue, payload: MathValue?): buffer
	local height: number? = exactInteger(heightValue)
	if height == nil or height < 0 then return makeSpecial(SPECIAL_NAN) end
	return NanoNum.tetrate10(height, payload)
end
local function scalarSlog10(value: number): number
	if value <= 0 then return NAN end
	local count: number = 0
	local x = value
	while x > 10 and count < 1024 do
		x = log10(x)
		count += 1
	end
	if x >= 1 then return count + log10(x) end
	while x > 0 and x < 1 and count > -1024 do
		x = 10 ^ x
		count -= 1
		if x >= 1 then break end
	end
	return count + log10(x)
end
function NanoNum.slog10(value: MathValue): buffer
	local k: number, a: number, b: number = decodeReg(value)
	if k == 0 then return NanoNum.fromNumber(-1) end
	if k < 0 or abs(k) == K_NAN then return makeSpecial(SPECIAL_NAN) end
	if abs(k) == K_INF then return makeSpecial(SPECIAL_POS_INF) end
	if (abs(k) == K_LOG or abs(k) == K_LAYER or abs(k) == K_LAYER_LOG or abs(k) == K_HYPER_LAYER) and a < 0 then return NanoNum.fromNumber(-1) end
	if abs(k) == K_LAYER then return NanoNum.add(abs(a), scalarSlog10(b)) end
	if abs(k) == K_LAYER_LOG then return NanoNum.add(NanoNum.fromLog10(abs(a)), scalarSlog10(b)) end
	if abs(k) == K_HYPER_LAYER then return NanoNum.add(NanoNum.fromLayer(2, abs(a)), scalarSlog10(b)) end
	if abs(k) == K_LOG then return NanoNum.fromNumber(1 + scalarSlog10(abs(a))) end
	return NanoNum.fromNumber(scalarSlog10(a))
end
function NanoNum.slog(value: MathValue, baseValue: MathValue?): buffer
	local base = baseValue or 10
	if NanoNum.isNaN(value) or NanoNum.isNaN(base) then return makeSpecial(SPECIAL_NAN) end
	if NanoNum.eq(base, 10) then return NanoNum.slog10(value) end
	if NanoNum.lte(base, 1) or NanoNum.isInfinite(base) or NanoNum.lt(value, 0) then return makeSpecial(SPECIAL_NAN) end
	if NanoNum.isInfinite(value) then return NanoNum.isPositive(value) and makeSpecial(SPECIAL_POS_INF) or makeSpecial(SPECIAL_NAN) end
	if NanoNum.isZero(value) then return NanoNum.fromNumber(-1) end
	local x = NanoNum.compile(value)
	local count: number = 0
	while NanoNum.gt(x, base) and count < 256 do
		x = NanoNum.log(x, base)
		count += 1
	end
	if count >= 256 then return makeSpecial(SPECIAL_NAN) end
	return NanoNum.add(count, NanoNum.log(x, base))
end
function NanoNum.betaSign(a: MathValue, b: MathValue): number
	local sa = NanoNum.gammaSign(a)
	local sb = NanoNum.gammaSign(b)
	local ss = NanoNum.gammaSign(NanoNum.add(a, b))
	if sa ~= sa or sb ~= sb or ss ~= ss or sa == 0 or sb == 0 or ss == 0 then return NAN end
	return sa * sb * ss
end
local function stirlingCorrection(inverse: number): number
	local square = inverse * inverse
	return inverse * (1 / 12 + square * (-1 / 360 + square * (1 / 1260 + square * (-1 / 1680 + square * (1 / 1188 - square * 691 / 360360)))))
end
function NanoNum.logBeta(a: MathValue, b: MathValue): buffer
	local x: number?, y: number? = directFiniteNumber(a), directFiniteNumber(b)
	if x ~= nil and y ~= nil and x > 0 and y > 0 then
		if x > y then x, y = y, x end
		if x == 1 then return encodeNumber(-log(y)) end
		local shift = 0
		-- B(x,y) = (x+y)/x * B(x+1,y); raise small arguments before Stirling.
		while x < 8 do
			shift += log(x + y) - log(x)
			x += 1
		end
		while y < 8 do
			shift += log(x + y) - log(y)
			y += 1
		end
		if x > y then x, y = y, x end
		local ratio = x / y
		local logRatio = log(ratio)
		local l1p
		if ratio < 1e-4 then
			l1p = ratio * (1 + ratio * (-0.5 + ratio * (1 / 3 + ratio * (-0.25 + ratio * 0.2))))
		else l1p = log(1 + ratio) end
		local left = (x - 0.5) * (logRatio - l1p)
		local right = -(y - 0.5) * l1p
		local correction = 0.5 * (log(TWO_PI) - log(y) - l1p) + stirlingCorrection(1 / x) + stirlingCorrection(1 / y) - stirlingCorrection((1 / y) / (1 + ratio)) + shift
		local result = left + right + correction
		if result ~= -huge then return encodeNumber(result) end
		return NanoNum.add(NanoNum.add(left, right), correction)
	end
	local sign = NanoNum.betaSign(a, b)
	if sign ~= sign then return makeSpecial(SPECIAL_NAN) end
	if NanoNum.eq(a, 1) then return NanoNum.neg(NanoNum.ln(NanoNum.abs(b))) end
	if NanoNum.eq(b, 1) then return NanoNum.neg(NanoNum.ln(NanoNum.abs(a))) end
	return NanoNum.sub(NanoNum.add(NanoNum.logGamma(a), NanoNum.logGamma(b)), NanoNum.logGamma(NanoNum.add(a, b)))
end
function NanoNum.beta(a: MathValue, b: MathValue): buffer
	local sign = NanoNum.betaSign(a, b)
	if sign ~= sign then return makeSpecial(SPECIAL_NAN) end
	if NanoNum.eq(a, 1) then return NanoNum.reciprocal(b) end
	if NanoNum.eq(b, 1) then return NanoNum.reciprocal(a) end
	local magnitude = NanoNum.exp(NanoNum.logBeta(a, b))
	return sign < 0 and NanoNum.neg(magnitude) or magnitude
end
function NanoNum.compile(value: MathValue): buffer
	local kind = typeof(value)
	if kind == "buffer" then return value :: buffer end
	if kind == "number" then return NanoNum.fromNumber(value) end
	if kind == "string" then return NanoNum.fromString(value) end
	if kind == "table" then return NanoNum.fromEN(value) end
	return makeSpecial(SPECIAL_NAN)
end
NanoNum.new=NanoNum.compile
NanoNum.average=NanoNum.mean
-- EN slots are {sign, layer, exponent}; slot 4 selects the layer coordinate.
-- Slot 5 explicitly preserves a reciprocal zero-top across text/JSON encoders.
function NanoNum.toEN(value: MathValue): EN
	local k: number, a: number, b: number = decodeReg(value)
	local kind: number = abs(k)
	if kind == K_NAN then return {1, -1, 1} end
	if k == 0 then return {0, 0, 0} end
	local sign = k < 0 and -1 or 1
	if kind == K_INF then return {sign, huge, 1} end
	if kind == K_NUM then return {sign, 0, a} end
	if kind == K_LOG then return {sign, 1, a} end
	local top = a < 0 and -b or b
	if a < 0 and b == 0 then
		return {sign, abs(a), 0, if kind == K_LAYER then 0 elseif kind == K_LAYER_LOG then 1 else 2, 1}
	end
	if kind == K_LAYER then return {sign, abs(a), top} end
	if kind == K_LAYER_LOG then return {sign, abs(a), top, 1} end
	return {sign, abs(a), top, 2}
end
function NanoNum.fromEN(value: EN | NamedEN): buffer
	if typeof(value) ~= "table" then return makeSpecial(SPECIAL_NAN) end
	local fields = value :: any
	local s, l, e, mode, flag = rawget(fields, 1), rawget(fields, 2), rawget(fields, 3), rawget(fields, 4), rawget(fields, 5)
	local namedSign, namedLayer, namedExp = rawget(fields, "Sign"), rawget(fields, "Layer"), rawget(fields, "Exp")
	if namedSign ~= nil or namedLayer ~= nil or namedExp ~= nil then
		if s ~= nil or l ~= nil or e ~= nil or mode ~= nil or flag ~= nil then return makeSpecial(SPECIAL_NAN) end
		s, l, e = namedSign, namedLayer, namedExp
	end
	if typeof(s) ~= "number" or typeof(l) ~= "number" or typeof(e) ~= "number" then return makeSpecial(SPECIAL_NAN) end
	if s ~= s or l ~= l or e ~= e then return makeSpecial(SPECIAL_NAN) end
	if s ~= -1 and s ~= 0 and s ~= 1 then return makeSpecial(SPECIAL_NAN) end
	if mode ~= nil and mode ~= 0 and mode ~= 1 and mode ~= 2 then return makeSpecial(SPECIAL_NAN) end
	if flag ~= nil and (flag ~= 1 or e ~= 0 or mode == nil or s == 0 or (mode == 0 and l < 2)) then return makeSpecial(SPECIAL_NAN) end
	if mode == 0 and flag ~= 1 then return makeSpecial(SPECIAL_NAN) end
	if l < 0 or ((mode == nil or mode == 0) and l ~= floor(l)) then return makeSpecial(SPECIAL_NAN) end
	if s == 0 then return NanoNum.fromNumber(0) end
	local reciprocal = flag == 1 or e < 0 or (e == 0 and 1 / e == -huge)
	if mode == 1 then return NanoNum.fromLayerLog10(l, abs(e), s < 0, reciprocal) end
	if mode == 2 then return NanoNum.fromLayerLog10Log10(l, abs(e), s < 0, reciprocal) end
	if l == huge then return makeSpecial(s < 0 and SPECIAL_NEG_INF or SPECIAL_POS_INF) end
	if l == 0 then return NanoNum.fromNumber((s < 0 and -1 or 1) * e) end
	if l == 1 then return NanoNum.fromLog10(e, s < 0) end
	return NanoNum.fromLayer(l, abs(e), s < 0, reciprocal)
end
NanoNum.toENPlus = NanoNum.toEN
NanoNum.fromENPlus = NanoNum.fromEN
function NanoNum.tryFromEN(value: any): (boolean, buffer?)
	if typeof(value) ~= "table" then return false, nil end
	local out = NanoNum.fromEN(value)
	if NanoNum.isNaN(out) then return false, nil end
	return true, out
end
NanoNum.EN_PLUS_VERSION = 1
local enCoordinates: (MathValue) -> (number, number, number)
(function()
	local function scalarText(value: number): string
		if value ~= value then return "NaN" end
		if value == huge then return "Inf" end
		if value == -huge then return "-Inf" end
		if value == 0 then return "0" end
		return format("%.17g", value)
	end
	enCoordinates = function(value: MathValue): (number, number, number)
		local k: number, a: number, b: number = decodeReg(value)
		local kind = abs(k)
		if kind == K_NAN or kind == K_INF then return k, -2, 0 end
		if k == 0 then return 0, 0, 0 end
		local sign = if k < 0 then -1 else 1
		local layer, top = 0, a
		if kind == K_LOG then layer = 1
		elseif kind == K_LAYER then
			layer, top = abs(a), if a < 0 then -b else b
			if a < 0 and b == 0 then return 0, -1, 0 end
		elseif kind ~= K_NUM then return 0, -1, 0 end
		if layer == 0 and top < 1e-10 then layer, top = 1, log10(top) end
		while abs(top) >= 1e10 do
			if layer + 1 - layer ~= 1 then return 0, -1, 0 end
			layer += 1
			top = if top < 0 then -log10(-top) else log10(top)
		end
		while layer > 0 and abs(top) < 10 do
			if layer - (layer - 1) ~= 1 then return 0, -1, 0 end
			layer -= 1
			if layer == 0 then top = 10 ^ top
			else top = if top < 0 then -(10 ^ -top) else 10 ^ top end
		end
		return sign, layer, top
	end
	function NanoNum.tryToStringEN(value: MathValue): (boolean, string?)
		local sign, layer, top = enCoordinates(value)
		if layer == -1 then return false, nil end
		if layer == -2 then
			if abs(sign) == K_NAN then return true, "NaN" end
			if sign == K_INF then return true, "Inf" end
			return false, nil
		end
		if layer == 0 then return true, "0;" .. scalarText(if sign < 0 then -top else top) end
		return true, scalarText(sign * layer) .. ";" .. scalarText(top)
	end
	function NanoNum.toString(value: MathValue, mode: StringMode?): string
		if mode == "EN+" then return NanoNum.toStringEN(value) end
		if mode == "EN" then
			local ok, text = NanoNum.tryToStringEN(value)
			if not ok or text == nil then error("Value cannot be represented in strict EternityNum format; use EN+", 2) end
			return text
		end
		local k: number, a: number, b: number = decodeReg(value)
		local kind: number = abs(k)
		if kind == K_NAN then return "NaN" end
		if k == 0 then return "0" end
		local prefix = k < 0 and "-" or ""
		if kind == K_INF then return prefix .. "Inf" end
		if kind == K_NUM then return scalarText(k < 0 and -a or a) end
		if kind == K_LOG then
			if abs(a) <= SAFE_INTEGER then
				local exponent: number = floor(a)
				local mantissa = 10 ^ (a - exponent)
				if mantissa >= 10 then mantissa = 1; exponent += 1 end
				return prefix .. scalarText(mantissa) .. "e" .. format("%.0f", exponent)
			end
			return prefix .. "10^(" .. scalarText(a) .. ")"
		end
		local body
		if kind == K_LAYER then body = "L" .. scalarText(abs(a)) .. " " .. scalarText(b)
		elseif kind == K_LAYER_LOG then body = "LE" .. scalarText(abs(a)) .. " " .. scalarText(b)
		else body = "LEE" .. scalarText(abs(a)) .. " " .. scalarText(b) end
		return prefix .. (a < 0 and "1/" or "") .. body
	end
	function NanoNum.toStringEN(value: MathValue): string
		local k: number, a: number, b: number = decodeReg(value)
		local kind: number = abs(k)
		if kind == K_NAN then return "NaN" end
		if k == 0 then return "0;0" end
		local prefix = k < 0 and "-" or ""
		if kind == K_INF then return prefix .. "Inf" end
		if kind == K_NUM then return prefix .. "0;" .. scalarText(a) end
		if kind == K_LOG then return prefix .. "1;" .. scalarText(a) end
		local top = a < 0 and -b or b
		-- A textual reciprocal prefix retains the direction even when top is zero.
		if a < 0 and b == 0 then prefix ..= "1/" end
		if kind == K_LAYER then return prefix .. scalarText(floor(abs(a) + 0.001)) .. ";" .. scalarText(top) end
		if kind == K_LAYER_LOG then return prefix .. "ENL;" .. scalarText(abs(a)) .. ";" .. scalarText(top) end
		return prefix .. "ENLL;" .. scalarText(abs(a)) .. ";" .. scalarText(top)
	end
	function NanoNum.formatEN(value: MathValue, decimalPlaces: number?): string
		local sign, layer, top = enCoordinates(value)
		if layer < 0 then return NanoNum.toString(value) end
		if layer < 2 then
			local compiled = NanoNum.compile(value)
			local n = directFiniteNumber(compiled)
			if n ~= nil and (n == 0 or (abs(n) >= 0.001 and abs(n) < 1000000)) then
				return NanoNum.formatGrouped(compiled, decimalPlaces)
			end
			return NanoNum.formatScientific(compiled, decimalPlaces)
		end
		local precision = if decimalPlaces == nil or decimalPlaces ~= decimalPlaces then NanoNum.DEFAULT_PRECISION else clamp(floor(decimalPlaces), 0, NanoNum.MAX_PRECISION)
		local text = format("%." .. toString(precision) .. "f", abs(top))
		if precision > 0 then text = gsub(gsub(text, "0+$", ""), "%.$", "") end
		if tonumber(text) == 1e10 then
			if layer + 1 ~= layer then layer += 1; text = "10" end
		end
		return (if sign < 0 then "-" else "") .. (if top < 0 then "1/" else "") .. "E(" .. scalarText(layer) .. ")" .. text
	end
end)()
function NanoNum.canonicalize(value: MathValue): buffer
	local k: number, a: number, b: number = decodeReg(value)
	return encodeReg(k, a, b)
end
function NanoNum.isCanonical(value: MathValue): boolean
	if typeof(value) ~= "buffer" then return false end
	local source = value :: buffer
	if not NanoNum.isValid(source) then return false end
	local k: number, a: number, b: number = decodeRegBuffer(source)
	local canonical = encodeReg(k, a, b)
	local sourceBytes: number = bufferLen(source)
	local canonicalBytes: number = bufferLen(canonical)
	if sourceBytes ~= canonicalBytes then return false end
	for i = 0, sourceBytes - 1 do
		if buffer.readu8(source, i) ~= bufferReadU8(canonical, i) then return false end
	end
	return true
end
function NanoNum.log10Abs(value: MathValue): buffer
	local k: number, a: number, b: number = decodeReg(value)
	if abs(k) == K_NAN then return makeSpecial(SPECIAL_NAN) end
	if k < 0 then k = -k end
	k, a, b = regLog10(k, a, b)
	return encodeReg(k, a, b)
end
function NanoNum.scale10(value: MathValue, exponent: MathValue): buffer
	local vk: number, va: number, vb: number = decodeReg(value)
	local ek: number, ea: number, eb: number = decodeReg(exponent)
	if abs(vk) == K_NAN or abs(ek) == K_NAN then return makeSpecial(SPECIAL_NAN) end
	if vk == 0 then return NanoNum.fromNumber(0) end
	local pk: number, pa: number, pb: number = regPow10(ek, ea, eb)
	vk, va, vb = regMul(vk, va, vb, pk, pa, pb)
	return encodeReg(vk, va, vb)
end
function NanoNum.fromScientific(mantissa: MathValue, exponent: MathValue): buffer
	return NanoNum.scale10(mantissa, exponent)
end
function NanoNum.layerDepth(value: MathValue): buffer
	local k: number, a: number = decodeReg(value)
	local kind: number = abs(k)
	if kind == K_NAN then return makeSpecial(SPECIAL_NAN) end
	if kind == K_INF then return makeSpecial(SPECIAL_POS_INF) end
	if kind == K_LAYER then return NanoNum.fromNumber(abs(a)) end
	if kind == K_LAYER_LOG then return NanoNum.fromLog10(abs(a)) end
	if kind == K_HYPER_LAYER then return NanoNum.fromLayer(2, abs(a)) end
	if kind == K_LOG then return NanoNum.fromNumber(1) end
	return NanoNum.fromNumber(0)
end
function NanoNum.rangeClass(value: MathValue): string
	local k: number = decodeReg(value)
	local kind: number = abs(k)
	if kind == K_NAN then return "nan" end
	if kind == K_INF then return "infinity" end
	if kind == K_HYPER_LAYER then return "hyper-layer" end
	if kind == K_LAYER_LOG then return "layer-log" end
	if kind == K_LAYER then return "layer" end
	if kind == K_LOG then return "log" end
	if k == 0 then return "zero" end
	return "finite"
end
local TYPE_CODE = {number = "N", buffer = "B", string = "S"}
NanoNum.fast = {} :: {[string]: any}
NanoNum.fast.pow10B = function(value: buffer): buffer
	local x: number? = finiteBuffer(value)
	if x ~= nil and x >= DIRECT_LOG_MIN and x <= DIRECT_LOG_MAX then
		local result = 10 ^ x
		if result ~= 0 and result ~= huge then
			return encodeNumber(result)
		end
	end
	if x ~= nil then return makeLog(x, false) end
	local k: number, a: number, b: number = decodeRegBuffer(value)
	k, a, b = regPow10(k, a, b)
	return encodeReg(k, a, b)
end
NanoNum.fast.log10B = NanoNum.log10
NanoNum.fast.negB = NanoNum.neg
NanoNum.fast.absB = NanoNum.abs
NanoNum.fast.reciprocalB = NanoNum.reciprocal
NanoNum.fast.addBB = NanoNum.add
NanoNum.fast.subBB = NanoNum.sub
NanoNum.fast.mulBB = NanoNum.mul
NanoNum.fast.divBB = NanoNum.div
NanoNum.fast.powBB = NanoNum.pow
NanoNum.fast.compareBB = NanoNum.compare
NanoNum.fast.addNN = function(a: number, b: number): buffer
	local value = a + b
	if abs(value) < huge then
		return encodeNumber(value)
	end
	return coldAdd(a, b)
end
NanoNum.fast.subNN = function(a: number, b: number): buffer
	local value = a - b
	if abs(value) < huge then
		return encodeNumber(value)
	end
	return coldSub(a, b)
end
NanoNum.fast.mulNN = function(a: number, b: number): buffer
	local value = a * b
	if abs(value) < huge and (value ~= 0 or a == 0 or b == 0) then
		return encodeNumber(value)
	end
	return coldMul(a, b)
end
NanoNum.fast.divNN = function(a: number, b: number): buffer
	if b ~= 0 then
		local value = a / b
		if abs(value) < huge and (value ~= 0 or a == 0) then
			return encodeNumber(value)
		end
	end
	return coldDiv(a, b)
end
NanoNum.fast.powNN = function(a: number, b: number): buffer
	if a == a and b == b then
		if b == 0 or a == 1 then
			local value: number = 1
			return encodeNumber(value)
		end
		if a >= 0 or b == floor(b) then
			local value = a ^ b
			if abs(value) < huge and (value ~= 0 or a == 0) then
				return encodeNumber(value)
			end
		end
	end
	return coldPow(a, b)
end
NanoNum.fast.compareNN = function(a: number, b: number): number
	if a ~= a or b ~= b then return NAN end
	if a < b then return -1 elseif a > b then return 1 else return 0 end
end
NanoNum.fast.addBN = NanoNum.add
NanoNum.fast.addNB = NanoNum.add
NanoNum.fast.subBN = NanoNum.sub
NanoNum.fast.subNB = NanoNum.sub
NanoNum.fast.mulBN = NanoNum.mul
NanoNum.fast.mulNB = NanoNum.mul
NanoNum.fast.divBN = NanoNum.div
NanoNum.fast.divNB = NanoNum.div
NanoNum.fast.powBN = NanoNum.pow
NanoNum.fast.powNB = NanoNum.pow
-- Build typed string adapters once. Arithmetic stays on specialized kernels.
for _,op in {"add","sub","mul","div","pow"} do
	local bb,bn,nb=NanoNum.fast[op.."BB"],NanoNum.fast[op.."BN"],NanoNum.fast[op.."NB"]
	NanoNum.fast[op.."SS"]=function(a: string,b: string): buffer return bb(NanoNum.fromString(a),NanoNum.fromString(b)) end
	NanoNum.fast[op.."SB"]=function(a: string,b: buffer): buffer return bb(NanoNum.fromString(a),b) end
	NanoNum.fast[op.."BS"]=function(a: buffer,b: string): buffer return bb(a,NanoNum.fromString(b)) end
	NanoNum.fast[op.."SN"]=function(a: string,b: number): buffer return bn(NanoNum.fromString(a),b) end
	NanoNum.fast[op.."NS"]=function(a: number,b: string): buffer return nb(a,NanoNum.fromString(b)) end
end
NanoNum.fast.compareBN = function(a: buffer, b: number): number
	local x,y=finiteBuffer(a),b
	if x and y and abs(b)<huge then return if x<y then -1 elseif x>y then 1 else 0 end
	return coldCompare(a,b)
end
NanoNum.fast.compareNB = function(a: number, b: buffer): number
	local x,y=a,finiteBuffer(b)
	if x and y and abs(a)<huge then return if x<y then -1 elseif x>y then 1 else 0 end
	return coldCompare(a,b)
end
local function compareInput(s: string): MathValue
	if #s<17 and not find(s,"\0",1,true) then
		local x=toNumber(s)
		if x and x~=0 and abs(x)<huge then return x end
	end
	return NanoNum.fromString(s)
end
NanoNum.fast.compareSS = function(a: string, b: string): number return NanoNum.compare(compareInput(a), compareInput(b)) end
NanoNum.fast.compareSB = function(a: string, b: buffer): number return NanoNum.compare(compareInput(a), b) end
NanoNum.fast.compareBS = function(a: buffer, b: string): number return NanoNum.compare(a, compareInput(b)) end
NanoNum.fast.compareSN = function(a: string, b: number): number return NanoNum.compare(compareInput(a), b) end
NanoNum.fast.compareNS = function(a: number, b: string): number return NanoNum.compare(a, compareInput(b)) end
function NanoNum.bindBinary(operation: BindOperation, leftType: DirectValueType, rightType: DirectValueType): BoundBinaryFunction?
	local leftCode = TYPE_CODE[leftType] or leftType
	local rightCode = TYPE_CODE[rightType] or rightType
	if (leftCode ~= "N" and leftCode ~= "B" and leftCode ~= "S") or (rightCode ~= "N" and rightCode ~= "B" and rightCode ~= "S") then return nil end
	local prefix = operation
	local fn = NanoNum.fast[prefix .. leftCode .. rightCode]
	return fn
end
function NanoNum.bindRight(operation: MathBinaryOperation, constant: MathValue, leftType: DirectValueType?): BoundUnaryFunction?
	local constantKind = typeof(constant)
	if constantKind ~= "number" and constantKind ~= "string" and constantKind ~= "buffer" then return nil end
	local compiled = constantKind == "string" and NanoNum.fromString(constant) or constant
	local rightCode = constantKind == "number" and "N" or "B"
	local leftCode = if leftType == nil then nil else (TYPE_CODE[leftType] or leftType)
	if leftCode ~= nil and leftCode ~= "N" and leftCode ~= "B" and leftCode ~= "S" then return nil end
	if leftCode ~= nil then
		local fn = NanoNum.fast[operation .. leftCode .. rightCode]
		if fn == nil then return nil end
		return function(value) return (fn :: BoundBinaryFunction)(value, compiled) end
	end
	local fn = NanoNum[operation]
	if fn == nil then return nil end
	return function(value) return (fn :: BoundBinaryFunction)(value, compiled) end
end
function NanoNum.isMathValue(value: any): boolean
	local kind = typeof(value)
	if kind == "number" or kind == "string" then return true end
	if kind == "buffer" then return NanoNum.isValid(value) end
	if kind == "table" then return select(1, NanoNum.tryFromEN(value)) end
	return false
end
function NanoNum.tryCompile(value: any): (boolean, buffer?)
	if not NanoNum.isMathValue(value) then return false, nil end
	local ok, result = fastPcall(NanoNum.compile, value)
	if not ok or typeof(result) ~= "buffer" or not NanoNum.isValid(result) then return false, nil end
	if NanoNum.isNaN(result) then return false,nil end
	return true,result
end
function NanoNum.tryMath(operation: MathBinaryOperation, a: any, b: any): (boolean, buffer?)
	if operation ~= "add" and operation ~= "sub" and operation ~= "mul" and operation ~= "div" and operation ~= "pow" then return false, nil end
	local fn = NanoNum[operation]
	if not NanoNum.isMathValue(a) or not NanoNum.isMathValue(b) then return false, nil end
	local ok, result = fastPcall(fn, a, b)
	if not ok or typeof(result) ~= "buffer" or not NanoNum.isValid(result) or NanoNum.isNaN(result) then return false, nil end
	return true, result
end
function NanoNum.tryCompare(a: any, b: any): (boolean, number?)
	if not NanoNum.isMathValue(a) or not NanoNum.isMathValue(b) then return false, nil end
	local ok, result = fastPcall(NanoNum.compare, a, b)
	if not ok or typeof(result) ~= "number" or result ~= result then return false, nil end
	return true, result
end
function NanoNum.engineInfo()
	return {
		Version = NanoNum.VERSION,
		BinaryFormatVersion = NanoNum.BINARY_FORMAT_VERSION,
		CanonicalVersion = NanoNum.CANONICAL_VERSION,
		RangePromotionVersion = NanoNum.RANGE_PROMOTION_VERSION,
		PowerVersion = NanoNum.POWER_VERSION,
		CanonicalApiVersion = NanoNum.CANONICAL_API_VERSION,
		ScientificApiVersion = NanoNum.SCIENTIFIC_API_VERSION,
		FastUnaryVersion = NanoNum.FAST_UNARY_VERSION,
		CompactKernelVersion = NanoNum.COMPACT_KERNEL_VERSION,
		LegacyNormalRecords = false,
		MaxLayer = NanoNum.MAX_LAYER,
		MaxLayerLog10 = NanoNum.MAX_LAYER_LOG10,
		MaxLayerLog10Log10 = NanoNum.MAX_LAYER_LOG10_LOG10,
		HyperLayer = true,
		HyperLayerVersion = NanoNum.HYPER_LAYER_VERSION,
		StringParserVersion = NanoNum.STRING_PARSER_VERSION,
		InlineMathVersion = NanoNum.INLINE_MATH_VERSION,
		ColdFallbackVersion = NanoNum.COLD_FALLBACK_VERSION,
		ExactFinite = true,
		HugePowerPromotion = true,
		HugeFactorialApproximation = true,
	}
end
function NanoNum.mathPerfInfo(): MathPerfInfo
	return {
		Version = NanoNum.MATH_PERF_VERSION,
		PathVersion = NanoNum.MATH_PATH_VERSION,
		DefaultPath = 0,
		Path0 = "NanoNum 2.5 finite kernel, compact integer writer and raw arithmetic",
		Path1 = "canonical log/layer/hyper-layer fallback kernel; cached combinatorics; compact source under 10k lines",
		TemporaryDecodeTablesOnPath0 = 0,
	}
end
function NanoNum.callPerfInfo(): CallPerfInfo
	return {
		Version = NanoNum.CALL_VERSION,
		DirectCallVersion = NanoNum.DIRECT_CALL_VERSION,
		BindVersion = NanoNum.BIND_VERSION,
		CompileVersion = NanoNum.COMPILE_VERSION,
		MathPerfVersion = NanoNum.MATH_PERF_VERSION,
		MathPathVersion = NanoNum.MATH_PATH_VERSION,
		FlexibleTypeChecksPerBinaryCall = 2,
		DirectTypeChecksPerBinaryCall = 0,
		StringParsingCanBeEliminatedByCompile = true,
	}
end
local FIXED_FORMATS = {"%.0f", "%.1f", "%.2f", "%.3f", "%.4f", "%.5f", "%.6f", "%.7f", "%.8f", "%.9f", "%.10f", "%.11f", "%.12f"}
-- Formatter/time internals use a dedicated function frame for independent register allocation.
(function()
	local ROMAN_VALUES = {1000,900,500,400,100,90,50,40,10,9,5,4,1}
	local ROMAN_SYMBOLS = {"M","CM","D","CD","C","XC","L","XL","X","IX","V","IV","I"}
	local function trimZeros(value: string): string
		local n = #value
		local dot: number = 0
		for i = 1, n do if byte(value, i) == 46 then dot = i; break end end
		if dot == 0 then return value end
		local last: number = n
		while last > dot and byte(value, last) == 48 do last -= 1 end
		if last == dot then last -= 1 end
		if last == n then return value end
		local result: string = sub(value, 1, last)
		return result == "-0" and "0" or result
	end
	local function shortNumber(value: number, decimalPlaces: number): string
		local decimals: number = clamp(floor(decimalPlaces), 0, 12)
		local text: string = trimZeros(format(FIXED_FORMATS[decimals + 1], value))
		return text == "-0" and "0" or text
	end
	local function decimalUnits(x: number,scale: number): number
		local scaled: number=x*scale
		local half: number=floor(scaled)+0.5
		if abs(scaled-half)<1e-6 then return if x>=half/scale then floor(scaled)+1 else floor(scaled) end
		return math.round(scaled)
	end
	local function roundedPositive(value: number, decimalPlaces: number): number
		local decimals: number = clamp(floor(decimalPlaces), 0, 12)
		local scale: number = POW10_DECIMAL[decimals + 1]
		if value * scale >= SAFE_INTEGER then return value end
		return decimalUnits(value, scale) / scale
	end
	local function commaFiniteText(value: number, decimalPlaces: number): string?
		local rounded: number = roundedPositive(value, decimalPlaces)
		if rounded >= 1000000 then return nil end
		local text: string = shortNumber(rounded, decimalPlaces)
		local dot: number = 0
		for i = 1, #text do if byte(text, i) == 46 then dot = i; break end end
		local integerEnd: number = dot == 0 and #text or dot - 1
		local cut: number = integerEnd - 3
		if cut <= 0 then return text end
		return sub(text, 1, cut) .. "," .. sub(text, cut + 1)
	end
	local function groupedFiniteText(value: number, decimalPlaces: number): string
		if value ~= value then return "NaN" end
		if value == huge then return "inf" end
		if value == -huge then return "-inf" end
		local text: string = shortNumber(value, decimalPlaces)
		local negative: boolean = byte(text, 1) == 45
		local firstDigit: number = negative and 2 or 1
		local dot: number = 0
		for i = firstDigit, #text do if byte(text, i) == 46 then dot = i; break end end
		local integerEnd: number = dot == 0 and #text or dot - 1
		local integerDigits: number = integerEnd - firstDigit + 1
		if integerDigits <= 3 then return text end
		local firstGroup: number = integerDigits % 3
		if firstGroup == 0 then firstGroup = 3 end
		local out = tableCreate(floor((integerDigits - 1) / 3) + 4)
		local count: number = 0
		if negative then count += 1; out[count] = "-" end
		local pos: number = firstDigit
		count += 1; out[count] = sub(text, pos, pos + firstGroup - 1)
		pos += firstGroup
		while pos <= integerEnd do
			count += 1; out[count] = ","
			count += 1; out[count] = sub(text, pos, pos + 2)
			pos += 3
		end
		if dot ~= 0 then count += 1; out[count] = sub(text, dot) end
		return concat(out, "", 1, count)
	end
	-- Format the coefficient of standard E and L descriptors with the SAME
	-- k/m/b/... family used by ordinary standard numbers. Do not round an
	-- exponent containing a meaningful fractional correction into a suffix.
	local function standardInnerScale(value: number, precision: number): string?
		-- Exponent DESCRIPTORS are magnitudes, not precise integer counters.
		-- Applying SAFE_INTEGER here discarded suffix formatting for e32 and beyond.
		if value ~= value or value == huge or value < 1000 then return nil end
		local power: number = floor(log10(value))
		local index: number = floor(power / 3)
		local suffix: string = STANDARD_SUFFIXES[index]
		if suffix == nil then return nil end
		local scaled: number = value / 10 ^ (index * 3)
		local rounded: number = roundedPositive(scaled, precision)
		if rounded >= 1000 then
			local nextSuffix: string = STANDARD_SUFFIXES[index + 1]
			if nextSuffix == nil then return nil end
			rounded /= 1000
			suffix = nextSuffix
		end
		return shortNumber(rounded, precision) .. suffix
	end
	local function groupedEFromLog(logExponent: number, precision: number): string
		if logExponent ~= logExponent then return "NaN" end
		if logExponent == huge then return "Einf" end
		if logExponent == -huge then return "0" end
		local integerExponent: number = floor(logExponent)
		local mantissa: number = 10 ^ (logExponent - integerExponent)
		local roundedMantissa: number = roundedPositive(mantissa, precision)
		if roundedMantissa >= 10 then
			roundedMantissa /= 10
			integerExponent += 1
		end
		-- Preserve the part lost by rounding the mantissa as a small fractional
		-- correction on the E exponent. Exact powers of ten therefore stay clean
		-- (1E3,126), while other values can render like 1.23E3,000.03.
		local exponentCorrection: number = 0
		if roundedMantissa > 0 then exponentCorrection = logExponent - integerExponent - log10(roundedMantissa) end
		local displayExponent: number = integerExponent + exponentCorrection
		-- Standard E retains readable suffixes in the INNER exponent: 2E3k,
		-- 1E10M, etc. When a correction is material, keep its decimal form.
		local inner: string? = standardInnerScale(displayExponent, precision)
		return shortNumber(roundedMantissa, precision) .. "E" .. (inner or groupedFiniteText(displayExponent, precision))
	end
	local function plainFiniteText(value: number, decimalPlaces: number): string
		if value == 0 then return "0" end
		local magnitude: number = abs(value)
		if magnitude >= 1 then return shortNumber(value, decimalPlaces) end
		local exponent: number = floor(log10(magnitude))
		if exponent < -12 then
			local mantissa: number = if exponent < -307 then (magnitude * 1e300) / 10 ^ (exponent + 300) else magnitude / 10 ^ exponent
			local rounded: number = roundedPositive(mantissa, decimalPlaces)
			if rounded >= 10 then rounded /= 10; exponent += 1 end
			local text: string = shortNumber(rounded, decimalPlaces) .. "e" .. toString(exponent)
			return value < 0 and "-" .. text or text
		end
		local decimals: number = max(decimalPlaces, -exponent + decimalPlaces)
		return shortNumber(value, min(decimals, 12))
	end
	local function scientificText(mantissa: number, exponent: number, decimalPlaces: number): string
		if mantissa <= 0 or mantissa ~= mantissa then return "NaN" end
		while mantissa >= 10 do mantissa /= 10; exponent += 1 end
		while mantissa < 1 do mantissa *= 10; exponent -= 1 end
		mantissa = roundedPositive(mantissa, decimalPlaces)
		if mantissa >= 10 then mantissa /= 10; exponent += 1 end
		if decimalPlaces>=0 and decimalPlaces<=6 and decimalPlaces==floor(decimalPlaces) then
			return toString(mantissa) .. "e" .. toString(exponent)
		end
		return shortNumber(mantissa, decimalPlaces) .. "e" .. toString(exponent)
	end
	local function engineeringText(mantissa: number, exponent: number, decimalPlaces: number): string
		local engineeringExponent: number = floor(exponent / 3) * 3
		local scaled: number = mantissa * 10 ^ (exponent - engineeringExponent)
		scaled = roundedPositive(scaled, decimalPlaces)
		if scaled >= 1000 then scaled /= 1000; engineeringExponent += 3 end
		return shortNumber(scaled, decimalPlaces) .. "e" .. toString(engineeringExponent)
	end
	local function exponentText(mantissa: number, exponent: number, decimalPlaces: number): string
		while mantissa >= 10 do mantissa /= 10; exponent += 1 end
		while mantissa < 1 do mantissa *= 10; exponent -= 1 end
		mantissa = roundedPositive(mantissa, decimalPlaces)
		if mantissa >= 10 then mantissa /= 10; exponent += 1 end
		return shortNumber(mantissa, decimalPlaces) .. "E" .. toString(exponent)
	end
	local function formatNormalParts(mantissa: number, exponent: number, precision: number, kind: string): string
		if kind == "scientific" then return scientificText(mantissa, exponent, precision) end
		if kind == "engineering" then return engineeringText(mantissa, exponent, precision) end
		if kind == "exponent" then return exponentText(mantissa, exponent, precision) end
		if exponent < 3 and exponent >= 0 then
			local direct: number = roundedPositive(mantissa * 10 ^ exponent, precision)
			if direct >= 1000 then return formatNormalParts(1, 3, precision, kind) end
			return shortNumber(direct, precision)
		end
		if exponent >= 3 then
			local index: number = floor(exponent / 3)
			local scaled: number = mantissa * 10 ^ (exponent - index * 3)
			scaled = roundedPositive(scaled, precision)
			if scaled >= 1000 then scaled /= 1000; index += 1 end
			local suffix: string? = suffixForIndex(index, kind)
			if suffix ~= nil then
				-- Already rounded to at most two decimals in the range [1,1000).
				if precision==2 and scaled>=1 and scaled<1000 then return tostring(scaled)..suffix end
				return shortNumber(scaled, precision)..suffix
			end
		end
		if exponent < 0 then
			local inverseMantissa: number = 10 / mantissa
			local inverseExponent: number = -exponent - 1
			return "1/" .. formatNormalParts(inverseMantissa, inverseExponent, precision, kind)
		end
		return scientificText(mantissa, exponent, precision)
	end
	local function formatDisplayScalar(value: number, precision: number): string
		if value ~= value then return "NaN" end
		if value == huge then return "inf" end
		if value == -huge then return "-inf" end
		if value == 0 then return "0" end
		local negative: boolean = value < 0
		local magnitude: number = negative and -value or value
		local text
		if magnitude < 1 then
			text = plainFiniteText(magnitude, precision)
		else
			local exponent: number = floor(log10(magnitude))
			local mantissa: number = if exponent < -307 then (magnitude * 1e300) / 10 ^ (exponent + 300) else magnitude / 10 ^ exponent
			text = formatNormalParts(mantissa, exponent, precision, "standard")
			if exponent >= NanoNum.E_NOTATION_START then text = groupedEFromLog(log10(magnitude), precision) end
		end
		return negative and "-" .. text or text
	end
	local function formatLayerDisplay(layer: number, top: number, precision: number): string
		return "L" .. formatDisplayScalar(layer, precision) .. " " .. formatDisplayScalar(top, precision)
	end
	local function formatLayerLogDisplay(layerLog10: number, top: number, precision: number): string
		return "LE" .. formatDisplayScalar(layerLog10, precision) .. " " .. formatDisplayScalar(top, precision)
	end
	local function formatHyperLayerDisplay(layerLog10Log10: number, top: number, precision: number): string
		return "LEE" .. formatDisplayScalar(layerLog10Log10, precision) .. " " .. formatDisplayScalar(top, precision)
	end
	local function formatLayer2AsE(top: number, precision: number, reciprocal: boolean): string?
		-- A layer-2 value is 10^(10^top). Keep displaying it in the E family
		-- while the exponent 10^top still fits the configured standard suffix
		-- range. Only after that ceiling do we expose L2.
		if top < 0 or top > NanoNum.E_LAYER_TOP_MAX then return nil end
		local exponentInteger: number = floor(top)
		local exponentMantissa: number = 10 ^ (top - exponentInteger)
		local descriptor: string = formatNormalParts(exponentMantissa, exponentInteger, precision, "standard")
		return "1E" .. (reciprocal and "-" or "") .. descriptor
	end
	local function romanClassical(value: number): string
		local out = tableCreate(16)
		local count: number = 0
		for i = 1, #ROMAN_VALUES do
			while value >= ROMAN_VALUES[i] do
				value -= ROMAN_VALUES[i]
				count += 1
				out[count] = ROMAN_SYMBOLS[i]
			end
		end
		return concat(out, "", 1, count)
	end
	local function romanExtended(value: number): string
		if value <= 3999 then return romanClassical(value) end
		local groups: {string} = {}
		local depth: number = 0
		while value > 0 do
			local nextValue: number = floor(value / 1000)
			local group: number = value - nextValue * 1000
			if group > 0 then
				local text: string = romanClassical(group)
				if depth > 0 then text = rep("(", depth) .. text .. rep(")", depth) end
				table.insert(groups, 1, text)
			end
			value = nextValue
			depth += 1
		end
		return concat(groups)
	end
	local function formatRomanInteger(value: number, extended: boolean): string?
		if value ~= floor(value) or abs(value) > SAFE_INTEGER then return nil end
		if value == 0 then return "N" end
		local negative: boolean = value < 0
		local magnitude: number = abs(value)
		if not extended and magnitude > 3999 then return nil end
		local text: string = extended and romanExtended(magnitude) or romanClassical(magnitude)
		return negative and "-" .. text or text
	end
	-- Approximate compact exponent presentation. Exponent decimal text is
	-- retained only for original parsed buffers; computed results cannot recover
	-- digits discarded by floating-point logarithmic arithmetic.
	local function compactExponentText(exponent: string, precision: number): string
		local negative: boolean = string.byte(exponent, 1) == 45
		local digits = (negative or string.byte(exponent, 1) == 43) and string.sub(exponent, 2) or exponent
		local embedded: string? = string.match(digits, "^[%d%.]+[eE][+%-]?%d+$")
		if embedded ~= nil then return (negative and "-" or "") .. digits end
		digits = string.gsub(digits, "^0+", "")
		if digits == "" then return "0" end
		if #digits <= 15 then return (negative and "-" or "") .. digits end
		local leading: number? = tonumber(string.sub(digits, 1, math.min(#digits, 15)))
		if leading == nil then return "NaN" end
		local leadingDigits: number = math.min(#digits, 15)
		local descriptor: number = leading / 10 ^ (leadingDigits - 1)
		local rounded: number = tonumber(format(FIXED_FORMATS[precision + 1], descriptor)) or descriptor
		local power: number = #digits - 1
		if rounded >= 10 then rounded = 1; power += 1 end
		return (negative and "-" or "") .. shortNumber(rounded, precision) .. "e" .. toString(power)
	end
	local function compactOriginal(value: buffer, precision: number, kind: string): string?
		local original = COMPACT_DISPLAY[value]
		if original == nil then return nil end
		local m: number? = tonumber(original.mantissa)
		if m == nil or m == 0 then return nil end
		local sign: string = m < 0 and "-" or ""
		local absolute: number = math.abs(m)
		local exponent: string = original.exponent
		-- Already compressed input retains its exponent expression as supplied.
		local exponentText: string = compactExponentText(exponent, precision)
		if kind == "standard" then
			-- Keep using standard suffixes regardless of exponent size, including
			-- exponents too large to convert to an IEEE-754 finite number.
			local digits: string = exponent
			local negativeExponent: boolean = byte(digits, 1) == 45
			if negativeExponent or byte(digits, 1) == 43 then digits = sub(digits, 2) end
			local descriptor: string? = nil
			if #digits > 0 then
				local isIntegerDigits: boolean = true
				for i = 1, #digits do
					local digit: number = byte(digits, i)
					if digit < 48 or digit > 57 then isIntegerDigits = false; break end
				end
				if isIntegerDigits then
					local first: number = 1
					while first < #digits and byte(digits, first) == 48 do first += 1 end
					local count: number = #digits - first + 1
					if count < 309 then
						local numeric: number? = toNumber(sub(digits, first))
						if numeric ~= nil then descriptor = standardInnerScale(numeric, precision) end
					elseif count <= 2998 then
						-- Build the standard suffix directly from decimal leading digits;
						-- never convert a thousand-digit exponent through tonumber.
						local power: number = count - 1
						local index: number = floor(power / 3)
						local suffix: string = STANDARD_SUFFIXES[index]
						if suffix ~= nil then
							local leadCount: number = math.min(count, 15)
							local lead: number? = toNumber(sub(digits, first, first + leadCount - 1))
							if lead ~= nil then
								local scaled: number = lead / 10 ^ (leadCount - 1 - power % 3)
								local rounded: number = roundedPositive(scaled, precision)
								if rounded >= 1000 and STANDARD_SUFFIXES[index + 1] ~= nil then
									rounded /= 1000; suffix = STANDARD_SUFFIXES[index + 1]
								end
								descriptor = shortNumber(rounded, precision) .. suffix
							end
						end
					end
				else
					local numeric: number? = toNumber(exponent)
					if numeric ~= nil then descriptor = standardInnerScale(math.abs(numeric), precision) end
				end
			end
			if descriptor ~= nil then exponentText = (negativeExponent and "-" or "") .. descriptor end
		end
		-- Standard's scale is intentional: commas/suffixes first, uppercase
		-- E beginning at e3000, and L when the exponent itself outgrows
		-- the layer-2 E display window. Do not apply these thresholds to
		-- explicitly selected notation families.
		if kind == "standard" or kind == "extended" then
			local numericExponent: number? = toNumber(exponent)
			if numericExponent ~= nil and numericExponent == numericExponent and numericExponent >= 0 and numericExponent < NanoNum.E_NOTATION_START then
				-- A metadata-bearing input may contain many leading zeroes.
				-- Preserve its coefficient while using the correct suffix family.
				local normalExponent: number = floor(numericExponent)
				if normalExponent == numericExponent and absolute >= 1 and absolute < 10 then
					return sign .. formatNormalParts(absolute, normalExponent, precision, kind)
				end
			end
			-- Decimal strings longer than ~2998 significant digits describe
			-- an exponent outside the configured E -> L boundary. Its exact
			-- coefficient cannot be encoded into legacy K_LAYER2; the layer
			-- display is necessarily approximate.
			if #exponent >= 2999 and byte(exponent, 1) ~= 45 then
				local leadingText: string = sub(exponent, 1, 15)
				local leading: number? = toNumber(leadingText)
				if leading ~= nil and leading > 0 then
					local top: number = #exponent - 1 + log10(leading / (10 ^ (#leadingText - 1)))
					return sign .. formatLayerDisplay(2, top, precision)
				end
			end
		end
		-- Format selection is intentional: nil selects DEFAULT_SUFFIX_TYPE
		-- (standard), which retains its uppercase E fallback; only the
		-- explicit scientific/hybrid forms use lowercase e here.
		-- Suffix families have a finite useful range. For these huge inputs
		-- use that FAMILY's documented overflow fallback rather than
		-- manufacturing a nonexistent suffix or overriding the user's choice.
		local marker: string = (kind == "standard" or kind == "extended" or kind == "metric"
			or kind == "exponent" or kind == "roman" or kind == "romanextended") and "E" or "e"
		return sign .. shortNumber(absolute, precision) .. marker .. exponentText
	end
	local digitText: {string}={"0","1","2","3","4","5","6","7","8","9"}
	local pairs: {string}=table.create(100,"")
	for i=0,99 do pairs[i+1]=if i<10 then "0"..tostring(i) else tostring(i) end
	local hundredths: {string}=table.create(100,"")
	for i=1,99 do
		hundredths[i+1]=if i%10==0 then "."..tostring(i/10) elseif i<10 then ".0"..tostring(i) else "."..tostring(i)
	end
	local function formatCore(value: buffer, precision: number, kind: string): string
		local preserved: string? = compactOriginal(value, precision, kind)
		if preserved ~= nil then return preserved end
		local k: number, a: number, b: number = decodeRegBuffer(value)
		if k == 0 then return "0" end
		local absoluteKind: number = abs(k)
		local negative: boolean = k < 0
		if absoluteKind == K_NAN then return "NaN" end
		if absoluteKind == K_INF then return negative and "-Inf" or "Inf" end
		if absoluteKind == K_NUM then
			local n: number = negative and -a or a
			if kind == "roman" or kind == "romanextended" then
				local roman: string? = formatRomanInteger(n, kind == "romanextended")
				if roman ~= nil then return roman end
				kind = "standard"
			end
			local magnitude: number = abs(n)
			if magnitude == 0 then return "0" end
			if kind == "standard" and magnitude >= 1 and magnitude < 1000000 then
				local body: string?
				if precision <= 9 and magnitude == floor(magnitude) then
					body = tostring(magnitude)
					if magnitude >= 1000 then body = sub(body :: string,1,-4)..","..sub(body :: string,-3) end
				elseif precision >= 0 and precision <= 3 and precision == floor(precision) then
					local scale: number = POW10_DECIMAL[precision+1]
					local units: number = decimalUnits(magnitude,scale)
					local whole: number = floor(units/scale)
					if whole < 1000000 and precision==2 then
						local suffix: string=hundredths[units-whole*100+1]
						local head: string=tostring(whole)
						body=if whole>=1000 then sub(head,1,-4)..","..sub(head,-3)..suffix else head..suffix
					elseif whole < 1000000 then
						body = tostring(whole)
						if whole >= 1000 then body = sub(body :: string,1,-4)..","..sub(body :: string,-3) end
						local fraction: number = units-whole*scale
						if fraction ~= 0 then
							local tail: string = tostring(scale+fraction)
							local last: number = #tail
							while byte(tail,last)==48 do last-=1 end
							body = (body :: string) .. "."..sub(tail,2,last)
						end
					end
				elseif magnitude < 1000 then body = shortNumber(roundedPositive(magnitude, precision), precision)
				else body = commaFiniteText(magnitude, precision) end
				if body == nil then body = formatNormalParts(1, 6, precision, kind) end
				return negative and "-" .. (body :: string) or (body :: string)
			end
			if kind ~= "scientific" and kind ~= "engineering" and kind ~= "exponent" and magnitude < 1000 then
				local text: string = if magnitude < 1 then plainFiniteText(magnitude, precision) else shortNumber(roundedPositive(magnitude, precision), precision)
				if magnitude < 1 or tonumber(text) ~= 1000 then return negative and "-" .. text or text end
			end
			local exponent: number = floor(log10(magnitude))
			local mantissa: number = if exponent < -307 then (magnitude * 1e300) / 10 ^ (exponent + 300) else magnitude / 10 ^ exponent
			local text
			if kind == "scientific" then
				if magnitude<=SAFE_INTEGER and magnitude==floor(magnitude) and exponent>precision then
					local unit: number=POW10_DECIMAL[exponent-precision+1]
					local base: number=floor(magnitude/unit)
					if magnitude-base*unit>=unit/2 then base+=1 end
					mantissa=base/POW10_DECIMAL[precision+1]
				end
				text = scientificText(mantissa, exponent, precision)
			elseif kind == "engineering" then text = engineeringText(mantissa, exponent, precision)
			elseif kind == "exponent" then text = exponentText(mantissa, exponent, precision)
			elseif kind=="standard" and magnitude>=1e6 and magnitude<=SAFE_INTEGER then
				local group: number=floor(exponent/3)
				local digits: number=group*3-precision
				local scale: number=POW10_DECIMAL[precision+1]
				local units: number=if digits>=0 then math.round(magnitude/POW10_DECIMAL[digits+1]) else decimalUnits(magnitude,POW10_DECIMAL[1-digits])
				if units>=1000*scale then units=scale; group+=1 end
				text=tostring(units/scale)..STANDARD_SUFFIXES[group]
			elseif kind == "standard" then text = formatNormalParts(mantissa, exponent, precision, kind)
			elseif magnitude < 1 then text = plainFiniteText(magnitude, precision)
			else text = formatNormalParts(mantissa, exponent, precision, kind) end
			return negative and "-" .. text or text
		end
		if absoluteKind == K_LOG then
			local explicit: boolean = kind == "scientific" or kind == "engineering" or kind == "exponent"
			local scalarKind = kind
			if scalarKind == "roman" or scalarKind == "romanextended" then scalarKind = "standard" end
			local text
			if abs(a) > SAFE_INTEGER and abs(a) < huge then
				-- Computed K_LOG values have no exact decimal mantissa metadata.
				-- Compact their approximate exponent without implying restored precision.
				local exponentSign: string = a < 0 and "-" or ""
				local magnitude: number = abs(a)
				local power: number = floor(log10(magnitude))
				local descriptor: number = magnitude / 10 ^ power
				local rounded: number = roundedPositive(descriptor, precision)
				if rounded >= 10 then rounded = 1; power += 1 end
				local symbol: string = (kind == "standard" or kind == "extended" or kind == "metric"
					or kind == "exponent" or kind == "roman" or kind == "romanextended") and "E" or "e"
				local inner: string? = kind == "standard" and standardInnerScale(magnitude, precision) or nil
				local body: string = "1" .. symbol .. exponentSign .. (inner or (shortNumber(rounded, precision) .. "e" .. toString(power)))
				return negative and "-" .. body or body
			end
			if explicit and abs(a) <= SAFE_INTEGER then
				local integerExponent: number = floor(a)
				local mantissa: number = 10 ^ (a - integerExponent)
				text = formatNormalParts(mantissa, integerExponent, precision, kind)
			elseif (scalarKind == "standard" or scalarKind == "extended" or scalarKind == "metric") and abs(a) >= NanoNum.E_NOTATION_START then
				-- K_LOG stays E-notation. Never promote to L2 based on output length;
				-- L2 is reserved for actual K_LAYER values.
				text = groupedEFromLog(a, precision)
			else
				local integerExponent: number = floor(a)
				local mantissa: number = 10 ^ (a - integerExponent)
				text = formatNormalParts(mantissa, integerExponent, precision, scalarKind)
			end
			return negative and "-" .. text or text
		end
		local reciprocal: boolean = a < 0
		local layer: number = abs(a)
		local text
		if absoluteKind == K_LAYER and layer == 2 then
			-- Standard notation alone owns the E -> L transition.
			-- Other selected styles retain their existing layer rendering.
			if kind == "standard" then text = formatLayer2AsE(b, precision, reciprocal) end
			if text == nil then
				text = formatLayerDisplay(layer, b, precision)
				if reciprocal then text = "1/" .. (text :: string) end
			end
		elseif absoluteKind == K_HYPER_LAYER then
			text = formatHyperLayerDisplay(layer, b, precision)
			if reciprocal then text = "1/" .. (text :: string) end
		elseif absoluteKind == K_LAYER_LOG then
			text = formatLayerLogDisplay(layer, b, precision)
			if reciprocal then text = "1/" .. (text :: string) end
		else
			text = formatLayerDisplay(layer, b, precision)
			if reciprocal then text = "1/" .. (text :: string) end
		end
		return negative and "-" .. (text :: string) or (text :: string)
	end
	local function resolvePrecision(value: number?): number
		if value == nil or value~=value then return NanoNum.DEFAULT_PRECISION end
		return clamp(floor(value), 0, NanoNum.MAX_PRECISION)
	end
	function NanoNum.formatAuto(value: MathValue, decimalPlaces: number?): string
		local p: number = resolvePrecision(decimalPlaces)
		local direct: number? = directFiniteNumber(value)
		if direct ~= nil and abs(direct) >= 1 and abs(direct) < 999999.5 then
			if p==2 then
				local units: number=decimalUnits(abs(direct),100)
				local whole: number=floor(units/100)
				local head: string=tostring(whole)
				local text: string=if whole>=1000 then sub(head,1,-4)..","..sub(head,-3)..hundredths[units-whole*100+1] else head..hundredths[units-whole*100+1]
				return if direct<0 then "-"..text else text
			end
			return NanoNum.formatGrouped(value,p)
		end
		local compiled: buffer = NanoNum.compile(value)
		local k,a,_b = decodeRegBuffer(compiled)
		local kind: number = abs(k)
		if kind == K_LOG then
			if abs(a)<1000 then return formatCore(compiled,p,"scientific") end
			local exponent: number = floor(a)
			local m: number = roundedPositive(10^(a-exponent),p)
			if m>=10 then m/=10; exponent+=1 end
			local descriptor: string = standardInnerScale(abs(exponent),p) or format("%."..toString(p+1).."g",abs(exponent))
			return (if k<0 then "-" else "")..shortNumber(m,p).."e"..(if exponent<0 then "-" else "")..(gsub(descriptor,"[mb]$",string.upper))
		end
		if kind == K_LAYER or kind == K_LAYER_LOG or kind == K_HYPER_LAYER then return NanoNum.formatEN(compiled,p) end
		local text = formatCore(compiled,p,"standard")
		if kind==K_NUM and (text=="0" or text=="-0") then return formatCore(compiled,p,"scientific") end
		return (gsub(text,"[mb]$",string.upper))
	end
	function NanoNum.formatGrouped(value: MathValue, decimalPlaces: number?): string
		local p: number=resolvePrecision(decimalPlaces)
		local candidate: number?=directFiniteNumber(value)
		if not candidate then
			local compiled: buffer=NanoNum.compile(value)
			candidate=directFiniteNumber(compiled)
			if not candidate then return formatCore(compiled,p,"scientific") end
		end
		local x=candidate :: number
		if abs(x)>=1 and abs(x)<999999.5 then
			local scale: number=POW10_DECIMAL[p+1]
			local units: number=abs(x)*scale
			if units<1e13 and abs(units-floor(units)-0.5)>0.01 and p==2 then
				local cents: number=math.round(units)
				local whole: number=floor(cents/100)
				local head: string=tostring(whole)
				if whole>=1000 then head=sub(head,1,-4)..","..sub(head,-3) end
				return (if x<0 then "-" else "")..head..hundredths[cents-whole*100+1]
			end
		end
		if x~=0 and abs(x)<1 and decimalPlaces==nil then
			p=max(p,min(12,-floor(log10(abs(x)))+p))
		end
		if x~=0 and abs(x)<0.5/POW10_DECIMAL[p+1] and decimalPlaces==nil then
			return formatCore(NanoNum.compile(value),resolvePrecision(nil),"scientific")
		end
		if abs(x)*POW10_DECIMAL[p+1]<SAFE_INTEGER then
			x=(if x<0 then -1 else 1)*roundedPositive(abs(x),p)
		end
		return groupedFiniteText(x,p)
	end
	function NanoNum.formatPercent(value: MathValue, decimalPlaces: number?): string
		return NanoNum.formatGrouped(NanoNum.mul(value,100),decimalPlaces).."%"
	end
	function NanoNum.format(value: buffer, decimalPlaces: number?, suffixType: SuffixName?): string
		local p=if decimalPlaces==nil then NanoNum.DEFAULT_PRECISION else resolvePrecision(decimalPlaces)
		local kind=if suffixType==nil then NanoNum.DEFAULT_SUFFIX_TYPE else normalizeSuffixType(suffixType)
		if kind=="standard" and p==2 and not COMPACT_DISPLAY[value] then
			local first: number=bufferReadU8(value,0)
			if band(first,1)==0 then return tostring(first*0.5) end
			local v: number=0
			if first==255 then v=bufferReadF64(value,1)
			elseif band(first,143)==131 then
				local word: number=buffer.readu16(value,1)
				if band(word,1)==0 then
					v=bit32.extract(word,1,bit32.rshift(first,4))
					if v<1000 then return tostring(v) end
				end
			end
			if v>=1000 and v<999999.995 then
				local units: number=decimalUnits(v,100)
				local whole: number=floor(units/100)
				if whole<1000000 then
					local high: number=floor(whole/1000)
					local hundreds: number=floor(whole/100)
					return tostring(high)..","..digitText[hundreds-high*10+1]..pairs[whole-hundreds*100+1]..hundredths[units-whole*100+1]
				end
			end
		end
		return formatCore(value,p,kind)
	end
	-- Key the display cache by the decoded number so buffer mutations are visible.
	local wideKeys: {number}=table.create(512,0)
	local wideText: {string}=table.create(512,"")
	local sciText: {string}=table.create(3000,"")
	function NanoNum.formatStandard(value: buffer, decimalPlaces: number?): string
		local p=if decimalPlaces==nil then NanoNum.DEFAULT_PRECISION else resolvePrecision(decimalPlaces)
		-- Divide by the final decimal unit once to preserve half-cent ties.
		if p==2 and buffer.readu8(value,0)==3 and not COMPACT_DISPLAY[value] then
			local head: number=buffer.readu16(value,0)
			if bit32.band(head,256)==0 then
				local width: number=bit32.extract(head,9,5)
				local x: number?
				if width>10 and width<=18 then
					x=buffer.readu32(value,2)*4+bit32.rshift(head,14)+bit32.extract(buffer.readu16(value,6),0,width-2)*17179869184
				else x=wideMagnitude(value,head) end
				if x and x>=1e9 then
					local slot: number=bit32.band(bit32.bxor(x,math.floor(x/68719476736),bit32.rshift(x,11)),511)+1
					if wideKeys[slot]==x then return wideText[slot] end
					local group: number=if x>=1e15 then 5 elseif x>=1e12 then 4 else 3
					local unit: number=if group==5 then 1e13 elseif group==4 then 1e10 else 1e7
					local rounded: number=math.round(x/unit)/100
					if rounded>=1000 then rounded=1;group+=1 end
					local text: string=tostring(rounded)..STANDARD_SUFFIXES[group]
					wideKeys[slot],wideText[slot]=x,text
					return text
				end
			end
		end
		return formatCore(value,p,"standard")
	end
	function NanoNum.formatExtended(value: buffer, decimalPlaces: number?): string return formatCore(value, resolvePrecision(decimalPlaces), "extended") end
	function NanoNum.formatExponent(value: buffer, decimalPlaces: number?): string return formatCore(value, resolvePrecision(decimalPlaces), "exponent") end
	function NanoNum.formatHybrid(value: buffer, decimalPlaces: number?): string return formatCore(value, resolvePrecision(decimalPlaces), "hybrid") end
	function NanoNum.formatAlphabetic(value: buffer, decimalPlaces: number?): string return formatCore(value, resolvePrecision(decimalPlaces), "alphabetic") end
	function NanoNum.formatMetric(value: buffer, decimalPlaces: number?): string return formatCore(value, resolvePrecision(decimalPlaces), "metric") end
	function NanoNum.formatScientific(value: buffer, decimalPlaces: number?): string
		local p = if decimalPlaces==nil then NanoNum.DEFAULT_PRECISION else resolvePrecision(decimalPlaces)
		local first: number = bufferReadU8(value,0)
		if band(first,143)==131 and (p==2 or (p>=0 and p<=6 and p==floor(p))) then
			local word: number = buffer.readu16(value,1)
			if band(word,1)==0 and COMPACT_DISPLAY[value]==nil then
				local x: number = bit32.extract(word,1,bit32.rshift(first,4))
				if x>=100 then
					if p==2 then
						local scale: number=if x>=10000 then 10000 elseif x>=1000 then 1000 else 100
						local v: number=math.round(x/(scale/100))
						if v>=1000 then return if scale==100 then "1e3" elseif scale==1000 then "1e4" else "1e5" end
						local slot: number=v+(if scale==10000 then 2000 elseif scale==1000 then 1000 else 0)
						local hit=sciText[slot]
						if hit~="" then return hit end
						local digit: number=floor(v/100)
						local text: string=digitText[digit+1]..hundredths[v-digit*100+1]..(if scale==10000 then "e4" elseif scale==1000 then "e3" else "e2")
						sciText[slot]=text
						return text
					end
					local scale: number = POW10_DECIMAL[p+1]
					local power: number = if x>=10000 then 4 elseif x>=1000 then 3 else 2
					local m: number = math.round(x*scale/POW10_DECIMAL[power+1])/scale
					if m>=10 then m/=10;power+=1 end
					return toString(m)..(if power==4 then "e4" elseif power==3 then "e3" elseif power==2 then "e2" else "e5")
				end
			end
		end
		return formatCore(value,p,"scientific")
	end
	function NanoNum.formatEngineering(value: buffer, decimalPlaces: number?): string return formatCore(value, resolvePrecision(decimalPlaces), "engineering") end
	function NanoNum.formatRoman(value: buffer, decimalPlaces: number?): string return formatCore(value, resolvePrecision(decimalPlaces), "roman") end
	function NanoNum.formatRomanExtended(value: buffer, decimalPlaces: number?): string return formatCore(value, resolvePrecision(decimalPlaces), "romanextended") end
	local function fixedTrim(value: number, precision: number): string
		local text
		if precision <= 0 then text = format("%.0f", value)
		else
			text = format("%." .. toString(precision) .. "f", value)
			text = gsub(text, "0+$", "")
			text = gsub(text, "%.$", "")
		end
		return text == "-0" and "0" or text
	end
	function NanoNum.formatTime(value: MathValue, style: TimeStyle?, precision: number?, maxParts: number?): string
		local valueKind = typeof(value)
		local compiled
		local n
		local negative
		if valueKind == "number" then
			n = value :: number
			if n ~= n then return "NaN" end
			negative = n < 0
		elseif valueKind == "buffer" then
			compiled = value :: buffer
			n = NanoNum.toNumber(compiled)
			if n ~= n then return "NaN" end
			negative = NanoNum.isNegative(compiled)
		elseif valueKind == "string" or valueKind == "table" then
			compiled = NanoNum.compile(value)
			n = NanoNum.toNumber(compiled)
			if n ~= n then return "NaN" end
			negative = NanoNum.isNegative(compiled)
		else
			return "NaN"
		end
		if precision ~= nil and (typeof(precision) ~= "number" or precision ~= precision or precision == huge or precision == -huge) then return "NaN" end
		if maxParts ~= nil and (typeof(maxParts) ~= "number" or maxParts ~= maxParts or maxParts == huge or maxParts == -huge) then return "NaN" end
		local p: number = clamp(floor(precision or 2), 0, 6)
		local mode = lower(style or "compact")
		if mode ~= "compact" and mode ~= "long" and mode ~= "clock" and mode ~= "seconds" then mode = "compact" end
		local partsLimit: number = max(1, floor(maxParts or 4))
		if n == huge or n == -huge then
			if valueKind == "number" or compiled == nil or NanoNum.isInfinite(compiled) then return negative and "-inf" or "inf" end
			local magnitude = NanoNum.abs(compiled)
			if mode == "seconds" or mode == "clock" then
				local result = NanoNum.format(magnitude, p) .. "s"
				return negative and "-" .. result or result
			end
			local years = NanoNum.div(magnitude, 31557600)
			local amount = NanoNum.format(years, p)
			local result = mode == "long" and amount .. " years" or amount .. "y"
			return negative and "-" .. result or result
		end
		local total: number = abs(n)
		if total == 0 then
			if mode == "clock" then
				local secondsText: string = p > 0 and "00." .. rep("0", p) or "00"
				return "0:00:" .. secondsText
			end
			if mode == "seconds" then return "0s" end
			return mode == "long" and "0 seconds" or "0s"
		end
		if mode == "seconds" then
			local result: string = fixedTrim(total, p) .. "s"
			return negative and "-" .. result or result
		end
		if mode ~= "clock" and total < 1 then
			local milliseconds: number = total * 1000
			local amount: string = fixedTrim(milliseconds, p)
			if toNumber(amount) == 0 then amount = format("%.6g", milliseconds) end
			local result
			if mode == "long" then
				local exactOne: boolean = abs(milliseconds - 1) <= 1e-12
				result = amount .. (exactOne and " millisecond" or " milliseconds")
			else
				result = amount .. " ms"
			end
			return negative and "-" .. result or result
		end
		local scale: number = 10 ^ p
		local whole
		local fractionTicks: number = 0
		if total <= SAFE_INTEGER / scale then
			local ticks: number = math.round(total * scale)
			whole = floor(ticks / scale)
			fractionTicks = ticks - whole * scale
		else
			whole = floor(total)
		end
		if mode == "clock" then
			local days: number = floor(whole / 86400)
			local rem: number = whole - days * 86400
			local hours: number = floor(rem / 3600)
			rem -= hours * 3600
			local minutes: number = floor(rem / 60)
			local seconds: number = rem - minutes * 60
			local secondsText
			if p > 0 then
				secondsText = format("%02d", seconds) .. "." .. format("%0" .. toString(p) .. "d", fractionTicks)
			else
				secondsText = format("%02d", seconds)
			end
			local result
			if days > 0 then result = format("%dd %02d:%02d:%s", days, hours, minutes, secondsText)
			else result = format("%d:%02d:%s", hours, minutes, secondsText) end
			return negative and "-" .. result or result
		end
		local rem: number = whole
		local years: number = floor(rem / 31557600)
		rem -= years * 31557600
		local weeks: number = floor(rem / 604800)
		rem -= weeks * 604800
		local days: number = floor(rem / 86400)
		rem -= days * 86400
		local hours: number = floor(rem / 3600)
		rem -= hours * 3600
		local minutes: number = floor(rem / 60)
		rem -= minutes * 60
		local seconds: number = rem + (p > 0 and fractionTicks / scale or 0)
		local result: {string} = {}
		local function addPart(amount: number, compactUnit: string, singular: string, plural: string)
			if #result >= partsLimit or amount == 0 then return end
			if mode == "long" then
				result[#result + 1] = toString(amount) .. " " .. (amount == 1 and singular or plural)
			else
				result[#result + 1] = toString(amount) .. compactUnit
			end
		end
		addPart(years, "y", "year", "years")
		addPart(weeks, "w", "week", "weeks")
		addPart(days, "d", "day", "days")
		addPart(hours, "h", "hour", "hours")
		addPart(minutes, "m", "minute", "minutes")
		if #result < partsLimit and (seconds ~= 0 or #result == 0) then
			local amount: string = fixedTrim(seconds, p)
			if mode == "long" then result[#result + 1] = amount .. " " .. (abs(seconds - 1) <= 1e-12 and "second" or "seconds")
			else result[#result + 1] = amount .. "s" end
		end
		local resultText: string = concat(result, mode == "long" and ", " or " ")
		return negative and "-" .. resultText or resultText
	end
	function NanoNum.formatClock(value: MathValue, precision: number?): string
		return NanoNum.formatTime(value, "clock", precision, 4)
	end
	local units = {
		ns = 1e-9, nanosecond = 1e-9, nanoseconds = 1e-9,
		us = 1e-6, microsecond = 1e-6, microseconds = 1e-6,
		ms = 0.001, msec = 0.001, msecs = 0.001, millisecond = 0.001, milliseconds = 0.001,
		s = 1, sec = 1, secs = 1, second = 1, seconds = 1,
		m = 60, min = 60, mins = 60, minute = 60, minutes = 60,
		h = 3600, hr = 3600, hrs = 3600, hour = 3600, hours = 3600,
		d = 86400, day = 86400, days = 86400,
		w = 604800, week = 604800, weeks = 604800,
		y = 31557600, yr = 31557600, yrs = 31557600, year = 31557600, years = 31557600,
	} :: {[string]: number}
	function NanoNum.parseTime(text: string): buffer
		local n: number=#text
		if n>=2 and n<=16 then
			local unit: number=units[sub(text,n)]
			if unit then
				local v: number=0
				for i=1,n-1 do
					local d: number=byte(text,i)-48
					if d<0 or d>9 then v=-1;break end
					v=v*10+d
				end
				if v>=0 then return encodeNumber(v*unit) end
			end
		end
		local clean = trimText(text)
		if clean == "" then return makeSpecial(SPECIAL_NAN) end
		local negative: boolean = false
		local first = sub(clean, 1, 1)
		if first == "-" then negative = true; clean = trimText(sub(clean, 2))
		elseif first == "+" then clean = trimText(sub(clean, 2)) end
		if clean == "" then return makeSpecial(SPECIAL_NAN) end
		if find(clean, ":", 1, true) then
			local daySeconds: number = 0
			local hasDayPrefix: boolean = false
			local dayText, clockText = match(clean, "^(%d+)%s*[dD]%s+(.+)$")
			if dayText ~= nil then
				local days: number? = toNumber(dayText)
				if days == nil or days < 0 or days ~= floor(days) then return makeSpecial(SPECIAL_NAN) end
				daySeconds = days * 86400
				clean = clockText :: string
				hasDayPrefix = true
			end
			local fields: {string} = split(clean :: string, ":")
			if #fields < 2 or #fields > 3 then return makeSpecial(SPECIAL_NAN) end
			local a: number? = toNumber(trimText(fields[1]))
			local b: number? = toNumber(trimText(fields[2]))
			local c: number? = #fields == 3 and toNumber(trimText(fields[3])) or nil
			if a == nil or b == nil or a < 0 or b < 0 or a ~= a or b ~= b then return makeSpecial(SPECIAL_NAN) end
			if a ~= floor(a) or b ~= floor(b) then return makeSpecial(SPECIAL_NAN) end
			local total
			if #fields == 2 then
				if b >= 60 then return makeSpecial(SPECIAL_NAN) end
				total = daySeconds + a * 60 + b
			else
				if c == nil or c < 0 or c ~= c or b >= 60 or c >= 60 then return makeSpecial(SPECIAL_NAN) end
				if hasDayPrefix and a >= 24 then return makeSpecial(SPECIAL_NAN) end
				total = daySeconds + a * 3600 + b * 60 + c
			end
			return NanoNum.fromNumber(negative and -total or total)
		end
		clean = gsub(clean, ",", "")
		clean = gsub(clean, "µ", "u")
		clean = gsub(clean, "μ", "u")
		local total: number = 0
		local matched: number = 0
		local invalid: boolean = false
		local residue: string = gsub(lower(clean), "([%d]*%.?[%d]+)%s*([%a]+)", function(numberText: string, ...: string)
			local unitText: string=...
			if unitText==nil then invalid=true; return "!" end
			local amount: number? = toNumber(numberText)
			local multiplier: number = units[unitText]
			if amount == nil or amount ~= amount or multiplier == nil then invalid = true; return "!" end
			matched += 1
			total += amount * multiplier
			return ""
		end)
		residue = gsub(residue, "[%s]+", "")
		if invalid or matched == 0 or residue ~= "" then return makeSpecial(SPECIAL_NAN) end
		return NanoNum.fromNumber(negative and -total or total)
	end
	function NanoNum.formatRate(value: MathValue, unit: string?, decimalPlaces: number?, suffixType: SuffixName?): string
		return NanoNum.format(NanoNum.compile(value), decimalPlaces, suffixType) .. "/" .. (unit or "s")
	end
	function NanoNum.formatBytes(value: MathValue, precision: number?, binary: boolean?): string
		local compiled = NanoNum.compile(value)
		local n = NanoNum.toNumber(compiled)
		if n ~= n then return "NaN" end
		if precision ~= nil and (typeof(precision) ~= "number" or precision ~= precision or precision == huge or precision == -huge) then return "NaN" end
		local p: number = clamp(floor(precision or 2), 0, 6)
		local negative = NanoNum.isNegative(compiled)
		local base: number = binary and 1024 or 1000
		local units = binary and {"B", "KiB", "MiB", "GiB", "TiB", "PiB", "EiB", "ZiB", "YiB"} or {"B", "kB", "MB", "GB", "TB", "PB", "EB", "ZB", "YB"}
		if n == huge or n == -huge then
			if NanoNum.isInfinite(compiled) then return negative and "-inf B" or "inf B" end
			local divisor: number = base ^ (#units - 1)
			local scaled = NanoNum.div(NanoNum.abs(compiled), divisor)
			local text = NanoNum.format(scaled, p) .. " " .. units[#units]
			return negative and "-" .. text or text
		end
		local magnitude: number = abs(n)
		local index: number = 1
		while magnitude >= base and index < #units do magnitude /= base; index += 1 end
		local displayMagnitude: number = roundedPositive(magnitude, p)
		if displayMagnitude >= base and index < #units then displayMagnitude /= base; index += 1 end
		local text = fixedTrim(displayMagnitude, p) .. " " .. units[index]
		return negative and "-" .. text or text
	end
	function NanoNum.formatOrdinal(value: MathValue): string
		local compiled = NanoNum.compile(value)
		local n = NanoNum.toNumber(compiled)
		if n ~= n or NanoNum.isInfinite(compiled) then return NanoNum.format(compiled) end
		if n == huge or n == -huge then
			if NanoNum.isInteger(compiled) then return NanoNum.format(compiled) .. "th" end
			return NanoNum.format(compiled)
		end
		if n ~= floor(n) then return NanoNum.format(compiled) end
		local magnitude: number = abs(n)
		local mod100: number = magnitude % 100
		local suffix: string = "th"
		if mod100 < 11 or mod100 > 13 then
			local mod10: number = magnitude % 10
			if mod10 == 1 then suffix = "st" elseif mod10 == 2 then suffix = "nd" elseif mod10 == 3 then suffix = "rd" end
		end
		return toString(n) .. suffix
	end
	function NanoNum.formatSigned(value: MathValue, precision: number?, suffixType: SuffixName?): string
		local b = NanoNum.compile(value)
		local text = NanoNum.format(b, precision, suffixType)
		if NanoNum.gt(b, 0) then return "+" .. text end
		return text
	end
end)()
local function copyBits(target: buffer, targetBit: number, source: buffer, sourceBit: number, count: number)
	if count <= 0 then return end
	if band(targetBit, 7) == 0 and band(sourceBit, 7) == 0 and count >= 8 then
		local bytes: number = floor(count / 8)
		if bytes > 0 then
			bufferCopy(target, targetBit / 8, source, sourceBit / 8, bytes)
			local copied: number = bytes * 8
			targetBit += copied
			sourceBit += copied
			count -= copied
		end
	end
	while count > 32 do
		bufferWriteBits(target, targetBit, 32, bufferReadBits(source, sourceBit, 32))
		targetBit += 32
		sourceBit += 32
		count -= 32
	end
	if count > 0 then bufferWriteBits(target, targetBit, count, bufferReadBits(source, sourceBit, count)) end
end
-- Checked bit streaming with absolute, exclusive end offsets. Format 6 unchanged.
(function()
	function NanoNum.validateRecord(value: buffer): boolean
		if not NanoNum.isValid(value) then return false end
		return bufferLen(value) == ceilBytes(NanoNum.bitLength(value))
	end
	function NanoNum.readBufferAt(source: buffer, offset: number, limit: number?): (buffer?, number?)
		if typeof(source) ~= "buffer" or typeof(offset) ~= "number" or offset ~= floor(offset) or offset < 0 then return nil, nil end
		local bits: number = if limit == nil then bufferLen(source)*8 else limit
		if typeof(bits) ~= "number" or bits ~= floor(bits) or bits < 0 or bits > bufferLen(source)*8 or offset >= bits then return nil, nil end
		local nextBit: number? = recordEndChecked(source, offset, bits)
		if nextBit == nil then return nil, nil end
		local n: number = nextBit - offset
		local out: buffer = bufferCreate(ceilBytes(n))
		copyBits(out, 0, source, offset, n)
		return out, nextBit
	end
	function NanoNum.writeBufferAt(target: buffer, offset: number, value: buffer): number?
		if typeof(target) ~= "buffer" or typeof(offset) ~= "number" or offset ~= floor(offset) or offset < 0 or offset > bufferLen(target)*8 then return nil end
		if not NanoNum.isValid(value) then return nil end
		local n = NanoNum.bitLength(value)
		if offset + n > bufferLen(target)*8 then return nil end
		if rawequal(target,value) and offset>0 and offset<n then value=buffer.fromstring(buffer.tostring(value)) end
		copyBits(target, offset, value, 0, n)
		return offset+n
	end
end)()
-- Keep at most one scratch buffer. Check it out before reading more elements
-- so nested packMany calls cannot change another call's length data.
local spareLengths: buffer? = nil
function NanoNum.packMany(values: {buffer}): (buffer, number)
	local count: number = #values
	if count==0 then return bufferCreate(0),0 end
	-- One-byte integers and specials are already byte aligned. Scan/copy
	-- without touching the variable-length record decoder.
	if bufferLen(values[1]) == 1 and bufferLen(values[count]) == 1 then
		local packed: buffer = bufferCreate(count)
		local uniform: boolean = true
		for i=1,count do
			local v: buffer = values[i]
			if bufferLen(v) ~= 1 then uniform=false;break end
			local tag: number = bufferReadU8(v,0)
			if band(tag,1)~=0 and band(tag,3)~=1 and tag~=63 and tag~=127 and tag~=191 then uniform=false;break end
			bufferWriteU8(packed,i-1,tag)
		end
		if uniform then return packed,count*8 end
	end
	local totalBits: number = 0
	-- A uniform stream needs no per-record length storage. Allocate only on a change.
	local lengths: buffer? = nil
	local common: number = 0
	for i=1,count do
		local value: buffer = values[i]
		local bytes: number = bufferLen(value)
		local limit: number = bytes * 8
		local bits: number? = recordEndChecked(value, 0, limit)
		if bits == nil or bytes > MAX_STANDALONE_BYTES then error("NanoNum: invalid packed record") end
		local padding: number = bits
		while padding < limit do
			local width: number = min(32, limit - padding)
			if bufferReadBits(value, padding, width) ~= 0 then error("NanoNum: nonzero record padding") end
			padding += width
		end
		if i==1 then common=bits
		elseif lengths then buffer.writeu8(lengths :: buffer,i-1,bits)
		elseif bits~=common then
			local spare: buffer?=spareLengths
			local allocated: buffer
			if spare and bufferLen(spare)>=count then
				spareLengths=nil
				allocated=spare
			else
				allocated=bufferCreate(count)
			end
			buffer.fill(allocated,0,common,i-1)
			buffer.writeu8(allocated,i-1,bits)
			lengths=allocated
		end
		totalBits+=bits
	end
	local packed: buffer = buffer.create(ceilBytes(totalBits))
	local offset: number = 0
	for i=1,count do
		local bits: number = if lengths then buffer.readu8(lengths,i-1) else common
		if bits <= 32 then
			buffer.writebits(packed, offset, bits, buffer.readbits(values[i], 0, bits))
		else
			copyBits(packed, offset, values[i], 0, bits)
		end
		offset += bits
	end
	if lengths and bufferLen(lengths)<=1024 then spareLengths=lengths end
	return packed, totalBits
end
function NanoNum.unpackMany(packed: buffer, count: number, totalBits: number?): {buffer}
	if typeof(packed)~="buffer" or typeof(count)~="number" or (totalBits~=nil and typeof(totalBits)~="number") then error("NanoNum: invalid packed arguments") end
	local physical=bufferLen(packed)*8
	local limit=if totalBits==nil then physical else totalBits
	if count~=count or count~=floor(count) or count<0 or limit~=limit or limit~=floor(limit) or limit<0 or limit>physical or count>floor(limit/8) then error("NanoNum: invalid packed count/limit") end
	if totalBits~=nil then
		local padding=physical-limit
		if bufferLen(packed)~=ceilBytes(limit) or (padding>0 and bufferReadBits(packed,limit,padding)~=0) then error("NanoNum: invalid packed byte length or padding") end
	end
	local result: {buffer} = tableCreate(count) :: {buffer}
	if limit==count*8 then
		for i=1,count do
			local tag: number=bufferReadU8(packed,i-1)
			if band(tag,1)~=0 and band(tag,3)~=1 and tag~=63 and tag~=127 and tag~=191 then error("NanoNum: invalid packed stream") end
			local out: buffer=bufferCreate(1)
			bufferWriteU8(out,0,tag)
			result[i]=out
		end
		return result
	end
	local offset: number = 0
	for i = 1, count do
		local nextBit: number? = recordEndChecked(packed, offset, limit)
		if nextBit == nil then error("NanoNum: invalid packed stream") end
		local bits: number = nextBit - offset
		local out: buffer = bufferCreate(ceilBytes(bits))
		if bits <= 32 then buffer.writebits(out, 0, bits, buffer.readbits(packed, offset, bits)) else copyBits(out, 0, packed, offset, bits) end
		result[i] = out
		offset = nextBit
	end
	-- An explicitly supplied bit count describes the entire encoded message,
	-- not a prefix. Reject a wrong item count instead of silently dropping data.
	if offset~=limit then
		local remaining: number=limit-offset
		local legacyEmpty: boolean=count==0 and remaining==8
		if totalBits~=nil or (remaining>7 and not legacyEmpty) or bufferReadBits(packed,offset,remaining)~=0 then
			error("NanoNum: packed count and bit length disagree")
		end
	end
	return result
end
function NanoNum.tryUnpackMany(packed: buffer, count: number, totalBits: number?): (boolean, {buffer}?)
	if typeof(packed) ~= "buffer" or typeof(count) ~= "number" or count < 0 or count ~= floor(count) then return false, nil end
	local limit = if totalBits==nil then bufferLen(packed)*8 else totalBits
	if typeof(limit) ~= "number" or limit ~= limit or limit ~= floor(limit) or limit < 0 or limit > bufferLen(packed) * 8 or count > floor(limit / 8) then return false, nil end
	-- Omitted length allows only final byte padding, including the old empty stream.
	local ok, result = fastPcall(NanoNum.unpackMany, packed, count, totalBits)
	if not ok then return false, nil end
	return true, result
end
function NanoNum.inspect(value: buffer): InspectInfo
	local data, bits = decodeAt(value, 0)
	return {Version = NanoNum.VERSION, Bits = bits, Bytes = bufferLen(value), PaddingBits = bufferLen(value) * 8 - bits, Data = data}
end
-- Leaderboard codec -----------------------------------------------------------
--
-- LB is intentionally separate from NanoNum's compact buffer serialization.
-- The buffer codec minimizes bytes; LB maps a value to a monotonic, signed,
-- 53-bit-safe integer that can be used as an OrderedDataStore / ranking key.
--
-- This is NanoNum's own codec generation. It is not wire-compatible with
-- StrongNum LB7/LB8 even though it follows the same safe-integer envelope.
NanoNum.LB_SCOPE_VERSION = 3
-- LB internals live in their own function frame so their constants/helpers
-- cannot consume the module chunk's 200-local Luau register budget.
-- A plain `do ... end` block is not sufficient because it shares the same
-- function register frame; this IIFE creates an actual register boundary.
(function()
	local function installLB(LB_VERSION: number)
		local LB_APPROX_BITS: number = 31
		local LB_MANT_MAX: number = 65535
		local LB_MAX: number = 9007199254740991
		local LB_FINITE_MAX: number = LB_MAX - 1
		local LB_ONE: number = 4503599627370496
		local LB_POSITIVE_SPAN: number = min(LB_ONE - 1, LB_FINITE_MAX - LB_ONE)
		NanoNum.LB_VERSION = LB_VERSION
		NanoNum.LB_MAX = LB_MAX
		NanoNum.LB_FINITE_MAX = LB_FINITE_MAX
		NanoNum.LB_ONE = LB_ONE
		NanoNum.LB_POSITIVE_SPAN = LB_POSITIVE_SPAN
		NanoNum.LB_ORDINARY_EXACT_MAX = 10000000000000
		NanoNum.LB_ORDINARY_SUBSLOTS = 16
		NanoNum.LB_ORDINARY_LOG_SHARE = 0.05
		NanoNum.LB_HUGE_LOG_SHARE = 0.15
		NanoNum.LB_LOW_LAYER_MAX = 1000000000000
		NanoNum.LB_LAYER_TOP_BUCKETS = 256
		NanoNum.LB_HIGH_LAYER_SHARE = 0.25
		local LB_ORDINARY_EXACT_LOG10: number = log10(NanoNum.LB_ORDINARY_EXACT_MAX)
		local LB_ORDINARY_EXACT_SPAN: number = floor((NanoNum.LB_ORDINARY_EXACT_MAX - 1) * NanoNum.LB_ORDINARY_SUBSLOTS)
		local LB_ORDINARY_LOG_SPAN: number = max(1, floor(NanoNum.LB_POSITIVE_SPAN * NanoNum.LB_ORDINARY_LOG_SHARE))
		local LB_HUGE_LOG_SPAN: number = max(1, floor(NanoNum.LB_POSITIVE_SPAN * NanoNum.LB_HUGE_LOG_SHARE))
		local LB_LOW_LAYER_COUNT = NanoNum.LB_LOW_LAYER_MAX - 1
		local LB_LOW_LAYER_SPAN = LB_LOW_LAYER_COUNT * NanoNum.LB_LAYER_TOP_BUCKETS
		local LB_HIGH_LAYER_RESERVED_SPAN: number = max(1, floor(NanoNum.LB_POSITIVE_SPAN * NanoNum.LB_HIGH_LAYER_SHARE))
		local LB_HIGH_LAYER_BUCKET_COUNT: number = max(1, floor(LB_HIGH_LAYER_RESERVED_SPAN / NanoNum.LB_LAYER_TOP_BUCKETS))
		local LB_HIGH_LAYER_SPAN = LB_HIGH_LAYER_BUCKET_COUNT * NanoNum.LB_LAYER_TOP_BUCKETS
		local LB_ORDINARY_EXACT_END: number = LB_ORDINARY_EXACT_SPAN
		local LB_ORDINARY_LOG_START: number = LB_ORDINARY_EXACT_END + 1
		local LB_ORDINARY_LOG_END: number = LB_ORDINARY_LOG_START + LB_ORDINARY_LOG_SPAN - 1
		local LB_HUGE_LOG_START: number = LB_ORDINARY_LOG_END + 1
		local LB_HUGE_LOG_END: number = LB_HUGE_LOG_START + LB_HUGE_LOG_SPAN - 1
		local LB_LOW_LAYER_START: number = LB_HUGE_LOG_END + 1
		local LB_LOW_LAYER_END = LB_LOW_LAYER_START + LB_LOW_LAYER_SPAN - 1
		local LB_HIGH_LAYER_START = LB_LOW_LAYER_END + 1
		local LB_HIGH_LAYER_END = LB_HIGH_LAYER_START + LB_HIGH_LAYER_SPAN - 1
		local LB_LOG_LAYER_START = LB_HIGH_LAYER_END + 1
		local LB_LAYER_REMAINDER: number = max(2 * NanoNum.LB_LAYER_TOP_BUCKETS, NanoNum.LB_POSITIVE_SPAN - LB_LOG_LAYER_START + 1)
		local LB_HYPER_RESERVED: number = max(NanoNum.LB_LAYER_TOP_BUCKETS, floor(LB_LAYER_REMAINDER * 0.25))
		local LB_LOG_LAYER_SPAN: number = max(NanoNum.LB_LAYER_TOP_BUCKETS, LB_LAYER_REMAINDER - LB_HYPER_RESERVED)
		local LB_LOG_LAYER_BUCKET_COUNT: number = max(1, floor(LB_LOG_LAYER_SPAN / NanoNum.LB_LAYER_TOP_BUCKETS))
		local LB_LOG_LAYER_USED_SPAN = LB_LOG_LAYER_BUCKET_COUNT * NanoNum.LB_LAYER_TOP_BUCKETS
		local LB_LOG_LAYER_END = LB_LOG_LAYER_START + LB_LOG_LAYER_USED_SPAN - 1
		local LB_HYPER_LAYER_START = LB_LOG_LAYER_END + 1
		local LB_HYPER_LAYER_SPAN: number = max(NanoNum.LB_LAYER_TOP_BUCKETS, NanoNum.LB_POSITIVE_SPAN - LB_HYPER_LAYER_START + 1)
		local LB_HYPER_LAYER_BUCKET_COUNT: number = max(1, floor(LB_HYPER_LAYER_SPAN / NanoNum.LB_LAYER_TOP_BUCKETS))
		local LB_HYPER_LAYER_USED_SPAN = LB_HYPER_LAYER_BUCKET_COUNT * NanoNum.LB_LAYER_TOP_BUCKETS
		local LB_HYPER_LAYER_END = LB_HYPER_LAYER_START + LB_HYPER_LAYER_USED_SPAN - 1
		local LB_ORDINARY_LOG_MIN: number = LB_ORDINARY_EXACT_LOG10 + (LB_VERSION == 2 and 1 or 0)
		local LB_ORDINARY_LOG_DENOM: number = 308 - LB_ORDINARY_LOG_MIN
		local LB_HUGE_LOG_MIN: number = LB_VERSION == 2 and 309 or 308
		local LB_HUGE_LOG_DENOM: number = log10(1e308 / LB_HUGE_LOG_MIN)
		local LB_HIGH_LAYER_LOG_MIN: number = log10(NanoNum.LB_LOW_LAYER_MAX) + (LB_VERSION == 2 and 1 or 0)
		local LB_HIGH_LAYER_LOG_DENOM: number = 308 - LB_HIGH_LAYER_LOG_MIN
		local LB_LOG_LAYER_MIN: number = LB_VERSION == 2 and 309 or 308
		local LB_LOG_LAYER_DENOM: number = log10(1e308 / LB_LOG_LAYER_MIN)
		local LB_HYPER_LAYER_MIN: number = LB_VERSION == 2 and 309 or 308
		local LB_HYPER_LAYER_DENOM: number = log10(1e308 / LB_HYPER_LAYER_MIN)
		local LB_TOP_LOG_DENOM: number = 308
		local LB_DIRECT_TOP_MIN: number = LB_VERSION == 2 and 309 or DIRECT_LOG_MAX
		local LB_DIRECT_TOP_LOG_MIN: number = log10(LB_DIRECT_TOP_MIN)
		local LB_DIRECT_TOP_LOG_DENOM: number = 308 - LB_DIRECT_TOP_LOG_MIN
		local function lbClampUnit(value: number): number
			if value < 0 then
				return 0
			elseif value > 1 then
				return 1
			end
			return value
		end
		local function lbQuantizeUnit(unit: number, slots: number): number
			if slots <= 1 then
				return 0
			end
			return clamp(floor(lbClampUnit(unit) * (slots - 1) + (LB_VERSION == 2 and 0.001 or 0.5)), 0, slots - 1)
		end
		local function lbUnitFromSlot(slot: number, slots: number): number
			if slots <= 1 then
				return 0
			end
			return clamp(slot, 0, slots - 1) / (slots - 1)
		end
		local function lbDirectTopBucket(top: number): number
			if top <= LB_DIRECT_TOP_MIN then
				return 0
			end
			local unit: number = (log10(min(top, 1e308)) - LB_DIRECT_TOP_LOG_MIN) / LB_DIRECT_TOP_LOG_DENOM
			return lbQuantizeUnit(unit, NanoNum.LB_LAYER_TOP_BUCKETS)
		end
		local function lbDirectTopFromBucket(bucket: number): number
			local unit: number = lbUnitFromSlot(bucket, NanoNum.LB_LAYER_TOP_BUCKETS)
			if unit >= 1 then
				return 1e308
			end
			local top: number = 10 ^ (LB_DIRECT_TOP_LOG_MIN + unit * LB_DIRECT_TOP_LOG_DENOM)
			return LB_VERSION == 3 and max(top, 308.2547155599168) or top
		end
		local function lbLogLayerTopBucket(top: number): number
			if top <= 0 then
				return 0
			end
			local unit: number = log10(1 + min(top, 1e308)) / LB_TOP_LOG_DENOM
			return lbQuantizeUnit(unit, NanoNum.LB_LAYER_TOP_BUCKETS)
		end
		local function lbLogLayerTopFromBucket(bucket: number): number
			local unit: number = lbUnitFromSlot(bucket, NanoNum.LB_LAYER_TOP_BUCKETS)
			if unit >= 1 then
				return 1e308
			end
			return (10 ^ (unit * LB_TOP_LOG_DENOM)) - 1
		end
		local function lbCoerce(value: any): buffer
			local t = typeof(value)
			if t == "buffer" then
				return value
			elseif t == "number" then
				return NanoNum.fromNumber(value)
			elseif t == "string" then
				return NanoNum.fromString(value)
			elseif t == "table" then
				return NanoNum.fromEN(value)
			end
			return makeSpecial(SPECIAL_NAN)
		end
		local function lbEncodeOrdinaryLog(logScale: number): number
			if logScale <= LB_ORDINARY_EXACT_LOG10 then
				local magnitude: number = 10 ^ logScale
				local slot: number = floor((magnitude - 1) * NanoNum.LB_ORDINARY_SUBSLOTS + (LB_VERSION == 2 and 0.001 or 0.5))
				return clamp(slot, 0, LB_ORDINARY_EXACT_END)
			end
			if logScale <= 308 then
				local unit: number = (logScale - LB_ORDINARY_LOG_MIN) / LB_ORDINARY_LOG_DENOM
				return LB_ORDINARY_LOG_START + lbQuantizeUnit(unit, LB_ORDINARY_LOG_SPAN)
			end
			local capped: number = min(logScale, 1e308)
			local unit: number = log10(capped / LB_HUGE_LOG_MIN) / LB_HUGE_LOG_DENOM
			return LB_HUGE_LOG_START + lbQuantizeUnit(unit, LB_HUGE_LOG_SPAN)
		end
		local function lbEncodeLayer(layer: number, top: number): number
			if layer <= NanoNum.LB_LOW_LAYER_MAX then
				local layerIndex: number = max(0, floor(layer + 0.001) - 2)
				local topBucket: number = lbDirectTopBucket(top)
				return LB_LOW_LAYER_START + layerIndex * NanoNum.LB_LAYER_TOP_BUCKETS + topBucket
			end
			local unit: number = (log10(min(layer, 1e308)) - LB_HIGH_LAYER_LOG_MIN) / LB_HIGH_LAYER_LOG_DENOM
			local layerSlot: number = lbQuantizeUnit(unit, LB_HIGH_LAYER_BUCKET_COUNT)
			local topBucket: number = LB_VERSION == 2 and lbDirectTopBucket(top) or 0
			return LB_HIGH_LAYER_START + layerSlot * NanoNum.LB_LAYER_TOP_BUCKETS + topBucket
		end
		local function lbEncodeLogLayer(layerLog10: number, top: number): number
			local capped: number = min(max(layerLog10, LB_LOG_LAYER_MIN), 1e308)
			local unit = log10(capped / LB_LOG_LAYER_MIN) / LB_LOG_LAYER_DENOM
			local layerSlot = lbQuantizeUnit(unit, LB_LOG_LAYER_BUCKET_COUNT)
			local topBucket = LB_VERSION == 2 and lbLogLayerTopBucket(top) or 0
			return LB_LOG_LAYER_START + layerSlot * NanoNum.LB_LAYER_TOP_BUCKETS + topBucket
		end
		local function lbEncodeHyperLayer(layerLog10Log10: number, top: number): number
			local capped: number = min(max(layerLog10Log10, LB_HYPER_LAYER_MIN), 1e308)
			local unit = log10(capped / LB_HYPER_LAYER_MIN) / LB_HYPER_LAYER_DENOM
			local layerSlot = lbQuantizeUnit(unit, LB_HYPER_LAYER_BUCKET_COUNT)
			local topBucket = LB_VERSION == 2 and lbLogLayerTopBucket(top) or 0
			return LB_HYPER_LAYER_START + layerSlot * NanoNum.LB_LAYER_TOP_BUCKETS + topBucket
		end
		local function lbFinalizeFiniteCode(delta: number, negative: boolean, reciprocal: boolean): number
			if delta <= 0 then
				return negative and -LB_ONE or LB_ONE
			end
			if delta > LB_POSITIVE_SPAN then
				return negative and -LB_MAX or LB_MAX
			end
			local positiveCode = reciprocal and (LB_ONE - delta) or (LB_ONE + delta)
			if positiveCode < 1 then
				positiveCode = 1
			elseif positiveCode > LB_FINITE_MAX then
				positiveCode = LB_FINITE_MAX
			end
			positiveCode = floor(positiveCode)
			return negative and -positiveCode or positiveCode
		end
		local function lbCodeFromBufferFast(value: buffer): (number, boolean)
			if LB_VERSION == 3 then
				local finite: number? = directFiniteNumber(value)
				if finite ~= nil then
					if finite == 0 then return 0, true end
					local magnitude: number = abs(finite)
					local reciprocal = magnitude < 1
					local distance = reciprocal and 1 / magnitude or magnitude
					local delta
					if distance <= NanoNum.LB_ORDINARY_EXACT_MAX then
						delta = math.round((distance - 1) * NanoNum.LB_ORDINARY_SUBSLOTS)
					else
						delta = lbEncodeOrdinaryLog(abs(log10(magnitude)))
					end
					return lbFinalizeFiniteCode(delta, finite < 0, reciprocal), true
				end
			end
			-- Direct prefix dispatch avoids allocating the Reader table and decoded-data
			-- table used by the public decodeAt()/components() API.
			local raw: number = bufferReadBits(value, 0, 6)
			if band(raw, 1) == 0 then
				local integer: number = bufferReadBits(value, 1, 7)
				if integer == 0 then
					return 0, true
				end
				local delta = lbEncodeOrdinaryLog(log10(integer))
				return lbFinalizeFiniteCode(delta, false, false), true
			end
			if band(raw, 3) == 1 then
				local magnitude = bufferReadBits(value, 2, 6) + 1
				local delta = lbEncodeOrdinaryLog(log10(magnitude))
				return lbFinalizeFiniteCode(delta, true, false), true
			end
			if band(raw, 7) == 3 then
				local negative = bufferReadBits(value, 3, 1) == 1
				local n: number = bufferReadBits(value, 4, INTEGER_LEN_BITS)
				local payloadOffset = 4 + INTEGER_LEN_BITS
				if n == 0 then
					n = 32 + bufferReadBits(value, payloadOffset, 5)
					payloadOffset += 5
					if n > MAX_INTEGER_MODE_BITS then
						error("NanoNum: invalid extended integer bit length")
					end
				end
				local magnitude = readUIntExactAtFast(value, payloadOffset, n)
				if magnitude == 0 then return 0, true end
				local logMagnitude
				local signed = negative and -magnitude or magnitude
				if exactIntegerRecordBits(signed) <= LB_APPROX_BITS then
					logMagnitude = log10(magnitude)
				else
					local lg: number = log10(magnitude)
					local exponent: number = floor(lg)
					local mantissa = 10 ^ (lg - exponent)
					local mantCode = quantizeMantissa(mantissa, LB_MANT_MAX)
					logMagnitude = exponent + log10(decodeMantissa(mantCode, LB_MANT_MAX))
				end
				local delta = lbEncodeOrdinaryLog(logMagnitude)
				return lbFinalizeFiniteCode(delta, negative, false), true
			end
			local firstByte: number = bufferReadU8(value, 0)
			if band(firstByte, 31) == HYPER_LAYER_PREFIX and band(firstByte, 128) == 0 then
				local negative = band(firstByte, 32) ~= 0
				local reciprocal = band(firstByte, 64) ~= 0
				local hyper, nextBit = readScalarAtFast(value, 8)
				local top = readScalarAtFast(value, nextBit)
				local delta = lbEncodeHyperLayer(hyper, top)
				return lbFinalizeFiniteCode(delta, negative, reciprocal), true
			end
			if band(raw, 15) == 7 then return 0, false end
			if band(raw, 31) == 15 then
				local negative = bufferReadBits(value, 5, 1) == 1
				local reciprocal = bufferReadBits(value, 6, 1) == 1
				local top
				if isExactLogAt(value, 0) then top = readExactLogMagnitudeAt(value, 0)
				else top = readScalarAtFast(value, 7) end
				local delta = lbEncodeOrdinaryLog(top)
				return lbFinalizeFiniteCode(delta, negative, reciprocal), true
			end
			if band(raw, 63) == 31 then
				local negative = bufferReadBits(value, 6, 1) == 1
				local reciprocal = bufferReadBits(value, 7, 1) == 1
				local layer, layerIsLog, nextBit = readLayerFieldAtFast(value, 8)
				local top = readScalarAtFast(value, nextBit)
				if layerIsLog then
					if layer <= 308 then
						layer, top = normalizeLayerInput(10 ^ layer, top, false)
						if layer < 2 then
							local delta = lbEncodeOrdinaryLog(top)
							return lbFinalizeFiniteCode(delta, negative, reciprocal), true
						end
						local delta = lbEncodeLayer(layer, top)
						return lbFinalizeFiniteCode(delta, negative, reciprocal), true
					end
					local delta = lbEncodeLogLayer(layer, top)
					return lbFinalizeFiniteCode(delta, negative, reciprocal), true
				end
				layer, top = normalizeLayerInput(layer, top, false)
				if layer < 2 then
					local delta = lbEncodeOrdinaryLog(top)
					return lbFinalizeFiniteCode(delta, negative, reciprocal), true
				end
				local delta = lbEncodeLayer(layer, top)
				return lbFinalizeFiniteCode(delta, negative, reciprocal), true
			end
			local special: number = bufferReadBits(value, 6, 2)
			if special == SPECIAL_RESERVED then
				local exact: number = bufferReadF64(value, 1)
				if exact ~= exact or exact == huge or exact == -huge then return 0, false end
				if exact == 0 then return 0, true end
				local negative = exact < 0
				local magnitude = negative and -exact or exact
				local lg: number = log10(magnitude)
				local exponent: number = floor(lg)
				local mantissa = 10 ^ (lg - exponent)
				local mantCode = quantizeMantissa(mantissa, LB_MANT_MAX)
				local legacyLog = exponent + log10(decodeMantissa(mantCode, LB_MANT_MAX))
				local reciprocal = legacyLog < 0
				local delta = lbEncodeOrdinaryLog(abs(legacyLog))
				return lbFinalizeFiniteCode(delta, negative, reciprocal), true
			end
			if special == SPECIAL_POS_INF then
				return LB_MAX, true
			elseif special == SPECIAL_NEG_INF then
				return -LB_MAX, true
			end
			return 0, false
		end
		local function isLBCodeFast(encoded: number): boolean
			-- Order the guards so NaN/Inf/out-of-range values return before floor().
			if encoded ~= encoded or encoded > LB_MAX or encoded < -LB_MAX then
				return false
			end
			if encoded ~= floor(encoded) then
				return false
			end
			local code = encoded < 0 and -encoded or encoded
			if code == 0 or code == LB_MAX then
				return true
			end
			if code > LB_FINITE_MAX then
				return false
			end
			local delta = code - LB_ONE
			if delta < 0 then
				delta = -delta
			end
			return delta <= LB_HYPER_LAYER_END
		end
		NanoNum.isLBCode = isLBCodeFast
		function NanoNum.tryLBEncode(value: any): (boolean, number)
			local kind = typeof(value)
			if kind ~= "buffer" and kind ~= "number" and kind ~= "string" and kind ~= "table" then return false, 0 end
			if kind == "buffer" and not NanoNum.isValid(value) then return false, 0 end
			-- Both coercion and encoding are guarded; a malformed input never throws.
			local coerceOK, coerced = fastPcall(lbCoerce, value)
			if not coerceOK then return false, 0 end
			local ok, code, valid = fastPcall(lbCodeFromBufferFast, coerced)
			if not ok or not valid then return false, 0 end
			return true, code
		end
		function NanoNum.lbencode(value: MathValue): number
			local valueKind=typeof(value)
			if valueKind=="buffer" then
				local code=lbCodeFromBufferFast(value :: buffer)
				return code
			end
			if LB_VERSION == 3 and valueKind == "number" and abs(value :: number) < huge then
				local native=value :: number
				if native == 0 then return 0 end
				local magnitude = abs(native)
				local reciprocal = magnitude < 1
				local distance = if reciprocal then 1 / magnitude else magnitude
				local delta = if distance <= NanoNum.LB_ORDINARY_EXACT_MAX then math.round((distance - 1) * NanoNum.LB_ORDINARY_SUBSLOTS) else lbEncodeOrdinaryLog(abs(log10(magnitude)))
				return lbFinalizeFiniteCode(delta, native < 0, reciprocal)
			end
			local code = lbCodeFromBufferFast(lbCoerce(value))
			return code
		end
		local function lbDecodePositiveDelta(delta: number): (number, number, number)
			delta = clamp(floor(delta), 1, NanoNum.LB_POSITIVE_SPAN)
			if delta <= LB_ORDINARY_EXACT_END then
				local magnitude = 1 + delta / NanoNum.LB_ORDINARY_SUBSLOTS
				return 0, log10(magnitude), 0
			end
			if delta <= LB_ORDINARY_LOG_END then
				local slot = delta - LB_ORDINARY_LOG_START
				local unit = lbUnitFromSlot(slot, LB_ORDINARY_LOG_SPAN)
				return 0, LB_ORDINARY_LOG_MIN + unit * LB_ORDINARY_LOG_DENOM, 0
			end
			if delta <= LB_HUGE_LOG_END then
				local slot = delta - LB_HUGE_LOG_START
				local unit = lbUnitFromSlot(slot, LB_HUGE_LOG_SPAN)
				local logScale = LB_HUGE_LOG_MIN * (10 ^ (unit * LB_HUGE_LOG_DENOM))
				if LB_VERSION == 3 and logScale <= 308 then logScale = 308.00000000000006 end
				if logScale > 1e308 then
					logScale = 1e308
				end
				return 0, logScale, 0
			end
			if delta <= LB_LOW_LAYER_END then
				local offset = delta - LB_LOW_LAYER_START
				local layerIndex: number = floor(offset / NanoNum.LB_LAYER_TOP_BUCKETS)
				local topBucket = offset - layerIndex * NanoNum.LB_LAYER_TOP_BUCKETS
				return 1, layerIndex + 2, lbDirectTopFromBucket(topBucket)
			end
			if delta <= LB_HIGH_LAYER_END then
				local offset = delta - LB_HIGH_LAYER_START
				local layerSlot: number = floor(offset / NanoNum.LB_LAYER_TOP_BUCKETS)
				local topBucket = offset - layerSlot * NanoNum.LB_LAYER_TOP_BUCKETS
				local unit = lbUnitFromSlot(layerSlot, LB_HIGH_LAYER_BUCKET_COUNT)
				local layerLog10 = LB_HIGH_LAYER_LOG_MIN + unit * LB_HIGH_LAYER_LOG_DENOM
				local layer = 10 ^ layerLog10
				if LB_VERSION == 3 and layer <= NanoNum.LB_LOW_LAYER_MAX then layer = NanoNum.LB_LOW_LAYER_MAX + 1 end
				if layer > 1e308 then
					layer = 1e308
				end
				return 1, layer, lbDirectTopFromBucket(topBucket)
			end
			if delta <= LB_LOG_LAYER_END then
				local offset: number = clamp(delta - LB_LOG_LAYER_START, 0, LB_LOG_LAYER_USED_SPAN - 1)
				local layerSlot: number = floor(offset / NanoNum.LB_LAYER_TOP_BUCKETS)
				local topBucket = offset - layerSlot * NanoNum.LB_LAYER_TOP_BUCKETS
				local unit = lbUnitFromSlot(layerSlot, LB_LOG_LAYER_BUCKET_COUNT)
				local layerLog10 = LB_LOG_LAYER_MIN * (10 ^ (unit * LB_LOG_LAYER_DENOM))
				if layerLog10 > 1e308 then layerLog10 = 1e308 end
				if LB_VERSION == 3 and layerLog10 <= 308 then layerLog10 = 308.00000000000006 end
				return 2, layerLog10, lbLogLayerTopFromBucket(topBucket)
			end
			local offset: number = clamp(delta - LB_HYPER_LAYER_START, 0, LB_HYPER_LAYER_USED_SPAN - 1)
			local layerSlot: number = floor(offset / NanoNum.LB_LAYER_TOP_BUCKETS)
			local topBucket = offset - layerSlot * NanoNum.LB_LAYER_TOP_BUCKETS
			local unit = lbUnitFromSlot(layerSlot, LB_HYPER_LAYER_BUCKET_COUNT)
			local hyper = LB_HYPER_LAYER_MIN * (10 ^ (unit * LB_HYPER_LAYER_DENOM))
			if hyper > 1e308 then hyper = 1e308 end
			if LB_VERSION == 3 and hyper <= 308 then hyper = 308.00000000000006 end
			return 3, hyper, lbLogLayerTopFromBucket(topBucket)
		end
		function NanoNum.lbdecode(encoded: number): buffer
			if not isLBCodeFast(encoded) then
				return makeSpecial(SPECIAL_NAN)
			end
			if encoded == 0 then
				return NanoNum.fromNumber(0)
			end
			if encoded == LB_MAX then
				return makeSpecial(SPECIAL_POS_INF)
			end
			if encoded == -LB_MAX then
				return makeSpecial(SPECIAL_NEG_INF)
			end
			local negative = encoded < 0
			local code = negative and -encoded or encoded
			if code == LB_ONE then
				return NanoNum.fromNumber(negative and -1 or 1)
			end
			local reciprocal = code < LB_ONE
			local delta = reciprocal and (LB_ONE - code) or (code - LB_ONE)
			if LB_VERSION == 3 and delta <= LB_ORDINARY_EXACT_END then
				local magnitude = 1 + delta / NanoNum.LB_ORDINARY_SUBSLOTS
				if reciprocal then magnitude = 1 / magnitude end
				return NanoNum.fromNumber(negative and -magnitude or magnitude)
			end
			local decodedKind, decodedA, decodedB = lbDecodePositiveDelta(delta)
			if decodedKind == 0 then
				-- Stay in the ordinary buffer mode whenever the reconstructed value fits
				-- in a Luau number. This preserves more NanoNum precision than routing
				-- every LB ordinary bucket through the layer-1 scalar codec.
				if decodedA <= 308 then
					local magnitude = 10 ^ decodedA
					if reciprocal then
						magnitude = 1 / magnitude
					end
					if negative then
						magnitude = -magnitude
					end
					return NanoNum.fromNumber(magnitude)
				end
				local exponent = reciprocal and -decodedA or decodedA
				return NanoNum.fromLog10(exponent, negative)
			end
			if decodedKind == 3 then return NanoNum.fromLayerLog10Log10(decodedA, decodedB, negative, reciprocal) end
			if decodedKind == 2 then return NanoNum.fromLayerLog10(decodedA, decodedB, negative, reciprocal) end
			return NanoNum.fromLayer(decodedA, decodedB, negative, reciprocal)
		end
		function NanoNum.lbcodecVersion(): number
			return LB_VERSION
		end
		local function lbBandFromDelta(delta: number): string
			if delta == 0 then
				return "one"
			elseif delta <= LB_ORDINARY_EXACT_END then
				return "ordinary-exact"
			elseif delta <= LB_ORDINARY_LOG_END then
				return "ordinary-log"
			elseif delta <= LB_HUGE_LOG_END then
				return "huge-log"
			elseif delta <= LB_LOW_LAYER_END then
				return "low-layer-exact"
			elseif delta <= LB_HIGH_LAYER_END then
				return "high-layer"
			elseif delta <= LB_LOG_LAYER_END then
				return "log-layer"
			end
			return "hyper-layer"
		end
		-- Only the v2 codec pair survives installation. Public diagnostics use v3.
		if LB_VERSION==2 then return end
		local function checkedCode(value: MathValue): (number,boolean)
			return lbCodeFromBufferFast(lbCoerce(value))
		end
		function NanoNum.lbinfo(value: MathValue): LBInfo
			local code,valid=checkedCode(value)
			local delta=abs(abs(code)-LB_ONE)
			local label=if not valid then "nan" elseif code==0 then "zero" elseif abs(code)==LB_MAX then "infinity" else lbBandFromDelta(delta)
			return {version=LB_VERSION,code=code,band=label,negative=code<0,reciprocal=code~=0 and abs(code)<LB_ONE,distanceFromOne=delta}
		end
		function NanoNum.lbquantize(value: MathValue): buffer
			local code,valid=checkedCode(value)
			if not valid then return makeSpecial(SPECIAL_NAN) end
			return NanoNum.lbdecode(code)
		end
		function NanoNum.lbSameBucket(a: MathValue,b: MathValue): boolean
			local x,ok=checkedCode(a)
			local y,valid=checkedCode(b)
			return ok and valid and x==y
		end
		function NanoNum.lbRoundTripStable(value: MathValue): boolean
			local code,valid=checkedCode(value)
			return valid and lbCodeFromBufferFast(NanoNum.lbdecode(code))==code
		end
		function NanoNum.lbCompare(a: MathValue,b: MathValue): number
			local x,ok=checkedCode(a)
			local y,valid=checkedCode(b)
			if not ok or not valid then return NAN end
			return math.sign(x-y)
		end
	end
	installLB(2)
	local decodeV2 = NanoNum.lbdecode
	local encodeV2 = NanoNum.lbencode
	installLB(3)
	NanoNum.lbdecodeV2 = decodeV2
	NanoNum.lbencodeV2 = encodeV2
	NanoNum.lbencodeEN = NanoNum.lbencode
	function NanoNum.lbdecodeEN(encoded: number): ENPlus return NanoNum.toENPlus(NanoNum.lbdecode(encoded)) end
end)()
local TYPECHECKED_NANONUM = NanoNum;

-- NanoNum exact-decimal math v2.4.0: opt-in arbitrary exponent and coefficient arithmetic.
-- Binary format 6 is unchanged; LB3 has explicit LB2 migration functions. ExactDecimal is a
-- separate representation; lossy operations report Approximate=true explicitly.
(function()
	local B: (string, number?, number?) -> ...number = string.byte
	local S: (string, number, number?) -> string = string.sub
	local F: (number) -> number = math.floor
	local function trim(a: string): string
		local p: number = 1
		while p < #a and B(a,p) == 48 do p += 1 end
		return S(a,p)
	end
	local function magCmp(a: string,b: string): number
		if #a ~= #b then return #a > #b and 1 or -1 end
		if a == b then return 0 end
		return a > b and 1 or -1
	end
	local function magAdd(a: string,b: string): string
		local i,j,carry=#a,#b,0
		local width=math.max(i,j)+1
		local result=buffer.create(width)
		for p=width,1,-1 do
			local d=carry
			if i>0 then d+=B(a,i)-48;i-=1 end
			if j>0 then d+=B(b,j)-48;j-=1 end
			if d>=10 then d-=10;carry=1 else carry=0 end
			buffer.writeu8(result,p-1,48+d)
		end
		local first=buffer.readu8(result,0)==48 and 1 or 0
		return buffer.readstring(result,first,width-first)
	end
	-- Requires a >= b.
	local function magSub(a: string,b: string): string
		local j,borrow=#b,0
		local result=buffer.create(#a)
		for i=#a,1,-1 do
			local d=B(a,i)-48-borrow
			if j>0 then d-=B(b,j)-48;j-=1 end
			borrow=d<0 and 1 or 0
			if borrow~=0 then d+=10 end
			buffer.writeu8(result,i-1,d+48)
		end
		local first=0
		while first<#a-1 and buffer.readu8(result,first)==48 do first+=1 end
		return buffer.readstring(result,first,#a-first)
	end
	local function unpackSigned(v: string): (number,string)
		if #v==1 then
			local digit=B(v,1)
			if digit>=48 and digit<=57 then return digit==48 and 0 or 1,v end
		end
		local sign: number=1
		if S(v,1,1)=="-" then sign=-1;v=S(v,2)
		elseif S(v,1,1)=="+" then v=S(v,2) end
		if #v==0 then error("NanoNum: empty integer") end
		for i=1,#v do local d=B(v,i);if d<48 or d>57 then error("NanoNum: invalid decimal integer") end end
		v=trim(v)
		return v=="0" and 0 or sign,v
	end
	local function integerAdd(a: string,b: string): string
		local sa,ma=unpackSigned(a)
		local sb,mb=unpackSigned(b)
		if sa==0 then return sb<0 and "-"..mb or mb end
		if sb==0 then return sa<0 and "-"..ma or ma end
		if sa==sb then local d=magAdd(ma,mb);return sa<0 and "-"..d or d end
		local comparison=magCmp(ma,mb)
		if comparison==0 then return "0" end
		local d=comparison>0 and magSub(ma,mb) or magSub(mb,ma)
		local sign=comparison>0 and sa or sb
		return sign<0 and "-"..d or d
	end
	local function integerNeg(v: string): string
		local sign,mag=unpackSigned(v)
		return sign==0 and "0" or (sign<0 and mag or "-"..mag)
	end
	local function integerCompare(a: string,b: string): number
		local sa,ma=unpackSigned(a)
		local sb,mb=unpackSigned(b)
		if sa~=sb then return sa>sb and 1 or -1 end
		if sa==0 then return 0 end
		return magCmp(ma,mb)*sa
	end
	local function canonical(sign: number,digits: string,exponent: string,approximate: boolean?): ExactDecimal
		local nonzero=string.find(digits,"[1-9]")
		if nonzero==nil then return {Sign=0,Digits="0",Exponent="0",Approximate=approximate==true} end
		if nonzero>1 then exponent=integerAdd(exponent,"-"..tostring(nonzero-1));digits=S(digits,nonzero) end
		local last=#digits
		while B(digits,last)==48 do last-=1 end
		if last<#digits then digits=S(digits,1,last) end
		local es,em=unpackSigned(exponent)
		return {Sign=sign<0 and -1 or 1,Digits=digits,Exponent=es<0 and "-"..em or em,Approximate=approximate==true}
	end
	local function parse(text: string): ExactDecimal
		-- Plain integers avoid pattern matching and exponent arithmetic.
		local len=#text
		if len>0 and len<=32 then
			local i=1
			while i<=len do
				local c=B(text,i)
				if c<48 or c>57 then break end
				i+=1
			end
			if i>len and B(text,1)~=48 and B(text,len)~=48 then
				return {Sign=1,Digits=text,Exponent=tostring(len-1),Approximate=false}
			end
		end
		local mantissa,exponent=string.match(text,"^%s*([%+%-]?[%d%.]+)[eE]([%+%-]?%d+)%s*$")
		if mantissa==nil then
			mantissa=string.match(text,"^%s*([%+%-]?[%d%.]+)%s*$")
			exponent="0"
		end
		if not mantissa then error("NanoNum: invalid exact decimal string") end
		local sign,whole,fraction=string.match(mantissa,"^([%+%-]?)(%d*)%.(%d*)$")
		if not whole then
			sign,whole=string.match(mantissa,"^([%+%-]?)(%d+)$")
			fraction=""
		end
		if not whole or not fraction or not exponent or (#whole==0 and #fraction==0) then error("NanoNum: invalid exact decimal string") end
		local digits=whole..(fraction :: string)
		local first=string.find(digits,"[1-9]")
		if first==nil then return {Sign=0,Digits="0",Exponent="0",Approximate=false} end
		-- Normalized scientific exponent = supplied exponent + integer digits - first nonzero index.
		return canonical(sign=="-" and -1 or 1,S(digits,first),integerAdd(exponent :: string,tostring(#whole-first)),false)
	end
	local exponents: {[number]: string}={}
	local expNumbers: {[string]: number}={}
	for i=-16,32 do
		local key=tostring(i)
		exponents[i]=key
		expNumbers[key]=i
	end
	-- Decode short coefficients while validating. Never cache mutable input records.
	local function validate(v: ExactDecimal): (ExactDecimal,number)
		if type(v)~="table" or (v.Sign~=0 and v.Sign~=1 and v.Sign~=-1) then error("NanoNum: expected ExactDecimal record") end
		local digits,ex=v.Digits,v.Exponent
		if type(digits)~="string" or type(ex)~="string" then error("NanoNum: expected ExactDecimal record") end
		local normalized=ex
		if expNumbers[ex]==nil then
			local es,em=unpackSigned(ex)
			normalized=es<0 and "-"..em or em
		end
		local len=#digits
		if len==0 then error("NanoNum: empty exact digits") end
		local coeff=0
		if len==1 then
			coeff=B(digits,1)-48
			if coeff<0 or coeff>9 then error("NanoNum: invalid exact digits") end
		elseif len<=15 then
			for i=1,len do
				local d=string.byte(digits,i)-48
				if d<0 or d>9 then error("NanoNum: invalid exact digits") end
				coeff=coeff*10+d
			end
		else
			for i=1,len do
				local d=string.byte(digits,i)
				if d<48 or d>57 then error("NanoNum: invalid exact digits") end
			end
		end
		if v.Approximate~=nil and type(v.Approximate)~="boolean" then error("NanoNum: invalid approximation flag") end
		if v.Sign==0 and digits=="0" and ex=="0" and v.Approximate~=nil then return v,0 end
		if v.Sign==0 and string.find(digits,"[1-9]") then error("NanoNum: zero sign with nonzero coefficient") end
		if v.Sign~=0 and string.byte(digits)~=48 and string.byte(digits,len)~=48 and v.Approximate~=nil and ex==normalized then return v,coeff end
		local result=canonical(v.Sign,digits,ex,v.Approximate)
		return result,if #result.Digits<=15 then tonumber(result.Digits) :: number else 0
	end
	local function formatExact(v: ExactDecimal,places: number?): string
		v=validate(v)
		if places~=nil and (places~=places or places==math.huge or places==-math.huge) then error("NanoNum: invalid precision") end
		if v.Sign==0 then return "0" end
		local decimals: number=clamp(F(places or 2),0,100)
		local need=decimals+1
		local exp=v.Exponent
		local digits=v.Digits
		if #digits<need then digits..=string.rep("0",need-#digits)
		elseif #digits>need then
			local up=B(digits,need+1)>=53
			digits=S(digits,1,need)
			if up then
				digits=magAdd(digits,"1")
				if #digits>need then exp=integerAdd(exp,"1");digits=S(digits,1,need) end
			end
		end
		local mantissa=if decimals==0 then digits else S(digits,1,1).."."..S(digits,2)
		return (v.Sign<0 and "-" or "")..mantissa.."e"..exp
	end
	-- Seven decimal digits per limb. Each individual limb product is below 10^14.
	local BASE=10000000
	local function limbs(digits: string): {number}
		local t=table.create(F((#digits+6)/7),0)
		local j=1
		for i=#digits,1,-7 do
			t[j]=tonumber(S(digits,math.max(1,i-6),i)) :: number
			j+=1
		end
		return t
	end
	local function sumHalves(x: {number},m: number): {number}
		local t=table.create(m,0)
		local carry=0
		for i=1,m do
			local v=x[i]+(x[i+m] or 0)+carry
			if v>=BASE then carry=1;v-=BASE else carry=0 end
			t[i]=v
		end
		if carry~=0 then t[m+1]=carry end
		return t
	end
	-- Karatsuba for balanced large operands. Normalize each recursive product
	-- before combining so coefficient growth is independent of recursion depth.
	local function convolution(x: {number},y: {number},square: boolean): {number}
		if #x>#y then x,y=y,x end
		if #x>=192 and #x*4>=#y*3 then
			local m=F((#y+1)/2)
			local xl=table.move(x,1,m,1,{})
			local xh=table.move(x,m+1,#x,1,{})
			local yl=if square then xl else table.move(y,1,m,1,{})
			local yh=if square then xh else table.move(y,m+1,#y,1,{})
			local sx=sumHalves(x,m)
			local sy=if square then sx else sumHalves(y,m)
			local low=convolution(xl,yl,square)
			local high=convolution(xh,yh,square)
			local cross=convolution(sx,sy,square)
			local result=table.create(#x+#y,0)
			table.move(low,1,#low,1,result)
			table.move(high,1,#high,2*m+1,result)
			local carry=0
			for i=m+1,#result do
				local j=i-m
				local value=result[i]+(cross[j] or 0)-(low[j] or 0)-(high[j] or 0)+carry
				carry=F(value/BASE)
				result[i]=value-carry*BASE
			end
			return result
		end
		local out=table.create(#x+#y,0)
		-- At most 40 double products per column before carrying, below 2^53.
		for start=1,#x,40 do
			local stop=math.min(start+39,#x)
			for i=start,stop do
				local v=x[i]
				local first=1
				if square then
					out[2*i-1]+=v*v
					first=i+1
					v*=2
				end
				for j=first,#y do
					local k=i+j-1
					out[k]+=v*y[j]
				end
			end
			local carry=0
			for k=start,stop+#y-1 do
				local value=out[k]+carry
				carry=F(value/BASE)
				out[k]=value-carry*BASE
			end
			out[stop+#y]=carry
		end
		return out
	end
	local function multiplyDigits(a: string,b: string): string
		if a=="1" then return b end
		if b=="1" then return a end
		if #a+#b<=14 then return tostring((tonumber(a) :: number)*(tonumber(b) :: number)) end
		local square=a==b
		local x=limbs(a)
		local y=if square then x else limbs(b)
		local out=convolution(x,y,square)
		local n=#out
		if out[n]==0 then n-=1 end
		local parts=table.create(n,"")
		parts[1]=tostring(out[n])
		for i=n-1,1,-1 do parts[n-i+1]=S(tostring(BASE+out[i]),2) end
		return table.concat(parts)
	end
	-- Small exponents and coefficients stay inside the exact integer range of binary64.
	local function finish(sign: number,d: string,e: number,approx: boolean?): ExactDecimal
		local last=#d
		while last>1 and B(d,last)==48 do last-=1 end
		if last<#d then d=S(d,1,last) end
		return {Sign=sign,Digits=d,Exponent=exponents[e] or tostring(e),Approximate=approx==true}
	end
	local function smallExp(s: string): number
		return expNumbers[s] or (tonumber(s) :: number)
	end
	local function product(a: ExactDecimal,b: ExactDecimal,ax: number,bx: number): ExactDecimal
		local approx=a.Approximate or b.Approximate
		if a.Sign==0 or b.Sign==0 then return {Sign=0,Digits="0",Exponent="0",Approximate=approx==true} end
		local x,y=a.Digits,b.Digits
		if x=="1" or y=="1" then
			return {Sign=a.Sign*b.Sign,Digits=if x=="1" then y else x,Exponent=integerAdd(a.Exponent,b.Exponent),Approximate=approx==true}
		end
		local digits: string
		if #x+#y<=15 then
			digits=tostring(ax*bx)
		elseif rawequal(a,b) and #x<=14 then
			-- Two base-10^7 limbs. The cross term is below 2*10^14.
			local hi=F(ax/BASE)
			local lo=ax-hi*BASE
			local low=lo*lo
			local mid=2*hi*lo+F(low/BASE)
			local top=hi*hi+F(mid/BASE)
			-- Prefix a one to retain all 14 low digits including zeros.
			local tail=100000000000000+(mid%BASE)*BASE+low%BASE
			digits=tostring(top)..S(tostring(tail),2)
		else digits=multiplyDigits(x,y) end
		local shift=#digits-#x-#y+1
		if #a.Exponent<=12 and #b.Exponent<=12 then
			return finish(a.Sign*b.Sign,digits,smallExp(a.Exponent)+smallExp(b.Exponent)+shift,approx)
		end
		return canonical(a.Sign*b.Sign,digits,integerAdd(integerAdd(a.Exponent,b.Exponent),tostring(shift)),approx)
	end
	local function mulExact(a: ExactDecimal,b: ExactDecimal): ExactDecimal
		local va,ax=validate(a)
		local vb,bx=va,ax
		if not rawequal(a,b) then vb,bx=validate(b) end
		if ax>0 and bx>0 and #va.Digits+#vb.Digits<=15 and #va.Exponent<=12 and #vb.Exponent<=12 then
			local digits=tostring(ax*bx)
			local e=(expNumbers[va.Exponent] or (tonumber(va.Exponent) :: number))+(expNumbers[vb.Exponent] or (tonumber(vb.Exponent) :: number))+#digits-#va.Digits-#vb.Digits+1
			return finish(va.Sign*vb.Sign,digits,e,va.Approximate or vb.Approximate)
		end
		return product(va,vb,ax,bx)
	end
	local function compareExact(a: ExactDecimal,b: ExactDecimal): number
		a=validate(a);b=validate(b)
		if a.Sign~=b.Sign then return a.Sign>b.Sign and 1 or -1 end
		if a.Sign==0 then return 0 end
		local comparison=0
		if a.Exponent~=b.Exponent then
			local x,y=expNumbers[a.Exponent],expNumbers[b.Exponent]
			if x and y then return if x>y then a.Sign else -a.Sign end
			comparison=integerCompare(a.Exponent,b.Exponent)
		end
		if comparison==0 and a.Digits~=b.Digits then
			comparison=if a.Digits>b.Digits then 1 else -1
		end
		return comparison*a.Sign
	end
	local MAX_SHIFT=100000 -- exact addition can require output proportional to exponent separation.
	local function integerAsLimitedNumber(v: string,limit: number): number?
		local s,m=unpackSigned(v)
		if #m>6 then return nil end
		local n=tonumber(m) :: number
		return n<=limit and n*s or nil
	end
	local function combine(a: ExactDecimal,b: ExactDecimal,subtract: boolean): ExactDecimal
		local ca: number,cb: number
		a,ca=validate(a)
		b,cb=validate(b)
		local bs=if subtract then -b.Sign else b.Sign
		local approx=a.Approximate or b.Approximate
		if a.Sign==0 then return {Sign=bs,Digits=b.Digits,Exponent=b.Exponent,Approximate=approx==true} end
		if bs==0 then return {Sign=a.Sign,Digits=a.Digits,Exponent=a.Exponent,Approximate=approx==true} end
		if a.Sign~=bs and a.Digits==b.Digits and a.Exponent==b.Exponent then
			return {Sign=0,Digits="0",Exponent="0",Approximate=approx==true}
		end
		local da: number,db: number
		local base: number?=nil
		local smallest=""
		if #a.Exponent<=12 and #b.Exponent<=12 then
			local ax=smallExp(a.Exponent)-#a.Digits+1
			local bx=smallExp(b.Exponent)-#b.Digits+1
			local bottom=math.min(ax,bx)
			if #a.Digits+ax-bottom<=15 and #b.Digits+bx-bottom<=15 then
				local x=ca*a.Sign
				local y=cb*bs
				if ax>bottom then x*=10^(ax-bottom) elseif bx>bottom then y*=10^(bx-bottom) end
				local z=x+y
				if z==0 then return {Sign=0,Digits="0",Exponent="0",Approximate=approx==true} end
				local d=tostring(math.abs(z))
				return finish(if z<0 then -1 else 1,d,bottom+#d-1,approx)
			end
			base=bottom
			da,db=ax-bottom,bx-bottom
			if da>MAX_SHIFT or db>MAX_SHIFT then error("NanoNum: exact add exceeds MAX_EXACT_SHIFT") end
		else
			local ae=integerAdd(a.Exponent,tostring(1-#a.Digits))
			local be=integerAdd(b.Exponent,tostring(1-#b.Digits))
			local cmp=integerCompare(ae,be)
			smallest=cmp<=0 and ae or be
			local dx=cmp<=0 and 0 or integerAsLimitedNumber(integerAdd(ae,integerNeg(smallest)),MAX_SHIFT)
			local dy=cmp>=0 and 0 or integerAsLimitedNumber(integerAdd(be,integerNeg(smallest)),MAX_SHIFT)
			if dx==nil or dy==nil then error("NanoNum: exact add exceeds MAX_EXACT_SHIFT") end
			da,db=dx,dy
		end
		local ma=if da==0 then a.Digits else a.Digits..string.rep("0",da)
		local mb=if db==0 then b.Digits else b.Digits..string.rep("0",db)
		local sign=a.Sign
		local digits
		if a.Sign==bs then digits=magAdd(ma,mb)
		else
			local mag=magCmp(ma,mb)
			if mag==0 then return canonical(0,"0","0",a.Approximate or b.Approximate) end
			digits=mag>0 and magSub(ma,mb) or magSub(mb,ma)
			sign=mag>0 and a.Sign or bs
		end
		if base~=nil then return finish(sign,digits,base+#digits-1,approx) end
		return canonical(sign,digits,integerAdd(smallest,tostring(#digits-1)),a.Approximate or b.Approximate)
	end
	local function addExact(a: ExactDecimal,b: ExactDecimal): ExactDecimal
		return combine(a,b,false)
	end
	local function subExact(a: ExactDecimal,b: ExactDecimal): ExactDecimal
		return combine(a,b,true)
	end
	-- Decimal long division. Exactly divides terminating quotients when within precision;
	-- marks repeating/truncated quotients as approximate rather than pretending exactness.
	local function divExact(a: ExactDecimal,b: ExactDecimal,precision: number?): ExactDecimal
		local ca: number,cb: number
		a,ca=validate(a)
		b,cb=validate(b)
		if b.Sign==0 then error("NanoNum: division by zero") end
		if precision~=nil and (precision~=precision or precision==math.huge or precision==-math.huge) then error("NanoNum: invalid precision") end
		local p: number=clamp(F(precision or 40),1,10000)
		local numerator=a.Digits
		local denominator=b.Digits
		if a.Sign==0 then return canonical(0,"0","0",a.Approximate or b.Approximate) end
		if numerator==denominator and a.Exponent==b.Exponent then
			return {Sign=a.Sign*b.Sign,Digits="1",Exponent="0",Approximate=(a.Approximate or b.Approximate)==true}
		end
		if #numerator<=14 and #denominator<=14 and #a.Exponent<=12 and #b.Exponent<=12 then
			-- Normalize to [1,10). Remainders multiplied by ten stay below 10^15.
			local x,y=ca,cb
			local shift=#denominator-#numerator
			if shift>0 then x*=10^shift elseif shift<0 then y*=10^(-shift) end
			local e=smallExp(a.Exponent)-smallExp(b.Exponent)
			if x<y then x*=10;e-=1 end
			if x==y then return finish(a.Sign*b.Sign,"1",e,a.Approximate or b.Approximate) end
			if p<=16 then
				-- The first fifteen digits fit exactly in a double. Append digit 16 separately.
				local q,used=0,0
				while x~=0 and used<15 and used<p do
					local digit=F(x/y)
					x=(x-digit*y)*10
					q=q*10+digit
					used+=1
				end
				local rounded=x~=0
				local last=""
				if used<p and x~=0 then
					local digit=F(x/y)
					x=(x-digit*y)*10
					rounded=x~=0
					if x>=5*y then digit+=1 end
					if digit==10 then q+=1 elseif digit~=0 then last=string.char(48+digit) end
				elseif x>=5*y then q+=1 end
				local digits=tostring(q)
				if #digits>used then e+=1 end
				return finish(a.Sign*b.Sign,if last=="" then digits else digits..last,e,a.Approximate or b.Approximate or rounded)
			end
			local out=buffer.create(math.min(p,64))
			local used=0
			while x~=0 and used<p do
				if used==buffer.len(out) then
					local grown=buffer.create(math.min(p,used*2))
					buffer.copy(grown,0,out)
					out=grown
				end
				local q=F(x/y)
				buffer.writeu8(out,used,q+48)
				used+=1
				x=(x-q*y)*10
			end
			if x>=5*y then
				local k=used-1
				while k>=0 and buffer.readu8(out,k)==57 do k-=1 end
				if k<0 then e+=1;used=1;buffer.writeu8(out,0,49)
				else used=k+1;buffer.writeu8(out,k,buffer.readu8(out,k)+1) end
			end
			return finish(a.Sign*b.Sign,buffer.readstring(out,0,used),e,a.Approximate or b.Approximate or x~=0)
		end
		-- Align the scientific mantissas and normalize the leading divisor limb.
		-- Discard only digits beyond the guard position of the scaled integer ratio.
		-- A canonical numerator ends in a nonzero digit, so a removed tail is inexact.
		local limit=#denominator+p+1
		local sticky=#numerator>limit
		if sticky then numerator=S(numerator,1,limit) end
		local width=7*F((math.max(#numerator,#denominator)+6)/7)
		local left=numerator..string.rep("0",width-#numerator)
		local right=denominator..string.rep("0",width-#denominator)
		local below=left<right
		local rem,divisor=limbs(left),limbs(right)
		local n=#divisor
		local factor=F(BASE/(divisor[n]+1))
		local multiplier=if below then factor*10 else factor
		local c,d=0,0
		for i=1,n do
			local x=rem[i]*multiplier+c
			local y=divisor[i]*factor+d
			c=F(x/BASE)
			d=F(y/BASE)
			rem[i]=x-c*BASE
			divisor[i]=y-d*BASE
		end
		rem[n+1]=c
		local parts: {string}={}
		local used=0
		local more=true
		repeat
			-- Estimate using the leading two limbs. Correct any excess by adding back.
			local q=math.min(BASE-1,F((rem[n+1]*BASE+rem[n])/divisor[n]))
			local borrow=0
			for i=1,n do
				local value=rem[i]-q*divisor[i]-borrow
				borrow=-F(value/BASE)
				rem[i]=value+borrow*BASE
			end
			local high=rem[n+1]-borrow
			while high<0 do
				q-=1
				local carry=0
				for i=1,n do
					local value=rem[i]+divisor[i]+carry
					if value>=BASE then carry=1;value-=BASE else carry=0 end
					rem[i]=value
				end
				high+=carry
			end
			if used==0 then
				parts[1]=tostring(q)
				used=1
			else
				parts[#parts+1]=S(tostring(BASE+q),2)
				used+=7
			end
			local k=n
			while k>0 and rem[k]==0 do k-=1 end
			more=k>0
			if not more or used>=p then break end
			table.move(rem,1,n,2)
			rem[1]=0
		until false
		local digits=table.concat(parts)
		local shift=if below then -1 else 0
		local up=false
		if used>p then
			up=B(digits,p+1)>=53
			more=more or string.find(digits,"[1-9]",p+1)~=nil
			digits=S(digits,1,p)
		elseif more then
			-- Compare twice the remainder against the divisor without rounding.
			local carry,cmp=0,0
			for i=1,n do
				local value=rem[i]*2+carry
				if value>=BASE then value-=BASE;carry=1 else carry=0 end
				if value~=divisor[i] then cmp=value-divisor[i] end
			end
			up=carry>0 or cmp>=0
		end
		if up then
			local k=#digits
			while k>0 and B(digits,k)==57 do k-=1 end
			if k==0 then digits="1";shift+=1
			else digits=S(digits,1,k-1)..string.char(B(digits,k)+1) end
		end
		local exponent=integerAdd(integerAdd(a.Exponent,integerNeg(b.Exponent)),tostring(shift))
		return canonical(a.Sign*b.Sign,digits,exponent,a.Approximate or b.Approximate or more or sticky)
	end
	local function powIntExact(a: ExactDecimal,power: number): ExactDecimal
		local coeff: number
		a,coeff=validate(a)
		if power~=F(power) or math.abs(power)>1000000 then error("NanoNum: exact power requires integer exponent <= 1,000,000") end
		if power<0 then return divExact(parse("1"),powIntExact(a,-power)) end
		if power==0 then return {Sign=1,Digits="1",Exponent="0",Approximate=false} end
		if power==1 then return {Sign=a.Sign,Digits=a.Digits,Exponent=a.Exponent,Approximate=a.Approximate} end
		if power==2 then return product(a,a,coeff,coeff) end
		local answer: ExactDecimal?=nil
		while power>0 do
			if power%2==1 then answer=if answer then mulExact(answer,a) else a end
			power=F(power/2)
			if power>0 then a=mulExact(a,a) end
		end
		return answer :: ExactDecimal
	end
	-- Correct scalar classification: never assert arbitrary logarithmic/layer values are integers.
	NanoNum.fromStringExact=parse
	NanoNum.formatExact=formatExact
	NanoNum.addExact=addExact
	NanoNum.subExact=subExact
	function NanoNum.roundExact(value: ExactDecimal, digits: number, mode: ExactRounding?): ExactDecimal
		local v=validate(value)
		if typeof(digits)~="number" or digits~=F(digits) or digits<1 or digits>100000 then error("NanoNum: invalid significant digits") end
		local rounding=mode or "halfAway"
		if rounding~="halfAway" and rounding~="halfEven" and rounding~="towardZero" then error("NanoNum: invalid rounding mode") end
		local d=v.Digits
		if #d<=digits then return {Sign=v.Sign,Digits=d,Exponent=v.Exponent,Approximate=v.Approximate} end
		local nextDigit=B(d,digits+1)
		local up=rounding~="towardZero" and (nextDigit>53 or (nextDigit==53 and (rounding=="halfAway" or B(d,digits)%2==1 or string.find(d,"[1-9]",digits+2)~=nil)))
		d=S(d,1,digits)
		if up then d=magAdd(d,"1") end
		local exp=if #d>digits then integerAdd(v.Exponent,"1") else v.Exponent
		return canonical(v.Sign,d,exp,true)
	end
	function NanoNum.sumExact(values: {ExactDecimal}): ExactDecimal
		local result: ExactDecimal={Sign=0,Digits="0",Exponent="0",Approximate=false}
		for i=1,#values do result=addExact(result,values[i]) end
		return result
	end
	NanoNum.mulExact=mulExact
	NanoNum.divExact=divExact
	NanoNum.powIntExact=powIntExact
	NanoNum.compareExact=compareExact
	NanoNum.exponentAddExact=integerAdd
	NanoNum.exponentCompareExact=integerCompare
	NanoNum.EXACT_MAX_SHIFT=MAX_SHIFT
	NanoNum.EXACT_SCIENTIFIC_VERSION=4
	NanoNum.lbencodeChecked=function(v: MathValue): (number,boolean)
		local ok,code=NanoNum.tryLBEncode(v)
		if not ok then return code,false end
		local original=NanoNum.compile(v)
		return code,NanoNum.eq(original,NanoNum.lbdecode(code))
	end
	NanoNum.lbdecodeChecked=function(code: number): (boolean,buffer?)
		if not NanoNum.isLBCode(code) then return false,nil end
		return true,NanoNum.lbdecode(code)
	end
end)();

(function()
	local presetOptions: {[string]: FormatOptions} = {
		game = {Style="auto",Decimals=2}, compact = {Style="auto",SignificantDigits=3,CompactExponent=true,MaxChars=12},
		precise = {Style="scientific",SignificantDigits=12}, scientific = {Style="scientific",Decimals=2},
		eternity = {Style="en",Decimals=2}, unicode = {Style="unicode",Decimals=2},
		tetration = {Style="tetration",Decimals=2}, grouped = {Style="grouped",Decimals=2},
	}
	local superscripts = {["0"]="⁰",["1"]="¹",["2"]="²",["3"]="³",["4"]="⁴",["5"]="⁵",["6"]="⁶",["7"]="⁷",["8"]="⁸",["9"]="⁹",["-"]="⁻",["+"]="⁺"}
	local shortSuffix = {"K","M","B","T"}
	local fraction2: {string}=tableCreate(100,"")
	local fraction2Trim: {string}=tableCreate(100,"")
	local superSmall: {string}=tableCreate(100,"")
	local superPair: {string}=tableCreate(100,"")
	for i=0,99 do
		local tens,ones=floor(i/10),i%10
		local a,b=toString(tens),toString(ones)
		fraction2[i+1]=a..b
		fraction2Trim[i+1]=if i==0 then "" elseif ones==0 then a else a..b
		local sa,sb=superscripts[a],superscripts[b]
		superPair[i+1]=sa..sb
		superSmall[i+1]=if i<10 then sb else sa..sb
	end
	local function unicodeExponent(e: number): string
		local magnitude=abs(e)
		local out: string
		if magnitude<100 then out=superSmall[magnitude+1]
		elseif magnitude<10000 then
			out=superSmall[floor(magnitude/100)+1]..superPair[magnitude%100+1]
		else
			out=gsub(toString(magnitude),"[%d]",superscripts)
		end
		return if e<0 then "⁻"..out else out
	end
	local fixedFormats: {string}=tableCreate(13,"")
	local zeroPads: {string}=tableCreate(13,"")
	for i=0,12 do
		fixedFormats[i+1]="%."..toString(i).."f"
		zeroPads[i+1]=rep("0",i)
	end
	local function integerOption(x: number?, default: number, low: number, high: number, name: string): number
		if x == nil then return default end
		assert(type(x)=="number" and x==floor(x) and x>=low and x<=high, "Invalid "..name)
		return x
	end
	local function cleanFixed(text: string): string
		if not find(text,".",1,true) then return text end
		local last=#text
		while byte(text,last)==48 do last-=1 end
		if byte(text,last)==46 then last-=1 end
		return if last==#text then text else sub(text,1,last)
	end
	local function normalizedParts(m: number, e: number): (number,number)
		if m >= 10 then return m/10,e+1 end
		if m < 1 then return m*10,e-1 end
		return m,e
	end
	local function parts(k: number,a: number): (number,number)
		if abs(k)==K_LOG then local e=floor(a);return normalizedParts(10^(a-e),e) end
		local e=floor(log10(a))
		local m=if e < -307 then (a*1e300)/10^(e+300) elseif e>=0 and e<=22 then a/POW10_DECIMAL[e+1] else a/10^e
		return normalizedParts(m,e)
	end
	local function rounded(x: number, places: number): number
		local scale=if places>=0 then POW10_DECIMAL[places+1] else 10^places
		local units=x*scale
		if units>=SAFE_INTEGER then return x end
		local whole=floor(units)
		local half=whole+0.5
		if abs(units-half)<1e-6 then return (if x>=half/scale then whole+1 else whole)/scale end
		return math.round(units)/scale
	end
	local function significantPlaces(x: number, sig: number, dp: number): number
		if sig==0 or x==0 then return dp end
		return clamp(sig-1-floor(log10(x)),-15,12)
	end
	local function suffix(group: number, style: string): string?
		if group<1 then return nil end
		if style=="auto" or style=="standard" or style=="compactExponent" then
			return shortSuffix[group] or suffixForIndex(group,"standard")
		end
		return suffixForIndex(group,style)
	end
	local function localized(text: string, groupSep: string, decimalSep: string): string
		if groupSep=="," and decimalSep=="." then return text end
		return (gsub(text,"[.,]",function(c: string): string return if c=="." then decimalSep else groupSep end))
	end
	local function groupHead(head: string, separator: string): string
		if #head>3 and #head<=6 and separator~="" then
			head=sub(head,1,-4)..separator..sub(head,-3)
		elseif #head>6 and #head<=9 and separator~="" then
			head=sub(head,1,-7)..separator..sub(head,-6,-4)..separator..sub(head,-3)
		elseif #head>9 and #head<=12 and separator~="" then
			head=sub(head,1,-10)..separator..sub(head,-9,-7)..separator..sub(head,-6,-4)..separator..sub(head,-3)
		elseif #head>6 and separator~="" then
			local first=#head%3
			if first==0 then first=3 end
			local out=tableCreate(1+floor(#head/3))
			out[1]=sub(head,1,first)
			local n=1
			for i=first+1,#head,3 do n+=1;out[n]=sub(head,i,i+2) end
			head=concat(out,separator)
		end
		return head
	end
	local function groupText(text: string, separator: string, decimalSep: string): string
		local dot=find(text,".",1,true)
		if dot==nil then return groupHead(text,separator) end
		return groupHead(sub(text,1,dot-1),separator)..decimalSep..sub(text,dot+1)
	end
	local function createFormatter(input: FormatOptions | FormatPreset?): Formatter
		assert(input==nil or type(input)=="string" or type(input)=="table","Invalid format configuration")
		local provided: FormatOptions=if type(input)=="string" then {Preset=input :: FormatPreset} else (input or {}) :: FormatOptions
		local preset: FormatOptions={}
		if provided.Preset~=nil then
			assert(presetOptions[provided.Preset]~=nil,"Unknown format preset")
			preset=presetOptions[provided.Preset]
		end
		local style: string=(if provided.Style~=nil then provided.Style else preset.Style or "auto") :: string
		assert(style=="auto" or style=="grouped" or style=="en" or style=="unicode" or style=="tetration" or style=="compactExponent" or NanoNum.SUFFIX_TYPES[style],"Invalid format style")
		local dp=integerOption(if provided.Decimals~=nil then provided.Decimals else preset.Decimals,2,0,12,"Decimals")
		local sig=integerOption(if provided.SignificantDigits~=nil then provided.SignificantDigits elseif provided.Decimals==nil then preset.SignificantDigits else nil,0,1,12,"SignificantDigits")
		local suffixAt=integerOption(if provided.SuffixAt~=nil then provided.SuffixAt else preset.SuffixAt,if style=="auto" then 6 else 3,0,308,"SuffixAt")
		local sciAt=integerOption(if provided.ScientificAt~=nil then provided.ScientificAt else preset.ScientificAt,if style=="auto" then 309 else 3000,1,1e308,"ScientificAt")
		local maxChars=integerOption(if provided.MaxChars~=nil then provided.MaxChars else preset.MaxChars,0,1,4096,"MaxChars")
		local compact=provided.CompactExponent
		if compact==nil then compact=preset.CompactExponent end
		if compact==nil then compact=style=="auto" or style=="compactExponent" end
		local trim=provided.TrimZeros
		if trim==nil then trim=preset.TrimZeros end
		if trim==nil then trim=true end
		local showPlus=provided.ShowPlus
		if showPlus==nil then showPlus=preset.ShowPlus end
		assert(type(compact)=="boolean" and type(trim)=="boolean" and (showPlus==nil or type(showPlus)=="boolean"),"Invalid formatting flags")
		local compactEnabled: boolean=compact==true
		local locale=if provided.Locale~=nil then provided.Locale else preset.Locale or "en-US"
		assert(locale=="en-US" or locale=="de-DE" or locale=="fr-FR","Unknown format locale")
		local groupSep=if provided.GroupSeparator~=nil then provided.GroupSeparator else preset.GroupSeparator or (if locale=="de-DE" then "." elseif locale=="fr-FR" then " " else ",")
		local decimalSep=if provided.DecimalSeparator~=nil then provided.DecimalSeparator else preset.DecimalSeparator or (if locale=="en-US" then "." else ",")
		assert(type(groupSep)=="string" and #groupSep<=8 and utf8.len(groupSep)~=nil,"Invalid GroupSeparator")
		assert(type(decimalSep)=="string" and #decimalSep>0 and #decimalSep<=8 and utf8.len(decimalSep)~=nil and decimalSep~=groupSep,"Invalid DecimalSeparator")
		local custom: {[number]:string}={}
		local source=if provided.CustomSuffixes~=nil then provided.CustomSuffixes else preset.CustomSuffixes
		if source~=nil then
			assert(type(source)=="table","Invalid CustomSuffixes")
			for i,value in source do
				assert(type(i)=="number" and i==floor(i) and i>=1 and i<=999 and type(value)=="string" and #value>0 and #value<=64 and utf8.len(value)~=nil,"Invalid custom suffix")
				custom[i]=value
			end
		end
		local function fixed(x: number, p: number, group: boolean): string
			-- The input has already been rounded. Reuse exact decimal pieces for
			-- common 0–2 decimal labels instead of formatting then trimming.
			if x<=SAFE_INTEGER and x==floor(x) and (trim or p<=0) then
				local head=toString(x)
				return if group then groupHead(head,groupSep) else head
			end
			if p>=1 and p<=2 and x<1e10 then
				local scale=if p==1 then 10 else 100
				local units=math.round(x*scale)
				if x==units/scale then
					local head=toString(floor(units/scale))
					if group then head=groupHead(head,groupSep) end
					local rem=units%scale
					local tail=if p==1 then (if trim and rem==0 then "" else toString(rem))
						elseif trim then fraction2Trim[rem+1] else fraction2[rem+1]
					return if tail=="" then head else head..decimalSep..tail
				end
			end
			if p>=3 then
				local scale=POW10_DECIMAL[p+1]
				local scaled=x*scale
				if scaled<1e14 then
					local units=math.round(scaled)
					if x==units/scale then
						local head=toString(floor(units/scale))
						if group then head=groupHead(head,groupSep) end
						local rem,width=units%scale,p
						if trim then
							if rem==0 then return head end
							while rem%10==0 do rem/=10;width-=1 end
						end
						local tail=toString(rem)
						return head..decimalSep..zeroPads[width-#tail+1]..tail
					end
				end
			end
			local text=format(fixedFormats[max(p,0)+1],x)
			if trim then text=cleanFixed(text) end
			if group then return groupText(text,groupSep,decimalSep) end
			if decimalSep~="." then return (gsub(text,"%.",function() return decimalSep end)) end
			return text
		end
		local function descriptor(e: number,p: number,short: boolean): string
			local magnitude=abs(e)
			local sign=if e<0 then "-" else ""
			if short and magnitude>=1000 then
				local pow=floor(log10(magnitude)/3)
				local x=magnitude/10^(pow*3)
				x=rounded(x,p)
				if x>=1000 then x/=1000;pow+=1 end
				local name=shortSuffix[pow] or suffixForIndex(pow,"standard")
				if name~=nil then return sign..fixed(x,p,false)..name end
			end
			if magnitude<=SAFE_INTEGER then return sign..toString(magnitude) end
			return sign..localized(format("%."..toString(max(1,p+1)).."g",magnitude),groupSep,decimalSep)
		end
		local function scientific(m: number,e: number,p: number,s: number,engineering: boolean,unicode: boolean,short: boolean): string
			local x=m
			if engineering and abs(e)<=SAFE_INTEGER then
				local rem=e%3
				x*=10^rem;e-=rem
			end
			local q=significantPlaces(x,s,p)
			x=rounded(x,q)
			local limit=if engineering then 1000 else 10
			if x>=limit then x/=limit;e+=if engineering then 3 else 1;q=significantPlaces(x,s,p) end
			local text=fixed(x,q,false)
			if unicode and abs(e)<=SAFE_INTEGER and not short then
				return text.." × 10"..unicodeExponent(e)
			end
			local exponential=descriptor(e,p,short)
			if unicode then return text.." × 10^("..exponential..")" end
			return text.."e"..exponential
		end
		local function enDisplay(value: MathValue,k: number,a: number,p: number,s: number,sign: string,short: boolean): string
			local kind=abs(k)
			local layer,top=0,a
			if kind~=K_NUM and not (kind==K_LOG and abs(a)<1e10) then
				local _sign: number
				_sign,layer,top=enCoordinates(value)
				if layer<0 then return (if k>0 and sign=="+" then "+" else "")..localized(NanoNum.toString(value),groupSep,decimalSep) end
			end
			if layer<2 then
				if abs(k)==K_NUM and a>=0.001 and a<1000000 then
					local q=significantPlaces(a,s,p)
					local x=rounded(a,q)
					if x~=0 and (s==0 or s-1-floor(log10(a))<=12) then return sign..fixed(x,q,true) end
				end
				local m,e=parts(if kind==K_NUM or kind==K_LOG then k elseif layer==0 then K_NUM else K_LOG,if kind==K_NUM or kind==K_LOG then a else top)
				return sign..scientific(m,e,p,s,false,false,short)
			end
			local magnitude=abs(top)
			local q=significantPlaces(magnitude,s,p)
			magnitude=rounded(magnitude,q)
			if magnitude>=1e10 and layer+1-layer==1 then
				layer+=1
				magnitude=10
				q=significantPlaces(magnitude,s,p)
			end
			local layerText=if layer<=SAFE_INTEGER and layer==floor(layer) then toString(layer) else localized(format("%.17g",layer),groupSep,decimalSep)
			return sign..(if top<0 then "1/" else "").."E("..layerText..")"..fixed(magnitude,q,false)
		end
		type ProfileRender = (MathValue,number,number,string,boolean,boolean?,boolean?) -> string
		local render: ProfileRender
		local function tower(value: MathValue,kind: number,a: number,sign: string,p: number,s: number,short: boolean): string
			local magnitude: MathValue=value
			local reciprocal: boolean
			local h: MathValue
			local n: number
			local fastLog=false
			if kind==K_NUM and (a>=1 or 1/a<huge) then
				reciprocal=a<1
				local x=if reciprocal then 1/a else a
				magnitude=x
				n=scalarSlog10(x)
				h=n
			elseif kind==K_LOG and (a>DIRECT_LOG_MAX or a<DIRECT_LOG_MIN) then
				reciprocal=a<0
				n=1+scalarSlog10(abs(a))
				h=n
				fastLog=true
			else
				magnitude=NanoNum.abs(value)
				reciprocal=NanoNum.lt(magnitude,1)
				if reciprocal then magnitude=NanoNum.reciprocal(magnitude) end
				h=NanoNum.slog10(magnitude)
				n=NanoNum.toNumber(h)
				if NanoNum.isNaN(h) or NanoNum.isInfinite(h) then return (if sign=="+" then "+" else "")..localized(NanoNum.formatEN(value,p),groupSep,decimalSep) end
			end
			local exact=false
			if n<1e15 and n==floor(n) then
				if fastLog then magnitude=NanoNum.fromLog10(abs(a)) end
				exact=NanoNum.eq(NanoNum.tetrate10(h),magnitude)
			end
			local height: string
			if exact then height=format("%.0f",n)
			elseif s==0 and p<=8 and trim and groupSep=="," and decimalSep=="." and n>=1 and n<999.5 and suffixAt>=3 and sciAt>=3 then
				height=NanoNum.formatAuto(n,p)
			elseif n>0 and n<1000 and (n<1 or (suffixAt>=3 and sciAt>=3)) and (s==0 or s-1-floor(log10(n))<=12) then
				local q=significantPlaces(n,s,p)
				local x=rounded(n,q)
				if x>0 and x<1000 then height=fixed(x,q,true)
				else height=(render :: ProfileRender)(h,p,s,if n<1 then "grouped" else "auto",short,true) end
			else height=(render :: ProfileRender)(h,p,s,if n<1 then "grouped" else "auto",short,true) end
			local text="10 ↑↑ "..height
			if reciprocal then text="1/("..text..")" end
			return (if exact then "" else "≈")..sign..text
		end
		render=function(value: MathValue,p: number,s: number,chosen: string,short: boolean,suppressPlus: boolean?,forcePlus: boolean?): string
			local k,a,_b=decodeReg(value)
			local kind=abs(k)
			if k==0 then return fixed(0,if s>0 then s-1 else p,false) end
			if kind==K_NAN then return "NaN" end
			local sign=if k<0 then "-" elseif (showPlus or forcePlus) and not suppressPlus then "+" else ""
			if kind==K_INF then return sign.."Inf" end
			if chosen=="tetration" then return tower(value,kind,a,sign,p,s,short) end
			if chosen=="en" or (kind~=K_NUM and kind~=K_LOG) then
				return enDisplay(value,k,a,p,s,sign,short)
			end
			local auto: boolean=chosen=="auto"
			if chosen=="roman" or chosen=="romanextended" then
				local out: string=NanoNum.format(NanoNum.compile(value),p,chosen)
				return (if k>0 and sign=="+" then "+" else "")..localized(out,groupSep,decimalSep)
			end
			local m,e=parts(k,a)
			if chosen=="unicode" or chosen=="scientific" or chosen=="compactExponent" or chosen=="engineering" or chosen=="exponent" then
				local out=scientific(m,e,p,s,chosen=="engineering",chosen=="unicode",short)
				if chosen=="exponent" then out=gsub(out,"e","E",1) end
				return sign..out
			end
			if e>=sciAt or e < -12 then return sign..scientific(m,e,p,s,false,false,short) end
			if kind==K_NUM and (e<suffixAt or chosen=="grouped") and e<=15 then
				if s>0 and s-1-e>12 then return sign..scientific(m,e,p,s,false,false,short) end
				local q=significantPlaces(a,s,p)
				if auto and s==0 and e<0 then
					if p-e>12 then return sign..scientific(m,e,p,s,false,false,short) end
					q=max(q,p-e)
				end
				local x=rounded(a,q)
				if x==0 then return sign..scientific(m,e,p,s,false,false,short) end
				if floor(log10(x))>=sciAt then local rm,re=parts(K_NUM,x);return sign..scientific(rm,re,p,s,false,false,short) end
				if chosen=="grouped" or floor(log10(x))<suffixAt then return sign..fixed(x,q,true) end
				m,e=parts(K_NUM,x)
			end
			if chosen~="grouped" and e>=3 then
				local g=floor(e/3)
				local x=if kind==K_NUM and g*3<=22 then a/POW10_DECIMAL[g*3+1] else m*10^(e-g*3)
				local q=significantPlaces(x,s,p)
				x=rounded(x,q)
				if x>=1000 then x/=1000;g+=1;q=significantPlaces(x,s,p) end
				if g*3+floor(log10(x))>=sciAt then return sign..scientific(m,e,p,s,false,false,short) end
				local name=custom[g] or suffix(g,chosen)
				if name~=nil then return sign..fixed(x,q,false)..name end
			end
			return sign..scientific(m,e,p,s,false,false,short)
		end
		local function fits(text: string): boolean
			if maxChars==0 or #text<=maxChars then return true end
			local length=utf8.len(text)
			return length~=nil and length<=maxChars
		end
		local fastGame=style=="auto" and dp==2 and sig==0 and suffixAt==6 and sciAt>=6 and groupSep=="," and decimalSep=="." and trim==true and not showPlus and maxChars==0
		local function renderValue(value: MathValue,forcePlus: boolean?): string
			if fastGame then
				local n=directFiniteNumber(value)
				if n~=nil and abs(n)>=1 and abs(n)<999999.5 then
					local text: string=NanoNum.formatAuto(n,2)
					if forcePlus and n>0 then return "+"..text end
					return text
				end
			end
			local text=render(value,dp,sig,style,compactEnabled,nil,forcePlus)
			if maxChars==0 or fits(text) then return text end
			for i=(if sig>0 then sig-1 else dp),0,-1 do
				local nextP,nextS=min(dp,i),if sig>0 then min(sig,i+1) else 0
				if nextP~=dp or nextS~=sig then
					text=render(value,nextP,nextS,style,compactEnabled,nil,forcePlus)
					if fits(text) then return text end
				end
			end
			for i=(if sig>0 then sig-1 else dp),0,-1 do
				text=render(value,min(dp,i),if sig>0 then min(sig,i+1) else 0,"scientific",true,nil,forcePlus)
				if fits(text) then return text end
			end
			return "…"
		end
		local formatValue: (MathValue)->string
		if fastGame then
			formatValue=function(value: MathValue): string
				local n=directFiniteNumber(value)
				if n~=nil and abs(n)>=1 and abs(n)<999999.5 then return NanoNum.formatAuto(n,2) end
				return render(value,dp,sig,style,compactEnabled)
			end
		elseif maxChars==0 then
			formatValue=function(value: MathValue): string return render(value,dp,sig,style,compactEnabled) end
		else
			formatValue=function(value: MathValue): string return renderValue(value) end
		end
		local function signed(value: MathValue): string
			return renderValue(value,true)
		end
		local function percent(numerator: MathValue,denominator: MathValue,delta: boolean): string
			local x,y=directFiniteNumber(numerator),directFiniteNumber(denominator)
			local ratio: MathValue
			if x~=nil and y~=nil and y~=0 then
				local q=x/y
				local result=q*100
				if abs(result)<huge and (q~=0 or x==0) then ratio=result
				else ratio=NanoNum.mul(NanoNum.div(numerator,denominator),100) end
			else
				if NanoNum.isZero(denominator) then return "N/A" end
				ratio=NanoNum.mul(NanoNum.div(numerator,denominator),100)
			end
			if type(ratio)~="number" and NanoNum.isNaN(ratio) then return "N/A" end
			local text=(render :: ProfileRender)(ratio :: MathValue,dp,sig,"auto",true)
			if delta and (if type(ratio)=="number" then ratio>0 else NanoNum.gt(ratio,0)) and sub(text,1,1)~="+" then text="+"..text end
			return text.."%"
		end
		local function progress(current: MathValue,total: MathValue): string
			return formatValue(current).." / "..formatValue(total).." ("..percent(current,total,false)..")"
		end
		local function change(previous: MathValue,current: MathValue): string
			local x,y=directFiniteNumber(previous),directFiniteNumber(current)
			if x~=nil and y~=nil then
				local d=y-x
				if abs(d)<huge then return signed(d).." ("..percent(d,abs(x),true)..")" end
			end
			local delta: buffer=NanoNum.sub(current,previous)
			return signed(delta).." ("..percent(delta,NanoNum.abs(previous),true)..")"
		end
		return {format=formatValue,progress=progress,change=change}
	end
	local defaults: Formatter=createFormatter(nil)
	local presetCache: {[string]:Formatter}={}
	local function resolve(input: FormatOptions | FormatPreset?): Formatter
		if input==nil then return defaults end
		if type(input)=="string" then
			local hit=presetCache[input]
			if hit~=nil then return hit end
			local created=createFormatter(input)
			presetCache[input]=created
			return created
		end
		return createFormatter(input)
	end
	NanoNum.createFormatter=createFormatter
	function NanoNum.formatWith(value: MathValue,options: FormatOptions | FormatPreset?): string return resolve(options).format(value) end
	function NanoNum.formatProgress(current: MathValue,total: MathValue,options: FormatOptions | FormatPreset?): string return resolve(options).progress(current,total) end
	function NanoNum.formatChange(previous: MathValue,current: MathValue,options: FormatOptions | FormatPreset?): string return resolve(options).change(previous,current) end
end)()

return TYPECHECKED_NANONUM :: NanoNumAPI
