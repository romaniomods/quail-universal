-- Quail Universal - deep probe (does NOT call main), copies report to clipboard
local BASE = "https://raw.githubusercontent.com/romaniomods/quail-universal/main/"
local all = {}
local function log(s) all[#all + 1] = tostring(s) end

local ok, chunk = pcall(loadstring, game:HttpGet(BASE .. "quail_universal_main.lua"), "@quail_vm")
if not ok then log("compile failed: " .. tostring(chunk)) return end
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
if not r[1] then log("vm failed: " .. tostring(r[2])) return end
local f = r[2]

local inf = debug.getinfo(f)
log("func=" .. tostring(f))
log("nparams=" .. tostring(inf.nparams) .. " isvararg=" .. tostring(inf.isvararg) .. " nups=" .. tostring(inf.nups))
local names = getupvaluenames and getupvaluenames(f) or nil
local uv = getupvalues and getupvalues(f) or nil
log("upvalues=" .. tostring(uv and #uv or "nil"))

if uv then
    for i = 1, #uv do
        local v = uv[i]
        local nm = names and names[i] or "?"
        log("UP " .. i .. " name=" .. nm .. " type=" .. typeof(v))
        if typeof(v) == "number" or typeof(v) == "string" or typeof(v) == "boolean" then
            log("   value=" .. tostring(v):sub(1, 80))
        elseif typeof(v) == "function" then
            local fi = debug.getinfo(v)
            log("   fn nparams=" .. tostring(fi.nparams) .. " nups=" .. tostring(fi.nups) .. " line=" .. tostring(fi.linedefined))
        elseif typeof(v) == "table" then
            local n, fns, tbls = 0, 0, 0
            local keys = {}
            for k, val in pairs(v) do
                n += 1
                if typeof(val) == "function" then fns += 1 end
                if typeof(val) == "table" then tbls += 1 end
                if #keys < 24 then
                    keys[#keys + 1] = tostring(k) .. ":" .. typeof(val)
                end
            end
            log("   pairs=" .. n .. " functions=" .. fns .. " tables=" .. tbls)
            log("   keys=" .. table.concat(keys, " "))
        end
    end
end

local report = table.concat(all, "\n")
pcall(function() if setclipboard then setclipboard(report) end end)
local pg = game.Players.LocalPlayer:WaitForChild("PlayerGui")
local gui = Instance.new("ScreenGui", pg)
gui.Name = "QuailDeepProbe"
local l = Instance.new("TextLabel", gui)
l.Size = UDim2.new(0, 760, 0, 420)
l.Position = UDim2.new(0, 12, 0, 60)
l.BackgroundColor3 = Color3.new(0, 0, 0)
l.TextColor3 = Color3.new(0, 1, 0.35)
l.TextWrapped = true
l.Font = Enum.Font.Code
l.TextSize = 10
l.TextXAlignment = Enum.TextXAlignment.Left
l.Text = report:sub(1, 3000) .. "\n\nCOPIED TO CLIPBOARD - paste in chat"
