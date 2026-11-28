-- Check which debugging tools Delta exposes (does not run Quail)
local r = {}
local function add(k, v) r[#r + 1] = k .. " = " .. tostring(v) end
add("debug", typeof(debug))
if debug then
    for _, k in ipairs({ "sethook", "gethook", "getinfo", "traceback", "getupvalue", "setupvalue", "getupvalues", "setupvalues", "getconstant" }) do
        add("debug." .. k, typeof(debug[k]))
    end
end
for _, k in ipairs({ "getgenv", "setgenv", "getupvalues", "setupvalue", "hookfunction", "hookfunc", "getupvaluenames", "getsenv", "getfenv", "setfenv", "task", "buffer", "readfile", "writefile", "setclipboard", "gethui", "identifyexecutor" }) do
    add(k, typeof(_G[k]))
end
add("task.spawn", typeof(task) == "table" and typeof(task.spawn) or "n/a")
local out = table.concat(r, "\n")
pcall(function() if setclipboard then setclipboard(out) end end)
local pg = game.Players.LocalPlayer:WaitForChild("PlayerGui")
local g = Instance.new("ScreenGui", pg)
local l = Instance.new("TextLabel", g)
l.Size = UDim2.new(0, 600, 0, 500)
l.Position = UDim2.new(0, 10, 0, 60)
l.BackgroundColor3 = Color3.new(0, 0, 0)
l.TextColor3 = Color3.new(0, 1, 0.4)
l.TextWrapped = true
l.Font = Enum.Font.Code
l.TextSize = 11
l.TextXAlignment = Enum.TextXAlignment.Left
l.Text = out .. "\n\nCOPIED"
