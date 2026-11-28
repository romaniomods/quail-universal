-- Quail Universal - standalone runtime (no Luarmor key UI)
local BASE = "https://raw.githubusercontent.com/romaniomods/quail-universal/main/"

local src = game:HttpGet(BASE .. "quail_universal_main.lua")
assert(src and #src > 1000, "failed to download VM code")

local bin = game:HttpGet(BASE .. "vm_buffer.bin")
assert(bin and #bin > 1000, "failed to download VM data")

assert(typeof(buffer) == "table" and typeof(buffer.fromstring) == "function", "buffer library missing")
local data = buffer.fromstring(bin)

local chunk = assert(loadstring(src, "@quail_vm"))
local results = {chunk(data)}

local f = results[1]
if typeof(f) == "function" then
    return f(table.unpack(results, 2))
end
return table.unpack(results)
