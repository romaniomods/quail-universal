-- Quail Universal - diagnostic loader
local BASE = "https://raw.githubusercontent.com/romaniomods/quail-universal/main/"
local function log(s) print("[QUAIL] " .. tostring(s)) end

log("start")
local src = game:HttpGet(BASE .. "quail_universal_main.lua")
log("vm code downloaded: " .. (src and #src or "nil"))

local b64 = game:HttpGet(BASE .. "vm_buffer.b64")
log("encoded data downloaded: " .. (b64 and #b64 or "nil"))

local chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local map = {}
for i = 1, #chars do map[chars:sub(i, i)] = i - 1 end
local out = {}
local acc, bits = 0, 0
for i = 1, #b64 do
    local c = b64:sub(i, i)
    if c == "=" then break end
    local v = map[c]
    if v then
        acc = acc * 64 + v
        bits = bits + 6
        if bits >= 8 then
            bits = bits - 8
            out[#out + 1] = string.char(math.floor(acc / 2 ^ bits) % 256)
            acc = acc % 2 ^ bits
        end
    end
end
local bin = table.concat(out)
log("decoded data: " .. #bin .. " bytes")

local ok, chunk = pcall(loadstring, src, "@quail_vm")
log("compile vm: " .. tostring(ok))
if not ok then return end

local data = buffer.fromstring(bin)
log("buffer created: " .. tostring(#data))

local t0 = os.clock()
local results = table.pack(pcall(chunk, data))
log("vm finished in " .. string.format("%.2f", os.clock() - t0) .. "s, ok=" .. tostring(results[1]))

if not results[1] then
    log("vm error: " .. tostring(results[2]))
    return
end
for i = 2, results.n do
    log("result " .. (i - 1) .. ": " .. typeof(results[i]) .. " " .. tostring(results[i]):sub(1, 60))
end

local f = results[2]
if typeof(f) == "function" then
    log("calling main function")
    local ok2, err = pcall(f)
    log("main returned: " .. tostring(ok2) .. " " .. tostring(err))
end
log("done")
