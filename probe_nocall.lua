-- Quail Universal - probe: load VM, inspect result, DO NOT call main
local BASE = "https://raw.githubusercontent.com/romaniomods/quail-universal/main/"
local pg = game.Players.LocalPlayer:WaitForChild("PlayerGui")
local gui = Instance.new("ScreenGui", pg)
gui.Name = "QuailProbe"
gui.ResetOnSpawn = false
local label = Instance.new("TextLabel", gui)
label.Size = UDim2.new(0, 700, 0, 300)
label.Position = UDim2.new(0, 12, 0, 60)
label.BackgroundColor3 = Color3.new(0, 0, 0)
label.TextColor3 = Color3.new(0, 1, 0.35)
label.TextWrapped = true
label.Font = Enum.Font.Code
label.TextSize = 13
label.TextXAlignment = Enum.TextXAlignment.Left
local lines = {}
local function log(s)
    s = tostring(s)
    lines[#lines + 1] = s
    if #lines > 16 then table.remove(lines, 1) end
    label.Text = table.concat(lines, "\n")
    print("[PROBE] " .. s)
end

log("1 download vm")
local src = game:HttpGet(BASE .. "quail_universal_main.lua")
log("2 download data")
local b64 = game:HttpGet(BASE .. "vm_buffer.b64")
log("3 decode")
local chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local map = {}
for i = 1, #chars do map[chars:sub(i, i)] = i - 1 end
local out, acc, bits = {}, 0, 0
for i = 1, #b64 do
    local c = b64:sub(i, i)
    if c == "=" then break end
    local v = map[c]
    if v then
        acc = acc * 64 + v; bits += 6
        if bits >= 8 then
            bits -= 8
            out[#out + 1] = string.char(math.floor(acc / 2 ^ bits) % 256)
            acc %= 2 ^ bits
        end
    end
end
local bin = table.concat(out)
log("4 decoded " .. #bin .. " first=" .. string.byte(bin:sub(1, 1)))
local ok, chunk = pcall(loadstring, src, "@quail_vm")
log("5 compiled " .. tostring(ok))
if not ok then return end
local data = buffer.fromstring(bin)
log("6 running vm (no main call)")
local t = os.clock()
local r = table.pack(pcall(chunk, data))
log("7 vm done " .. string.format("%.2f", os.clock() - t) .. "s ok=" .. tostring(r[1]))
if not r[1] then log("ERR " .. tostring(r[2])) return end
for i = 2, r.n do
    local v = r[i]
    log("result " .. (i - 1) .. " type=" .. typeof(v) .. " str=" .. tostring(v):sub(1, 50))
end
local f = r[2]
if typeof(f) == "function" then
    local inf = debug.getinfo(f)
    log("info src=" .. tostring(inf.short_src) .. " line=" .. tostring(inf.linedefined) .. " nups=" .. tostring(inf.nups))
    if getupvalues then
        local uv = getupvalues(f)
        log("upvalues=" .. tostring(uv and #uv or "n/a"))
        if uv then
            for i = 1, math.min(#uv, 8) do log("  up[" .. i .. "]=" .. typeof(uv[i])) end
        end
    end
end
log("DONE - main was NOT called")
