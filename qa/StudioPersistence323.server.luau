--!strict
-- Run only in a separate QA place. The real DataStore probe is opt-in.
local RUN_LIVE_DATASTORE = false
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local N = require(ReplicatedStorage:WaitForChild("NanoNum") :: ModuleScript)
assert(RunService:IsStudio(), "Run this probe in Studio")
assert(N.VERSION == "3.2.0-rc.4")

local values = {
	N.new(128), N.new(-999.125), N.new("1e5000"),
	N.new("E(295)308.25"), N.new("1/E(3)42"),
}
local packed, bits = N.packMany(values)
local function toHex(data: buffer): string
	local parts: {string} = table.create(buffer.len(data))
	for i = 0, buffer.len(data)-1 do
		parts[i+1] = string.format("%02x", buffer.readu8(data,i))
	end
	return table.concat(parts)
end
local function fromHex(text: string): buffer
	assert(#text%2 == 0 and not string.find(text,"[^0-9a-fA-F]"), "Invalid QA transport")
	local data = buffer.create(#text/2)
	for i=1,#text,2 do
		buffer.writeu8(data,(i-1)/2,tonumber(string.sub(text,i,i+1),16) :: number)
	end
	return data
end
local envelope = {Format=6, Count=#values, Bits=bits, Hex=toHex(packed)}
local function verifyEnvelope(record: any)
	assert(typeof(record)=="table" and record.Format==6 and record.Count==#values and record.Bits==bits and typeof(record.Hex)=="string")
	local raw=fromHex(record.Hex)
	local ok, decoded=N.tryUnpackMany(raw,record.Count,record.Bits)
	assert(ok and decoded~=nil and #decoded==#values)
	for i,value in values do
		assert(N.validateRecord(decoded[i]))
		assert(buffer.tostring(decoded[i])==buffer.tostring(value),"Byte-level persistence mismatch")
	end
end
verifyEnvelope(envelope)
local bad = buffer.create(buffer.len(packed)+1)
buffer.copy(bad,0,packed)
assert(not N.tryUnpackMany(bad,#values,bits))
local scores = {N.lbencode(-1e8),N.lbencode(0),N.lbencode(1e8),N.lbencode("1e1000")}
for i,score in scores do
	assert(N.isLBCode(score))
	assert(score==math.floor(score) and math.abs(score)<=9007199254740991)
	if i>1 then assert(scores[i-1]<score) end
end
print("NanoNum local persistence smoke passed",buffer.len(packed),bits)

if RUN_LIVE_DATASTORE then
	local DataStoreService=game:GetService("DataStoreService")
	local HttpService=game:GetService("HttpService")
	local datastore=DataStoreService:GetDataStore("NanoNum_RC4_QA")
	local ordered=DataStoreService:GetOrderedDataStore("NanoNum_RC4_QA_Ordered")
	local key=HttpService:GenerateGUID(false)
	local keys: {string}={}
	local ok,err=pcall(function()
		datastore:SetAsync(key,envelope)
		verifyEnvelope(datastore:GetAsync(key))
		for i,score in scores do
			local scoreKey=key.."_"..tostring(i)
			keys[i]=scoreKey
			ordered:SetAsync(scoreKey,score)
			assert(ordered:GetAsync(scoreKey)==score,"OrderedDataStore score mismatch")
		end
	end)
	local removed=pcall(function() datastore:RemoveAsync(key) end)
	if not removed then warn("QA cleanup failed",key) end
	for _,scoreKey in keys do
		local cleared=pcall(function() ordered:RemoveAsync(scoreKey) end)
		if not cleared then warn("QA score cleanup failed",scoreKey) end
	end
	assert(ok,tostring(err))
	print("NanoNum live QA DataStore and OrderedDataStore round trips passed")
else
	print("Real DataStore probe skipped; opt in only in a separate QA place with API access.")
end
