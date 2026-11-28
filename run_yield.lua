-- Quail Universal - runner with anti-freeze VM (yields inside VM loops)
local BASE = "https://raw.githubusercontent.com/romaniomods/quail-universal/main/"
local pg = game.Players.LocalPlayer:WaitForChild("PlayerGui")
local gui = Instance.new("ScreenGui", pg)
gui.Name = "QuailYieldRun"
gui.ResetOnSpawn = false
local label = Instance.new("TextLabel", gui)
label.Size = UDim2.new(0, 700, 0, 180)
label.Position = UDim2.new(0, 12, 0, 60)
label.BackgroundColor3 = Color3.new(0, 0, 0)
label.TextColor3 = Color3.new(0, 1, 0.4)
label.TextWrapped = true
label.Font = Enum.Font.Code
label.TextSize = 12
label.TextXAlignment = Enum.TextXAlignment.Left
local lines = {}
local function log(s)
    s = tostring(s)
    lines[#lines + 1] = s
    if #lines > 10 then table.remove(lines, 1) end
    label.Text = table.concat(lines, "\n")
    print("[YIELD] " .. s)
end

local key = ""
pcall(function()
    if readfile and isfile and isfile("QuailUniversal/_key.txt") then
        key = tostring(readfile("QuailUniversal/_key.txt")):gsub("%s+", "")
    end
end)
if key ~= "" then
    if getgenv then getgenv().script_key = key else _G.script_key = key end
    log("saved key restored (" .. #key .. ")")
else
    log("no saved key")
end

log("loading anti-freeze VM")
local ok, chunk = pcall(loadstring, game:HttpGet(BASE .. "quail_vm_yield.lua"), "@quail_vm")
if not ok then log("compile failed: " .. tostring(chunk)) return end
log("loading data")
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
log("running vm")
local r = table.pack(pcall(chunk, buffer.fromstring(table.concat(out))))
if not r[1] then log("vm failed: " .. tostring(r[2])) return end
log("vm ok, starting main")
task.spawn(function()
    local ok2, err = pcall(r[2])
    log("main: " .. tostring(ok2) .. " " .. tostring(err))
end)
log("started - watch for UI")
