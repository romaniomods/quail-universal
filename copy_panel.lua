-- Quail deep probe + COPY ALL button
local BASE = "https://raw.githubusercontent.com/romaniomods/quail-universal/main/"
local all = {}
local function log(s) all[#all + 1] = tostring(s) end

log("=== executor tools ===")
if debug then
    for _, k in ipairs({ "sethook", "getinfo", "traceback", "getupvalue", "getupvalues", "setupvalue" }) do
        log("debug." .. k .. " = " .. tostring(typeof(debug[k])))
    end
else
    log("debug = nil")
end
for _, k in ipairs({ "getgenv", "getupvalues", "hookfunction", "setclipboard", "gethui", "identifyexecutor" }) do
    log(k .. " = " .. tostring(typeof(_G[k])))
end

log("=== quail vm ===")
local ok, chunk = pcall(loadstring, game:HttpGet(BASE .. "quail_universal_main.lua"), "@quail_vm")
if not ok then log("compile failed: " .. tostring(chunk)) else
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
    local r = table.pack(pcall(chunk, buffer.fromstring(table.concat(out))))
    if not r[1] then log("vm failed: " .. tostring(r[2])) else
        local f = r[2]
        local inf = debug.getinfo(f)
        log("func=" .. tostring(f))
        log("nups=" .. tostring(inf.nups))
        local uv = getupvalues and getupvalues(f) or nil
        if uv then
            for i = 1, #uv do
                local v = uv[i]
                log("UP " .. i .. " type=" .. typeof(v))
                if typeof(v) == "table" then
                    local n, fns, tbls = 0, 0, 0
                    for _, val in pairs(v) do
                        n += 1
                        if typeof(val) == "function" then fns += 1 end
                        if typeof(val) == "table" then tbls += 1 end
                    end
                    log("   pairs=" .. n .. " functions=" .. fns .. " tables=" .. tbls)
                elseif typeof(v) == "number" then
                    log("   value=" .. tostring(v))
                end
            end
        end
    end
end
log("=== DONE (main not called) ===")

local report = table.concat(all, "\n")
local pg = game.Players.LocalPlayer:WaitForChild("PlayerGui")
local gui = Instance.new("ScreenGui", pg)
gui.Name = "QuailCopyPanel"
gui.ResetOnSpawn = false

local frame = Instance.new("TextLabel", gui)
frame.Size = UDim2.new(0, 760, 0, 420)
frame.Position = UDim2.new(0, 12, 0, 60)
frame.BackgroundColor3 = Color3.new(0, 0, 0)
frame.BackgroundTransparency = 0.15
frame.TextColor3 = Color3.new(0, 1, 0.4)
frame.TextWrapped = true
frame.Font = Enum.Font.Code
frame.TextSize = 11
frame.TextXAlignment = Enum.TextXAlignment.Left
frame.TextYAlignment = Enum.TextYAlignment.Top
frame.Text = report:sub(1, 3500)

local btn = Instance.new("TextButton", gui)
btn.Size = UDim2.new(0, 220, 0, 46)
btn.Position = UDim2.new(0, 12, 0, 12)
btn.BackgroundColor3 = Color3.fromRGB(40, 130, 255)
btn.Text = "COPY ALL"
btn.TextColor3 = Color3.new(1, 1, 1)
btn.TextSize = 18
btn.Font = Enum.Font.GothamBold
btn.MouseButton1Click:Connect(function()
    local done = false
    pcall(function()
        if setclipboard then setclipboard(report) done = true end
    end)
    btn.Text = done and "COPIED!" or "setclipboard missing"
    if done then task.delay(2, function() if btn.Parent then btn.Text = "COPY ALL" end end) end
end)
