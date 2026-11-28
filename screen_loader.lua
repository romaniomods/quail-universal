-- Quail Universal - on-screen diagnostic loader
local BASE = "https://raw.githubusercontent.com/romaniomods/quail-universal/main/"

local pg = game.Players.LocalPlayer:WaitForChild("PlayerGui")
local gui = Instance.new("ScreenGui", pg)
gui.Name = "QuailDiagnostics"
gui.ResetOnSpawn = false
local label = Instance.new("TextLabel", gui)
label.Size = UDim2.new(0, 680, 0, 320)
label.Position = UDim2.new(0, 12, 0, 60)
label.BackgroundColor3 = Color3.new(0, 0, 0)
label.BackgroundTransparency = 0.15
label.TextColor3 = Color3.new(0, 1, 0.35)
label.TextWrapped = true
label.Font = Enum.Font.Code
label.TextSize = 13
label.TextXAlignment = Enum.TextXAlignment.Left
label.TextYAlignment = Enum.TextYAlignment.Top

local lines = {}
local function log(s)
    s = tostring(s)
    lines[#lines + 1] = s
    if #lines > 18 then table.remove(lines, 1) end
    label.Text = table.concat(lines, "\n")
    print("[QUAIL] " .. s)
end

local function step() task.wait(0.25) end

log("1/8 start")
step()
local src = game:HttpGet(BASE .. "quail_universal_main.lua")
log("2/8 vm code: " .. (src and #src or "nil") .. " bytes")
step()

local b64 = game:HttpGet(BASE .. "vm_buffer.b64")
log("3/8 encoded data: " .. (b64 and #b64 or "nil") .. " chars")
step()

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
            bits -= 8
            out[#out + 1] = string.char(math.floor(acc / 2 ^ bits) % 256)
            acc %= 2 ^ bits
        end
    end
end
local bin = table.concat(out)
log("4/8 decoded: " .. #bin .. " bytes, first=" .. string.byte(bin:sub(1, 1)) .. "," .. string.byte(bin:sub(2, 2)) .. "," .. string.byte(bin:sub(3, 3)))
step()

local ok, chunk = pcall(loadstring, src, "@quail_vm")
log("5/8 compile vm: " .. tostring(ok))
if not ok then log("compile error: " .. tostring(chunk)) return end
step()

local data = buffer.fromstring(bin)
log("6/8 buffer ready, vm starting (may freeze here)")
step()

local t0 = os.clock()
local r = table.pack(pcall(chunk, data))
log("7/8 vm finished in " .. string.format("%.2f", os.clock() - t0) .. "s, ok=" .. tostring(r[1]))
if not r[1] then log("vm error: " .. tostring(r[2])) return end
for i = 2, r.n do log("  result " .. (i - 1) .. ": " .. typeof(r[i])) end
step()

local f = r[2]
if typeof(f) == "function" then
    log("8/8 calling main")
    local ok2, err = pcall(f)
    log("main: " .. tostring(ok2) .. " " .. tostring(err))
end
log("DONE")
