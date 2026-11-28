-- Quail Universal - inspect all 14 upvalues of the returned function
local BASE = "https://raw.githubusercontent.com/romaniomods/quail-universal/main/"
local pg = game.Players.LocalPlayer:WaitForChild("PlayerGui")
local gui = Instance.new("ScreenGui", pg)
gui.Name = "QuailUpvalues"
gui.ResetOnSpawn = false
local label = Instance.new("TextLabel", gui)
label.Size = UDim2.new(0, 760, 0, 460)
label.Position = UDim2.new(0, 12, 0, 60)
label.BackgroundColor3 = Color3.new(0, 0, 0)
label.TextColor3 = Color3.new(0, 1, 0.35)
label.TextWrapped = true
label.Font = Enum.Font.Code
label.TextSize = 11
label.TextXAlignment = Enum.TextXAlignment.Left
local lines = {}
local function log(s)
    s = tostring(s)
    lines[#lines + 1] = s
    if #lines > 30 then table.remove(lines, 1) end
    label.Text = table.concat(lines, "\n")
    print("[UV] " .. s)
end

local src = game:HttpGet(BASE .. "quail_universal_main.lua")
local b64 = game:HttpGet(BASE .. "vm_buffer.b64")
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
local ok, chunk = pcall(loadstring, src, "@quail_vm")
if not ok then log("compile failed " .. tostring(chunk)) return end
local r = table.pack(pcall(chunk, buffer.fromstring(table.concat(out))))
if not r[1] then log("vm failed " .. tostring(r[2])) return end
local f = r[2]
log("function " .. tostring(f))

local uv = getupvalues and getupvalues(f) or nil
local names = getupvaluenames and getupvaluenames(f) or nil
if names then log("names: " .. table.concat(names, ",")) end
if uv then
    for i = 1, #uv do
        local v = uv[i]
        local n = names and names[i] or "?"
        local extra = ""
        if typeof(v) == "table" then
            local cnt = 0
            for _ in pairs(v) do cnt += 1 end
            extra = " pairs=" .. cnt
        end
        log(i .. " " .. tostring(n) .. " " .. typeof(v) .. extra .. " = " .. tostring(v):sub(1, 48))
    end
end
log("DONE (did not call)")
