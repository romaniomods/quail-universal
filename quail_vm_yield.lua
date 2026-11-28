local b = ...
local __qv_n = 0
local function __qv_tick()
    __qv_n += 1
    if __qv_n % 2048 == 0 then task.wait(0) end
end
return ({
    dU = function(i, i, l)
        l[1] = l[30]
        i = 6
        return i
    end,
    _p = function(i)
        local l = i[4]
        local f = i[2]
        local Q = i[6]
        local g = i[5]
        local p = i[3]
        local z = i[1]
        local T = i[0]
        return function()
            if not T.Config.Inspector then
                return
            end
            local i = os.clock()
            if i - f[1][f[3]] < 0.05 then
                return
            end
            f[1][f[3]] = i
            local i = T._inspector
            local f = i.panel
            if not f then
                return
            end
            local T = g.CurrentCamera
            local I = z()
            if not T or not I then
                if i.visibleState then
                    f.Visible = false
                    i.visibleState = false
                end
                return
            end
            local z = T:ScreenPointToRay(I.X, I.Y)
            local T = i._rayParams
            if not T then
                T = RaycastParams.new()
                T.FilterType = Enum.RaycastFilterType.Exclude
                i._rayParams = T
            end
            local I = l.Get(Q)
            local l = i._ignoreBuf or {}
            i._ignoreBuf = l
            table.clear(l)
            if I then
                l[#l + 1] = I
            end
            T.FilterDescendantsInstances = l
            local Q = z.Origin
            local I = z.Direction * 5000
            local z
            for x = 1, 8 do
                z = g:Raycast(Q, I, T)
                if not z or not z.Instance then
                    break
                end
                local Q = z.Instance
                local g = false
                if Q:IsA("Ba\115ePa\114t") then
                    g = Q.Transparency >= 1 or Q.LocalTransparencyModifier >= 1
                end
                if not g then
                    break
                end
                l[#l + 1] = Q
                T.FilterDescendantsInstances = l
                z = nil
            end
            if not z or not z.Instance then
                if i.visibleState then
                    f.Visible = false
                    i.visibleState = false
                end
                return
            end
            local l, Q = p(z.Instance)
            if l ~= i.lastName then
                i.lastName = l
                i.nameLabel.Text = l
            end
            if Q then
                i.subLabel.Text = Q
                i.subLabel.Visible = true
            else
                i.subLabel.Visible = false
            end
            if not i.visibleState then
                f.Visible = true
                i.visibleState = true
            end
        end
    end,
    zU = function(i, i)
        (i[52])[7] = i[40]
    end,
    VZ = function(i, l)
        local f, Q, g, p = l[19](b, l[4]), 5
        repeat
        __qv_tick()
            g, Q, p = i:TZ(f, l, Q)
            if g ~= -2 then
            else
                return -2, p
            end
        until false
        return nil
    end,
    p9 = function(i)
        local l = i[0]
        local f = i[1]
        local Q = i[2]
        return function()
            local i = l.Objects
            if not i.Title or not i.Background then
                return
            end
            local g = os.clock() - l.FadeStartTime
            l.FadeAlpha = math.min(g / 0.5, 1)
            if not l.Enabled or l.FadeAlpha <= 0 then
                for g, g in pairs(i) do
                    pcall(function()
                        g.Visible = false
                    end)
                end
                return
            end
            local g = math.floor(Q.GetAverageFPS())
            local Q = l.GetFPSColor(g)
            local p = g .. "\u{20}\z FPS"
            local g = os.clock()
            if g - (l._lastPingQuery or 0) >= 1 then
                l._lastPingQuery = g
                local g = 0
                pcall(function()
                    g = math.floor(game:GetService("S\116ats").Network.ServerStatsItem["Data\32Pin\u{067}"]:GetValue())
                end)
                l._cachedPing = g
            end
            local g = l._cachedPing or 0
            local z = g .. " \77\u{53}"
            local T = l.GetPingColor(g)
            i.Title.Text = "\81UAI\u{04C}"
            i.FPSText.Text = p
            if i.PingText then
                i.PingText.Text = z
            end
            local g = i.Title.TextBounds or Vector2.new(40, 16)
            local I = i.FPSText.TextBounds or Vector2.new(#p * 7, 16)
            local p = i.PingText and (i.PingText.TextBounds or Vector2.new(#z * 7, 16)) or Vector2.new(0, 0)
            local z = 10 + g.X + 16 + 1
            z = z + I.X + 16 + 1 + p.X + 10
            local p = f[1][f[3]].ViewportSize
            local f = p.X - z - 10
            i.Background.Position = Vector2.new(f, 6)
            i.Background.Size = Vector2.new(z, 27)
            i.Background.Color = l.GetSurfaceColor()
            i.Background.Transparency = 0.78 * l.FadeAlpha
            i.Background.Visible = true
            i.Outline.Position = Vector2.new(f - 1, 5)
            i.Outline.Size = Vector2.new(z + 2, 29)
            i.Outline.Color = l.GetBorderColor()
            i.Outline.Transparency = 0.7 * l.FadeAlpha
            i.Outline.Visible = true
            i.AccentLine.From = Vector2.new(f, 6)
            i.AccentLine.To = Vector2.new(f + z, 6)
            i.AccentLine.Color = l.GetAccentColor()
            i.AccentLine.Transparency = l.FadeAlpha
            i.AccentLine.Visible = true
            local p = 6 + (27 - g.Y) / 2
            i.Title.Position = Vector2.new(f + 10, p)
            i.Title.Color = l.GetAccentColor()
            i.Title.Transparency = l.FadeAlpha
            i.Title.Visible = true
            local z = f + 10 + g.X + 8
            i.Separator.From = Vector2.new(z, 11)
            i.Separator.To = Vector2.new(z, 28)
            i.Separator.Color = l.GetBorderColor()
            i.Separator.Transparency = 0.6 * l.FadeAlpha
            i.Separator.Visible = true
            z = z + 1 + 8
            i.FPSText.Position = Vector2.new(z, p)
            i.FPSText.Color = Q
            i.FPSText.Transparency = l.FadeAlpha
            i.FPSText.Visible = true
            z = z + I.X + 8
            i.Separator2.From = Vector2.new(z, 11)
            i.Separator2.To = Vector2.new(z, 28)
            i.Separator2.Color = l.GetBorderColor()
            i.Separator2.Transparency = 0.6 * l.FadeAlpha
            i.Separator2.Visible = true
            z = z + 1 + 8
            if i.PingText then
                i.PingText.Position = Vector2.new(z, p)
                i.PingText.Color = T
                i.PingText.Transparency = l.FadeAlpha
                i.PingText.Visible = true
            end
        end
    end,
    o9 = function(i)
        local l = i[0]
        return function()
            return l:GetGuiInset()
        end
    end,
    tp = coroutine,
    Cp = bit32.rshift,
    cZ = function(i, l, f, Q)
        (f)[29] = i.qU
        if not not l[26911] then
            Q = i:LZ(l, Q)
        else
            Q = i:MZ(Q, l)
        end
        return Q
    end,
    b0 = function(i, l, f, Q, g, p, z, T)
        local I
        if g <= 5.0 then
            g = 32
            l = #p;
            (p)[l + 1.0] = z
            return l, 25518, g, p
        else
            g, I, p = i:z0(Q, T, g, f, p, l)
            if I == 26789 then
                return l, 22325, g, p
            else
                if I ~= 20190 then
                else
                    return l, 25518, g, p
                end
            end
        end
        return l, nil, g, p
    end,
    o0 = function(i, l, f, Q, g, p, z, T, I, x, e, X, D, F, B, n)
        local L
        (F)[f] = l
        e[f] = B
        if p == 7 then
            i:n0(f, X, B, D, T, Q)
        else
            if p == 4 then
                (e)[f] = (f + B)
            elseif p == 1 then
                local v, S = 122
                while true do
                __qv_tick()
                    if v < 122.0 then
                        (T[26])[S + 1.0] = D
                        break
                    else
                        if not (v > 17.0) then
                        else
                            S = #T[26]
                            v = 17
                            continue
                        end
                    end
                end
                (T[26])[S + 2.0] = f
                T[26][S + 3.0] = B
            else
                if p == 3 then
                    e[f] = f - B
                else
                    if p ~= 2 then
                    else
                        i:y0(B, e, f)
                    end
                end
            end
        end
        if g == 3 then
            i:v0(x, z, f)
        elseif g == 7 then
            i:F0(f, z, I, Q, T)
        elseif g == 2 then
            (x)[f] = z
        else
            if g == 4 then
                x[f] = (f + z)
            else
                if g ~= 1 then
                else
                    B = nil
                    for g = 27, 367, 74 do
                        if g == 27 then
                            B = #T[26]
                            continue
                        elseif g == 249 then
                            T[26][B + 3.0] = z
                            break
                        else
                            if g == 101 then
                                T[26][B + 1.0] = I
                            else
                                if g ~= 175 then
                                else
                                    T[26][B + 2.0] = f
                                end
                            end
                        end
                    end
                end
            end
        end
        if X == 3 then
            F[f] = f - l
        elseif X == 7 then
            i:L0(T, f, l, n, Q)
        else
            if X == 4 then
                F[f] = (f + l)
            else
                if X == 1 then
                    x = nil
                    e = 9
                    while true do
                    __qv_tick()
                        if not (e > 9.0) then
                            e, x = i:h0(T, x, e)
                        else
                            L, e = i:c0(T, l, x, n, f, e)
                            if L ~= 57529 then
                            else
                                break
                            end
                        end
                    end
                else
                    if X == 2 then
                        F[f] = l
                    end
                end
            end
        end
    end,
    i0 = function(i, i, l, f)
        f = i[51](l)
        return f
    end,
    vU = function(i, l, f)
        (l[52])[23.0] = i.EZ;
        (l[52])[19.0] = i.Cp
        f = 27
        repeat
        __qv_tick()
            if f > 5.0 then
                if f == 27.0 then
                    l[52][26.0] = i.rZ
                    f = 62
                    (l[52])[29.0] = i.kZ
                    continue
                else
                    f = i:yU(l, f)
                    continue
                end
            else
                (l[52])[5] = l[1]
                break
            end
        until false
        return f
    end,
    TZ = function(i, l, f, Q)
        if Q < 32.0 then
            f[4] = (f[4] + 8.0)
            Q = 32
        else
            if Q > 5.0 then
                return -2, Q, (i:HZ(l))
            end
        end
        return nil, Q
    end,
    YU = bit32.bxor,
    D = function(i)
        local l = i[1]
        local f = i[0]
        return function(i)
            local Q, g = pcall(function()
                local p = f.CharResolver or l
                local l = i and (p and p.Get and p.Get(i) or i.Character)
                if not l or not l.Parent then
                    return nil
                end
                return l:FindFirstChild("\zH\117ma\x6Eoi\100Ro\111\u{0074}Par\u{074}")
                    or l:FindFirstChild("R\z  oot")
                    or l:FindFirstChild("T\z  \111\114so")
            end)
            return Q and g or nil
        end
    end,
    fU = function(i, l, f)
        l[48] = i.Ip
        f = 73
        return f
    end,
    iZ = false,
    I = function(i)
        local l = i[0]
        local f = i[1]
        return function(i, Q, g, g)
            local p = l.Objects[i]
            if not p then
                return
            end
            if l.Config.ChamsEnabled and Q and Q.character then
                local i = g or l.Config.HiddenColor
                local g = i
                local z = l.Config.ChamsFillTransparency
                local T = l.Config.ChamsOutlineTransparency
                if not p.Highlight or not p.Highlight.Parent then
                    local l = Instance.new("Highligh\z t")
                    l.Name = f.RandomName()
                    l.Adornee = Q.character
                    l.FillColor = i
                    l.OutlineColor = g
                    l.FillTransparency = z
                    l.OutlineTransparency = T
                    l.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                    l.Parent = Q.character
                    p.Highlight = l
                    p._chamsFill = i
                    p._chamsOutline = g
                    p._chamsFillT = z
                    p._chamsOutlineT = T
                else
                    local l = p.Highlight
                    if p._chamsFill ~= i then
                        l.FillColor = i
                        p._chamsFill = i
                    end
                    if p._chamsOutline ~= g then
                        l.OutlineColor = g
                        p._chamsOutline = g
                    end
                    if p._chamsFillT ~= z then
                        l.FillTransparency = z
                        p._chamsFillT = z
                    end
                    if p._chamsOutlineT ~= T then
                        l.OutlineTransparency = T
                        p._chamsOutlineT = T
                    end
                end
            else
                if p.Highlight then
                    pcall(function()
                        p.Highlight:Destroy()
                    end)
                    p.Highlight = nil
                    p._chamsFill = nil
                    p._chamsOutline = nil
                    p._chamsFillT = nil
                    p._chamsOutlineT = nil
                end
            end
        end
    end,
    wp = function(i)
        local l = i[6]
        local f = i[1]
        local Q = i[3]
        local g = i[11]
        local p = i[8]
        local z = i[2]
        local T = i[0]
        local I = i[7]
        local x = i[4]
        local e = i[5]
        local X = i[9]
        local D = i[10]
        return function(i, F, B)
            l()
            if F then
                local l = T.Config.FOV360 and math.huge or T.Config.FOV * 1.1
                local F = T.State._silentLockedTarget
                local n = nil
                if F then
                    local L = false
                    local v = type(F) == "table" and F._isNPC
                    if v then
                        local v = F._npcData
                        local S = F._model
                        L = (Q.NPCDetection or F._isBRM5Player == true)
                            and S
                            and S.Parent
                            and v
                            and v.humanoid
                            and v.humanoid.Health > 0
                            and v.rootPart
                            and v.rootPart.Parent
                        if L then
                            local S = T.GetNPCAimPart(v)
                            if S and S:IsA("B\z \x61s\u{0065}P\97rt") then
                                L = T.GetFOVDistance(S.Position) <= l
                            else
                                L = false
                            end
                        end
                    else
                        L = F ~= f and x.IsAliveUniversal(F) and not g.IsFriend(F)
                        if L and T.Config.TeamCheck then
                            L = not x.IsSameTeam(F)
                        end
                        if L and T.Config.ForcefieldCheck then
                            L = not x.HasForceField(F)
                        end
                        if L then
                            n = T.GetAimPart(F)
                            if n then
                                L = T.GetFOVDistance(n.Position) <= l
                            else
                                L = false
                            end
                        end
                    end
                    if not L then
                        T.State._silentLockedTarget = nil
                        T.State._silentLastTargetLost = i
                        n = nil
                    end
                end
                if not T.State._silentLockedTarget or not T.Config.StickyAim then
                    local l = i - T.State._silentLastTargetLost
                    if l >= T.Config.RetargetDelay then
                        T.State._silentLockedTarget = T.FindTarget()
                        n = nil
                    end
                end
                local l = T.State._silentLockedTarget
                if l then
                    local F = type(l) == "t\97\98\u{006C}e" and l._isNPC
                    local L, v
                    if F then
                        local F = l._npcData
                        if F and F.character then
                            L = T.GetNPCAimPart(F)
                            if L and L:IsA("Ba\115\z e\zPa\u{0072}\zt") then
                                v = L.Position
                                local S
                                if (T.Config.PredictionEnabled or T.Config.BulletDropEnabled) and F.rootPart then
                                    local M = z.Get(f)
                                    S = M
                                        and (
                                            M:FindFirstChild("\72\z \117\z  \109\u{0061}no\z i\z\100Ro\zo\116\80a\114t")
                                            or M:FindFirstChild("Root")
                                        )
                                end
                                if T.Config.PredictionEnabled and F.rootPart then
                                    local M = T.ResolveVelocity(F.rootPart, F.rootPart)
                                    if M and M.Magnitude > 0.1 then
                                        local C = T.Config.PredictionAmount
                                        local y = F.rootPart
                                        local w = T.State._resolverHistory[y]
                                        if w and w.count >= 2 and w._smoothedVelXZ then
                                            local y = w._smoothedVelXZ
                                            M = Vector3.new(M.X * 0.7 + y.X * 0.3, M.Y, M.Z * 0.7 + y.Z * 0.3)
                                        end
                                        local y = Vector3.new(M.X, 0, M.Z).Magnitude
                                        C = C * math.clamp(y / 20, 0.3, 1)
                                        if T.Config.PredictionDistanceScale and S then
                                            local y = (F.rootPart.Position - S.Position).Magnitude
                                            local w = T.Config.PredictionScaleIntensity
                                            local U = math.max(y - 5, 0)
                                            local y = U / 45
                                            local U = math.pow(math.min(y, 4), w)
                                            C = C * U
                                        end
                                        v = v + Vector3.new(M.X * C, 0, M.Z * C)
                                        local y = F.humanoid
                                        local w = false
                                        if y then
                                            local U, J = pcall(function()
                                                return y:GetState()
                                            end)
                                            if U then
                                                w = (
                                                    J == Enum.HumanoidStateType.Jumping
                                                    or J == Enum.HumanoidStateType.Freefall
                                                )
                                            end
                                        end
                                        if w then
                                            local y = p.Gravity
                                            v = v + Vector3.new(0, M.Y * C - 0.5 * y * C * C, 0)
                                        else
                                            v = v + Vector3.new(0, M.Y * C, 0)
                                        end
                                    end
                                end
                                if T.Config.BulletDropEnabled and F.rootPart and S then
                                    local M = (F.rootPart.Position - S.Position).Magnitude
                                    local F = T.Config.BulletDropStrength
                                    local S = F * (M / 100) * (M / 100) * 5
                                    v = v + Vector3.new(0, S, 0)
                                end
                            end
                        end
                    else
                        L = n or T.GetAimPart(l)
                        v = T.GetTargetPosition(l, L)
                    end
                    if L and v then
                        T.State._silentCachedPart = L
                        T.State._silentCachedPosition = v
                    end
                else
                    T.State._silentCachedPart = nil
                    T.State._silentCachedPosition = nil
                    T.State._autoShootReadyAt = 0
                end
                if T.State._autoShootActive and l and T.State._silentCachedPart then
                    if T.State._autoShootReadyAt == 0 then
                        T.State._autoShootReadyAt = i + 0.015 + math.random() * 0.01
                    end
                    if i < T.State._autoShootReadyAt then
                    else
                        local F = math.clamp(T.Config.AutoShootRate, 1, 20)
                        local n = 1 / F
                        if i - T.State._autoShootLastFire >= n then
                            local F = T.FindTarget()
                            local n = false
                            if F and l then
                                local L = type(l) == "tabl\101" and l._isNPC
                                local v = type(F) == "\z  \116\x61bl\101" and F._isNPC
                                if L and v then
                                    n = (l._model == F._model)
                                elseif not L and not v then
                                    n = (l == F)
                                end
                            end
                            if n then
                                local F = I[1][I[3]].CFrame.Position
                                local n = T.State._silentCachedPart.Position
                                local L = n - F
                                local n = T.GuardedRaycast(F, L, e)
                                local F = true
                                if n then
                                    local L
                                    if type(l) == "t\z  ab\u{006C}\101" and l._isNPC then
                                        L = l._model or l._npcData and l._npcData.character
                                    else
                                        L = z.Get(l)
                                    end
                                    if L and not n.Instance:IsDescendantOf(L) then
                                        F = false
                                    end
                                end
                                if F and not D() then
                                    T.State._autoShootLastFire = i
                                    T.State._silentLastFireTime = i
                                    if mouse1click then
                                        mouse1click()
                                    elseif mouse1press and mouse1release then
                                        mouse1press()
                                        task.delay(0.01 + math.random() * 0.02, mouse1release)
                                    end
                                else
                                    T.State._autoShootReadyAt = 0
                                end
                            end
                        end
                    end
                end
                return
            end
            if T.State.LockedTarget then
                local l = T.State.LockedTarget
                local D = false
                local F = false
                local n = type(l) == "tabl\u{065}" and l._isNPC
                if n then
                    local L = l._model
                    local v = l._npcData
                    D = (Q.NPCDetection or l._isBRM5Player == true)
                        and L
                        and L.Parent
                        and v
                        and v.humanoid
                        and v.humanoid.Health > 0
                        and v.rootPart
                        and v.rootPart.Parent
                    if D then
                        local Q = T.GetNPCAimPart(v)
                        if Q and Q:IsA("\66a\115e\x50art") then
                            F = T.GetFOVDistance(Q.Position) <= T.Config.FOV * 1.1
                        end
                    end
                else
                    local Q = z.Get(l)
                    if l.Parent and Q and Q.Parent then
                        local L = Q:FindFirstChildOfClass("Humanoid")
                        D = L and L.Health > 0
                    end
                    if D and g.IsFriend(l) then
                        D = false
                    end
                    if D and T.Config.TeamCheck and x.IsSameTeam(l) then
                        D = false
                    end
                    if
                        D
                        and T.Config.ForcefieldCheck
                        and Q
                        and Q:FindFirstChildOfClass("\x46o\114ce\u{46}i\x65l\100")
                    then
                        D = false
                    end
                    if D then
                        T.State._frameAimPart = T.GetAimPart(l)
                        if not T.State._frameAimPart then
                            D = false
                        else
                            F = T.GetFOVDistance(T.State._frameAimPart.Position) <= T.Config.FOV * 1.1
                        end
                    end
                    if D and F and T.Config.WallCheck then
                        if not T.State._lastWallCheckTime or i - T.State._lastWallCheckTime >= 0.2 then
                            T.State._lastWallCheckTime = i
                            local g = z.Get(f)
                            if g and T.State._frameAimPart then
                                local g = I[1][I[3]].CFrame.Position
                                local I = T.State._frameAimPart.Position - g
                                local x = T.GuardedRaycast(g, I, e)
                                if x and Q and not x.Instance:IsDescendantOf(Q) then
                                    D = false
                                end
                            end
                        end
                    end
                end
                if not D or not F then
                    T.State._frameAimPart = nil
                    if not n then
                        T.State.PreviousTargetId = l.UserId
                    end
                    T.State.LastTargetLostTick = i
                    T.State.LockedTarget = nil
                end
            end
            if not T.State.LockedTarget or not T.Config.StickyAim then
                local l = i - T.State.LastTargetLostTick
                local i = T.Config.RetargetDelay
                if l >= i then
                    T.State.LockedTarget = T.FindTarget()
                end
            end
            if T.State.LockedTarget then
                local i = T.State.LockedTarget
                local l = nil
                local Q = type(i) == "\116\z  \x61b\108\u{065}" and i._isNPC
                if Q then
                    local Q = i._npcData
                    if Q and Q.character then
                        local g = T.GetNPCAimPart(Q)
                        if g and g:IsA("\66a\115\x65P\x61r\116") then
                            l = g.Position
                            local g
                            if (T.Config.PredictionEnabled or T.Config.BulletDropEnabled) and Q.rootPart then
                                local I = z.Get(f)
                                g = I and I:FindFirstChild("\z H\u{075}m\97n\u{06F}i\zd\82ootPart")
                            end
                            if T.Config.PredictionEnabled and Q.rootPart then
                                local f = T.ResolveVelocity(Q.rootPart, Q.rootPart)
                                if f and f.Magnitude > 0.1 then
                                    local z = T.Config.PredictionAmount
                                    local I = Q.rootPart
                                    local x = T.State._resolverHistory[I]
                                    if x and x.count >= 2 and x._smoothedVelXZ then
                                        local I = x._smoothedVelXZ
                                        f = Vector3.new(f.X * 0.7 + I.X * 0.3, f.Y, f.Z * 0.7 + I.Z * 0.3)
                                    end
                                    z = z * math.clamp(Vector3.new(f.X, 0, f.Z).Magnitude / 20, 0.3, 1)
                                    if T.Config.PredictionDistanceScale and g then
                                        local I = (Q.rootPart.Position - g.Position).Magnitude
                                        local x = T.Config.PredictionScaleIntensity
                                        local e = math.max(I - 5, 0)
                                        local I = e / 45
                                        local e = math.pow(math.min(I, 4), x)
                                        z = z * e
                                    end
                                    l = l + Vector3.new(f.X * z, 0, f.Z * z)
                                    local I = Q.humanoid
                                    local x = false
                                    if I then
                                        local e, D = pcall(function()
                                            return I:GetState()
                                        end)
                                        if e then
                                            x = (
                                                D == Enum.HumanoidStateType.Jumping
                                                or D == Enum.HumanoidStateType.Freefall
                                            )
                                        end
                                    end
                                    if x then
                                        local I = p.Gravity
                                        l = l + Vector3.new(0, f.Y * z - 0.5 * I * z * z, 0)
                                    else
                                        l = l + Vector3.new(0, f.Y * z, 0)
                                    end
                                end
                            end
                            if T.Config.BulletDropEnabled and Q.rootPart and g then
                                local f = (Q.rootPart.Position - g.Position).Magnitude
                                local Q = T.Config.BulletDropStrength
                                local g = Q * (f / 100) * (f / 100) * 5
                                l = l + Vector3.new(0, g, 0)
                            end
                        end
                    end
                else
                    l = T.GetTargetPosition(i, T.State._frameAimPart)
                    T.State._frameAimPart = nil
                end
                if l then
                    X()
                    T.AimAt(l, B)
                end
            end
        end
    end,
    uZ = function(i, i, l, f)
        if i == 96.0 then
            (l)[4] = (l[4] + 4.0)
            return 44467, f, i
        else
            if i == 69.0 then
                f = l[17](b, l[4])
                i = 96
            end
        end
        return nil, f, i
    end,
    rU = function(i, l, f, Q, g)
        g = 106
        if f[36] == f[21] then
            local p = 53
            repeat
            __qv_tick()
                if p == 16.0 then
                    (f)[28] = f[6]
                    break
                else
                    if p == 53.0 then
                        p = 16
                        if f[3] >= -235 then
                            i:QU(f)
                        end
                        continue
                    end
                end
            until false
        else
            if l == 30.0 then
                Q = i:EU(Q, f)
            else
                Q = f[38]()
            end
        end
        return g, Q
    end,
    M9 = function(i)
        local l = i[8]
        local f = i[9]
        local Q = i[10]
        local g = i[2]
        local p = i[6]
        local z = i[0]
        local T = i[3]
        local I = i[1]
        local x = i[7]
        local e = i[5]
        local X = i[4]
        return function(i, ...)
            if g.On() then
                p(i, ...)
            end
            if i ~= workspace then
                return z.PASS
            end
            local p = getnamecallmethod()
            if
                p ~= "R\z  ayc\97st"
                and p ~= "Fin\100P\u{61}r\116\u{004F}nRay\u{57}i\u{0074}h\73g\u{6E}\u{6F}re\u{4C}\u{0069}\u{73}t"
                and p ~= "Fin\x64\u{50}\97\u{0072}\z  \116\u{04F}nRay\87\u{69}t\u{068}W\x68i\116elis\116"
                and p ~= "\70i\110\z dPartO\z  nR\97\121"
                and p ~= "\u{066}in\x64P\z \x61\114tOn\82\x61\x79"
            then
                return z.PASS
            end
            if g.On() and g._verbose then
                local D = x.State
                g.Log(
                    string.format(
                        "\82A\z \x59 %\zs\x20\z\u{6F}\119n\61\37s\32ccU\z  =\x25\115 cc=%s\u{0020}\101n=\37s a\x69\109\61%\115\u{0020}\115il\u{3D}\x25s f\119\61%s c\x61c\104e=%s",
                        tostring(p),
                        tostring(X()),
                        tostring(Q[1][Q[3]]),
                        tostring(checkcaller()),
                        tostring(x.Config.Enabled),
                        tostring(D.IsAiming),
                        tostring(x.Config.AimMethod == "Sil\z e\110t Aim"),
                        tostring(I()),
                        tostring(D._silentCachedPosition ~= nil)
                    ),
                    "\x72\97y\u{73}\101en",
                    2
                )
            end
            if
                X()
                or not x.Config.Enabled
                or not x.State.IsAiming
                or x.Config.AimMethod ~= "\zSil\z  en\zt \x41i\z\109"
            then
                return z.PASS
            end
            if not I() then
                return z.PASS
            end
            if not f() then
                if g._verbose then
                    g.Log(
                        "\z  R\65\z  Y\x20bail\z=\104\x69\x74\u{063}h\x61\z\110c\101",
                        "\98\z \u{061}i\zl:\u{68}c",
                        0.5
                    )
                end
                return z.PASS
            end
            local f = x.State._silentCachedPosition
            if not f then
                if g._verbose then
                    g.Log("\z RAY \98a\105\z  l\u{03D}no\u{0063}a\99h\ze", "\u{062}a\u{69}\z l\x3A\99ach\101", 0.5)
                end
                return z.PASS
            end
            local Q = z._old
            local I = { i, ... }
            if p == "\x52ayca\115\116" then
                if T(I, e.Raycast) then
                    I[3] = l(I[2], f, I[3])
                    local i = table.pack(Q(unpack(I)))
                    if g.On() then
                        local X = i[1]
                        local D, F = "\z nil", "\u{006E}il"
                        if X and X.Instance then
                            F = tostring(X.Instance.Name)
                            D = X.Instance.Parent and tostring(X.Instance.Parent.Name) or "\z \x6Eil"
                        end
                        local X = I[4]
                        local B, n = "?", "?"
                        pcall(function()
                            B = tostring(X.FilterType)
                        end)
                        pcall(function()
                            n = tostring(#X.FilterDescendantsInstances)
                        end)
                        local X = x.State._silentCachedPart
                        local x = X and (X.Parent and tostring(X.Parent.Name) or "\63") .. "\47" .. tostring(X.Name)
                            or "n\x69\x6C"
                        g.Log(
                            string.format(
                                "R\z E\x44IR \z hit\u{03D}\37\115/\37s \x66t\x3D%\115\u{020}fcoun\116=%s\u{020}targe\z t=%s",
                                D,
                                F,
                                B,
                                n,
                                x
                            ),
                            "\x72\u{065}di\114hit",
                            0.5
                        )
                    end
                    return i
                end
            elseif p == "\70\105\z nd\u{0050}artO\z \110\u{0052}ayWi\u{074}\104\u{0049}g\z \x6Eo\u{072}eL\u{69}st" then
                if T(I, e.FindPartOnRayWithIgnoreList) then
                    local i = I[2]
                    I[2] = Ray.new(i.Origin, l(i.Origin, f, i.Direction))
                    if g._verbose then
                        g.Log("RAY\u{0020}REDIR\x45C\x54\u{020}FP\79RW\73\103n\111r\x65", "red\z  i\u{0072}", 2)
                    end
                    return table.pack(Q(unpack(I)))
                end
            elseif p == "Fin\100P\97\z rtOnRayWith\zW\104i\116e\u{6C}ist" then
                if T(I, e.FindPartOnRayWithWhitelist) then
                    local i = I[2]
                    I[2] = Ray.new(i.Origin, l(i.Origin, f, i.Direction))
                    if g._verbose then
                        g.Log(
                            "RAY \82\u{045}\z D\z I\82E\67T\x20FP\79RWWh\105\u{74}el\105\z  st",
                            "\z \114e\z \100i\x72",
                            2
                        )
                    end
                    return table.pack(Q(unpack(I)))
                end
            elseif p == "F\z \u{069}nd\zPart\79\110\x52ay" or p == "find\80a\114tOnR\97\x79" then
                if T(I, e.FindPartOnRay) then
                    local i = I[2]
                    I[2] = Ray.new(i.Origin, l(i.Origin, f, i.Direction))
                    if g._verbose then
                        g.Log("R\x41\u{59} R\69\u{44}I\x52\z  \u{45}C\z\x54 F\zP\z O\zR", "\114edir", 2)
                    end
                    return table.pack(Q(unpack(I)))
                end
            end
            if g._verbose then
                g.Log(
                    "R\x41\u{59} bai\z  l\u{03D}\97\114gvalid\z\97t\z\x65 " .. tostring(p),
                    "\98a\z \x69\x6C\x3Aa\114\103s",
                    0.5
                )
            end
            return z.PASS
        end
    end,
    W9 = function(i)
        local l = i[0]
        local f = i[1]
        local Q = i[2]
        return function(i)
            local g = Q.Get(f)
            if not g then
                return
            end
            local f = g:FindFirstChild("\72um\97n\x6F\105\100Ro\u{006F}t\z  \u{0050}\x61\114\z\116")
                or g:FindFirstChild("R\x6Fot")
            if not f then
                return
            end
            local Q = l.Config.SpinSpeed * 360 * i
            f.CFrame = f.CFrame * CFrame.Angles(0, math.rad(Q), 0)
        end
    end,
    F = function(i)
        local l = i[0]
        return function(i)
            local f = l._cache[i]
            if f and f.char then
                l._resolvedSet[f.char] = nil
            end
            l._cache[i] = nil
        end
    end,
    UU = table.create,
    oZ = function(i, i, l)
        i = 45
        (l)[4] = (l[4] + 1.0)
        return i
    end,
    B0 = function(i, l, f, Q, g, p, z, T)
        while true do
        __qv_tick()
            if T == 50.0 then
                T = 105
                (g)[6.0] = p
            else
                if T == 52.0 then
                    i:k0(g, Q)
                    break
                else
                    if T ~= 105.0 then
                    else
                        T = 52
                        (g)[11.0] = l
                        continue
                    end
                end
            end
        end
        (g)[2.0] = z
        f = nil
        return T, f
    end,
    K9 = function(i)
        local l = i[1]
        local f = i[2]
        local Q = i[0]
        local g = i[3]
        return function(i, ...)
            if l.Config.AntiKickEnabled and i == Q and not checkcaller() then
                local i = getnamecallmethod()
                if i == "\75ick" or i == "\x6Bi\99\x6B" then
                    l._antiKickCount = l._antiKickCount + 1
                    f.Notify(
                        "A\zN\z\u{54}\73 \x4B\u{049}\z \u{43}K",
                        "G\x61\109e\x20\97\x74t\u{65}m\z\x70\z\116e\z d\32\x74\111 k\u{0069}c\zk\32yo\z\u{75}\u{002C} \98l\111c\z  k\u{065}d",
                        4,
                        "\83uccess"
                    )
                    return table.pack()
                end
            end
            return g.PASS
        end
    end,
    jZ = function(i, l)
        local f, Q = 3
        while true do
        __qv_tick()
            if f == 3.0 then
                Q = l[9](b, l[4])
                f = 6
            else
                if f == 45.0 then
                    return -2, Q
                else
                    if f ~= 6.0 then
                    else
                        f = i:oZ(f, l)
                        continue
                    end
                end
            end
        end
        return nil
    end,
    N9 = function(i)
        local l = i[3]
        local f = i[6]
        local Q = i[2]
        local g = i[0]
        local p = i[4]
        local z = i[5]
        local T = i[1]
        return function(i)
            if not ConflictManager.CanRun("CFra\109eWa\u{6C}k") then
                return
            end
            local I = f.Get(g)
            if not I then
                return
            end
            local f = I:FindFirstChildOfClass("H\x75m\97n\z  oid")
            local g = I:FindFirstChild("H\117m\97\110\x6F\105d\82\x6Fo\z  t\z  \x50\97rt")
                or I:FindFirstChild("Ro\111t")
            if not f or not g then
                return
            end
            local x = f.MoveDirection
            if x.Magnitude > 0 then
                if I ~= z[1][z[3]] then
                    z[1][z[3]] = I
                    T[1] = I
                    l.FilterDescendantsInstances = T
                end
                local f = i * 60
                local i = Q.Config.WalkSpeedMultiplier * f
                local f = p:Raycast(g.Position, x * i * 2, l)
                if not f then
                    g.CFrame = g.CFrame + x * i
                end
            end
        end
    end,
    bU = function(i, l, f, Q)
        if not (f >= 235.0) then
            i:zU(Q)
        else
            (Q[52])[1] = l
        end
    end,
    MU = function(i, l, f, Q, g)
        local p
        g = 56
        while true do
        __qv_tick()
            if g > 55.0 then
                Q = function()
                    local z
                    z = nil
                    local T, I, x, e
                    e, I, z, x, T = i:GU(x, e, I, f)
                    if z == -2 then
                        return T
                    else
                        if z ~= -1 then
                        else
                            return
                        end
                    end
                    local X
                    z, X = i:wU(f, I, x, e, X)
                    if z ~= -1 then
                    else
                        return
                    end
                    z, T = i:sU(X, f)
                    if z ~= -2 then
                    else
                        return T
                    end
                end
                if not not l[272] then
                    g = l[272]
                else
                    g = i:gU(l, g)
                end
                continue
            else
                if not (g < 56.0) then
                else
                    p = function(...)
                        return (...)()
                    end
                    break
                end
            end
        end
        l = Q()
        if f[28] == f[6] then
        else
            local z
            z = i:nU(f, z)
            z = i:vU(f, z)
            z = i:JU(Q, f, z)
            for z = 39, 235, 98 do
                if not (z <= 39.0) then
                    i:bU(p, z, f)
                else
                    i:FU(f)
                    continue
                end
            end
        end
        return Q, { f[54](l, f[1]) }, g
    end,
    R9 = function()
        return function(i, l)
            if #i < l.min then
                return false
            end
            for f, Q in ipairs(l.types) do
                if typeof(i[f]) ~= Q then
                    return false
                end
            end
            return true
        end
    end,
    b9 = function()
        return function(i, l, f)
            local Q = l - i
            local i = Q.Magnitude
            if i < 0.001 then
                return f
            end
            return Q.Unit * (i + 2)
        end
    end,
    sp = function(i)
        local l = i[6]
        local f = i[3]
        local Q = i[2]
        local g = i[5]
        local p = i[0]
        local z = i[1]
        local T = i[4]
        return function(i, I)
            if i ~= g then
                return f[1][f[3]](i, I)
            end
            if
                z.On()
                and (
                    I == "Hit"
                    or I == "\x68\u{069}t"
                    or I == "Tar\x67et"
                    or I == "\u{074}ar\103et"
                    or I == "Uni\116R\97\u{79}"
                )
            then
                z.Log(
                    string.format(
                        "\zID\x58 \u{072}ea\x64=%\115\32\z cc=%s\u{20}a\zim=\37\115\u{0020}si\z \x6C=%\115 c\x61ch\x65=%s",
                        tostring(I),
                        tostring(checkcaller()),
                        tostring(p.State.IsAiming),
                        tostring(p.Config.AimMethod == "\83il\101\z\u{006E}\x74\x20A\x69m"),
                        tostring(p.State._silentCachedPosition ~= nil)
                    ),
                    "i\x64\u{078}:" .. tostring(I),
                    0.5
                )
            end
            if
                T()
                or not p.Config.Enabled
                or not p.State.IsAiming
                or p.Config.AimMethod ~= "\83\105\108\x65nt \z A\zi\zm"
            then
                return f[1][f[3]](i, I)
            end
            if not Q() then
                return f[1][f[3]](i, I)
            end
            local Q = p.State._silentCachedPosition
            local g = p.State._silentCachedPart
            if not Q or not g or not g.Parent then
                return f[1][f[3]](i, I)
            end
            if I == "Hi\x74" or I == "h\z\105t" then
                z.Log("\x49\68X\32R\z EDI\82ECT H\zi\116", "\105dx\114e\z\x64\105\114", 0.3)
                return CFrame.new(Q)
            elseif I == "\84\z arget" or I == "t\u{61}\u{0072}ge\116" then
                z.Log("IDX\32\82E\zDIR\69C\84 \x54a\114ge\x74", "id\u{78}\114e\z  d\105\z \114", 0.3)
                return g
            elseif I == "\85ni\z \x74\x52a\u{79}" then
                z.Log("\u{0049}\68\z  \88 RE\zDIR\z ECT U\z\u{006E}itR\97y", "i\z  d\z x\z  \114ed\u{069}\z\x72", 0.3)
                local g = l.CurrentCamera
                local l = g and g.CFrame.Position or Vector3.zero
                return Ray.new(l, (Q - l).Unit)
            end
            return f[1][f[3]](i, I)
        end
    end,
    xZ = function(i, l, f, Q, g)
        while true do
        __qv_tick()
            if l == 32.0 then
                (f)[8] = function(...)
                    return (...)[...]
                end
                if not not g[9078] then
                    l = g[9078]
                else
                    l = -2013774149 + ((i.uU((i.LU(i.mp[3], g[27059])))) + i.mp[4] - i.mp[8] - l + i.mp[2]);
                    (g)[9078] = l
                end
                continue
            elseif l == 9.0 then
                f[11] = i.pp
                break
            else
                if l == 82.0 then
                    f[9] = Q[i.Ap]
                    f[10] = i.Cp
                    if not g[17501] then
                        l = (
                            -3932804731
                            + (
                                (
                                    i.hU(
                                        (
                                            (i.mp[2] >= i.mp[1] and i.mp[5] or i.mp[3]) + i.mp[9] <= i.mp[9] and g[9078]
                                            or i.mp[9]
                                        ) + i.mp[8]
                                    )
                                ) + g[28324]
                            )
                        );
                        (g)[17501] = l
                    else
                        l = g[17501]
                    end
                    continue
                end
            end
        end
        f[12] = Q.readi16
        f[13] = nil
        f[14] = nil
        (f)[15] = nil
        return l
    end,
    LZ = function(i, i, l)
        l = i[26911]
        return l
    end,
    W0 = function(i, l, f, Q, g)
        local p, z = 116
        while true do
        __qv_tick()
            z, l, p = i:V0(f, p, g, l, Q)
            if z == 15669 then
                break
            else
                if z ~= 25006 then
                else
                    continue
                end
            end
        end
        return l
    end,
    H0 = function(i, l, f, Q, g)
        if g ~= 215.0 then
            l = i:a0(l, f)
        else
            l = f[36]()
        end
        Q = 41
        return Q, l
    end,
    t0 = function(i) end,
    D9 = function(i)
        local l = i[0]
        local f = i[1]
        return function(i)
            if not i or not i.character or not i.character.Parent then
                return
            end
            if not i.humanoid or i.humanoid.Health <= 0 then
                return
            end
            local Q = i.character
            local i = 0
            table.clear(l.npcBuf)
            if f.Config.HeadOnly then
                local g = Q:FindFirstChild("\72ea\x64")
                if g and g:IsA("Ba\x73e\z\80\97\114\116") then
                    i = i + 1
                    l.npcBuf[i] = g
                end
            elseif f.Config.BodyOnly then
                for g, g in ipairs(Q:GetChildren()) do
                    if
                        g:IsA("B\z\u{61}\z  s\z  e\80a\114t")
                        and (
                            g.Name == "\85ppe\114\z \84\z  \111\114so"
                            or g.Name == "Low\zerT\111\114so"
                            or g.Name == "\84\z  \111\114so"
                        )
                    then
                        i = i + 1
                        l.npcBuf[i] = g
                    end
                end
            else
                for g, g in ipairs(Q:GetChildren()) do
                    if
                        g:IsA("Ba\115ePart")
                        and (
                            g.Name == "\72ead"
                            or g.Name == "U\u{70}\u{0070}er\u{0054}\111\z \114\x73\z \111"
                            or g.Name == "L\x6F\119\101r\84o\114\115o"
                            or g.Name == "To\u{0072}so"
                        )
                    then
                        i = i + 1
                        l.npcBuf[i] = g
                    end
                end
            end
            local Q = f._currentExpandSize or Vector3.new(f.Config.Size, f.Config.Size, f.Config.Size)
            for g = 1, i do
                local i = l.npcBuf[g]
                if f.IsOwnedByLocalPlayer(i) then
                    continue
                end
                f.SaveOriginalSize(i)
                pcall(f._applyExpand, i, Q)
                if i.Name == "\72ea\100" then
                    for l, l in ipairs(i:GetChildren()) do
                        if l:IsA("D\x65\z cal") or l:IsA("T\101x\116\x75\114\x65") then
                            l.Transparency = 1
                        end
                    end
                end
                if f.Config.ShowHitbox then
                    f.CreateVisualization(i)
                    f.UpdateVisualization(i)
                else
                    f.RemoveVisualization(i)
                end
            end
        end
    end,
    lU = function(i, l)
        l[52][28.0] = i.Zp.rrotate
    end,
    MZ = function(i, l, f)
        (f)[9202] = 35
            + (
                i.XU(
                    ((i.YU(f[27059])) - f[13975] >= f[17501] and f[32699] or f[25354]) + i.mp[3] + f[28324],
                    f[8908],
                    f[8908]
                )
            )
        l = 91 + ((i.uU((i.LU(l + i.mp[9] + f[13975] + i.mp[6], f[27059])))) <= f[7360] and i.mp[4] or f[7360])
        f[26911] = l
        return l
    end,
    Op = "\114e\z  a\100st\114i\z\x6Eg",
    nU = function(i, l, f)
        l[52][24.0] = i.QZ;
        (l[52])[20.0] = i.hU
        f = 108
        repeat
        __qv_tick()
            if f > 91.0 and f < 126.0 then
                f = 91
                (l[52])[27.0] = i.XU
            else
                if f < 108.0 then
                    f = 126
                    l[52][25.0] = i.Tp
                else
                    if f > 108.0 then
                        i:lU(l)
                        break
                    end
                end
            end
        until false
        (l[52])[21.0] = i.qU
        return f
    end,
    t = function(i)
        local l = i[1]
        local f = i[0]
        return function(i)
            if not l.Config.TeamCheck then
                return false
            end
            return f.IsSameTeam(i)
        end
    end,
    YZ = function(i, i, l)
        i = l[5224]
        return i
    end,
    Hp = select,
    d0 = function(i, i, l, f, Q, g, p)
        Q = p[44]() - 94339
        f = p[51](Q)
        g = nil
        l = nil
        for z = 31, 85, 54 do
            if z == 85 then
                l = p[51](Q)
            else
                if z ~= 31 then
                else
                    g = p[51](Q)
                    continue
                end
            end
        end
        i = p[51](Q)
        return f, g, l, Q, i
    end,
    ep = function(i)
        local l = i[0]
        local f = i[1]
        return function()
            if l[1][l[3]] then
                local i = f.CurrentCamera
                if i then
                    i.CFrame = l[1][l[3]]
                end
                l[1][l[3]] = nil
            end
        end
    end,
    F0 = function(i, l, f, Q, g, p)
        if p[25] then
            i:J0(p, l, f, g)
        else
            (Q)[l] = p[23][f]
        end
    end,
    J = function(i)
        local l = i[2]
        local f = i[0]
        local Q = i[3]
        local g = i[5]
        local p = i[4]
        local z = i[1]
        return function(i)
            if not i then
                return nil
            end
            local T = f:GetPlayerFromCharacter(i)
            if T then
                return T
            end
            local T = p._resolvedSet[i]
            if T and T.Parent then
                return T
            end
            for T, T in ipairs(f:GetPlayers()) do
                if T.Name == i.Name then
                    local f = p.Get(T)
                    if f == i then
                        return T
                    end
                end
            end
            if Q[1][Q[3]] and i.Name == z[1][z[3]] then
                local f = l()
                if f == i then
                    return g
                end
            end
            return nil
        end
    end,
    s0 = function(i, l, f, Q, g, p, z, T, I, x, e, X, D, F)
        local B
        if Q <= 67.0 then
            if Q <= 31.0 then
                Q = 114
                f = g[45]()
                return e, Q, x, T, 56217, X, f, F, l, z, p
            else
                B, z, e, X, Q = i:w0(e, p, z, Q, g, X)
                if B == 11927 then
                    return e, Q, x, T, 56217, X, f, F, l, z, p
                end
            end
        elseif Q > 109.0 then
            if Q == 114.0 then
                F = f % 8
                Q = 41
                return e, Q, x, T, 56217, X, f, F, l, z, p
            else
                p, Q = i:f0(p, g, Q)
                return e, Q, x, T, 56217, X, f, F, l, z, p
            end
        else
            if Q == 70.0 then
                T = (f - F) / 8
                Q = 109
            else
                l, x = i:x0(p, X, x, I, l, e, D, z)
                return e, Q, x, T, 4132, X, f, F, l, z, p
            end
        end
        return e, Q, x, T, nil, X, f, F, l, z, p
    end,
    dp = function(i)
        local l = i[1]
        local f = i[0]
        return function()
            if not l.Config.CustomWalkSpeed or l.Config.SpeedhackMethod ~= "\x57\z  \97l\u{6B}sp\z  e\x65d" then
                return
            end
            f()
        end
    end,
    o = function(i)
        local l = i[0]
        local f = i[1]
        return function(i)
            if not f.NPCDetection then
                return nil
            end
            local f = l.GetNPCs()
            return f[i]
        end
    end,
    L = function(i)
        local l = i[3]
        local f = i[0]
        local Q = i[9]
        local g = i[1]
        local p = i[8]
        local z = i[11]
        local T = i[7]
        local I = i[4]
        local x = i[6]
        local e = i[10]
        local X = i[5]
        local D = i[12]
        local F = i[2]
        return function(i)
            if g._blacklist[i] then
                return false
            end
            if not i or not i.Parent then
                return false
            end
            if not i:IsA("M\u{006F}\100\z \101\z l") then
                g._AddBlacklist(i)
                return false
            end
            local B = X:GetPlayerFromCharacter(i)
            if B then
                g._AddBlacklist(i)
                return false
            end
            local X = g._scanLocalChar
            if not X or os.clock() - g._scanLocalCharTime > 0.5 then
                X = x.Get(D)
                g._scanLocalChar = X
                g._scanLocalCharTime = os.clock()
            end
            if i == X then
                return false
            end
            if g._scanPlayerChars then
                local X = i.Parent
                while X and X ~= e do
                __qv_tick()
                    if g._scanPlayerChars[X] then
                        g._AddBlacklist(i)
                        return false
                    end
                    X = X.Parent
                end
            end
            if I[1][I[3]] and i:IsDescendantOf(I[1][I[3]]) then
                g._AddBlacklist(i)
                return false
            end
            if game.GameId == 1054526971 and f(i) then
                g._AddBlacklist(i)
                return false
            end
            do
                local f = i.Parent
                while f and f ~= e do
                __qv_tick()
                    local I = p(f)
                    for p, p in ipairs(z) do
                        if string.find(I, p, 1, true) then
                            g._AddBlacklist(i)
                            return false
                        end
                    end
                    f = f.Parent
                end
            end
            if x.IsResolvedPlayerChar(i) then
                return false
            end
            if T[i.Name] then
                g._AddBlacklist(i)
                return false
            end
            if Q[1][Q[3]][i.Name] then
                return false
            end
            local f = string.lower(i.Name)
            for Q, Q in ipairs(F) do
                if string.find(f, Q, 1, true) then
                    g._AddBlacklist(i)
                    return false
                end
            end
            local f = i:FindFirstChildOfClass("H\117\z m\u{61}\u{6E}oid")
            if not f then
                g._AddBlacklist(i)
                return false
            end
            local Q = f.Health
            local p = f.MaxHealth
            if not Q or not p then
                return false
            end
            if Q < 0.01 then
                return false
            end
            if p <= 0 or p > 10000000 then
                g._AddBlacklist(i)
                return false
            end
            if
                game.GameId == 1054526971
                and (i.Name == l[1][l[3]] or i.Name == "\z\77a\108\101" or i.Name == "\zF\z  e\z  m\97le")
                and not i:FindFirstChild("R\u{6F}\x6Ft")
            then
                return false
            end
            local l = i:FindFirstChild("\u{048}u\109ano\x69dRo\x6FtPa\z r\116")
                or i:FindFirstChild("R\u{06F}ot")
                or i:FindFirstChild("\84or\u{73}\111")
                or i:FindFirstChild("\85\u{070}\z  perT\111r\115o")
                or i:FindFirstChild("\u{004C}owe\z  r\x54\x6F\114s\u{6F}")
            if not l then
                local f, Q = pcall(function()
                    return i.PrimaryPart
                end)
                if f and Q then
                    l = Q
                end
            end
            if not l or not l:IsA("B\u{061}\u{0073}e\80\u{61}\z\x72t") then
                return false
            end
            local l = i:FindFirstChild("H\101\97d")
            if not l then
                for f, f in ipairs(i:GetChildren()) do
                    if f:IsA("M\u{006F}del") and f.Name == "H\u{065}a\100" then
                        l = f:FindFirstChildOfClass("\66a\z\115\x65\z  P\z\97\114\x74")
                        break
                    end
                end
            end
            if not l or not l:IsA("\x42\97\115\101\80art") then
                return false
            end
            local l = 0
            for f, f in ipairs(i:GetChildren()) do
                if f:IsA("\z  \66a\u{073}\x65\80a\114t") then
                    l = l + 1
                    if l >= 2 then
                        break
                    end
                end
            end
            if l < 2 then
                return false
            end
            if not i:IsDescendantOf(e) then
                return false
            end
            return true
        end
    end,
    C0 = function(i, l, f, Q, g)
        if f > 88.0 then
            local p = 86
            repeat
            __qv_tick()
                if p < 86.0 then
                    break
                else
                    p = 61
                    if not (f <= 95.0) then
                        Q = true
                    else
                        Q = i:A0(g, Q)
                    end
                end
            until false
        else
            Q = i.iZ
        end
        l = 53
        return Q, l
    end,
    LU = bit32.lshift,
    ZZ = function(i, i, l, f)
        (f)[40], l = 22, f[38]
        i = 55
        return i, l
    end,
    HZ = function(i, i)
        return i
    end,
    P = function(i)
        local l = i[1]
        local f = i[0]
        local Q = i[2]
        return function(i, g, p)
            if p then
                return Q.Config.FriendColor
            end
            if l.Config.UseTeamColors then
                local Q = f.GetTeamColor(i)
                if Q then
                    return Q
                end
            end
            return l.IsVisible(g, i) and l.Config.VisibleColor or l.Config.HiddenColor
        end
    end,
    e = function(i)
        local l = i[0]
        local f = i[1]
        return function(i)
            local Q = i:FindFirstChild("\u{06C}\z\u{0065}\97de\x72st\u{061}ts")
            if not Q then
                return nil
            end
            for i, i in ipairs(l) do
                local l = Q:FindFirstChild(i)
                if l and l:IsA("\86a\108ueB\u{061}\u{073}e") then
                    local i = tostring(l.Value)
                    if i ~= "" and i ~= "0" then
                        return { id = i, name = i, color = f(i) }
                    end
                end
            end
            return nil
        end
    end,
    m0 = function(i, i, l, f)
        f = 49
        (l)[4] = i[44]()
        return f
    end,
    J0 = function(i, l, f, Q, g)
        local p, z, T
        for I = 69, 214, 114 do
            z, p, T = i:R0(z, l, I, Q, T)
            if p ~= 48581 then
            else
                break
            end
        end
        (z)[T + 1.0] = g
        g = 4
        while true do
        __qv_tick()
            if g == 19.0 then
                (z)[T + 3.0] = 1.0
                break
            else
                (z)[T + 2.0] = f
                g = 19
                continue
            end
        end
    end,
    EU = function(i, i, l)
        i = l[39]()
        return i
    end,
    C9 = function(i)
        local l = i[0]
        return function()
            local i = l.GetAverageFPS()
            if i < 20 then
                l.SkeletonOverride = false
                l.ESPIntervalOverride = 0.05
                l.VisCacheTTLOverride = 0.5
            elseif i < 30 then
                l.SkeletonOverride = false
                l.ESPIntervalOverride = 0.03333333333333333
                l.VisCacheTTLOverride = 0.3
            elseif i < 45 then
                l.SkeletonOverride = false
                l.ESPIntervalOverride = 0.016666666666666666
                l.VisCacheTTLOverride = 0.2
            else
                l.SkeletonOverride = nil
                l.ESPIntervalOverride = nil
                l.VisCacheTTLOverride = nil
            end
        end
    end,
    qZ = function(i, l, f, Q, g)
        for p = 0.0, 255.0 do
            l[30][p] = f(p)
        end
        if not g[22211] then
            Q = 16 + (i.jU((i.mU((i.LU(g[28324], g[7360])) - g[28324] + g[29150], g[29150])) + i.mp[5]));
            (g)[22211] = Q
        else
            Q = g[22211]
        end
        return Q
    end,
    Gp = function(i)
        local l = i[2]
        local f = i[0]
        local Q = i[1]
        return function()
            if f.Config.LongNeck and f.Config.LongNeckHeight > 0 then
                local i = l.CurrentCamera
                if i then
                    Q[1][Q[3]] = i.CFrame
                    i.CFrame = Q[1][Q[3]] + Vector3.new(0, f.Config.LongNeckHeight, 0)
                end
            end
        end
    end,
    uU = bit32.countrz,
    n9 = function(i)
        local l = i[2]
        local f = i[1]
        local Q = i[3]
        local g = i[0]
        return function(i, p)
            if not i then
                return nil
            end
            local z = p or g.GetAimPart(i)
            if not z then
                return nil
            end
            local p = z.Position
            local z = Q.Get(i)
            if z then
                local T = z:FindFirstChild("Hum\u{061}\110o\u{069}\u{0064}\u{052}oot\u{0050}\97\114\116")
                    or z:FindFirstChild("\zR\zoot")
                if T then
                    local I
                    if g.Config.PredictionEnabled or g.Config.BulletDropEnabled then
                        local x = Q.Get(l)
                        I = x
                            and (
                                x:FindFirstChild("H\z  u\z ma\x6E\u{6F}\105dR\u{06F}ot\80\97r\u{0074}")
                                or x:FindFirstChild("Roo\116")
                            )
                    end
                    if g.Config.PredictionEnabled then
                        local l = g.ResolveVelocity(T, i)
                        if l and l.Magnitude > 0.1 then
                            local Q = g.Config.PredictionAmount
                            local x = i or T
                            local i = g.State._resolverHistory[x]
                            if i and i.count >= 2 and i._smoothedVelXZ then
                                local x = i._smoothedVelXZ
                                l = Vector3.new(l.X * 0.7 + x.X * 0.3, l.Y, l.Z * 0.7 + x.Z * 0.3)
                            end
                            local i = Vector3.new(l.X, 0, l.Z).Magnitude
                            local x = math.clamp(i / 20, 0.3, 1)
                            Q = Q * x
                            if g.Config.PredictionDistanceScale and I then
                                local i = (T.Position - I.Position).Magnitude
                                local x = g.Config.PredictionScaleIntensity
                                local e = math.max(i - 5, 0)
                                local i = e / 45
                                local e = math.pow(math.min(i, 4), x)
                                Q = Q * e
                            end
                            p = p + Vector3.new(l.X * Q, 0, l.Z * Q)
                            local i = false
                            local x = z:FindFirstChildOfClass("\72uman\111\u{69}\u{0064}")
                            if x then
                                local z, e = pcall(function()
                                    return x:GetState()
                                end)
                                if z then
                                    i = (e == Enum.HumanoidStateType.Jumping or e == Enum.HumanoidStateType.Freefall)
                                end
                            end
                            if i then
                                local i = f.Gravity
                                local f = Q
                                p = p + Vector3.new(0, l.Y * f - 0.5 * i * f * f, 0)
                            else
                                p = p + Vector3.new(0, l.Y * Q, 0)
                            end
                        end
                    end
                    if g.Config.BulletDropEnabled and I then
                        local i = (T.Position - I.Position).Magnitude
                        local l = g.Config.BulletDropStrength
                        local f = l * (i / 100) * (i / 100) * 5
                        p = p + Vector3.new(0, f, 0)
                    end
                end
            end
            return p
        end
    end,
    U0 = function(i, l, f, Q, g)
        local p
        g[51] = nil
        (g)[52] = nil
        Q = 93
        repeat
        __qv_tick()
            if Q == 93.0 then
                g[50] = function()
                    local z, T
                    for I = 7, 323, 103 do
                        if I == 213 then
                            (g[22])(T, 0.0, b, g[4], z)
                            g[4] = g[4] + z
                            continue
                        elseif I == 316 then
                            return T
                        else
                            if I == 110 then
                                T = g[7](z)
                                continue
                            else
                                if I == 7 then
                                    z = g[44]()
                                end
                            end
                        end
                    end
                end
                if not f[14876] then
                    (f)[3787] = -4294967206
                        + (
                            i.hU(
                                (
                                    (i.mp[2] - f[17501] - f[3398] == f[30433] and i.mp[9] or i.mp[4]) == f[9078]
                                        and f[26911]
                                    or f[12197]
                                )
                                            >= f[22211]
                                        and f[22211]
                                    or f[26481]
                            )
                        )
                    f[5550] = 63 + (i.jU((i.mU((i.XU(f[9202] + f[31256], f[25354])), f[27059])) - i.mp[9] - f[31256]))
                    Q = (
                        23
                        + (
                            ((i.uU(i.mp[5])) + f[7360] < f[1005] and f[27059] or f[9202]) + i.mp[4] + f[26481]
                                    ~= f[25354]
                                and f[26481]
                            or f[9078]
                        )
                    );
                    (f)[14876] = Q
                else
                    Q = i:IZ(f, Q)
                end
            else
                if Q == 24.0 then
                    g[51] = i.UU;
                    (g)[52] = {}
                    break
                end
            end
        until false
        (g)[53] = nil
        (g)[54] = nil
        Q = 121
        repeat
        __qv_tick()
            p, Q = i:NZ(Q, f, g)
            if p ~= 21367 then
            else
                break
            end
        until false
        g[55] = function()
            local f, p, z, T, I, x
            z, T, I, p, x = i:d0(x, I, z, p, T, g)
            local e, X, D, F, B
            D, B, e, X, F = i:r0(g, D, F, B, e, p, X)
            local n
            B, n = i:B0(x, n, X, e, T, F, B)
            for L = 30, 445, 116 do
                f, n = i:q0(X, g, F, p, L, n, T, D, e, I, z, x)
                if f == 34497 then
                    continue
                else
                    if f == 6762 then
                        break
                    end
                end
            end
            x = nil
            B = 53
            repeat
            __qv_tick()
                if B > 16.0 then
                    x, B = i:u0(n, g, B, x)
                else
                    e[5] = x
                    break
                end
            until false
            for f = 1.0, n, 1 do
                i:Y0(f, g, x)
            end
            B = 26
            repeat
            __qv_tick()
                if B > 26.0 then
                    (e)[7] = g[44]()
                    break
                else
                    if not (B < 49.0) then
                    else
                        B = i:m0(g, e, B)
                        continue
                    end
                end
            until false
            return e
        end
        l = nil
        return Q, l
    end,
    mp = { 6930, 2991151390, 3279921920, 3283407065, 339501051, 1966283120, 327070946, 4260784218, 396345696 },
    T0 = function(i) end,
    fZ = function(i, l, f, Q)
        (f)[4] = 0.0
        (f)[5] = i.Zp.lshift;
        (f)[6] = 4.294967296E9
        f[7] = l[i.Kp];
        (f)[8] = nil
        f[9] = nil
        f[10] = nil
        f[11] = nil
        Q = 32
        return Q
    end,
    zp = function(i)
        local l = i[5]
        local f = i[3]
        local Q = i[0]
        local g = i[1]
        local p = i[2]
        local z = i[4]
        return function()
            if not p.Config.NoFallDamage then
                if Q[1][Q[3]] then
                    Q[1][Q[3]]:Disconnect()
                end
                p.Connections["\u{4E}\70\68_R\83\95" .. g] = nil
                return
            end
            if not f or not f.Parent then
                if Q[1][Q[3]] then
                    Q[1][Q[3]]:Disconnect()
                end
                p.Connections["N\70D\u{05F}R\83\95" .. g] = nil
                return
            end
            if z[1][z[3]] then
                f.AssemblyLinearVelocity = l[1][l[3]]
                z[1][z[3]] = false
            end
        end
    end,
    G9 = function(i)
        local l = i[1]
        local f = i[2]
        local Q = i[5]
        local g = i[3]
        local p = i[4]
        local z = i[0]
        return function(i)
            if not i then
                return nil
            end
            local T = f.Get(i)
            if not T then
                return nil
            end
            local i = l.Config.AimParts
            if i and #i > 0 then
                local f = p(i)
                if #f == 1 then
                    local i = T:FindFirstChild(f[1])
                    if i and i:IsA("\z  \x42\z  \u{0061}sePar\z t") then
                        return i
                    end
                elseif #f > 1 then
                    local i = g.CurrentCamera
                    local g = l.GetScreenCenter()
                    local l, p = nil, math.huge
                    for I, I in ipairs(f) do
                        local f = T:FindFirstChild(I)
                        if f and f:IsA("B\zasePa\u{0072}t") then
                            local I, x = i:WorldToViewportPoint(f.Position)
                            if x then
                                local i = (Vector2.new(I.X, I.Y) - g).Magnitude
                                if i < p then
                                    p = i
                                    l = f
                                end
                            elseif not l then
                                l = f
                            end
                        end
                    end
                    if l then
                        return l
                    end
                end
            end
            for i, i in ipairs(Q[1][Q[3]]) do
                local l = T:FindFirstChild(i)
                if l and l:IsA("B\u{61}s\101P\97\zr\z \u{0074}") then
                    return l
                end
            end
            local i = z[T]
            local l = os.clock()
            if i and l - i.time < 0.5 then
                if i.part and i.part.Parent then
                    return i.part
                end
            end
            local i = nil
            for f, f in ipairs(T:GetDescendants()) do
                if f:IsA("\x42\u{0061}\u{73}\x65Part") and f.Transparency < 1 then
                    i = f
                    break
                end
            end
            if not i and T.PrimaryPart then
                i = T.PrimaryPart
            end
            z[T] = { part = i, time = l }
            return i
        end
    end,
    V = function(i)
        local l = i[1]
        local f = i[0]
        return function(i, Q)
            if not i or not i.rootPart then
                return false
            end
            local g = i.rootPart.Position
            local p = i.head and i.head.Parent and i.head.Position or g + f.HeadFallback
            local i = p + f.TopOffset
            local p = g - f.BotOffset
            local f, g = l[1][l[3]]:WorldToViewportPoint(i)
            local i, z = l[1][l[3]]:WorldToViewportPoint(p)
            if not g and not z then
                return false
            end
            local l, g = f.X, f.Y
            local f, p = i.X, i.Y
            local i = math.abs(p - g)
            local z = i * 0.5
            Q.PosX = l - z * 0.5
            Q.PosY = g
            Q.SizeX = z
            Q.SizeY = i
            Q.TopX = l
            Q.TopY = g
            Q.BotX = f
            Q.BotY = p
            Q.CenterX = (l + f) * 0.5
            Q.CenterY = (g + p) * 0.5
            return true
        end
    end,
    j = function(i)
        local l = i[0]
        local f = i[1]
        return function(i)
            if not f.NPCDetection then
                return false
            end
            local f = l.GetNPCs()
            return f[i] ~= nil
        end
    end,
    mU = bit32.lrotate,
    N0 = function(i, l, f, Q)
        local g
        for p = 121, 183, 62 do
            if p == 121 then
                if Q > 33.0 then
                    local z = 89
                    repeat
                    __qv_tick()
                        if z < 100.0 then
                            f, g, z = i:I0(f, Q, l, z)
                            if g == 62488 then
                                continue
                            else
                                if g == -1 then
                                    return -1, f
                                end
                            end
                        else
                            if z > 89.0 then
                                i:P0()
                                break
                            end
                        end
                    until false
                else
                    f = l[37]()
                end
            else
                if p ~= 183 then
                else
                end
            end
        end
        return nil, f
    end,
    f = function(i)
        local l = i[2]
        local f = i[0]
        local Q = i[1]
        return function(i)
            local g = l.CharResolver or CharResolver
            local l = g and g.Get and g.Get(i) or i.Character
            if not l or not l.Parent then
                return nil
            end
            for i, i in ipairs(f) do
                local f = l:FindFirstChild(i)
                if f then
                    if f:IsA("Str\u{69}ngV\u{61}l\117e") and f.Value ~= "" then
                        return { id = f.Value, name = f.Value, color = Q(f.Value) }
                    elseif f:IsA("IntV\z alue") or f:IsA("Num\zbe\114\86\97\z\u{6C}\z \x75e") then
                        local l = tostring(f.Value)
                        return { id = f.Value, name = i .. "\x20" .. l, color = Q(l) }
                    elseif f:IsA("\x42\z oolVal\117e") then
                        local l = f.Value and i or "\78ot\u{0020}" .. i
                        return { id = f.Value, name = l, color = Q(l) }
                    end
                end
            end
            return nil
        end
    end,
    L9 = function(i)
        local l = i[4]
        local f = i[2]
        local Q = i[1]
        local g = i[3]
        local p = i[0]
        return function(i)
            if not i or i == g then
                return false
            end
            if not Q.IsAliveUniversal(i) then
                return false
            end
            if p.IsFriend(i) then
                return false
            end
            if f.Config.TeamCheck and Q.IsSameTeam(i) then
                return false
            end
            local Q = l.Get(g)
            if Q then
                local g = Q:FindFirstChild("Hum\97\x6E\x6F\105d\u{52}\zoo\116\u{50}\97r\u{074}")
                    or Q:FindFirstChild("\zR\111\111\116")
                local Q = l.Get(i)
                local i = Q
                    and (
                        Q:FindFirstChild("\72u\u{06D}\97n\111i\x64\z  \x52ootP\97rt")
                        or Q:FindFirstChild("R\z o\u{006F}\116")
                        or Q:FindFirstChild("T\u{06F}rs\111")
                    )
                if g and i then
                    local l = (g.Position - i.Position).Magnitude
                    if l > f.Config.MaxDistance then
                        return false
                    end
                end
            end
            return true
        end
    end,
    eZ = function(i, l)
        (l)[2] = i.Sp
    end,
    hZ = function(i, l, f, Q)
        l = 10
        while true do
        __qv_tick()
            if l < 97.0 then
                l = i:cZ(Q, f, l)
                continue
            else
                if not (l > 10.0) then
                else
                    f[30] = {}
                    break
                end
            end
        end
        f[31] = function(g, p, z)
            g = g or 1.0
            z = (z or #p)
            if not ((z - g + 1.0) > 7997.0) then
                return f[2](p, g, z)
            else
                return f[28](g, z, p)
            end
        end
        f[32] = nil
        (f)[33] = nil
        f[34] = nil
        l = 4
        while true do
        __qv_tick()
            if l == 19.0 then
                (f)[33] = i.Pp
                if not not Q[23540] then
                    l = Q[23540]
                else
                    l = 86
                        + (
                            i.cU(
                                (i.qU((i.jU(Q[9078] - i.mp[7] <= Q[8908] and i.mp[9] or Q[12969])), Q[29150]))
                                    - Q[29150],
                                Q[17501]
                            )
                        );
                    (Q)[23540] = l
                end
                continue
            elseif l == 86.0 then
                (f)[34] = i.Np
                break
            else
                if l ~= 4.0 then
                else
                    (f)[32] = 9007199254740992
                    if not not Q[12969] then
                        l = Q[12969]
                    else
                        l = -2034403690
                            + ((i.cU((i.cU(Q[30433] - Q[30433] - i.mp[7], Q[29150])) + i.mp[4], Q[25354])) - Q[32699])
                        Q[12969] = l
                    end
                    continue
                end
            end
        end
        return l
    end,
    u0 = function(i, i, l, f, Q)
        Q = l[51](i)
        f = 16
        return Q, f
    end,
    r0 = function(i, l, f, Q, g, p, z, T)
        local I
        p = nil
        T = nil
        f = nil
        Q = nil
        g = 65
        repeat
        __qv_tick()
            T, I, p, Q, f, g = i:E0(f, p, Q, z, g, l, T)
            if I == 62578 then
                break
            end
        until false
        g = 50
        return f, g, p, T, Q
    end,
    SZ = function(i, i, l)
        l = 27
        i = 1.0
        return i, l
    end,
    CZ = function(i, i, l, f, Q)
        l = Q[36]()
        f += ((l > 127.0 and l - 128.0 or l) * i)
        return l, f
    end,
    f9 = function(i)
        local l = i[0]
        return function(i)
            return l.IsAliveUniversal(i)
        end
    end,
    g9 = function(i)
        local l = i[14]
        local f = i[12]
        local Q = i[5]
        local g = i[2]
        local p = i[11]
        local z = i[4]
        local T = i[1]
        local I = i[13]
        local x = i[6]
        local e = i[3]
        local X = i[10]
        local D = i[9]
        local F = i[7]
        local B = i[0]
        local n = i[8]
        return function()
            local i = os.clock()
            if i - g[1][g[3]] < 0.03333333333333333 then
                local L = x[1][x[3]]
                if L then
                    local v = type(L) == "tab\108\x65" and L._isNPC
                    if v then
                        local v = L._npcData
                        if not (v and v.humanoid and v.humanoid.Health > 0 and v.rootPart and v.rootPart.Parent) then
                            x[1][x[3]] = nil
                        end
                    else
                        if not L.Parent then
                            x[1][x[3]] = nil
                        end
                    end
                end
                return x[1][x[3]]
            end
            local L = nil
            local v = math.huge
            local S = Q.CurrentCamera
            local Q = z.Get(X)
            if not Q then
                if game.GameId ~= 1054526971 or not S then
                    x[1][x[3]] = nil
                    g[1][g[3]] = i
                    return nil
                end
            end
            local M = Q
                and (
                    Q:FindFirstChild("\z Hu\x6D\97\z no\105d\u{52}o\z  \111\x74Par\116")
                    or Q:FindFirstChild("Ro\111t")
                    or Q:FindFirstChild("Tor\x73o")
                )
            if not M then
                if game.GameId ~= 1054526971 or not S then
                    x[1][x[3]] = nil
                    g[1][g[3]] = i
                    return nil
                end
            end
            local Q = M and M.Position or S.CFrame.Position
            local M = B.Config.WallCheck
            local C = B.Config.TeamCheck
            local y = B.Config.ForcefieldCheck
            local w = B.Config.FOV360 and B.Config.AimMethod == "S\105le\110t\32\65\105\u{6D}"
            local U = w and math.huge or B.Config.FOV
            local J = B.Config.AimPriority
            local K = B.Config.AimParts
            local H = B.GetScreenCenter()
            local N = S and S.CFrame.Position or Q
            if not F.NPCOnly then
                for W, W in ipairs(D:GetPlayers()) do
                    if W == X then
                        continue
                    end
                    local X = W.Character
                    if not X or not X.Parent then
                        X = z.Get(W)
                    end
                    if not X or not X.Parent then
                        continue
                    end
                    local z = X:FindFirstChildOfClass("\x48\117\x6D\x61\110o\105\100")
                    if not z or z.Health <= 0 then
                        continue
                    end
                    if B.IsRespawnGraced(X) then
                        continue
                    end
                    if f.IsFriend(W) then
                        continue
                    end
                    if C and l.IsSameTeam(W) then
                        continue
                    end
                    if y and X:FindFirstChildOfClass("ForceF\105\101\108\100") then
                        continue
                    end
                    local l
                    if K and #K > 0 then
                        if #K == 1 then
                            local f = X:FindFirstChild(K[1])
                            if f and f:IsA("\66ase\x50\97rt") then
                                l = f
                            end
                        else
                            local f = math.huge
                            for D, D in ipairs(K) do
                                local C = X:FindFirstChild(D)
                                if C and C:IsA("\z  B\z a\115\101Part") then
                                    local D, y = S:WorldToViewportPoint(C.Position)
                                    if y then
                                        local y = (Vector2.new(D.X, D.Y) - H).Magnitude
                                        if y < f then
                                            f = y
                                            l = C
                                        end
                                    elseif not l then
                                        l = C
                                    end
                                end
                            end
                        end
                    end
                    if not l then
                        for f, f in ipairs(I[1][I[3]]) do
                            local I = X:FindFirstChild(f)
                            if I and I:IsA("\z Bas\101\z P\x61\x72t") then
                                l = I
                                break
                            end
                        end
                    end
                    if not l then
                        continue
                    end
                    local f, I = S:WorldToViewportPoint(l.Position)
                    local D
                    if I then
                        D = (Vector2.new(f.X, f.Y) - H).Magnitude
                    elseif w then
                        local f = l.Position - N
                        if f.Magnitude > 0 then
                            local I = math.deg(math.acos(math.clamp(S.CFrame.LookVector:Dot(f.Unit), -1.0, 1)))
                            D = 10000 + I
                        else
                            D = math.huge
                        end
                    else
                        continue
                    end
                    if D > U then
                        continue
                    end
                    local f = (Q - l.Position).Magnitude
                    if f > B.Config.MaxDistance then
                        continue
                    end
                    if M then
                        local I = l.Position - N
                        local l = B.GuardedRaycast(N, I, n)
                        if l and not l.Instance:IsDescendantOf(X) then
                            continue
                        end
                    end
                    local l = 0
                    if J == "F\79\u{056}" then
                        l = D
                    elseif J == "D\z\x69\x73t\97n\zce" then
                        l = f
                    elseif J == "\z\u{048}P" then
                        l = z.Health
                    elseif J == "Inte\u{06C}ligent" then
                        local I = D / math.max(U, 1)
                        local X = f / math.max(B.Config.MaxDistance, 1)
                        local f = z.Health / math.max(z.MaxHealth, 1)
                        l = I * 0.5 + X * 0.3 + f * 0.2
                    end
                    if l < v then
                        v = l
                        L = W
                    end
                end
            end
            if F.NPCDetection or game.GameId == 1054526971 then
                local l
                if game.GameId == 1054526971 then
                    if F.NPCDetection then
                        l = T._brm5MergedCache
                        table.clear(l)
                        for f, z in pairs(T.GetBRM5PlayerRigs()) do
                            l[f] = z
                        end
                        for f, z in pairs(p.GetNPCs()) do
                            if not l[f] and not T._IsBRM5LocalModel(f) then
                                l[f] = z
                            end
                        end
                    else
                        l = T.GetBRM5PlayerRigs()
                    end
                else
                    l = p.GetNPCs()
                end
                for f, p in pairs(l) do
                    if
                        p
                        and p.rootPart
                        and p.rootPart.Parent
                        and p.humanoid
                        and p.humanoid.Health > 0
                        and not (p._isBRM5Player == true and p._brm5AimSafe == false)
                    then
                        local l = B.GetNPCAimPart(p)
                        if not l or not l:IsA("B\97seP\z \x61\114t") then
                            l = p.rootPart
                        end
                        local z, T = S:WorldToViewportPoint(l.Position)
                        local I
                        if T then
                            I = (Vector2.new(z.X, z.Y) - H).Magnitude
                        elseif w then
                            local z = l.Position - N
                            if z.Magnitude > 0 then
                                local T = math.deg(math.acos(math.clamp(S.CFrame.LookVector:Dot(z.Unit), -1.0, 1)))
                                I = 10000 + T
                            else
                                I = math.huge
                            end
                        else
                            continue
                        end
                        if I > U then
                            continue
                        end
                        local z = (Q - l.Position).Magnitude
                        if z > B.Config.MaxDistance then
                            continue
                        end
                        if M then
                            local Q = l.Position - N
                            local l = B.GuardedRaycast(N, Q, n)
                            if l and not l.Instance:IsDescendantOf(p.character) then
                                continue
                            end
                        end
                        local l = 0
                        if J == "FO\86" then
                            l = I
                        elseif J == "\68\105\u{73}\z  \116a\x6E\99\x65" then
                            l = z
                        elseif J == "HP" then
                            l = p.humanoid.Health
                        elseif J == "I\u{6E}t\101lli\103\101\x6E\116" then
                            local Q = I / math.max(U, 1)
                            local T = z / math.max(B.Config.MaxDistance, 1)
                            local z = p.humanoid.Health / math.max(p.humanoid.MaxHealth, 1)
                            l = Q * 0.5 + T * 0.3 + z * 0.2
                        end
                        if l < v then
                            v = l
                            e._model = f
                            e._npcData = p
                            e._isBRM5Player = p._isBRM5Player == true
                            e.Name = p.name
                            e.DisplayName = p.name
                            e.Character = p.character
                            L = e
                        end
                    end
                end
            end
            x[1][x[3]] = L
            g[1][g[3]] = i
            if L == e then
                L = {
                    _isNPC = true,
                    _isBRM5Player = e._isBRM5Player == true,
                    _model = e._model,
                    _npcData = e._npcData,
                    Name = e.Name,
                    DisplayName = e.DisplayName,
                    Character = e.Character,
                    UserId = 0,
                }
                x[1][x[3]] = L
            end
            return L
        end
    end,
    gZ = function(i, l, f, Q)
        Q[16] = i.Tp
        if not not l[30433] then
            f = l[30433]
        else
            f = -4294932817
                + (
                    i.qU(
                        (l[9078] - i.mp[3] - i.mp[1] - l[13975] ~= l[17501] and i.mp[5] or i.mp[1]) >= l[25354] and i.mp[2]
                            or f,
                        i.mp[8]
                    )
                )
            l[30433] = f
        end
        return f
    end,
    kZ = string.unpack,
    iU = function(i, i)
        i[36] = 26
    end,
    q9 = function(i)
        local l = i[0]
        return function(i)
            if l.IsGuiBlocking() then
                l.State.CurrentTarget = nil
                l.State.PendingFire = false
                return
            end
            if l.State.PendingFire then
                if i >= l.State.ScheduledFireTime then
                    local f = l.GetTargetUnderCursor()
                    if f then
                        l.Fire()
                        l.State.PendingFire = false
                        l.State._sustained = true
                    else
                        l.State.PendingFire = false
                        l.State.CurrentTarget = nil
                        l.State._sustained = false
                    end
                end
                return
            end
            if l.State._sustained and l.State.CurrentTarget then
                local f = math.clamp(l.Config.FireRate, 1, 20)
                local Q = 1 / f
                if i - l.State.LastFireTime >= Q then
                    local f = l.GetTargetUnderCursor()
                    if f then
                        l.Fire()
                    else
                        l.State.CurrentTarget = nil
                        l.State._sustained = false
                    end
                end
                return
            end
            local f = l.GetTargetUnderCursor()
            if f then
                if l.State.CurrentTarget ~= f then
                    l.State.CurrentTarget = f
                    l.State.PendingFire = true
                    l.State._sustained = false
                    l.State.ScheduledFireTime = i + l.GetRandomDelay()
                end
            else
                l.State.CurrentTarget = nil
                l.State.PendingFire = false
                l.State._sustained = false
            end
        end
    end,
    Wp = string.char,
    BZ = unpack,
    Ip = nil,
    pp = getfenv,
    A0 = function(i, i, l)
        l = i[47]()
        return l
    end,
    V0 = function(i, l, f, Q, g, p)
        if f == 116.0 then
            f = 67
            if Q == l[36] then
            else
                if p == 251.0 then
                    g = l[40]()
                else
                    g = l[50]()
                end
            end
            return 25006, g, f
        else
            if f == 67.0 then
                i:T0()
                return 15669, g, f
            end
        end
        return nil, g, f
    end,
    bZ = function(i, l, f, Q, g)
        local p
        l[22] = g.copy;
        (l)[23] = nil
        l[24] = nil
        l[25] = nil
        Q = 52
        repeat
        __qv_tick()
            if Q > 3.0 then
                p, Q = i:JZ(f, l, Q)
                if p ~= 64277 then
                else
                    break
                end
            else
                Q = i:zZ(Q, f, g, l)
            end
        until false
        l[26] = nil
        (l)[27] = i.Zp.band
        l[28] = function(i, f, g)
            if l[1] ~= l[21] then
                if l[21] == l[8] then
                    return
                else
                    if i > f then
                        return
                    end
                end
            end
            local p = (f - i + 1.0)
            if p >= 8.0 then
                return g[i],
                    g[i + 1.0],
                    g[i + 2.0],
                    g[i + 3.0],
                    g[i + 4.0],
                    g[i + 5.0],
                    g[i + 6.0],
                    g[i + 7.0],
                    l[28](i + 8.0, f, g)
            elseif p >= 7.0 then
                return g[i],
                    g[i + 1.0],
                    g[i + 2.0],
                    g[i + 3.0],
                    g[i + 4.0],
                    g[i + 5.0],
                    g[i + 6.0],
                    l[28](i + 7.0, f, g)
            elseif p >= 6.0 then
                return g[i], g[i + 1.0], g[i + 2.0], g[i + 3.0], g[i + 4.0], g[i + 5.0], l[28](i + 6.0, f, g)
            elseif p >= 5.0 then
                return g[i], g[i + 1.0], g[i + 2.0], g[i + 3.0], g[i + 4.0], l[28](i + 5.0, f, g)
            else
                if p >= 4.0 then
                    return g[i], g[i + 1.0], g[i + 2.0], g[i + 3.0], l[28](i + 4.0, f, g)
                elseif p >= 3.0 then
                    return g[i], g[i + 1.0], g[i + 2.0], l[28](i + 3.0, f, g)
                else
                    if p >= 2.0 then
                        if l[1] ~= l[8] then
                        else
                            while 154 ^ l[21] do
                            __qv_tick()
                                return l[1]
                            end
                            return 38
                        end
                        return g[i], g[i + 1.0], l[28](i + 2.0, f, g)
                    else
                        return g[i], l[28](i + 1.0, f, g)
                    end
                end
            end
        end
        (l)[29] = nil
        (l)[30] = nil
        return Q
    end,
    Tp = bit32.bxor,
    DZ = function(i, l)
        local f, Q, g, p
        for z = 70, 148, 78 do
            if z < 148.0 then
                g, p = l[39](), l[39]()
            else
                if z > 70.0 then
                    if l[28] == l[6] then
                    else
                        f, p, Q = i:UZ(g, l, p)
                        if f ~= -2 then
                        else
                            return Q
                        end
                    end
                end
            end
        end
        return p * l[6] + g
    end,
    b = function(i)
        local l = i[0]
        return function()
            for i, f in pairs(l._resolvedSet) do
                if not i or not i.Parent then
                    l._resolvedSet[i] = nil
                end
            end
            l._cache = {}
        end
    end,
    a0 = function(i, i, l)
        i = l[43]()
        return i
    end,
    m = function(i)
        local l = i[2]
        local f = i[0]
        local Q = i[1]
        return function(i, g)
            local p = l[1][l[3]].CFrame.Position
            local l = i - p
            if g then
                local i = f.SharedVisRayParams
                local z = i.FilterDescendantsInstances
                i.FilterDescendantsInstances = g
                local g = Q:Raycast(p, l, i)
                i.FilterDescendantsInstances = z
                return g == nil
            end
            local i = Q:Raycast(p, l, f.SharedVisRayParams)
            return i == nil
        end
    end,
    q0 = function(i, l, f, Q, g, p, z, T, I, x, e, X, D)
        if p == 378 then
            z = f[44]()
            return 6762, z
        else
            if p == 262 then
                for F = 1.0, g, 1 do
                    local g, B, n, L, v, S
                    L, B, S, g, n, v = i:g0(f, L, v, n, F, S, g, l, D, B)
                    i:o0(S, F, x, B, g, v, f, e, D, I, L, T, Q, n, X)
                end
                return 34497, z
            else
                if p == 146 then
                    x[8.0] = I
                    return 34497, z
                else
                    if p == 30 then
                        i:j0(X, x, e)
                    end
                end
            end
        end
        return nil, z
    end,
    h9 = function(i)
        local l = i[0]
        return function()
            return l:GetMouseLocation()
        end
    end,
    Dp = buffer,
    GZ = function(i, i, l, f)
        f = {}
        i[1] = nil
        l = nil
        (i)[2] = nil
        return l, f
    end,
    WZ = function(i, l, f, Q)
        l[47] = function()
            local g, p
            g, p = i:VZ(l)
            if g ~= -2 then
            else
                return p
            end
        end
        if not not Q[474] then
            f = Q[474]
        else
            f = -57
                + (
                    (
                                i.qU(
                                    (i.mU(Q[28324] - Q[12197] ~= Q[30433] and Q[7360] or Q[22211], Q[17501])) + Q[12969],
                                    i.mp[1]
                                )
                            )
                            <= Q[9202]
                        and Q[8908]
                    or Q[9202]
                );
            (Q)[474] = f
        end
        return f
    end,
    R0 = function(i, i, l, f, Q, g)
        if f == 69 then
            i = l[23][Q]
        else
            if f == 183 then
                g = #i
                return i, 48581, g
            end
        end
        return i, nil, g
    end,
    _U = bit32.rshift,
    l9 = function(i)
        local l = i[1]
        local f = i[0]
        return function(i, Q)
            if not f.Config.VelocityResolverEnabled then
                return i.AssemblyLinearVelocity or i.Velocity
            end
            local g = i.AssemblyLinearVelocity or i.Velocity
            if not g or g.Magnitude < 0.1 then
                return g
            end
            local p = os.clock()
            local z = Q or i
            local Q = f.State._resolverHistory
            local f = Q[z]
            if not f then
                f = { positions = table.create(l.BUFFER_SIZE), writeIdx = 1, count = 0 }
                Q[z] = f
            end
            local Q = f.writeIdx
            local z = f.positions[Q]
            if z then
                z.pos = i.Position
                z.t = p
            else
                f.positions[Q] = { pos = i.Position, t = p }
            end
            f.writeIdx = Q % l.BUFFER_SIZE + 1
            if f.count < l.BUFFER_SIZE then
                f.count = f.count + 1
            end
            if f.count < l.MIN_SAMPLES then
                return g
            end
            local i, Q = nil, nil
            for z = 1, l.BUFFER_SIZE do
                local T = f.positions[z]
                if T and p - T.t <= l.MAX_AGE then
                    if not i or T.t < i.t then
                        i = T
                    end
                    if not Q or T.t > Q.t then
                        Q = T
                    end
                end
            end
            if not i or not Q or i == Q then
                return g
            end
            local p = Q.t - i.t
            if p < 0.016 then
                return g
            end
            local z = Q.pos - i.pos
            local i = z / p
            local Q = Vector3.new(g.X, 0, g.Z)
            local p = Vector3.new(i.X, 0, i.Z)
            local z = Q.Magnitude
            local T = p.Magnitude
            if z < 0.5 and T < 0.5 then
                return g
            end
            if z < 0.5 or T < 0.5 then
                if T > 2 and z < 0.5 then
                    return Vector3.new(i.X, g.Y, i.Z)
                end
                return g
            end
            local I = Q:Dot(p) / (z * T)
            local Q = math.max(z, T) / math.min(z, T)
            local p = I < l.DIVERGENCE_THRESHOLD
            local z = Q > l.MAGNITUDE_RATIO and T > 2
            if p or z then
                local l = Vector3.new(i.X, g.Y, i.Z)
                local i = f._smoothedVelXZ
                if i then
                    f._smoothedVelXZ = Vector3.new(i.X * 0.6 + l.X * 0.4, 0, i.Z * 0.6 + l.Z * 0.4)
                else
                    f._smoothedVelXZ = Vector3.new(l.X, 0, l.Z)
                end
                return l
            end
            local i = f._smoothedVelXZ
            if i then
                f._smoothedVelXZ = Vector3.new(i.X * 0.6 + g.X * 0.4, 0, i.Z * 0.6 + g.Z * 0.4)
            else
                f._smoothedVelXZ = Vector3.new(g.X, 0, g.Z)
            end
            return g
        end
    end,
    Jp = function(i)
        local l = i[3]
        local f = i[0]
        local Q = i[1]
        local g = i[2]
        return function()
            if not l.Config.UnlockCamera then
                return
            end
            local i = os.clock()
            if i - Q[1][Q[3]] < 0.5 then
                return
            end
            Q[1][Q[3]] = i
            f()
            g()
        end
    end,
    gU = function(i, l, f)
        l[24879] = (
            -327070888 + (i.YU((i.hU((l[22211] > l[27815] and i.mp[2] or l[26481]) - l[23540] - i.mp[7])) - l[3787]))
        )
        l[7362] = 1
            + (
                ((i.YU((i.hU(i.mp[5])), l[1005], l[32699])) == f and i.mp[9] or i.mp[7]) + l[27815] - l[7360]
                        <= i.mp[4]
                    and l[13975]
                or l[12197]
            )
        f = -26 + (i.hU((i.LU((i.uU((i.LU(l[30433], l[12197])) + l[28324])), l[27059])) - l[9078]))
        l[272] = f
        return f
    end,
    wZ = function(i, l, f, Q, g)
        g = 96
        while true do
        __qv_tick()
            if g > 63.0 then
                f[1] = {}
                if not l[28324] then
                    g = (
                        -3104692447
                        + (
                            (
                                i.LU(
                                    (i.cU((i.hU(i.mp[3])), (i.oU(">i8", "\0\u{00}\0\0\0\u{00}\0\18")))) + i.mp[3]
                                                <= i.mp[6]
                                            and i.mp[7]
                                        or i.mp[1],
                                    14
                                )
                            ) + i.mp[2]
                        )
                    );
                    (l)[28324] = g
                else
                    g = l[28324]
                end
            elseif g < 63.0 then
                i:eZ(f)
                break
            else
                if g > 18.0 and g < 96.0 then
                    Q = i.Dp
                    if not l[27059] then
                        g = (
                            -4294967277
                            + (
                                i.hU(
                                    (
                                        i.jU(
                                            ((i.qU((i.jU(i.mp[1])), i.mp[2], i.mp[3])) < i.mp[3] and i.mp[7] or i.mp[2])
                                                        >= i.mp[1]
                                                    and i.mp[8]
                                                or i.mp[5]
                                        )
                                    )
                                )
                            )
                        );
                        (l)[27059] = g
                    else
                        g = l[27059]
                    end
                end
            end
        end
        f[3] = 2.147483648E9
        return Q, g
    end,
    P9 = function(i)
        local l = i[1]
        local f = i[0]
        return function()
            if not f.Config.LongNeck then
                return
            end
            local i = l.CurrentCamera
            if not i then
                return
            end
            local l = f.Config.LongNeckHeight
            if l <= 0 then
                return
            end
            i.CFrame = i.CFrame + Vector3.new(0, l, 0)
        end
    end,
    l = function(i)
        local l = i[0]
        local f = i[1]
        return function(i)
            if not i then
                return false
            end
            local Q = f.GetInfo(l)
            local l = f.GetInfo(i)
            if not Q or not l then
                return false
            end
            if Q.id == nil or l.id == nil then
                return false
            end
            return Q.id == l.id
        end
    end,
    O9 = function(i)
        local l = i[2]
        local f = i[1]
        local Q = i[3]
        local g = i[4]
        local p = i[0]
        return function()
            if not l.Config.AirSwim or not g[1][g[3]] or not p[1][p[3]] then
                return
            end
            if not ConflictManager.CanRun("Ai\114Swim") then
                return
            end
            local i = f.Get(Q)
            local l = i and i:FindFirstChildOfClass("Huma\110oid")
            local f = i and (i:FindFirstChild("Human\111id\x52o\x6FtPar\z  t") or i:FindFirstChild("R\x6F\z  \111t"))
            if not f or not l or l.Health <= 0 or l.Sit then
                return
            end
            local i = f.CFrame - f.CFrame.Position
            f.AssemblyLinearVelocity = Vector3.zero
            f.AssemblyAngularVelocity = Vector3.zero
            f.CFrame = CFrame.new(p[1][p[3]]) * i
        end
    end,
    Fp = function(i)
        local l = i[4]
        local f = i[8]
        local Q = i[3]
        local g = i[1]
        local p = i[5]
        local z = i[0]
        local T = i[2]
        local I = i[6]
        local x = i[7]
        return function()
            if not l.Config.NoFallDamage then
                if p[1][p[3]] and T.Parent then
                    T.AssemblyLinearVelocity = z[1][z[3]]
                    p[1][p[3]] = false
                end
                if I[1][I[3]] then
                    I[1][I[3]]:Disconnect()
                end
                l.Connections["N\70D_\72\zB\z_" .. Q] = nil
                return
            end
            if not T or not T.Parent then
                if I[1][I[3]] then
                    I[1][I[3]]:Disconnect()
                end
                l.Connections["\x4EF\u{44}_\72\66\z  _" .. Q] = nil
                return
            end
            if not ConflictManager.CanRun("\u{4E}\111Fa\u{6C}lDamag\101") then
                if p[1][p[3]] and T.Parent then
                    T.AssemblyLinearVelocity = z[1][z[3]]
                    p[1][p[3]] = false
                end
                g()
                return
            end
            f()
            z[1][z[3]] = T.AssemblyLinearVelocity
            T.AssemblyLinearVelocity = x
            p[1][p[3]] = true
        end
    end,
    C = function(i)
        local l = i[1]
        local f = i[0]
        return function(i)
            if not i or i == l then
                return false
            end
            local l = i.UserId
            if l and f._friendIdSet[l] then
                return true
            end
            local l = i.Team
            if l then
                local i = l.Name
                if i and f._friendlyTeams[i] then
                    return true
                end
            end
            return false
        end
    end,
    Z0 = function(i, i, l, f)
        (l[23])[f] = i
    end,
    _ = function(i)
        local l = i[1]
        local f = i[0]
        return function(i)
            if not i then
                return false
            end
            local Q = i
            if i:IsA("\u{050}l\u{061}ye\z r") then
                local g = l.CharResolver or f
                Q = g and g.Get and g.Get(i) or i.Character
            end
            if not Q or not Q.Parent then
                return false
            end
            return Q:FindFirstChildOfClass("For\99\u{65}\70\x69\101l\100") ~= nil
        end
    end,
    dZ = table.move,
    FU = function(i, i)
        (i[52])[2] = i[54]
    end,
    F9 = function(i)
        local l = i[1]
        local f = i[0]
        local Q = i[2]
        return function()
            local i = os.clock()
            if i - f[1][f[3]] < 0.008333333333333333 then
                return l[1][l[3]]
            end
            f[1][f[3]] = i
            l[1][l[3]] = Q()
            return l[1][l[3]]
        end
    end,
    n = function(i)
        local l = i[0]
        return function(i)
            local f = l.GetInfo(i)
            return f and f.name or nil
        end
    end,
    tZ = function(i, l, f, Q)
        l[46] = function()
            local g
            for p = 7, 87, 80 do
                if p < 87.0 then
                    g = l[18](b, l[4])
                    continue
                else
                    if p > 7.0 then
                        (l)[4] = l[4] + 4.0
                    end
                end
            end
            return g
        end
        if not f[27815] then
            Q = (-5581 + ((i.hU((i.qU((i.LU(i.mp[2], f[29150])) - f[28324], i.mp[8], i.mp[9])))) + f[25354] - f[25354]))
            f[27815] = Q
        else
            Q = f[27815]
        end
        return Q
    end,
    lZ = function(i, l, f, Q, g)
        if l == 102.0 then
            l = i:gZ(Q, l, g)
            return 45333, l
        else
            if l ~= 13.0 then
            else
                (g)[17] = f[i.Vp]
                return 20336, l
            end
        end
        return nil, l
    end,
    A = function(i)
        local l = i[0]
        return function(i)
            if i:IsA("\x48u\u{006D}\97\zn\x6Fi\z  d") then
                l[1][l[3]][i] = nil
            end
        end
    end,
    u9 = function(i)
        local l = i[1]
        local f = i[0]
        return function(i)
            if not i then
                return nil
            end
            local Q = i
            while Q and Q ~= f do
            __qv_tick()
                if Q:IsA("Mo\z \u{0064}el") and Q:FindFirstChildOfClass("\x48\x75\109\x61\110\111\x69d") then
                    local i = l.GetPlayerFromModel(Q)
                    if i then
                        return i
                    end
                end
                Q = Q.Parent
            end
            return nil
        end
    end,
    mZ = function(i, l, f, Q, g)
        (l)[35] = {}
        l[36] = nil
        Q = 4
        repeat
        __qv_tick()
            if Q > 4.0 then
                l[36] = function()
                    local p, z
                    p, z = i:jZ(l)
                    if p == -2 then
                        return z
                    end
                end
                break
            else
                if Q < 19.0 then
                    Q = i:qZ(l, g, Q, f)
                    continue
                end
            end
        until false
        l[37] = function()
            local g
            for p = 81, 162, 81 do
                if p < 162.0 then
                    g = l[13](b, l[4])
                    continue
                else
                    if p > 81.0 then
                        (l)[4] = l[4] + 2.0
                    end
                end
            end
            return g
        end
        l[38] = nil
        (l)[39] = nil
        l[40] = nil
        (l)[41] = nil
        l[42] = nil
        Q = 58
        repeat
        __qv_tick()
            if Q > 58.0 and Q < 124.0 then
                (l)[39] = function()
                    return (i:_Z(l))
                end
                l[40] = function()
                    return (i:XZ(l))
                end
                if not f[5224] then
                    Q = 23
                        + (
                            (
                                (
                                            ((i.LU(f[7360], f[17501])) == f[9202] and f[29150] or f[17501])
                                                        - f[29150]
                                                    == f[28324]
                                                and f[28324]
                                            or i.mp[3]
                                        )
                                        == f[17501]
                                    and i.mp[4]
                                or f[22211]
                            ) + f[9078]
                        );
                    (f)[5224] = Q
                else
                    Q = i:YZ(Q, f)
                end
            else
                if Q < 81.0 then
                    (l)[38] = function()
                        local g = l[12](b, l[4]);
                        (l)[4] = (l[4] + 2.0)
                        return g
                    end
                    if not f[3398] then
                        (f)[1005] = (
                            -3387497129
                            + (
                                (
                                    i.qU(
                                        (i.qU((i.XU(f[30433], f[7360], f[29150])), f[12197], i.mp[9])),
                                        f[22211],
                                        f[8908]
                                    )
                                )
                                + i.mp[2]
                                + f[9078]
                                + f[27059]
                            )
                        )
                        Q = 79 + (
                                i.YU((i.qU((i.jU((i.mp[4] - f[30433] <= f[8908] and i.mp[3] or f[30433]) - i.mp[3])))))
                            )
                        f[3398] = Q
                    else
                        Q = f[3398]
                    end
                    continue
                else
                    if not (Q > 81.0) then
                    else
                        l[41] = setfenv
                        l[42] = i.dZ
                        break
                    end
                end
            end
        until false
        return Q
    end,
    QZ = bit32.lshift,
    GU = function(i, l, f, Q, g)
        local p
        if g[1] ~= g[44] then
            (g)[48] = {}
        end
        local z = g[44]() - 87014
        Q = nil
        for T = 97, 168, 56 do
            if T > 97.0 then
                Q = (g[36]() ~= 0.0)
                break
            else
                i:D0(g, z)
            end
        end
        g[25] = Q
        l = nil
        f = nil
        for T = 19, 184, 63 do
            if T == 82 then
                f = g[51](l);
                (g)[26] = g[51](l * 3.0)
                break
            else
                if T ~= 19 then
                else
                    for T = 1.0, z do
                        local I, x = i.Ip, g[36]()
                        if g[32] ~= g[39] then
                        else
                            return f, Q, -2, l, (i:S0(g))
                        end
                        for e = 126, 306, 90 do
                            if e == 216 then
                                continue
                            else
                                if e == 306 then
                                    if not Q then
                                        i:Z0(I, g, T)
                                    else
                                        g[23][T] = { I, (g[33](I)) }
                                    end
                                else
                                    if e ~= 126 then
                                    else
                                        if g[39] == z then
                                            i:K0(g)
                                        elseif g[32] == g[53] then
                                            g[36], g[44] = -142 == 161, g[36]
                                            g[38], g[47] = g[53], (93 <= g[31])
                                        else
                                            if x > 74.0 then
                                                if g[8] == g[52] then
                                                    return f, Q, -1, l
                                                end
                                                if not (x <= 157.0) then
                                                    local T = 109
                                                    while true do
                                                    __qv_tick()
                                                        if T == 109.0 then
                                                            T = 104
                                                            if x <= 229.0 then
                                                                local e = 114
                                                                repeat
                                                                __qv_tick()
                                                                    if e <= 41.0 then
                                                                        i:p0()
                                                                        break
                                                                    else
                                                                        e, I = i:H0(I, g, e, x)
                                                                        continue
                                                                    end
                                                                until false
                                                            else
                                                                I = i:W0(I, g, x, z)
                                                            end
                                                            continue
                                                        else
                                                            if T == 104.0 then
                                                                i:t0()
                                                                break
                                                            end
                                                        end
                                                    end
                                                else
                                                    local z = 46
                                                    repeat
                                                    __qv_tick()
                                                        if z == 46.0 then
                                                            I, z = i:C0(z, x, I, g)
                                                            continue
                                                        else
                                                            break
                                                        end
                                                    until false
                                                end
                                            else
                                                for z = 113, 228, 64 do
                                                    if z == 177 then
                                                        i:O0()
                                                        break
                                                    elseif z ~= 113 then
                                                    elseif not (x > 30.0) then
                                                        local z = 108
                                                        while true do
                                                        __qv_tick()
                                                            if z == 91.0 then
                                                                break
                                                            elseif z ~= 108.0 then
                                                            else
                                                                z = 91
                                                                if not (x > 0.0) then
                                                                    I = g[46]()
                                                                else
                                                                    I = i:BU(g, x, I)
                                                                end
                                                            end
                                                        end
                                                    else
                                                        p, I = i:N0(g, I, x)
                                                        if p ~= -1 then
                                                        else
                                                            return f, Q, -1, l
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                        continue
                                    end
                                end
                            end
                        end
                    end
                    l = g[44]() - 65636
                end
            end
        end
        for i = 1.0, l, 1 do
            f[i] = g[55]()
        end
        return f, Q, nil, l
    end,
    z = function(i)
        local l = i[0]
        return function()
            for i, f in pairs(l._cache) do
                if not i or not i.Parent then
                    if f.char then
                        l._resolvedSet[f.char] = nil
                    end
                    l._cache[i] = nil
                end
            end
            for i, f in pairs(l._resolvedSet) do
                if not i or not i.Parent then
                    l._resolvedSet[i] = nil
                end
            end
        end
    end,
    M0 = function(i, l, f, Q, g)
        local p, z, T, I = 62
        repeat
        __qv_tick()
            I, z, p, T = i:b0(I, g, f, p, T, l, Q)
            if z == 22325 then
                break
            else
                if z ~= 25518 then
                else
                    continue
                end
            end
        until false
        T[I + 3.0] = 3.0
    end,
    BU = function(i, l, f, Q)
        local g = 119
        repeat
        __qv_tick()
            if g > 106.0 then
                g, Q = i:rU(f, l, Q, g)
                continue
            else
                if not (g < 119.0) then
                else
                    i:kU()
                    break
                end
            end
        until false
        return Q
    end,
    c9 = function(i)
        local l = i[6]
        local f = i[0]
        local Q = i[4]
        local g = i[1]
        local p = i[5]
        local z = i[3]
        local T = i[2]
        return function()
            local i = T.CurrentCamera
            if not i then
                return nil
            end
            local I = Vector2.new(i.ViewportSize.X / 2, i.ViewportSize.Y / 2)
            local x = i:ViewportPointToRay(I.X, I.Y)
            local i = T:Raycast(x.Origin, x.Direction * 2000, z)
            if i and i.Instance then
                local z = i.Instance
                local i = false
                for I, I in ipairs(Q.Config.TargetParts) do
                    if z.Name == I then
                        i = true
                        break
                    end
                end
                if not i then
                    local I = z.Parent
                    if I and I:IsA("\u{041}\x63cess\u{06F}ry") then
                        return nil
                    end
                    if I and I:FindFirstChildOfClass("\72\117\u{006D}a\110\111id") then
                        i = true
                    end
                end
                if not i then
                    return nil
                end
                local i = z.Parent
                while i and i ~= T do
                __qv_tick()
                    local z = i:IsA("\z  \77\u{006F}d\u{65}l") and i:FindFirstChildOfClass("H\z  u\z  \109anoid")
                    if z and z.Health > 0 then
                        local z = p.GetPlayerFromModel(i)
                        if z and z ~= f then
                            if g.NPCOnly then
                                break
                            end
                            if Q.IsValidTarget(z) then
                                return z
                            end
                        elseif not z and g.NPCDetection then
                            if l.IsNPC(i) then
                                return { _isNPC = true, _model = i }
                            end
                        end
                        break
                    end
                    i = i.Parent
                end
            end
            return nil
        end
    end,
    r9 = function()
        return function(i, l, f)
            if not i or not i.Visible then
                return false
            end
            local Q = i.AbsolutePosition
            local g = i.AbsoluteSize
            return l >= Q.X and l <= Q.X + g.X and f >= Q.Y and f <= Q.Y + g.Y
        end
    end,
    g = function(i)
        local l = i[0]
        return function(i)
            if not i then
                return nil
            end
            local f = os.clock()
            local Q = l._infoCache[i]
            if Q then
                local g = Q._ttl or l._infoCacheTTL
                if f - Q._tick < g then
                    if Q.id == nil then
                        return nil
                    end
                    return Q
                end
            end
            local Q = l.DetectMethod()
            if not Q then
                l._infoCache[i] = { id = nil, _tick = f, _ttl = l._infoCacheTTL + math.random() * 0.6 }
                return nil
            end
            local g, p = pcall(Q.fn, i)
            if g and p then
                p._tick = f
                if Q.name == "MM2\82o\u{006C}\z \101\115" then
                    p._ttl = 0.25 + math.random() * 0.15
                else
                    p._ttl = l._infoCacheTTL + math.random() * 0.6
                end
                l._infoCache[i] = p
                return p
            end
            l._infoCache[i] = { id = nil, _tick = f, _ttl = l._infoCacheTTL + math.random() * 0.6 }
            return nil
        end
    end,
    j0 = function(i, i, l, f)
        l[1.0] = f
        l[3.0] = i
    end,
    r = function(i)
        local l = i[0]
        local f = i[4]
        local Q = i[2]
        local g = i[3]
        local p = i[1]
        return function(i)
            if not f then
                return nil
            end
            local f = g()
            local g = f and f[i.Name]
            if g and g.Dead == true then
                return { id = "\77\u{04D}\z  2_Dead", name = "Dea\100", color = Color3.fromRGB(140, 140, 150) }
            end
            Q()
            if g and g.Role then
                if g.Role == "Mur\100er\z e\114" then
                    return {
                        id = "\x4D\z M\50\95M\x75r\u{64}\x65\114\101\z  \114",
                        name = "\u{004D}\z  \117\z  \u{072}der\x65r",
                        color = Color3.fromRGB(220, 40, 40),
                    }
                elseif g.Role == "S\104\101\114i\x66\102" then
                    return {
                        id = "\77\077\z  2\95I\x6En\111\u{063}\ze\x6Et\115",
                        name = "S\x68\x65riff",
                        color = Color3.fromRGB(60, 140, 255),
                    }
                elseif g.Role == "Hero" then
                    return {
                        id = "\77\z M2_\73\z \110\u{006E}\111\99ents",
                        name = "\u{48}\101\z r\z\u{6F}",
                        color = Color3.fromRGB(255, 210, 80),
                    }
                elseif g.Role == "\73n\110\z ocent" and l.gun == i then
                    if l.hero == i then
                        return {
                            id = "\77M2\95I\110\x6Eo\99\x65\z  nts",
                            name = "H\u{65}ro",
                            color = Color3.fromRGB(255, 210, 80),
                        }
                    elseif i == p[1][p[3]] then
                        return {
                            id = "MM2_I\u{006E}no\zcents",
                            name = "S\104er\x69\z ff",
                            color = Color3.fromRGB(60, 140, 255),
                        }
                    else
                        return {
                            id = "\77\0772\z \95\u{049}nn\111ce\110t\u{73}",
                            name = "\x48\u{65}r\111",
                            color = Color3.fromRGB(255, 210, 80),
                        }
                    end
                else
                    return {
                        id = "\x4DM\u{32}\u{005F}\u{0049}nno\x63\101\u{6E}ts",
                        name = tostring(g.Role),
                        color = Color3.fromRGB(120, 220, 120),
                    }
                end
            end
            if l.knife == i then
                return {
                    id = "\u{4D}\x4D\50\95Mur\z de\114er",
                    name = "\77urd\z  er\101\z\114",
                    color = Color3.fromRGB(220, 40, 40),
                }
            end
            if l.gun == i then
                if l.hero == i then
                    return { id = "MM2\95I\u{6E}nocent\z s", name = "Hero", color = Color3.fromRGB(255, 210, 80) }
                elseif i == p[1][p[3]] then
                    return {
                        id = "M\z  M\z  \50\z \x5F\u{049}\110noc\101n\z\u{74}s",
                        name = "Sh\x65ri\102\x66",
                        color = Color3.fromRGB(60, 140, 255),
                    }
                else
                    return { id = "M\x4D\50_Inno\99ents", name = "\z H\101ro", color = Color3.fromRGB(255, 210, 80) }
                end
            end
            return { id = "MM2_I\110n\111c\101\110ts", name = "\u{049}nno\u{63}e\u{06E}t", color = Color3.fromRGB(
                120,
                220,
                120
            ) }
        end
    end,
    j9 = function(i)
        local l = i[1]
        local f = i[2]
        local Q = i[0]
        local g = i[3]
        local p = i[4]
        return function()
            if Q:GetFocusedTextBox() then
                return true
            end
            local i, Q = pcall(l)
            if not i or not Q then
                return false
            end
            local i, l = Q.X, Q.Y
            local Q, z = pcall(f)
            if Q and z then
                l = l - z.Y
            end
            if l < 0 then
                return true
            end
            local f = g
            if f and f.WindowOpen and f._mainFrame and f._mainFrame.Parent then
                if p(f._mainFrame, i, l) then
                    return true
                end
            end
            if f and f._chatFrame and f._chatFrame.Visible then
                if p(f._chatFrame, i, l) then
                    return true
                end
            end
            if f and f._clickCatcher and f._clickCatcher.Visible then
                return true
            end
            if f and f._notifContainer then
                for Q, Q in ipairs(f._notifContainer:GetChildren()) do
                    if Q:IsA("Frame") and Q.Visible then
                        if p(Q, i, l) then
                            return true
                        end
                    end
                end
            end
            return false
        end
    end,
    c0 = function(i, i, l, f, Q, g, p)
        if p == 35.0 then
            (i[26])[f + 3.0] = l
            return 57529, p
        else
            i[26][f + 1.0] = Q;
            (i[26])[f + 2.0] = g
            p = 35
        end
        return nil, p
    end,
    Zp = bit32,
    _Z = function(i, l)
        local f, Q, g = 69
        repeat
        __qv_tick()
            Q, g, f = i:uZ(f, l, g)
            if Q == 44467 then
                break
            end
        until false
        return g
    end,
    h = function(i)
        local l = i[8]
        local f = i[6]
        local Q = i[1]
        local g = i[2]
        local p = i[3]
        local z = i[0]
        local T = i[7]
        local I = i[4]
        local x = i[5]
        return function()
            if not l.NPCDetection then
                return {}
            end
            if not f[1][f[3]] then
                x()
                task.wait(0.2)
            end
            local i = os.clock()
            if i - Q._cacheTime < Q._cacheTTL then
                local l = true
                for f, x in pairs(Q._cache) do
                    if not f.Parent or not x.humanoid or x.humanoid.Health < 0.01 then
                        l = false
                        break
                    end
                end
                if l then
                    return Q._cache
                end
            end
            I()
            Q._scanLocalChar = p.Get(g)
            Q._scanLocalCharTime = i
            local l = {}
            if Q._scanLocalChar then
                l[Q._scanLocalChar] = true
            end
            for f, f in ipairs(T:GetPlayers()) do
                if f ~= g then
                    local g = p.Get(f)
                    if g then
                        l[g] = true
                    end
                end
            end
            Q._scanPlayerChars = l
            local l = {}
            local f = pcall(function()
                for f in pairs(z[1][z[3]]) do
                    if f.Parent then
                        local g = f.Parent
                        if g:IsA("Model") and not Q._blacklist[g] then
                            if Q.IsValidNPC(g) then
                                local p = Q.BuildNPCData(g)
                                if p then
                                    l[g] = p
                                end
                            end
                        end
                    else
                        z[1][z[3]][f] = nil
                    end
                end
            end)
            Q._cache = l
            Q._cacheTime = i
            return l
        end
    end,
    Xp = function(i)
        local l = i[0]
        return function()
            local i = l[16]
            local f = 782861
            f = f * i
            i = 9828449
            f = f + i
            i = 16777216
            f = f % i
            l[16] = f
            f = 759783
            i = l[16]
            f = f * i
            i = 5774347
            f = f + i
            i = 16777216
            f = f % i
            l[16] = f
            f = 613035
            i = l[16]
            f = f * i
            i = 8297448
            f = f + i
            i = 16777216
            f = f % i
            l[16] = f
            f = 541159
            i = l[16]
            f = f * i
            i = 689063
            f = f + i
            i = 16777216
            f = f % i
            l[16] = f
            f = 530313
            i = l[16]
            f = f * i
            i = 14035061
            f = f + i
            i = 16777216
            f = f % i
            l[16] = f
            f = 543287
            i = l[16]
            f = f * i
            i = 11213492
            f = f + i
            i = 16777216
            f = f % i
            l[16] = f
            f = 790049
            i = l[16]
            f = f * i
            i = 6776151
            f = f + i
            i = 16777216
            f = f % i
            l[16] = f
            f = 101215
            i = l[16]
            f = f * i
            i = 11905712
            f = f + i
            i = 16777216
            f = f % i
            l[16] = f
            f = 741673
            i = l[16]
            f = f * i
            i = 12621697
            f = f + i
            i = 16777216
            f = f % i
            l[16] = f
            f = 962175
            i = l[16]
            f = f * i
            i = 281843
            f = f + i
            i = 16777216
            f = f % i
            l[16] = f
            f = 678681
            i = l[16]
            f = f * i
            i = 1586053
            f = f + i
            i = 16777216
            f = f % i
            l[16] = f
            f = 590343
            i = l[16]
            f = f * i
            i = 6417793
            f = f + i
            i = 16777216
            f = f % i
            l[16] = f
            f = 874915
            i = l[16]
            f = f * i
            i = 9701058
            f = f + i
            i = 16777216
            f = f % i
            l[16] = f
            f = 548463
            i = l[16]
            f = f * i
            i = 1157713
            f = f + i
            i = 16777216
            f = f % i
            l[16] = f
            f = 202593
            i = l[16]
            f = f * i
            i = 3597854
            f = f + i
            i = 16777216
            f = f % i
            l[16] = f
            f = 526601
            i = l[16]
            f = f * i
            i = 13931338
            f = f + i
            i = 16777216
            f = f % i
            l[16] = f
            f = 725781
            i = l[16]
            f = f * i
            i = 1719784
            f = f + i
            i = 16777216
            f = f % i
            l[16] = f
            f = 860639
            i = l[16]
            f = f * i
            i = 6810982
            f = f + i
            i = 16777216
            f = f % i
            l[16] = f
            f = 83499
            i = l[16]
            f = f * i
            i = 14795189
            f = f + i
            i = 16777216
            f = f % i
            l[16] = f
            f = 122153
            i = l[16]
            f = f * i
            i = 8112057
            f = f + i
            i = 16777216
            f = f % i
            l[16] = f
            f = 290451
            i = l[16]
            f = f * i
            i = 12272721
            f = f + i
            i = 16777216
            f = f % i
            l[16] = f
            f = 580997
            i = l[16]
            f = f * i
            i = 4455242
            f = f + i
            i = 16777216
            f = f % i
            l[16] = f
            f = 120147
            i = l[16]
            f = f * i
            i = 13909792
            f = f + i
            i = 16777216
            f = f % i
            l[16] = f
            f = 233819
            i = l[16]
            f = f * i
            i = 13608713
            f = f + i
            i = 16777216
            f = f % i
            l[16] = f
            f = 438137
            i = l[16]
            f = f * i
            i = 13374849
            f = f + i
            i = 16777216
            f = f % i
            l[16] = f
            f = 115355
            i = l[16]
            f = f * i
            i = 3632959
            f = f + i
            i = 16777216
            f = f % i
            l[16] = f
            f = 992673
            i = l[16]
            f = f * i
            i = 883731
            f = f + i
            i = 16777216
            f = f % i
            l[16] = f
            f = 85081
            i = l[16]
            f = f * i
            i = 5196878
            f = f + i
            i = 16777216
            f = f % i
            l[16] = f
            f = 329183
            i = l[16]
            f = f * i
            i = 6548709
            f = f + i
            i = 16777216
            f = f % i
            l[16] = f
            f = 622999
            i = l[16]
            f = f * i
            i = 4920989
            f = f + i
            i = 16777216
            f = f % i
            l[16] = f
            f = 848907
            i = l[16]
            f = f * i
            i = 4884736
            f = f + i
            i = 16777216
            f = f % i
            l[16] = f
            f = 583195
            i = l[16]
            f = f * i
            i = 3034623
            f = f + i
            i = 16777216
            f = f % i
            l[16] = f
            f = 666585
            i = l[16]
            f = f * i
            i = 14189770
            f = f + i
            i = 16777216
            f = f % i
            l[16] = f
            f = 567047
            i = l[16]
            f = f * i
            i = 15231230
            f = f + i
            i = 16777216
            f = f % i
            l[16] = f
            f = 559293
            i = l[16]
            f = f * i
            i = 13766702
            f = f + i
            i = 16777216
            f = f % i
            l[16] = f
            f = 516707
            i = l[16]
            f = f * i
            i = 5985477
            f = f + i
            i = 16777216
            f = f % i
            l[16] = f
            f = 109323
            i = l[16]
            f = f * i
            i = 13821080
            f = f + i
            i = 16777216
            f = f % i
            l[16] = f
            f = 643825
            i = l[16]
            f = f * i
            i = 13453482
            f = f + i
            i = 16777216
            f = f % i
            l[16] = f
            f = 88753
            i = l[16]
            f = f * i
            i = 5640728
            f = f + i
            i = 16777216
            f = f % i
            l[16] = f
        end
    end,
    sZ = function(i, l, f, Q, g)
        (Q)[14] = f[i.ap]
        if not l[13975] then
            (l)[25354] = 1242866523 + ((i.hU((i.jU(l[17501])) - i.mp[7] - i.mp[9])) - i.mp[6] - l[17501])
            g = (-4437194 + (i._U((i.qU(i.mp[4] + l[28324])) - l[17501] + i.mp[4] + i.mp[1], l[17501])));
            (l)[13975] = g
        else
            g = l[13975]
        end
        return g
    end,
    zZ = function(i, l, f, Q, g)
        g[24] = Q[i.Op]
        if not f[7360] then
            l = i:FZ(l, f)
        else
            l = f[7360]
        end
        return l
    end,
    gp = function(i)
        local l = i[2]
        local f = i[1]
        local Q = i[0]
        return function()
            if not Q.Config.Enabled then
                Q._disconnectMainLoop()
                return
            end
            if Q.Config.HoldMode and not Q.State.HoldKeyPressed then
                return
            end
            local i = os.clock()
            if i - f[1][f[3]] < 0.011111111111111112 then
                return
            end
            f[1][f[3]] = i
            local f, g = pcall(Q._tickBody, i)
            if not f and l.DebugMode then
                warn("[Q\117ai\zl\32\84r\z  igg\101\z\u{072}B\x6Ft]", g)
            end
        end
    end,
    XU = bit32.band,
    y0 = function(i, i, l, f)
        l[f] = i
    end,
    Mp = function(i)
        local l = i[7]
        local f = i[4]
        local Q = i[2]
        local g = i[6]
        local p = i[8]
        local z = i[3]
        local T = i[5]
        local I = i[0]
        local x = i[9]
        local e = i[1]
        return function(i)
            if not Q.Config.AntiFlingEnabled then
                return
            end
            local X = p.Get(e)
            if not X then
                return
            end
            local p = X:FindFirstChild("\u{048}\z  \x75m\u{0061}n\111id\z  Roo\x74Par\z\116")
                or X:FindFirstChild("\zRoo\x74")
            local e = X:FindFirstChildOfClass("\72uma\x6Eoid")
            if not p or not e then
                return
            end
            f[1][f[3]] = Q.Config.AntiFlingMaxVelocity
            local X = os.clock()
            if e:GetState() == Enum.HumanoidStateType.Seated then
                z[1][z[3]] = 0
                l[1][l[3]] = p.Position
                return
            end
            if g() then
                Q._RestoreAntiFlingCollisions()
                z[1][z[3]] = 0
                I[1][I[3]] = p.CFrame
                T[1][T[3]] = X
                l[1][l[3]] = p.Position
                return
            end
            x(p, X)
            local Q = p.AssemblyLinearVelocity
            local g = Vector3.new(Q.X, 0, Q.Z)
            local x = g.Magnitude
            local D = p.AssemblyAngularVelocity.Magnitude
            local F = math.abs(Q.Y)
            local B = Q.Magnitude
            local n = false
            if l[1][l[3]] and i and i > 0 then
                local L = (p.Position - l[1][l[3]]).Magnitude
                n = L > math.max(18, f[1][f[3]] * i * 4) and B > f[1][f[3]] * 0.65
            end
            local i = x > f[1][f[3]] or F > f[1][f[3]] * 1.75 or D > 45 or B > f[1][f[3]] * 1.6 or n
            if e.FloorMaterial ~= Enum.Material.Air and not i then
                I[1][I[3]] = p.CFrame
                T[1][T[3]] = X
                z[1][z[3]] = math.max(0, z[1][z[3]] - 1)
            end
            if i then
                z[1][z[3]] = z[1][z[3]] + 1
                local i = x > 0.001 and g.Unit * math.min(x, f[1][f[3]]) or Vector3.zero
                p.AssemblyLinearVelocity = Vector3.new(i.X, math.clamp(Q.Y, -f[1][f[3]], f[1][f[3]]), i.Z)
                p.AssemblyAngularVelocity = Vector3.zero
                if (z[1][z[3]] >= 2 or B > f[1][f[3]] * 2.5 or n) and I[1][I[3]] and X - T[1][T[3]] < 8 then
                    p.CFrame = I[1][I[3]]
                    p.AssemblyLinearVelocity = Vector3.zero
                    p.AssemblyAngularVelocity = Vector3.zero
                    z[1][z[3]] = 0
                end
            else
                if z[1][z[3]] > 0 then
                    z[1][z[3]] = math.max(0, z[1][z[3]] - 1)
                end
            end
            l[1][l[3]] = p.Position
        end
    end,
    qp = function(i)
        local l = i[0]
        local f = i[2]
        local Q = i[1]
        return function(i)
            Q[1][Q[3]].FieldOfView = l.SmoothStep(Q[1][Q[3]].FieldOfView, f.Config.FOVValue, i, 10)
        end
    end,
    k0 = function(i, i, l)
        (i)[9.0] = l
    end,
    K0 = function(i, i)
        while i[46] ~= (136 < 167) do
        __qv_tick()
            i[28] = 66
        end
    end,
    RU = function(i, l, f)
        l = 52
        f[52][3] = i
        return l
    end,
    hU = bit32.bnot,
    bp = function(i)
        local l = i[0]
        local f = i[1]
        local Q = i[2]
        return function()
            local i = Q.Get(f)
            if not i then
                return
            end
            local f = i:FindFirstChild("\z  Hu\x6D\u{0061}n\111\z  \105d\u{052}\z  oo\116\80ar\116")
                or i:FindFirstChild("Roo\z  t")
            local Q = i:FindFirstChildOfClass("\72u\x6D\z  a\110\u{06F}i\z \x64")
            if not f or not Q then
                return
            end
            if Q.FloorMaterial ~= Enum.Material.Air then
                l.Config.LastSafePosition = f.CFrame
            end
            if f.Position.Y < -50.0 and l.Config.LastSafePosition then
                f.CFrame = l.Config.LastSafePosition
                f.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
            end
        end
    end,
    x0 = function(i, i, l, f, Q, g, p, z, T)
        f = p % 8
        g = (i - T) / 8
        (Q)[z] = l
        return g, f
    end,
    q = function(i)
        local l = i[2]
        local f = i[1]
        local Q = i[3]
        local g = i[0]
        return function(i)
            if not i or not i.Parent then
                return nil
            end
            local p = os.clock()
            local z = l[i]
            local T = f[i]
            if z ~= nil and T and p - T < 0.4 then
                return z ~= false and z or nil
            end
            local z = nil
            local T = i:FindFirstChildOfClass("\x54ool")
            if T then
                z = T.Name
            end
            if not z then
                local T = i:FindFirstChildOfClass("B\97\z  \x63\107packIte\x6D")
                if T then
                    z = T.Name
                end
            end
            if not z then
                for T, T in ipairs(i:GetChildren()) do
                    if T:IsA("Mo\zdel") and not T:IsA("\65\99ce\u{73}\115ory") then
                        local I = T:FindFirstChild("Handle")
                        if I and I:IsA("B\97\u{0073}e\u{050}\z  \97\u{72}\x74") then
                            if not T:FindFirstChildOfClass("\72\u{0075}m\z  anoi\100") then
                                z = T.Name
                                break
                            end
                        end
                    end
                end
            end
            if not z then
                for T, T in ipairs(i:GetChildren()) do
                    if T:IsA("Stri\z\x6Eg\x56\97lue") and Q[T.Name] then
                        local Q = T.Value
                        if Q and Q ~= "" and Q ~= "None" and Q ~= "\110\x69l" then
                            z = Q
                            break
                        end
                    end
                end
            end
            if not z then
                for Q, Q in ipairs(g) do
                    local T = i:GetAttribute(Q)
                    if T and type(T) == "\z\u{073}tring" and T ~= "" and T ~= "\zNone" then
                        z = T
                        break
                    end
                end
            end
            if not z then
                local Q = i:FindFirstChildOfClass("\72um\97n\z  oi\u{64}")
                if Q then
                    for T, T in ipairs(g) do
                        local g = Q:GetAttribute(T)
                        if g and type(g) == "\115t\114i\110\u{67}" and g ~= "" and g ~= "None" then
                            z = g
                            break
                        end
                    end
                end
            end
            l[i] = z or false
            f[i] = p
            return z
        end
    end,
    Ep = function(i)
        local l = i[3]
        local f = i[7]
        local Q = i[6]
        local g = i[5]
        local p = i[1]
        local z = i[2]
        local T = i[8]
        local I = i[4]
        local x = i[0]
        return function()
            local i = os.clock()
            if i - z[1][z[3]] >= 3 then
                z[1][z[3]] = i
                g[1][g[3]] = T:GetPlayers()
                p[1][p[3]] = 0
            end
            local z = #g[1][g[3]]
            if z > 0 and p[1][p[3]] < z then
                local T = math.min(p[1][p[3]] + 2, z)
                for e = p[1][p[3]] + 1, T do
                    local X = g[1][g[3]][e]
                    if X and X ~= x and X.Parent then
                        local g = X.Character
                        if not g or not g.Parent then
                            local g = f.Get(X)
                            if g then
                                I.CharDataCache[X] = nil
                            end
                        else
                            local g = I.CharDataCache[X]
                            if g and (not g.character or not g.character.Parent) then
                                I.CharDataCache[X] = nil
                            end
                        end
                    elseif X and not X.Parent then
                        I.CharDataCache[X] = nil
                    end
                end
                p[1][p[3]] = T
                if p[1][p[3]] >= z then
                    f.Cleanup()
                end
            end
            if i - Q[1][Q[3]] >= 15 then
                if l[1][l[3]] == 0 then
                    l[1][l[3]] = 1
                end
            end
            if l[1][l[3]] == 1 then
                Q[1][Q[3]] = i
                I.CleanupInvalidPlayers()
                l[1][l[3]] = 2
            elseif l[1][l[3]] == 2 then
                I.CleanupNPCESP()
                l[1][l[3]] = 0
            end
        end
    end,
    _9 = function(i)
        local l = i[1]
        local f = i[0]
        local Q = i[2]
        return function(i)
            if not i then
                return true
            end
            local g = l.Get(f)
            if g then
                if i:IsDescendantOf(g) then
                    return true
                end
                if i == g then
                    return true
                end
                if i.Parent == g then
                    return true
                end
            end
            local l = Q.GetPartOwner(i)
            if l then
                if l == f then
                    return true
                end
                if l.UserId == f.UserId then
                    return true
                end
            end
            local l = i.Parent
            while l do
            __qv_tick()
                if l:IsA("Mo\z  del") then
                    if l.Name == f.Name then
                        return true
                    end
                    local i = l:FindFirstChildOfClass("\x48u\u{006D}ano\z \u{069}d")
                    if i then
                        if l == g then
                            return true
                        end
                        break
                    end
                end
                l = l.Parent
            end
            return false
        end
    end,
    i9 = function(i)
        local l = i[17]
        local f = i[1]
        local Q = i[15]
        local g = i[11]
        local p = i[9]
        local z = i[2]
        local T = i[7]
        local I = i[6]
        local x = i[5]
        local e = i[16]
        local X = i[0]
        local D = i[10]
        local F = i[12]
        local B = i[13]
        local n = i[3]
        local L = i[14]
        local v = i[8]
        local S = i[19]
        local M = i[4]
        local C = i[18]
        return function()
            if game.GameId ~= 1054526971 then
                return {}
            end
            n._SetupBRM5Tracking()
            local i = T() or n._GetBRM5CameraLocalModel(z.Get(l))
            if n._brm5LastLocalChar ~= i then
                n._brm5LastLocalChar = i
                n._brm5CacheTime = 0
            end
            local l = os.clock()
            if l - n._brm5CacheTime < 0.35 then
                return n._brm5Cache
            end
            local z = {}
            local T = {}
            local y = false
            pcall(function()
                for w in pairs(n._brm5Humanoids) do
                    local U = w.Parent
                    if not U or not U.Parent then
                        n._brm5Humanoids[w] = nil
                    elseif
                        U:IsA("Mod\z  el")
                        and U ~= i
                        and (U.Name == B[1][B[3]] or U.Name == "M\u{061}\z\108\101" or U.Name == "Fem\97le")
                        and not (f[1][f[3]] and U:IsDescendantOf(f[1][f[3]]))
                        and U:FindFirstChild("Root")
                        and w.Health >= 0.01
                    then
                        local B = U:FindFirstChild("Roo\z t")
                        if B then
                            local J = g(U)
                            if J then
                                Q[J] = true
                                if not M[J] then
                                    y = true
                                end
                            end
                            T[#T + 1] =
                                { model = U, humanoid = w, rootPart = B, head = U:FindFirstChild("\72\101\u{0061}d")
                                    or B, uid = J }
                        end
                    end
                end
            end)
            if y or not D[1][D[3]] then
                x(false)
            end
            local Q = nil
            do
                local g = X(i)
                if g then
                    Q = g.Position
                elseif f[1][f[3]] then
                    Q = f[1][f[3]].CFrame.Position
                end
            end
            local g, x = S(i)
            local X = x and x > 0
            local x = false
            if X then
                for X, X in ipairs(T) do
                    if X.uid and g and g[X.uid] then
                        x = true
                        break
                    end
                end
            end
            local X = {}
            local D = nil
            local B = math.huge
            for S, S in ipairs(T) do
                local T = S.model
                local M = S.uid and C[1][C[3]][S.uid] or nil
                if M and not (not M.character and not M.rootPart or L(M, T)) then
                    M = nil
                end
                local L = S.uid and g and g[S.uid] == true
                local g = L or e(M) or F(T)
                if not g then
                    local g = I(M)
                    local e = not g
                    local g = M and M.owner
                    local L = {
                        _isBRM5Player = true,
                        _brm5OwnerPending = e,
                        _brm5AimSafe = not e or x,
                        character = T,
                        humanoid = S.humanoid,
                        rootPart = S.rootPart,
                        head = S.head,
                        isR15 = T:FindFirstChild("\u{55}p\u{070}e\114T\z  \u{06F}rso") ~= nil,
                        name = g and g.Name or M and M.ownerName or "\80\u{006C}\x61yer",
                        username = g and g.Name or nil,
                        displayName = g and g.DisplayName or nil,
                        upperTorso = T:FindFirstChild("U\u{0070}p\u{0065}\z\x72\u{54}o\114\x73o"),
                        lowerTorso = T:FindFirstChild("\u{004C}o\z\119\u{065}\x72\x54or\u{0073}\x6F"),
                        leftUpperArm = T:FindFirstChild("LeftUp\u{0070}\101r\u{041}rm"),
                        rightUpperArm = T:FindFirstChild("R\105g\104\116\u{0055}ppe\u{0072}\65rm"),
                        leftLowerArm = T:FindFirstChild("\76ef\116Lowe\114Arm"),
                        rightLowerArm = T:FindFirstChild("\x52igh\116\76ow\u{065}rAr\109"),
                        leftHand = T:FindFirstChild("\z  L\u{0065}ftH\x61nd"),
                        rightHand = T:FindFirstChild("\zR\105gh\116\z  \u{48}\97nd"),
                        leftUpperLeg = T:FindFirstChild("\x4Ce\102\116U\u{70}pe\u{72}Leg"),
                        rightUpperLeg = T:FindFirstChild("\u{052}\105ght\x55\x70\112\u{0065}rLeg"),
                        leftLowerLeg = T:FindFirstChild("Le\102\116\x4C\z  owe\114\76\u{0065}\z g"),
                        rightLowerLeg = T:FindFirstChild("\z  \u{052}ig\u{068}\u{0074}\u{004C}o\u{0077}er\x4C\x65g"),
                        leftFoot = T:FindFirstChild("\76\z e\102\116\70\z  \u{06F}\z \111t"),
                        rightFoot = T:FindFirstChild("R\x69gh\z  tFo\111t"),
                    }
                    local g = math.huge
                    if e and Q and not x then
                        local x = S.rootPart.Position
                        local e, S, M = x.X - Q.X, x.Y - Q.Y, x.Z - Q.Z
                        g = e * e + S * S + M * M
                        if g < B then
                            B = g
                            D = T
                        end
                    end
                    X[#X + 1] = { model = T, data = L }
                end
            end
            for Q, Q in ipairs(X) do
                if Q.model ~= D then
                    if Q.data and Q.data._isBRM5Player == true then
                        Q.data._brm5AimSafe = true
                    end
                    z[Q.model] = Q.data
                end
            end
            for Q, g in pairs(n._brm5Cache) do
                local T = v(Q, false)
                if
                    not z[Q]
                    and Q
                    and Q.Parent
                    and Q ~= i
                    and g
                    and (I(T) or g._brm5OwnerPending == true or g.username ~= nil or g.displayName ~= nil)
                    and not p(Q, false)
                    and not F(Q)
                    and Q:FindFirstChild("R\111o\u{0074}")
                    and not (f[1][f[3]] and Q:IsDescendantOf(f[1][f[3]]))
                    and g.humanoid
                    and g.humanoid.Parent
                    and g.humanoid.Health >= 0.01
                then
                    z[Q] = g
                end
            end
            n._brm5Cache = z
            n._brm5CacheTime = l
            return z
        end
    end,
    vp = function(i)
        local l = i[2]
        local f = i[3]
        local Q = i[1]
        local g = i[0]
        local p = i[5]
        local z = i[4]
        return function()
            local i = os.clock()
            if i - g[1][g[3]] < 0.006944444444444444 then
                return
            end
            g[1][g[3]] = i
            local i = z.CurrentCamera
            local g = i and p.Get(f)
            local f = g
                and (
                    g:FindFirstChild("\u{48}um\97\z\110\z \111idR\u{6F}\u{006F}t\80ar\z t")
                    or g:FindFirstChild("R\z  o\u{06F}\u{74}")
                    or g:FindFirstChild("\z T\111\114s\x6F")
                )
            local g = f and f.Position or i and i.CFrame.Position
            local f = i and i.ViewportSize
            if not Q.Config.RenderWaypoints then
                if Q._wpWasEnabled then
                    Q._HideAllWPDrawings()
                    Q._wpWasEnabled = false
                end
            else
                Q._wpWasEnabled = true
                Q._SyncWPDrawings()
                if not i then
                    Q._HideAllWPDrawings()
                else
                    for p, z in pairs(Q.Waypoints) do
                        local T = Q._wpDrawings[p]
                        if not T then
                            continue
                        end
                        local I = z.Position or z.CFrame.Position
                        local z, x = i:WorldToViewportPoint(I)
                        if not x then
                            T.Name.Visible = false
                            T.Distance.Visible = false
                            continue
                        end
                        local x = math.clamp(z.X, 0, f.X)
                        local e = math.clamp(z.Y, 0, f.Y)
                        local z = math.floor((g - I).Magnitude + 0.5)
                        T.Name.Position = Vector2.new(x, e - l.TEXT_SIZE - 2)
                        T.Name.Text = p
                        T.Name.Visible = true
                        T.Distance.Position = Vector2.new(x, e + 2)
                        T.Distance.Text = z .. "m"
                        T.Distance.Visible = true
                    end
                end
            end
            if not Q.Config.RenderDeathPosition or not Q.LastDeathPosition then
                if Q._deathWasEnabled then
                    Q._HideDeathDrawing()
                    Q._deathWasEnabled = false
                end
            else
                if not Q._deathDrawings then
                    Q._CreateDeathDrawing()
                end
                Q._deathWasEnabled = true
                if not i then
                    Q._HideDeathDrawing()
                else
                    local p = Q._deathDrawings
                    local z = Q.LastDeathPosition
                    local Q, T = i:WorldToViewportPoint(z)
                    if not T then
                        p.Name.Visible = false
                        p.Distance.Visible = false
                    else
                        local i = math.clamp(Q.X, 0, f.X)
                        local T = math.clamp(Q.Y, 0, f.Y)
                        local f = math.floor((g - z).Magnitude + 0.5)
                        p.Name.Position = Vector2.new(i, T - l.TEXT_SIZE - 2)
                        p.Name.Visible = true
                        p.Distance.Position = Vector2.new(i, T + 2)
                        p.Distance.Text = f .. "\z m"
                        p.Distance.Visible = true
                    end
                end
            end
        end
    end,
    nZ = function(i, l, f, Q, g, p)
        local z
        f = 18
        repeat
        __qv_tick()
            if f > 20.0 then
                f = i:sZ(l, p, g, f)
                continue
            elseif f < 20.0 then
                g[13] = p.readu16
                if not l[31256] then
                    f = -1349209661 + (
                            i.hU((i.XU((i.qU(i.mp[4] + i.mp[6], i.mp[7], l[27059])), i.mp[3])) + i.mp[4] - i.mp[9])
                        );
                    (l)[31256] = f
                else
                    f = l[31256]
                end
            else
                if f < 73.0 and f > 18.0 then
                    (g)[15] = i.Hp
                    break
                end
            end
        until false
        (g)[16] = nil
        (g)[17] = nil
        f = 102
        repeat
        __qv_tick()
            z, f = i:lZ(f, p, l, g)
            if z == 20336 then
                break
            else
                if z ~= 45333 then
                else
                    continue
                end
            end
        until false
        (g)[18] = p.readf32;
        (g)[19] = nil
        Q = nil
        (g)[20] = nil
        return Q, f
    end,
    OZ = function(i, l, f, Q)
        l[49] = nil
        Q = 56
        while true do
        __qv_tick()
            if Q < 42.0 then
                (l)[49] = function()
                    local g = l[44]()
                    local p = l[24](b, l[4], g);
                    (l)[4] = l[4] + g
                    return p
                end
                break
            else
                if Q < 56.0 and Q > 42.0 then
                    Q = i:WZ(l, Q, f)
                    continue
                else
                    if Q > 55.0 then
                        Q = i:tZ(l, f, Q)
                        continue
                    else
                        if Q < 55.0 and Q > 1.0 then
                            (l)[48] = i.Ip
                            if not f[26481] then
                                Q = 1966282744
                                    + (
                                        (
                                            i._U(
                                                (i.cU(f[29150] - f[9078] < f[1005] and f[22211] or f[8908], f[29150]))
                                                            ~= f[9078]
                                                        and i.mp[9]
                                                    or i.mp[7],
                                                f[13975]
                                            )
                                        ) - i.mp[6]
                                    )
                                f[26481] = Q
                            else
                                Q = f[26481]
                            end
                        end
                    end
                end
            end
        end
        (l)[50] = nil
        return Q
    end,
    L0 = function(i, l, f, Q, g, p)
        if l[25] then
            i:M0(p, l, Q, f)
        else
            g[f] = l[23][Q]
        end
    end,
    op = function(i)
        local l = i[0]
        local f = i[1]
        return function(i)
            if not l.Config.AutoRejoinEnabled then
                return
            end
            if i:IsA("\84\z\101x\u{74}\u{4C}\z  ab\z\u{0065}\108") or i:IsA("Te\120t\x42u\x74ton") then
                task.delay(1.5, f)
            end
        end
    end,
    V9 = function(i)
        local l = i[2]
        local f = i[1]
        local Q = i[0]
        return function()
            if not l.Config.NoClip then
                return
            end
            if not Q[1][Q[3]] then
                return
            end
            for i = 1, #f do
                local l = f[i]
                if l and l.Parent then
                    l.CanCollide = false
                end
            end
        end
    end,
    G0 = function(i, i, l, f, Q, g)
        g = (l % 8)
        Q = i[45]()
        f = 70
        return Q, g, f
    end,
    Ap = "\114ea\z \x64\x75\x38",
    IZ = function(i, i, l)
        l = i[14876]
        return l
    end,
    a = function(i)
        local l = i[2]
        local f = i[0]
        local Q = i[1]
        return function(i, g)
            if not i then
                return
            end
            if not g then
                l.HideOOVArrow(i)
            end
            if i._isHidden then
                return
            end
            i._isHidden = true
            for l = 1, #Q do
                local g = i[Q[l]]
                if g then
                    g.Visible = false
                end
            end
            if i.Skeleton then
                for l = 1, #f do
                    local Q = i.Skeleton[f[l]]
                    if Q then
                        Q.Visible = false
                    end
                end
            end
            if i.Highlight then
                pcall(function()
                    i.Highlight:Destroy()
                end)
                i.Highlight = nil
            end
            if i.QuailLogo then
                i.QuailLogo.Visible = false
            end
        end
    end,
    P0 = function(i) end,
    vZ = function(i, l, f, Q, g, p)
        f[21] = nil
        g = 61
        repeat
        __qv_tick()
            if g > 119.0 then
                Q = i.Wp;
                (f)[20] = i.tp.yield
                if not p[32699] then
                    g = (
                        119
                        + (
                            i.jU(
                                (
                                    (
                                                i.mU(
                                                    (i.mU(i.mp[8] > i.mp[8] and p[13975] or i.mp[9], p[17501])),
                                                    p[17501]
                                                )
                                            )
                                            > i.mp[4]
                                        and i.mp[9]
                                    or p[13975]
                                ) - g
                            )
                        )
                    );
                    (p)[32699] = g
                else
                    g = p[32699]
                end
                continue
            else
                if g < 120.0 and g > 61.0 then
                    (f)[21] = 4503599627370496
                    break
                else
                    if g < 119.0 then
                        g = i:yZ(f, l, p, g)
                        continue
                    end
                end
            end
        until false
        return g, Q
    end,
    e0 = function(i) end,
    U9 = function(i)
        local l = i[1]
        local f = i[3]
        local Q = i[5]
        local g = i[2]
        local p = i[0]
        local z = i[4]
        return function()
            if not g.Config.Enabled then
                g.ResetAllHitboxes()
                return
            end
            local i = g.Config.Size
            g._currentExpandSize = Vector3.new(i, i, i)
            g.CleanLocalPlayerParts()
            if not f.NPCOnly then
                for i, i in pairs(Q:GetPlayers()) do
                    if i and i ~= z and i.UserId ~= z.UserId and i.Name ~= z.Name then
                        local Q = p.Get(i)
                        if Q then
                            local p = Q:FindFirstChildOfClass("H\u{75}m\x61noi\z  d")
                            if not p or p.Health <= 0 then
                                g.ResetHitbox(i)
                                continue
                            end
                        end
                        g.ExpandHitbox(i)
                    end
                end
            end
            if f.NPCDetection then
                local i = l.GetNPCs()
                for l, l in pairs(i) do
                    if l and l.character and l.humanoid then
                        if l.humanoid.Health > 0 then
                            pcall(g.ExpandNPCHitbox, l)
                        else
                            local i = l.character
                            if i then
                                for l, l in ipairs(i:GetChildren()) do
                                    if l:IsA("B\97se\u{0050}a\x72\z t") then
                                        g.RestoreOriginalSize(l)
                                        g.RemoveVisualization(l)
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end,
    JU = function(i, l, f, Q)
        for g = 32, 127, 95 do
            if g == 127 then
                (f[52])[14] = f[46]
            else
                if g == 32 then
                    (f[52])[13] = i.Up
                    continue
                end
            end
        end
        f[52][10] = f[36]
        f[52][8] = i.mp;
        (f[52])[4] = f[38]
        Q = 50
        while true do
        __qv_tick()
            if Q > 52.0 then
                Q = i:RU(Q, f)
                continue
            elseif Q > 50.0 and Q < 105.0 then
                (f[52])[9] = f[47];
                (f[52])[6] = f[8]
                break
            else
                if Q < 52.0 then
                    (f[52])[11] = l
                    Q = 105
                    continue
                end
            end
        end
        return Q
    end,
    w = function(i)
        local l = i[2]
        local f = i[0]
        local Q = i[1]
        return function(i)
            local g = Q.CharResolver or CharResolver
            local Q = g and g.Get and g.Get(i) or i.Character
            if not Q or not Q.Parent then
                return nil
            end
            for i, i in ipairs(l) do
                local l = Q:GetAttribute(i)
                if l ~= nil and l ~= "" then
                    local i = tostring(l)
                    return { id = i, name = i, color = f(i) }
                end
            end
            return nil
        end
    end,
    x = function(i)
        local l = i[0]
        local f = i[2]
        local Q = i[1]
        return function(i)
            for g, g in ipairs(Q) do
                local p = i:FindFirstChild(g)
                if p and p:IsA("B\111\z\111lVa\z lue") and p.Value == true then
                    return { id = g, name = g, color = l(g) }
                end
            end
            local g = f.CharResolver or CharResolver
            local f = g and g.Get and g.Get(i) or i.Character
            if f and f.Parent then
                for i, i in ipairs(Q) do
                    local Q = f:FindFirstChild(i)
                    if Q and Q:IsA("\x42\111o\u{6C}\86\u{61}lu\x65") and Q.Value == true then
                        return { id = i, name = i, color = l(i) }
                    end
                end
            end
            return nil
        end
    end,
    J9 = function(i)
        local l = i[0]
        return function()
            local i = l.Config.HitChance
            if i >= 100 then
                return true
            end
            if i <= 0 then
                return false
            end
            return math.random() * 100 <= i
        end
    end,
    I0 = function(i, i, l, f, Q)
        Q = 100
        if f[50] == f[35] then
            return i, -1, Q
        else
            if not (l <= 50.0) then
                i = -f[36]()
            else
                i = f[49]()
            end
        end
        return i, 62488, Q
    end,
    v = function(i)
        local l = i[0]
        local f = i[3]
        local Q = i[2]
        local g = i[4]
        local p = i[1]
        local z = i[5]
        return function(i)
            if not i then
                return nil
            end
            local T = i.Character
            if T and T.Parent then
                return T
            end
            local T = os.clock()
            local I = p._cache[i]
            if I then
                local x = I.char
                local e = x and p._TTL or p._nilTTL
                if T - I.time < e then
                    if x and x.Parent then
                        return x
                    end
                    if not x then
                        return nil
                    end
                end
            end
            local I = z:FindFirstChild(i.Name)
            if I and I:IsA("\z Mo\x64e\108") then
                local z = I:FindFirstChildOfClass("\72\u{75}\109\z  an\111\z  id")
                if z and z.Health > 0 then
                    local z = Q:GetPlayerFromCharacter(I)
                    if not z or z == i then
                        p._cache[i] = { char = I, time = T }
                        p._resolvedSet[I] = i
                        return I
                    end
                end
            end
            if i == g and l() then
                local l = f()
                if l then
                    local f = l:FindFirstChildOfClass("\x48um\x61n\111\105d")
                    if f and f.Health > 0 then
                        p._cache[i] = { char = l, time = T }
                        p._resolvedSet[l] = i
                        return l
                    end
                end
            end
            p._cache[i] = { char = nil, time = T }
            return nil
        end
    end,
    y = function(i)
        local l = i[0]
        return function(i)
            local f = l.GetInfo(i)
            return f and f.color or nil
        end
    end,
    Rp = function(i)
        local l = i[4]
        local f = i[2]
        local Q = i[3]
        local g = i[1]
        local p = i[5]
        local z = i[0]
        return function(i)
            if not z.Config.Enabled then
                return
            end
            if not ConflictManager.CanRun("Fr\101e\99am") then
                return
            end
            if Q[1][Q[3]].CameraType ~= Enum.CameraType.Scriptable then
                Q[1][Q[3]].CameraType = Enum.CameraType.Scriptable
            end
            if not g then
                pcall(function()
                    if l.MouseBehavior ~= Enum.MouseBehavior.LockCenter then
                        l.MouseBehavior = Enum.MouseBehavior.LockCenter
                    end
                end)
            end
            if g then
                local l = f.Get(p)
                if l then
                    local T = l:FindFirstChild("\72uma\u{06E}\111idRo\111tPar\x74")
                        or l:FindFirstChild("R\z \111\u{06F}t")
                    local I = l:FindFirstChildOfClass("\zH\u{0075}man\111\105d")
                    if T and z.State.CharacterCFrame then
                        T.AssemblyLinearVelocity = Vector3.zero
                        T.AssemblyAngularVelocity = Vector3.zero
                        T.CFrame = z.State.CharacterCFrame
                    end
                    if I then
                        I:ChangeState(Enum.HumanoidStateType.Physics)
                        if I.Jump then
                            I.Jump = false
                            z.State._mobileGoUp = true
                            task.delay(0.15, function()
                                z.State._mobileGoUp = false
                            end)
                        end
                    end
                end
            end
            local l = CFrame.fromEulerAnglesYXZ(z.State.Rotation.X, z.State.Rotation.Y, 0)
            local T = Vector3.new(0, 0, 0)
            local I = z.State.Keys
            local x = I.W or I.S or I.A or I.D
            if x then
                if I.W then
                    T = T + Vector3.new(0, 0, -1.0)
                end
                if I.S then
                    T = T + Vector3.new(0, 0, 1)
                end
                if I.A then
                    T = T + Vector3.new(-1.0, 0, 0)
                end
                if I.D then
                    T = T + Vector3.new(1, 0, 0)
                end
            elseif g then
                local x = f.Get(p)
                local f = x and x:FindFirstChildOfClass("\u{048}\x75ma\x6E\zo\105\x64")
                if f then
                    local p = f.MoveDirection
                    if p and p.Magnitude > 0.1 then
                        local f = l.LookVector
                        local x = l.RightVector
                        local e = Vector3.new(f.X, 0, f.Z)
                        local f = Vector3.new(x.X, 0, x.Z)
                        if e.Magnitude > 0.001 then
                            e = e.Unit
                        end
                        if f.Magnitude > 0.001 then
                            f = f.Unit
                        end
                        local x = p:Dot(e)
                        local e = p:Dot(f)
                        T = T + l.LookVector * x + l.RightVector * e
                    end
                end
            end
            local f = I.E or z.State._mobileGoUp
            local p = I.Q
            if f then
                T = T + Vector3.new(0, 1, 0)
            end
            if p then
                T = T + Vector3.new(0, -1.0, 0)
            end
            if T.Magnitude > 0 then
                T = T.Unit
                local f = z.State.Sprinting and z.Config.SprintSpeed or z.Config.Speed
                local p = f * 60
                local f = p * i
                local i
                if not g then
                    i = l:VectorToWorldSpace(T)
                else
                    i = T
                end
                z.State.Position = z.State.Position + i * f
            end
            Q[1][Q[3]].CFrame = CFrame.new(z.State.Position) * l
        end
    end,
    QU = function(i, l)
        local f = 3
        repeat
        __qv_tick()
            if f == 3.0 then
                f = i:dU(f, l)
                continue
            else
                if f ~= 6.0 then
                else
                    i:iU(l)
                    break
                end
            end
        until false
    end,
    y9 = function(i)
        local l = i[6]
        local f = i[1]
        local Q = i[2]
        local g = i[3]
        local p = i[8]
        local z = i[0]
        local T = i[4]
        local I = i[5]
        local x = i[7]
        return function(i, e)
            if not i then
                return
            end
            e = e or 0.016666666666666666
            local X = e * 240
            local D = I.CurrentCamera
            if not D then
                return
            end
            if Q.Config.AimShakeEnabled and Q.Config.AimShakeIntensity > 0 then
                local I = D.CFrame.LookVector
                local F = true
                if T[1][T[3]] then
                    local B = (I - T[1][T[3]]).Magnitude
                    F = B > 0.0005
                end
                T[1][T[3]] = I
                if F then
                    local T = 4.5 * e
                    g[1][g[3]] = g[1][g[3]] + T
                    l[1][l[3]] = l[1][l[3]] + T * 1.37
                    local T = math.sin(g[1][g[3]] * 2.7) * 0.5
                        + math.sin(g[1][g[3]] * 5.3 + 1.7) * 0.3
                        + math.sin(g[1][g[3]] * 11.1 + 3.2) * 0.2
                    local g = math.sin(l[1][l[3]] * 3.1) * 0.5
                        + math.sin(l[1][l[3]] * 6.7 + 2.1) * 0.3
                        + math.sin(l[1][l[3]] * 12.3 + 4.5) * 0.2
                    local l = Q.Config.AimShakeIntensity * 0.015
                    i = i + Vector3.new(T * l, g * l, 0)
                end
            end
            local l = Q.State.Platform
            local l = Q.Config.AimMethod
            local g = l == "\67ame\114a"
            if not g then
                if not f[1][f[3]]() then
                    g = true
                end
            end
            if g then
                local l = D.CFrame
                local f = l.Position
                local g = f
                if z.Config.LongNeck and z.Config.LongNeckHeight > 0 then
                    g = f + Vector3.new(0, z.Config.LongNeckHeight, 0)
                end
                local T = CFrame.lookAt(g, i)
                local g = 1 / math.max(Q.Config.Smoothness, 1)
                local I = math.min(g * X, 1)
                D.CFrame = CFrame.new(f) * l:Lerp(T, I).Rotation
            else
                local l, f
                local g = z.Config.LongNeck and z.Config.LongNeckHeight > 0
                if g then
                    local g = D.CFrame
                    D.CFrame = g + Vector3.new(0, z.Config.LongNeckHeight, 0)
                    l, f = D:WorldToViewportPoint(i)
                    D.CFrame = g
                else
                    l, f = D:WorldToViewportPoint(i)
                end
                if not f then
                    return
                end
                local f = p:GetMouseLocation()
                local g = l.X - f.X
                local p = l.Y - f.Y
                local l = math.sqrt(g * g + p * p)
                if l < 1 then
                    return
                end
                local l = math.max(Q.Config.Smoothness + 3, 1)
                local f = g / l * X
                local T = p / l * X
                if math.abs(f) > math.abs(g) then
                    f = g
                end
                if math.abs(T) > math.abs(p) then
                    T = p
                end
                local l = x[1][x[3]](f, T)
                if not l then
                    local l = D.CFrame
                    local f = l.Position
                    local g = f
                    if z.Config.LongNeck and z.Config.LongNeckHeight > 0 then
                        g = f + Vector3.new(0, z.Config.LongNeckHeight, 0)
                    end
                    local p = CFrame.lookAt(g, i)
                    local i = 1 / math.max(Q.Config.Smoothness, 1)
                    local Q = math.min(i * X, 1)
                    D.CFrame = CFrame.new(f) * l:Lerp(p, Q).Rotation
                end
            end
        end
    end,
    Q9 = function(i)
        local l = i[0]
        local f = i[1]
        return function(i)
            if not i then
                return
            end
            if i._isHidden then
                return
            end
            i._isHidden = true
            for Q = 1, #f do
                local g = i[f[Q]]
                if g then
                    g.Visible = false
                end
            end
            if i.Skeleton then
                for f = 1, #l do
                    local Q = i.Skeleton[l[f]]
                    if Q then
                        Q.Visible = false
                    end
                end
                table.clear(i._prevSkelScreen)
            end
            if i.Highlight then
                pcall(function()
                    i.Highlight:Destroy()
                end)
                i.Highlight = nil
            end
        end
    end,
    RZ = function(i, l, f, Q)
        (l)[23] = nil
        if not not f[29150] then
            Q = f[29150]
        else
            (f)[12197] = 327066795 + (
                    (i.mU((i.jU((i.XU(Q + f[25354], f[30433], i.mp[1])))), f[25354]))
                    + f[28324]
                    - i.mp[7]
                )
            Q = -15
                + (
                    (
                                i.cU(
                                    (
                                        (i.YU(f[31256] >= i.mp[2] and f[9078] or i.mp[8], f[32699])) < i.mp[2]
                                            and f[17501]
                                        or f[9078]
                                    ) + f[32699],
                                    f[25354]
                                )
                            )
                            ~= f[17501]
                        and f[27059]
                    or i.mp[8]
                )
            f[29150] = Q
        end
        return Q
    end,
    p = function()
        return function(i)
            if not i or not i._oovVisible then
                return
            end
            i._oovVisible = false
            if i.OOVArrow then
                i.OOVArrow.Visible = false
            end
            if i.OOVArrowOutline then
                i.OOVArrowOutline.Visible = false
            end
        end
    end,
    z0 = function(i, i, l, f, Q, g, p)
        if not (f > 32.0) then
            g[p + 2.0] = Q
            return f, 26789, g
        else
            f = 5
            g = i[23][l]
            return f, 20190, g
        end
        return f, nil, g
    end,
    xp = function(i)
        local l = i[0]
        local f = i[1]
        local Q = i[3]
        local g = i[4]
        local p = i[2]
        return function(i)
            if not l.Config.Enabled or not l.State.IsAiming then
                return
            end
            local z = os.clock()
            if z - Q[1][Q[3]] < 0.004166666666666667 then
                return
            end
            Q[1][Q[3]] = z
            local Q = l.Config.AimMethod == "\83\z  \105le\x6Et \z\u{0041}\x69\109"
            local l, T = pcall(f, z, Q, i)
            g()
            if not l and p and p.DebugMode then
                warn("[Q\z u\z  \x61\105\x6C\u{020}Ai\109\z  bot\u{005D}", T)
            end
        end
    end,
    c = function()
        return function(i)
            local l = i:FindFirstChildOfClass("Hu\109an\x6Fid")
            local f = i:FindFirstChild("\72\zuman\111i\x64Roo\116Pa\z  r\x74")
                or i:FindFirstChild("\u{052}oot")
                or i:FindFirstChild("Torso")
                or i:FindFirstChild("\85\x70per\z\84\111rso")
                or i:FindFirstChild("\76o\119\101\x72Torso")
            if not f then
                local Q, g = pcall(function()
                    return i.PrimaryPart
                end)
                if Q and g then
                    f = g
                end
            end
            local Q = i:FindFirstChild("\72\zea\z d")
            if Q and not Q:IsA("B\u{061}\zs\u{065}P\97\114t") then
                local g = Q:FindFirstChildOfClass("B\97s\101Part")
                if g then
                    Q = g
                else
                    Q = nil
                end
            end
            if not Q then
                for g, g in ipairs(i:GetChildren()) do
                    if g:IsA("\77od\ze\108") and g.Name == "\x48\101ad" then
                        Q = g:FindFirstChildOfClass("B\x61s\x65\u{50}ar\116")
                        break
                    end
                end
            end
            if not l or not f then
                return nil
            end
            if not Q then
                Q = f
            end
            local g = i:FindFirstChild("U\112\zper\x54orso") ~= nil
            return {
                character = i,
                humanoid = l,
                rootPart = f,
                head = Q,
                isR15 = g,
                name = i.Name,
                upperTorso = g and i:FindFirstChild("\z U\112\112er\84\z or\115o") or nil,
                lowerTorso = g and i:FindFirstChild("\x4Cow\z  e\zrT\x6F\114\115\x6F") or nil,
                leftUpperArm = g and i:FindFirstChild("\x4C\u{65}\z  ftUpperAr\z  m") or nil,
                rightUpperArm = g and i:FindFirstChild("Rig\104tU\112p\101r\65r\109") or nil,
                leftLowerArm = g and i:FindFirstChild("Left\z  \u{04C}\111w\101\114Arm") or nil,
                rightLowerArm = g and i:FindFirstChild("Ri\z  gh\116\u{04C}owe\114A\u{0072}m") or nil,
                leftHand = g and i:FindFirstChild("Le\x66tHa\110\x64") or nil,
                rightHand = g and i:FindFirstChild("\82ight\u{48}\z a\u{06E}\x64") or nil,
                leftUpperLeg = g and i:FindFirstChild("Le\102\116\z U\112p\101rL\x65g") or nil,
                rightUpperLeg = g and i:FindFirstChild("\82\105\103h\116U\x70p\u{65}rLeg") or nil,
                leftLowerLeg = g and i:FindFirstChild("L\u{65}f\116Lo\z w\u{065}r\z\76\u{65}g") or nil,
                rightLowerLeg = g and i:FindFirstChild("Righ\u{074}\x4Co\x77er\z  \x4Ce\x67") or nil,
                leftFoot = g and i:FindFirstChild("\76\u{0065}\102t\z  F\111\u{6F}\116") or nil,
                rightFoot = g and i:FindFirstChild("Ri\u{0067}h\z \116\z  Foo\116") or nil,
                torso = not g and i:FindFirstChild("Tors\u{006F}") or nil,
                leftArm = not g and i:FindFirstChild("\u{04C}\x65ft\32A\x72m") or nil,
                rightArm = not g and i:FindFirstChild("Righ\zt A\x72m") or nil,
                leftLeg = not g and i:FindFirstChild("Le\102t L\z\101g") or nil,
                rightLeg = not g and i:FindFirstChild("\82igh\116 \u{004C}eg") or nil,
            }
        end
    end,
    E9 = function(i)
        local l = i[6]
        local f = i[3]
        local Q = i[5]
        local g = i[7]
        local p = i[0]
        local z = i[2]
        local T = i[4]
        local I = i[1]
        return function(i, x, e)
            local X = p.NPCObjects[i]
            if not X then
                return
            end
            if not p.Config.Enabled or not T.NPCDetection and game.GameId ~= 1054526971 then
                p.HideNPCESP(X)
                return
            end
            if not x or not x.rootPart or not x.rootPart.Parent then
                p.HideNPCESP(X)
                return
            end
            if not x.humanoid or x.humanoid.Health <= 0 then
                p.HideNPCESP(X)
                return
            end
            if not e then
                p.HideNPCESP(X)
                return
            end
            local T = (e.Position - x.rootPart.Position).Magnitude
            if T > p.Config.MaxDistance then
                p.HideNPCESP(X)
                return
            end
            local e = x.rootPart.Position
            local D = x.head and x.head.Position or e + Vector3.new(0, 2, 0)
            local F = D + Vector3.new(0, 0.5, 0)
            local D = e - Vector3.new(0, 3, 0)
            local e, B = I[1][I[3]]:WorldToViewportPoint(F)
            local F, n = I[1][I[3]]:WorldToViewportPoint(D)
            if not B and not n then
                p.HideNPCESP(X)
                return
            end
            local D, B = e.X, e.Y
            local e, n = F.X, F.Y
            local F = math.abs(n - B)
            local L = F * 0.5
            local v = X._box
            v.PosX = D - L * 0.5
            v.PosY = B
            v.SizeX = L
            v.SizeY = F
            v.TopX = D
            v.TopY = B
            v.BotX = e
            v.BotY = n
            v.CenterX = (D + e) * 0.5
            v.CenterY = (B + n) * 0.5
            X._isHidden = false
            if X._hasPrevBox then
                v.PosX = X._prevPosX + (v.PosX - X._prevPosX) * 0.65
                v.PosY = X._prevPosY + (v.PosY - X._prevPosY) * 0.65
                v.SizeX = X._prevSizeX + (v.SizeX - X._prevSizeX) * 0.65
                v.SizeY = X._prevSizeY + (v.SizeY - X._prevSizeY) * 0.65
                v.TopX = v.PosX + v.SizeX * 0.5
                v.TopY = v.PosY
                v.BotX = v.TopX
                v.BotY = v.PosY + v.SizeY
                v.CenterX = v.TopX
                v.CenterY = v.PosY + v.SizeY * 0.5
            end
            X._prevPosX = v.PosX
            X._prevPosY = v.PosY
            X._prevSizeX = v.SizeX
            X._prevSizeY = v.SizeY
            X._hasPrevBox = true
            local e = x._isBRM5Player == true
            local D = e and p.IsVisible(x, i) or false
            local i = e and (D and p.Config.VisibleColor or p.Config.HiddenColor) or p.Config.NPCColor
            if p.Config.BoxEnabled then
                local D = Vector2.new(v.PosX, v.PosY)
                local F = Vector2.new(v.SizeX, v.SizeY)
                X.BoxOutline.Position = D
                X.BoxOutline.Size = F
                X.BoxOutline.Visible = true
                X.Box.Position = D
                X.Box.Size = F
                X.Box.Color = i
                X.Box.Visible = true
            else
                X.BoxOutline.Visible = false
                X.Box.Visible = false
            end
            if p.Config.DisplayNameEnabled or p.Config.UsernameEnabled then
                X.Name.Position = Vector2.new(v.TopX, v.PosY - p.Config.TextSize - 2)
                if e then
                    local e = tostring(x.username or x.name or "")
                    local D = tostring(x.displayName or "")
                    if p.Config.DisplayNameEnabled and D ~= "" and D ~= e then
                        if p.Config.UsernameEnabled and e ~= "" and e ~= "\u{0050}\108a\121\u{0065}r" then
                            X.Name.Text = D .. "\x20(\z \u{0040}" .. e .. ")"
                        else
                            X.Name.Text = D
                        end
                    elseif e ~= "" and e ~= "\x50la\u{79}\x65\x72" then
                        X.Name.Text = e
                    else
                        X.Name.Text = "[\x50\u{4C}A\89\z \u{45}R]"
                    end
                else
                    X.Name.Text = "[\x4E\x50\x43\93"
                end
                X.Name.Color = i
                X.Name.Size = p.Config.TextSize
                X.Name.Visible = true
            else
                X.Name.Visible = false
            end
            if p.Config.HealthBarEnabled then
                local e = x.humanoid.Health
                local D = x.humanoid.MaxHealth
                local F = math.clamp(e / D, 0, 1)
                local e = v.SizeY
                local D = e * F
                local B = v.PosX - 4 - 3
                if X.HealthBarOutline then
                    X.HealthBarOutline.Position = Vector2.new(B - 1, v.PosY - 1)
                    X.HealthBarOutline.Size = Vector2.new(6, e + 2)
                    X.HealthBarOutline.Visible = true
                end
                X.HealthBarBG.Position = Vector2.new(B, v.PosY)
                X.HealthBarBG.Size = Vector2.new(4, e)
                X.HealthBarBG.Visible = true
                X.HealthBar.Position = Vector2.new(B, v.PosY + (e - D))
                X.HealthBar.Size = Vector2.new(4, D)
                X.HealthBar.Color = p.GetHealthColor(F)
                X.HealthBar.Visible = true
            else
                if X.HealthBarOutline then
                    X.HealthBarOutline.Visible = false
                end
                X.HealthBarBG.Visible = false
                X.HealthBar.Visible = false
            end
            if p.Config.DistanceEnabled then
                local e = math.floor(T)
                X.Distance.Position = Vector2.new(v.BotX, v.BotY + 3)
                if X._cachedDistVal ~= e then
                    X._cachedDistVal = e
                    X.Distance.Text = "\x5B" .. e .. "m\u{005D}"
                end
                X.Distance.Visible = true
            else
                X.Distance.Visible = false
            end
            if p.Config.TracersEnabled then
                local e
                if p.Config.TracerOrigin == "\x42\x6Ft\116o\z m" then
                    e = Vector2.new(I[1][I[3]].ViewportSize.X / 2, I[1][I[3]].ViewportSize.Y)
                elseif p.Config.TracerOrigin == "\u{043}\101n\116e\114" then
                    e = Vector2.new(I[1][I[3]].ViewportSize.X / 2, I[1][I[3]].ViewportSize.Y / 2)
                elseif p.Config.TracerOrigin == "Top" then
                    e = Vector2.new(I[1][I[3]].ViewportSize.X / 2, 0)
                else
                    e = Q:GetMouseLocation()
                end
                local Q = Vector2.new(v.BotX, v.BotY)
                X.TracerOutline.From = e
                X.TracerOutline.To = Q
                X.TracerOutline.Visible = true
                X.Tracer.From = e
                X.Tracer.To = Q
                X.Tracer.Color = i
                X.Tracer.Visible = true
            else
                X.TracerOutline.Visible = false
                X.Tracer.Visible = false
            end
            if p.Config.SkeletonEnabled and T <= 350 and not (z and z.SkeletonOverride == false) and X.Skeleton then
                local Q = p.GetJoints(x, X._joints)
                local z = X._prevSkelScreen
                local T = {}
                local I = {}
                for e = 1, #l do
                    local D = l[e]
                    local l = X.Skeleton[f[e]]
                    if l and Q[D[1]] and Q[D[2]] then
                        for e = 1, 2 do
                            local F = D[e]
                            if T[F] == nil then
                                local e, B = p.WorldToScreen(Q[F])
                                if B and z[F] then
                                    local Q, n = z[F].X, z[F].Y
                                    local L = Q + (e.X - Q) * 0.65
                                    local Q = n + (e.Y - n) * 0.65
                                    e = Vector2.new(L, Q)
                                end
                                T[F] = e
                                I[F] = B
                                if B then
                                    z[F] = e
                                end
                            end
                        end
                        if I[D[1]] or I[D[2]] then
                            l.From = T[D[1]]
                            l.To = T[D[2]]
                            l.Color = i
                            l.Visible = true
                        else
                            l.Visible = false
                        end
                    elseif l then
                        l.Visible = false
                    end
                end
            elseif X.Skeleton then
                for l = 1, #f do
                    local Q = X.Skeleton[f[l]]
                    if Q then
                        Q.Visible = false
                    end
                end
                table.clear(X._prevSkelScreen)
            end
            if p.Config.ChamsEnabled and x.character then
                local l = i
                if not X.Highlight or not X.Highlight.Parent then
                    local i = Instance.new("High\x6Ci\z  \u{0067}h\116")
                    i.Name = g.RandomName()
                    i.Adornee = x.character
                    i.FillColor = l
                    i.OutlineColor = l
                    i.FillTransparency = p.Config.ChamsFillTransparency
                    i.OutlineTransparency = p.Config.ChamsOutlineTransparency
                    i.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                    i.Parent = x.character
                    X.Highlight = i
                else
                    X.Highlight.FillColor = l
                    X.Highlight.OutlineColor = l
                    X.Highlight.FillTransparency = p.Config.ChamsFillTransparency
                    X.Highlight.OutlineTransparency = p.Config.ChamsOutlineTransparency
                end
            else
                if X.Highlight then
                    pcall(function()
                        X.Highlight:Destroy()
                    end)
                    X.Highlight = nil
                end
            end
        end
    end,
    k = function(i)
        local l = i[0]
        return function(i)
            if i.Team then
                return { id = i.Team, name = i.Team.Name, color = i.TeamColor and i.TeamColor.Color or l(i.Team.Name) }
            end
            return nil
        end
    end,
    X9 = function(i)
        local l = i[2]
        local f = i[1]
        local Q = i[3]
        local g = i[0]
        return function(i)
            if not i then
                return g.empty
            end
            local p = Q.Get(l)
            if p and i == p then
                return g.empty
            end
            if i.Name == l.Name then
                return g.empty
            end
            local l = 0
            table.clear(g.partsBuf)
            if f.Config.HeadOnly then
                local Q = i:FindFirstChild("Head")
                if Q and not f.IsOwnedByLocalPlayer(Q) then
                    l = l + 1
                    g.partsBuf[l] = Q
                end
            elseif f.Config.BodyOnly then
                for Q, Q in ipairs(i:GetChildren()) do
                    if
                        Q:IsA("B\97\115\101Par\116")
                        and (
                            Q.Name == "\85p\112e\114\z\84o\x72\zso"
                            or Q.Name == "Low\z  e\u{072}To\u{072}\x73o"
                            or Q.Name == "T\u{6F}\x72s\111"
                        )
                    then
                        if not f.IsOwnedByLocalPlayer(Q) then
                            l = l + 1
                            g.partsBuf[l] = Q
                        end
                    end
                end
            else
                for Q, Q in ipairs(i:GetChildren()) do
                    if
                        Q:IsA("\u{042}as\u{0065}P\97\x72t")
                        and (
                            Q.Name == "H\x65\x61d"
                            or Q.Name == "Upper\84ors\u{06F}"
                            or Q.Name == "Low\x65\x72\z  T\u{06F}rso"
                            or Q.Name == "T\111\u{072}\z \115o"
                        )
                    then
                        if not f.IsOwnedByLocalPlayer(Q) then
                            l = l + 1
                            g.partsBuf[l] = Q
                        end
                    end
                end
            end
            return g.partsBuf
        end
    end,
    l0 = function(i, i, l, f)
        i = #f
        l = 84
        return l, i
    end,
    d9 = function(i)
        local l = i[0]
        local f = i[1]
        local Q = i[7]
        local g = i[5]
        local p = i[6]
        local z = i[2]
        local T = i[8]
        local I = i[3]
        local x = i[4]
        return function(i, e, X)
            local D = f.Objects[i]
            if not D then
                return
            end
            if not f.Config.Enabled and not f.Config.QuailUsersESPEnabled then
                f.HideESP(D)
                return
            end
            local F = f.GetCharacterData(i)
            if not F then
                f.HideESP(D)
                return
            end
            local B = (e.Position - F.rootPart.Position).Magnitude
            if B > f.Config.MaxDistance then
                f.HideESP(D)
                return
            end
            if i ~= T and f.IsSameTeam(i) then
                f.HideESP(D)
                return
            end
            local T = D._box
            if not f.GetBoundingBox(F, T) then
                f.HideESP(D, f.Config.OOVArrowsEnabled)
                f.UpdateOOVArrow(i, F, D)
                return
            end
            f.HideOOVArrow(D)
            D._isHidden = false
            if D._hasPrevBox then
                T.PosX = D._prevPosX + (T.PosX - D._prevPosX) * 0.65
                T.PosY = D._prevPosY + (T.PosY - D._prevPosY) * 0.65
                T.SizeX = D._prevSizeX + (T.SizeX - D._prevSizeX) * 0.65
                T.SizeY = D._prevSizeY + (T.SizeY - D._prevSizeY) * 0.65
                T.TopX = T.PosX + T.SizeX * 0.5
                T.TopY = T.PosY
                T.BotX = T.TopX
                T.BotY = T.PosY + T.SizeY
                T.CenterX = T.TopX
                T.CenterY = T.PosY + T.SizeY * 0.5
            end
            D._prevPosX = T.PosX
            D._prevPosY = T.PosY
            D._prevSizeX = T.SizeX
            D._prevSizeY = T.SizeY
            D._hasPrevBox = true
            local e = x.IsFriend(i)
            if e and x.Config.IgnoreFromESP then
                f.HideESP(D)
                return
            end
            local x = f.ResolveColor(i, F, e)
            local n = B <= 350
            if f.Config.BoxEnabled then
                local L = Vector2.new(T.PosX, T.PosY)
                local v = Vector2.new(T.SizeX, T.SizeY)
                D.BoxOutline.Position = L
                D.BoxOutline.Size = v
                D.BoxOutline.Visible = true
                D.Box.Position = L
                D.Box.Size = v
                D.Box.Color = x
                D.Box.Visible = true
            else
                D.BoxOutline.Visible = false
                D.Box.Visible = false
            end
            local L = 2
            if f.Config.DisplayNameEnabled then
                local v = i.DisplayName or i.Name
                local S = i.Name
                local M = v
                if not v or v == "" then
                    M = S
                end
                L = L + f.Config.TextSize + 2
                D.DisplayName.Position = Vector2.new(T.TopX, T.PosY - L)
                if D._cachedDisplayText ~= M then
                    D._cachedDisplayText = M
                    D.DisplayName.Text = M
                end
                D.DisplayName.Color = x
                if D._cachedTextSize ~= f.Config.TextSize then
                    D.DisplayName.Size = f.Config.TextSize
                end
                D.DisplayName.Visible = true
            else
                D.DisplayName.Visible = false
            end
            if f.Config.UsernameEnabled then
                local v = i.Name
                local S = i.DisplayName or i.Name
                if not D._cachedUsernameText then
                    D._cachedUsernameText = "@" .. v
                end
                if f.Config.DisplayNameEnabled then
                    if v ~= S then
                        L = L + f.Config.TextSize - 1
                        D.Username.Position = Vector2.new(T.TopX, T.PosY - L)
                        D.Username.Text = D._cachedUsernameText
                        D.Username.Color = x
                        if D._cachedTextSize ~= f.Config.TextSize then
                            D.Username.Size = f.Config.TextSize - 1
                        end
                        D.Username.Visible = true
                    else
                        D.Username.Visible = false
                    end
                else
                    L = L + f.Config.TextSize + 2
                    D.Username.Position = Vector2.new(T.TopX, T.PosY - L)
                    D.Username.Text = D._cachedUsernameText
                    D.Username.Color = x
                    if D._cachedTextSize ~= f.Config.TextSize then
                        D.Username.Size = f.Config.TextSize
                    end
                    D.Username.Visible = true
                end
            else
                D.Username.Visible = false
            end
            if f.Config.TeamNameEnabled then
                local v = l.GetTeamName(i)
                if v then
                    L = L + f.Config.TextSize - 2
                    D.TeamName.Position = Vector2.new(T.TopX, T.PosY - L)
                    local L = D._cachedTeamName ~= v
                    if L then
                        D._cachedTeamName = v
                        D._cachedTeamText = "\x5B" .. v .. "\93"
                        D.TeamName.Text = D._cachedTeamText
                    end
                    local v = D._cachedTeamColor
                    if not v or L then
                        v = l.GetTeamColor(i) or x
                        D._cachedTeamColor = v
                    end
                    D.TeamName.Color = v
                    if D._cachedTextSize ~= f.Config.TextSize then
                        D.TeamName.Size = f.Config.TextSize - 2
                    end
                    D.TeamName.Visible = true
                else
                    D._cachedTeamName = ""
                    D._cachedTeamColor = nil
                    D.TeamName.Visible = false
                end
            else
                D.TeamName.Visible = false
            end
            f._UpdateQuailLogo(i, D, T)
            local L = 3
            local v = T.PosY + T.SizeY
            if f.Config.DistanceEnabled then
                local S = math.floor(B)
                D.Distance.Position = Vector2.new(T.BotX, v + L)
                if D._cachedDistVal ~= S then
                    D._cachedDistVal = S
                    D._cachedDistText = "\z [" .. S .. "\109]"
                    D.Distance.Text = D._cachedDistText
                end
                D.Distance.Visible = true
                L = L + f.Config.TextSize - 2
            else
                D.Distance.Visible = false
            end
            if f.Config.WeaponESPEnabled then
                local B = l.GetEquippedItem(F.character)
                if B then
                    D.WeaponName.Position = Vector2.new(T.BotX, v + L)
                    if D._cachedWeaponName ~= B then
                        D._cachedWeaponName = B
                        D._cachedWeaponText = "\x5B" .. B .. "]"
                        D.WeaponName.Text = D._cachedWeaponText
                    end
                    D.WeaponName.Color = x
                    if D._cachedTextSize ~= f.Config.TextSize then
                        D.WeaponName.Size = f.Config.TextSize - 2
                    end
                    D.WeaponName.Visible = true
                else
                    if D._cachedWeaponName ~= "" then
                        D._cachedWeaponName = ""
                    end
                    D.WeaponName.Visible = false
                end
            else
                D.WeaponName.Visible = false
            end
            if f.Config.HealthBarEnabled then
                local l = math.clamp(F.humanoid.Health / F.humanoid.MaxHealth, 0, 1)
                local B = T.SizeY
                local L = B * l
                local v = T.PosX - 4 - 3
                D.HealthBarOutline.Position = Vector2.new(v - 1, T.PosY - 1)
                D.HealthBarOutline.Size = Vector2.new(6, B + 2)
                D.HealthBarOutline.Visible = true
                D.HealthBarBG.Position = Vector2.new(v, T.PosY)
                D.HealthBarBG.Size = Vector2.new(4, B)
                D.HealthBarBG.Visible = true
                D.HealthBar.Position = Vector2.new(v, T.PosY + (B - L))
                D.HealthBar.Size = Vector2.new(4, L)
                D.HealthBar.Color = f.GetHealthColor(l)
                D.HealthBar.Visible = true
            else
                D.HealthBarOutline.Visible = false
                D.HealthBarBG.Visible = false
                D.HealthBar.Visible = false
            end
            if f.Config.HealthTextEnabled then
                local l = math.floor(F.humanoid.Health)
                local B = math.floor(F.humanoid.MaxHealth)
                D.HealthText.Position = Vector2.new(T.PosX - 25, T.CenterY)
                if D._cachedHP ~= l or D._cachedMaxHP ~= B then
                    D._cachedHP = l
                    D._cachedMaxHP = B
                    D._cachedHealthText = l .. "\u{02F}" .. B
                    D.HealthText.Text = D._cachedHealthText
                    local L = math.clamp(l / math.max(B, 1), 0, 1)
                    D.HealthText.Color = f.GetHealthColor(L)
                end
                D.HealthText.Visible = true
            else
                D.HealthText.Visible = false
            end
            if f.Config.TracersEnabled and X then
                local l, B = T.BotX, T.BotY
                if D._hasPrevTracer then
                    l = D._prevTracerToX + (l - D._prevTracerToX) * 0.65
                    B = D._prevTracerToY + (B - D._prevTracerToY) * 0.65
                end
                D._prevTracerToX = l
                D._prevTracerToY = B
                D._hasPrevTracer = true
                local T = Vector2.new(l, B)
                D.TracerOutline.From = X
                D.TracerOutline.To = T
                D.TracerOutline.Visible = true
                D.Tracer.From = X
                D.Tracer.To = T
                D.Tracer.Color = x
                D.Tracer.Visible = true
            else
                D.TracerOutline.Visible = false
                D.Tracer.Visible = false
                D._hasPrevTracer = false
            end
            if f.Config.HeadDotEnabled and n and F.head then
                local l, T = f.WorldToScreen(F.head.Position)
                if T then
                    local T, X = l.X, l.Y
                    if D._hasPrevHeadDot then
                        T = D._prevHeadDotX + (T - D._prevHeadDotX) * 0.65
                        X = D._prevHeadDotY + (X - D._prevHeadDotY) * 0.65
                    end
                    D._prevHeadDotX = T
                    D._prevHeadDotY = X
                    D._hasPrevHeadDot = true
                    D.HeadDot.Position = Vector2.new(T, X)
                    D.HeadDot.Color = x
                    D.HeadDot.Visible = true
                else
                    D.HeadDot.Visible = false
                    D._hasPrevHeadDot = false
                end
            else
                D.HeadDot.Visible = false
                D._hasPrevHeadDot = false
            end
            if f.Config.SkeletonEnabled and n and not (p and p.SkeletonOverride == false) then
                local l = f.GetJoints(F, D._joints)
                local p = D._prevSkelScreen
                table.clear(z)
                table.clear(Q)
                for T = 1, #g do
                    local X = g[T]
                    local g = D.Skeleton[I[T]]
                    if g and l[X[1]] and l[X[2]] then
                        for T = 1, 2 do
                            local B = X[T]
                            if z[B] == nil then
                                local T, n = f.WorldToScreen(l[B])
                                if n and p[B] then
                                    local l, L = p[B].X, p[B].Y
                                    local v = l + (T.X - l) * 0.65
                                    local l = L + (T.Y - L) * 0.65
                                    T = Vector2.new(v, l)
                                end
                                z[B] = T
                                Q[B] = n
                                if n then
                                    p[B] = T
                                end
                            end
                        end
                        if Q[X[1]] or Q[X[2]] then
                            g.From = z[X[1]]
                            g.To = z[X[2]]
                            g.Color = x
                            g.Visible = true
                        else
                            g.Visible = false
                        end
                    elseif g then
                        g.Visible = false
                    end
                end
            else
                if D.Skeleton then
                    for l = 1, #I do
                        local Q = D.Skeleton[I[l]]
                        if Q then
                            Q.Visible = false
                        end
                    end
                end
                table.clear(D._prevSkelScreen)
            end
            D._cachedTextSize = f.Config.TextSize
            f.UpdateChams(i, F, e, x)
        end
    end,
    m9 = function(i)
        local l = i[0]
        return function()
            local i = {}
            for f, Q in pairs(l.OriginalSizes) do
                if not f or not f.Parent then
                    table.insert(i, f)
                elseif l.IsOwnedByLocalPlayer(f) then
                    table.insert(i, f)
                end
            end
            for f, f in ipairs(i) do
                local i = l.OriginalSizes[f]
                if i and f and f.Parent and l.IsOwnedByLocalPlayer(f) then
                    pcall(function()
                        f.Size = i.Size
                        f.CanCollide = i.CanCollide
                        f.CanQuery = i.CanQuery
                        f.CanTouch = i.CanTouch
                        f.Massless = i.Massless
                        f.Transparency = i.Transparency
                        if i.Shape ~= nil and f:IsA("Part") then
                            f.Shape = i.Shape
                        end
                    end)
                end
                l.OriginalSizes[f] = nil
                l.RemoveVisualization(f)
            end
        end
    end,
    XZ = function(i, i)
        local l = i[14](b, i[4]);
        (i)[4] = i[4] + 4.0
        return l
    end,
    Lp = function(i)
        local l = i[0]
        return function(i)
            if not l.Config.RaknetDesyncEnabled then
                return
            end
            if not i or i.PacketId ~= 27 then
                return
            end
            local l = i.AsBuffer
            if not l or not buffer or not buffer.writeu32 then
                return
            end
            pcall(function()
                buffer.writeu32(l, 1, 4294967295)
                i:SetData(l)
            end)
        end
    end,
    ap = "\zr\u{065}\u{61}d\10532",
    rp = function(i)
        local l = i[5]
        local f = i[3]
        local Q = i[2]
        local g = i[0]
        local p = i[6]
        local z = i[4]
        local T = i[1]
        return function()
            if not Q.Config.AttachEnabled then
                return
            end
            if not ConflictManager.CanRun("\z  Att\z  a\99h") then
                return
            end
            local i = os.clock()
            if i - f[1][f[3]] < 0.016666666666666666 then
                return
            end
            f[1][f[3]] = i
            local i = Q.Config.SelectedPlayer
            if not i or not i.Parent or i == T then
                Q.StopAttach()
                p.Notify("P\u{06C}\x61yers", "\84ar\u{67}\u{65}\116\u{20}l\111st", 3)
                return
            end
            local f = l.Get(T)
            if not f then
                return
            end
            local T = f:FindFirstChild("\72\zumanoi\x64\82\111\111t\80a\z \114\u{074}")
                or f:FindFirstChild("R\zo\u{6F}t")
            if not T then
                return
            end
            local f = l.Get(i)
            local l = f
                and (
                    f:FindFirstChild("\72u\109an\x6FidR\x6Fo\z t\80\97rt")
                    or f:FindFirstChild("\82oot")
                    or f:FindFirstChild("T\u{006F}\114s\z  o")
                )
            if not l then
                if z[1][z[3]] < 1 and g.IsActive() then
                    z[1][z[3]] = z[1][z[3]] + 1
                    task.spawn(function()
                        local f, I = g.ResolvePlayer(i, 2)
                        if not f or not I then
                            if Q.Config.AttachEnabled then
                                Q.StopAttach()
                                p.Notify(
                                    "\x50layers",
                                    "T\97\u{072}ge\116\32l\z ost \x28s\z \u{074}\z  r\101a\109i\u{006E}\103\z  )",
                                    3
                                )
                            end
                        else
                            z[1][z[3]] = 0
                        end
                    end)
                else
                    Q.StopAttach()
                    p.Notify("\80\zl\x61\z \u{079}\u{65}r\u{0073}", "T\u{061}r\u{067}e\u{0074}\x20l\u{006F}st", 3)
                end
                return
            end
            z[1][z[3]] = 0
            local i = Q.GetAttachOffset()
            T.CFrame = l.CFrame * i
        end
    end,
    t9 = function(i)
        local l = i[3]
        local f = i[4]
        local Q = i[8]
        local g = i[0]
        local p = i[6]
        local z = i[5]
        local T = i[7]
        local I = i[1]
        local x = i[2]
        return function()
            if not I.Config.AirSwim then
                return
            end
            if not ConflictManager.CanRun("\65\zir\u{0053}wi\z m") then
                l()
                return
            end
            local i = Q.Get(T)
            if not i then
                return
            end
            if p[1][p[3]] ~= i then
                p[1][p[3]] = i
                g[1][g[3]] = nil
                x[1][x[3]] = false
            end
            local l = i:FindFirstChildOfClass("Hu\z  m\97n\z  o\x69\zd")
            if not l or l.Health <= 0 or l.Sit then
                return
            end
            local Q = i:FindFirstChild("\u{48}\u{075}m\x61\110\111idR\x6Fot\u{050}\z\u{061}rt")
                or i:FindFirstChild("Roo\u{0074}")
            if not Q then
                return
            end
            if not f[1][f[3]] then
                pcall(function()
                    l:SetStateEnabled(Enum.HumanoidStateType.Freefall, false)
                end)
                pcall(function()
                    l:SetStateEnabled(Enum.HumanoidStateType.GettingUp, false)
                end)
                f[1][f[3]] = true
            end
            l:ChangeState(Enum.HumanoidStateType.Swimming)
            local i = l.MoveDirection
            if z:IsKeyDown(Enum.KeyCode.Space) or l.Jump then
                i = i + Vector3.yAxis
            end
            if z:IsKeyDown(Enum.KeyCode.LeftControl) then
                i = i - Vector3.yAxis
            end
            if i.Magnitude > 0 then
                x[1][x[3]] = false
                g[1][g[3]] = Q.Position
                Q.AssemblyLinearVelocity = i.Unit * (l.WalkSpeed > 0 and l.WalkSpeed or 16)
            else
                if not x[1][x[3]] or not g[1][g[3]] then
                    g[1][g[3]] = Q.Position
                    x[1][x[3]] = true
                end
                Q.AssemblyLinearVelocity = Vector3.zero
                Q.AssemblyAngularVelocity = Vector3.zero
            end
        end
    end,
    np = function(i)
        local l = i[1]
        local f = i[3]
        local Q = i[2]
        local g = i[0]
        local p = i[4]
        return function()
            if not g.Config.Enabled then
                return
            end
            local i = os.clock()
            if i - p[1][p[3]] < 0.05 then
                return
            end
            p[1][p[3]] = i
            local i = f.Get(Q)
            if not i then
                return
            end
            pcall(function()
                for i, i in ipairs(l:GetPlayers()) do
                    if i ~= Q then
                        g.TeleportPlayerToFront(i)
                    end
                end
            end)
        end
    end,
    H9 = function(i)
        local l = i[8]
        local f = i[2]
        local Q = i[1]
        local g = i[4]
        local p = i[5]
        local z = i[3]
        local T = i[9]
        local I = i[7]
        local x = i[0]
        local e = i[6]
        return function(i)
            if not f.Config.Flying then
                return
            end
            if not ConflictManager.CanRun("\z  Fly") then
                return
            end
            local X = g.CurrentCamera
            local g = p.Get(l)
            if not g then
                return
            end
            local l = g:FindFirstChild("Hu\109\u{61}\z\110o\105dR\u{6F}ot\x50art") or g:FindFirstChild("R\z o\111\x74")
            local p = g:FindFirstChildOfClass("\72\z umanoi\x64")
            if not l or not p then
                return
            end
            l.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
            l.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
            local g = X.CFrame
            local X = Vector3.new()
            local D = f.Config.FlySpeed * 60
            local F = z.LeftShift or Q[1][Q[3]]
            local Q = F and D * 2 or D
            local D = os.clock() - T
            local T = math.min(D / 0.4, 1)
            T = T * T * (3 - 2 * T)
            Q = Q * T
            local T = z.W or z.S or z.A or z.D
            if T then
                if z.W then
                    X = X + g.LookVector
                end
                if z.S then
                    X = X - g.LookVector
                end
                if z.A then
                    X = X - g.RightVector
                end
                if z.D then
                    X = X + g.RightVector
                end
            else
                local T = p.MoveDirection
                if T and T.Magnitude > 0.1 then
                    local D = g.LookVector
                    local B = g.RightVector
                    local n = Vector3.new(D.X, 0, D.Z)
                    local D = Vector3.new(B.X, 0, B.Z)
                    if n.Magnitude > 0.001 then
                        n = n.Unit
                    end
                    if D.Magnitude > 0.001 then
                        D = D.Unit
                    end
                    local B = T:Dot(n)
                    local n = T:Dot(D)
                    X = X + g.LookVector * B + g.RightVector * n
                end
            end
            local T = z.Space or I[1][I[3]]
            local I = z.LeftControl or e[1][e[3]]
            if T then
                X = X + Vector3.new(0, 1, 0)
            end
            if I then
                X = X - Vector3.new(0, 1, 0)
            end
            local z = X.Magnitude > 0
            if X.Magnitude > 0 then
                X = X.Unit
                x[1][x[3]] = l.Position + X * Q * i
            end
            f.UpdateFlyAnimation(z, F)
            local i, i = g:ToEulerAnglesYXZ()
            l.CFrame = CFrame.new(x[1][x[3]]) * CFrame.Angles(0, i, 0)
            p:ChangeState(Enum.HumanoidStateType.Physics)
        end
    end,
    E0 = function(i, l, f, Q, g, p, z, T)
        if p == 27.0 then
            Q = i:i0(z, g, Q)
            return T, 62578, f, Q, l, p
        else
            if p == 44.0 then
                p, l = i:Q0(z, p, l, g)
            else
                if p ~= 65.0 then
                else
                    p = 44
                    f = { i.Ip, nil, nil, nil, nil, i.Ip, nil, i.Ip, i.Ip, nil, nil }
                    T = z[51](g)
                end
            end
        end
        return T, nil, f, Q, l, p
    end,
    Q0 = function(i, i, l, f, Q)
        l = 27
        f = i[51](Q)
        return l, f
    end,
    Kp = "\99re\x61\116e",
    I9 = function(i)
        local l = i[5]
        local f = i[2]
        local Q = i[1]
        local g = i[0]
        local p = i[4]
        local z = i[3]
        return function(i)
            if not Q.Config.ServerDesync then
                return
            end
            if not ConflictManager.CanRun("\83e\114\x76e\x72De\u{73}\121\110\z\u{063}") then
                return
            end
            local i = p.Get(l)
            if not i then
                return
            end
            local l = i:FindFirstChild("\72um\z  ano\105\100Roo\u{074}\u{050}\za\z  \114t")
                or i:FindFirstChild("\82o\u{6F}\u{0074}")
            if not l then
                return
            end
            local i = Q.Config.DesyncMethod
            if i == "Inve\u{72}s\101" then
                local Q = l.AssemblyLinearVelocity
                l.AssemblyLinearVelocity = Q * Vector3.new(-1.0, 1, -1.0)
                task.spawn(function()
                    z.RenderStepped:Wait()
                    if l and l.Parent then
                        l.AssemblyLinearVelocity = Q
                    end
                end)
            elseif i == "Jitter" then
                local i = l.AssemblyLinearVelocity
                local Q = l.CFrame
                f._jitterTickCount = f._jitterTickCount + 1
                local p = 2 + math.floor(g() * 3)
                if f._jitterTickCount % p == 0 then
                    f._jitterAngle = g() * 3.141592653589793 * 2
                end
                local p = 45 * (0.6 + g() * 0.4)
                local T = f._jitterAngle
                T = T + (g() - 0.5) * 0.5235987755982988
                local f = math.cos(T) * p
                local I = math.sin(T) * p
                local p = g() * 0.8
                local g = i.X * -p + f
                local f = i.Z * -p + I
                l.AssemblyLinearVelocity = Vector3.new(g, i.Y, f)
                task.spawn(function()
                    z.RenderStepped:Wait()
                    if l and l.Parent then
                        l.AssemblyLinearVelocity = i
                        l.CFrame = Q
                    end
                end)
            end
        end
    end,
    p0 = function(i) end,
    D0 = function(i, i, l)
        (i)[23] = i[51](l)
    end,
    Qp = function(i)
        local l = i[4]
        local f = i[6]
        local Q = i[2]
        local g = i[12]
        local p = i[11]
        local z = i[5]
        local T = i[10]
        local I = i[3]
        local x = i[0]
        local e = i[7]
        local X = i[9]
        local D = i[8]
        local F = i[13]
        local B = i[1]
        return function()
            local i = os.clock()
            local n = math.clamp(tonumber(x.Config.RefreshRate) or 144, 30, 240)
            local L = 1 / n
            if l and l.ESPIntervalOverride then
                L = math.max(L, l.ESPIntervalOverride)
            end
            if i - g[1][g[3]] < L then
                return
            end
            g[1][g[3]] = i
            T()
            if x.Config.QuailUsersESPEnabled then
                x._FetchQuailUsers(false)
            end
            if not x.Config.Enabled and not x.Config.QuailUsersESPEnabled then
                x._disconnectLoops()
                return
            end
            local i = f.Get(I)
            local l = i
                and (
                    i:FindFirstChild("\z H\z  um\x61\x6Eoid\82o\x6FtP\97\x72t")
                    or i:FindFirstChild("Roo\x74")
                    or i:FindFirstChild("Torso")
                )
            local f = l ~= nil
            if not f then
                x.HideAllESP()
                if (Q.NPCDetection or game.GameId == 1054526971 and x.Config.Enabled) and B[1][B[3]] then
                    X.Position = B[1][B[3]].CFrame.Position
                    l = X
                else
                    x.HideAllNPCESP()
                    return
                end
            end
            local g = i and i:FindFirstChild("\z  \u{0048}e\u{061}d")
            e[1][e[3]] = g
            z[1][z[3]] = g and g.Position or (B[1][B[3]] and B[1][B[3]].CFrame.Position or nil)
            F[1][F[3]] = 3
            local i = nil
            if x.Config.TracersEnabled then
                local g, z = B[1][B[3]].ViewportSize.X, B[1][B[3]].ViewportSize.Y
                local T = x.Config.TracerOrigin
                if T == "\66ottom" then
                    i = Vector2.new(g * 0.5, z)
                elseif T == "\x43ent\u{0065}r" then
                    i = Vector2.new(g * 0.5, z * 0.5)
                elseif T == "\x54op" then
                    i = Vector2.new(g * 0.5, 0)
                else
                    i = p:GetMouseLocation()
                end
            end
            if f then
                local f = x.Config.MaxDistance * x.Config.MaxDistance
                local g = l.Position
                for p, z in pairs(x.Objects) do
                    if p and p.Parent then
                        local T = x.CharDataCache[p]
                        if T and T.rootPart and T.rootPart.Parent then
                            local I = T.rootPart.Position
                            local T, e, X = g.X - I.X, g.Y - I.Y, g.Z - I.Z
                            if T * T + e * e + X * X > f then
                                x.HideESP(z)
                                continue
                            end
                        end
                        x.UpdateESP(p, l, i)
                    else
                        x.HideESP(z)
                    end
                end
            else
                x.HideAllESP()
            end
            if Q.NPCDetection or game.GameId == 1054526971 and x.Config.Enabled then
                local i
                if game.GameId == 1054526971 and x.Config.Enabled then
                    if Q.NPCDetection then
                        i = x._brm5MergedCache
                        table.clear(i)
                        for f, Q in pairs(x.GetBRM5PlayerRigs()) do
                            i[f] = Q
                        end
                        for f, Q in pairs(D.GetNPCs()) do
                            if not i[f] and not x._IsBRM5LocalModel(f) then
                                i[f] = Q
                            end
                        end
                    else
                        i = x.GetBRM5PlayerRigs()
                    end
                else
                    i = D.GetNPCs()
                end
                for f, Q in pairs(i) do
                    if not x.NPCObjects[f] then
                        x.CreateNPCESP(f)
                    end
                    x.UpdateNPCESP(f, Q, l)
                end
                for l, f in pairs(x.NPCObjects) do
                    if not i[l] then
                        x.HideNPCESP(f)
                    end
                end
            else
                if next(x.NPCObjects) then
                    x.HideAllNPCESP()
                end
            end
        end
    end,
    oU = string.unpack,
    hp = function(i)
        local l = i[2]
        local f = i[1]
        local Q = i[0]
        return function(i, ...)
            if i == f and Q.Config.AutoRejoinEnabled then
                task.spawn(l)
                return
            end
            if Q._autoRejoinOrigKick then
                return Q._autoRejoinOrigKick(i, ...)
            end
        end
    end,
    rZ = bit32.countlz,
    e9 = function(i)
        local l = i[0]
        local f = i[1]
        return function(i)
            if not i or not i.character then
                return i and i.rootPart
            end
            local Q = f.Config.AimParts
            local g = i.character
            if Q and #Q > 0 then
                if #Q == 1 then
                    local p = g:FindFirstChild(Q[1])
                    if p and p:IsA("BaseP\z \u{61}\114\116") then
                        return p
                    end
                else
                    local p = l.CurrentCamera
                    local l = f.GetScreenCenter()
                    local f, z = nil, math.huge
                    for T, T in ipairs(Q) do
                        local Q = g:FindFirstChild(T)
                        if Q and Q:IsA("\66\97seP\z  a\zr\zt") then
                            local g, T = p:WorldToViewportPoint(Q.Position)
                            if T then
                                local p = (Vector2.new(g.X, g.Y) - l).Magnitude
                                if p < z then
                                    z = p
                                    f = Q
                                end
                            elseif not f then
                                f = Q
                            end
                        end
                    end
                    if f then
                        return f
                    end
                end
            end
            return i.head or i.rootPart
        end
    end,
    _0 = function(i, i, l, f, Q, g, p, z)
        if p > 56.0 then
            f[l] = Q
        else
            if not (p < 63.0) then
            else
                z = i / 4.0
                Q = { [1] = i % 4.0, [3] = z - z % 1.0 }
                g[48][i] = Q
            end
        end
        return z, Q
    end,
    T = function(i)
        local l = i[0]
        return function(i)
            local f, Q = l[1][l[3]]:WorldToViewportPoint(i)
            return Vector2.new(f.X, f.Y), Q, f.Z
        end
    end,
    fp = function(i)
        local l = i[1]
        local f = i[0]
        local Q = i[2]
        return function()
            if not f.Config.Enabled then
                f._disconnectFOVLoop()
                return
            end
            Q()
            if f.Config.AimMethod ~= "\83i\zlent\32\65i\z  m" or not f.Config.Enabled or not f.State.IsAiming then
                if f.State._silentCachedPart then
                    f.State._silentLockedTarget = nil
                    f.State._silentCachedPart = nil
                    f.State._silentCachedPosition = nil
                end
            end
            local i = f.Config.FOV360 and f.Config.AimMethod == "\u{0053}i\108en\x74 \65\u{0069}m"
            if f.Config.DrawFOV and f.Config.Enabled and not i then
                f.CreateFOVCircle()
                local i = f.FOVCircle
                i.Position = f.GetScreenCenter()
                i.Radius = f.Config.FOV
                i.Color = f.Config.FOVColor
                i.Visible = true
            elseif f.FOVCircle then
                f.FOVCircle.Visible = false
            end
            if f.Config.TargetLineEnabled and f.Config.Enabled and f.State.IsAiming then
                local i = nil
                local Q = f.State.LockedTarget or f.State._silentLockedTarget
                if Q then
                    if type(Q) == "t\z \u{61}bl\101" and Q._isNPC then
                        local g = Q._npcData
                        if g then
                            local p = f.GetNPCAimPart(g)
                            if p and p:IsA("\z B\x61se\80ar\x74") then
                                i = p.Position
                            end
                        end
                    else
                        local g = f.GetAimPart(Q)
                        if g then
                            i = g.Position
                        end
                    end
                end
                if i then
                    local Q = l.CurrentCamera
                    if Q then
                        local l, g = Q:WorldToViewportPoint(i)
                        if g then
                            f.CreateTargetLine()
                            local i = f.GetScreenCenter()
                            f.TargetLine.From = i
                            f.TargetLine.To = Vector2.new(l.X, l.Y)
                            f.TargetLine.Color = f.Config.TargetLineColor
                            f.TargetLine.Visible = true
                        else
                            if f.TargetLine then
                                f.TargetLine.Visible = false
                            end
                        end
                    end
                else
                    if f.TargetLine then
                        f.TargetLine.Visible = false
                    end
                end
            else
                f.DestroyTargetLine()
            end
            if f.State.MobileButton then
                local i = f.State.MobileButton
                local l = f.State.MobileGui
                local Q = f.Config.Enabled and f.Config.MobileButtonVisible
                if l then
                    l.Enabled = Q
                end
                if Q then
                    i.BackgroundColor3 = f.State.IsAiming and Color3.fromRGB(40, 180, 40) or Color3.fromRGB(180, 40, 40)
                end
            end
        end
    end,
    Sp = unpack,
    k9 = function(i)
        local l = i[0]
        local f = i[1]
        return function()
            return l.WindowOpen or f:GetFocusedTextBox() ~= nil
        end
    end,
    Up = function(...)
        (...)[...] = nil
    end,
    up = function(i)
        local l = i[6]
        local f = i[1]
        local Q = i[7]
        local g = i[4]
        local p = i[3]
        local z = i[2]
        local T = i[0]
        local I = i[5]
        return function()
            if not z.Config.Enabled then
                return
            end
            local i = os.clock()
            if i - I.lastRender < I.RENDER_INTERVAL then
                return
            end
            I.lastRender = i
            local i = T.CurrentCamera
            if not i then
                return
            end
            local T = p.Get(Q)
            local Q = T and T:FindFirstChild("\72\u{75}ma\110oi\100\x52o\111\u{0074}P\x61rt")
            local p
            if Q then
                p = Q.Position
            else
                p = i.CFrame.Position
            end
            local Q = z.Config.MaxDistance * z.Config.MaxDistance
            local T, I = i.ViewportSize.X, i.ViewportSize.Y
            local x = Vector2.new(T * 0.5, I)
            local T = nil
            for I, e in pairs(z._tracked) do
                local X = e.drawObjs
                if not I or not I.Parent then
                    if X then
                        l(X)
                    end
                    if not T then
                        T = {}
                    end
                    T[#T + 1] = I
                    continue
                end
                if not X then
                    continue
                end
                local l = g(I)
                if not l then
                    f(X)
                    continue
                end
                local g, D, F = p.X - l.X, p.Y - l.Y, p.Z - l.Z
                local p = g * g + D * D + F * F
                if p > Q then
                    f(X)
                    continue
                end
                local Q, g = i:WorldToViewportPoint(l)
                if not g then
                    f(X)
                    continue
                end
                local i = math.sqrt(p)
                local l = z._items[e.itemKey]
                local f = l and l.color or Color3.new(1, 1, 1)
                X._isHidden = false
                if z.Config.ShowName then
                    X.Name.Text = I.Name
                    X.Name.Position = Vector2.new(Q.X, Q.Y - 10)
                    X.Name.Color = f
                    X.Name.Visible = true
                else
                    X.Name.Visible = false
                end
                if z.Config.ShowDistance then
                    local l = z.Config.ShowName and Q.Y + 6 or Q.Y - 6
                    X.Distance.Text = string.format("[%dm]", i)
                    X.Distance.Position = Vector2.new(Q.X, l)
                    X.Distance.Visible = true
                else
                    X.Distance.Visible = false
                end
                if z.Config.ShowTracers then
                    X.TracerOutline.From = x
                    X.TracerOutline.To = Vector2.new(Q.X, Q.Y)
                    X.TracerOutline.Visible = true
                    X.Tracer.From = x
                    X.Tracer.To = Vector2.new(Q.X, Q.Y)
                    X.Tracer.Color = f
                    X.Tracer.Visible = true
                else
                    X.TracerOutline.Visible = false
                    X.Tracer.Visible = false
                end
                if z.Config.ShowChams then
                    local i = I:IsA("M\x6Fdel") and I or I.Parent
                    if i and not X._highlight then
                        local l, Q = pcall(function()
                            local g = Instance.new("Hi\zghl\u{69}\103\z \u{068}t")
                            g.Name = "Ob\x6A\x45\x53P_\z  H\76"
                            g.FillColor = f
                            g.FillTransparency = 0.65
                            g.OutlineColor = f
                            g.OutlineTransparency = 0.3
                            g.Adornee = i
                            g.Parent = i
                            return g
                        end)
                        if l then
                            X._highlight = Q
                        end
                    elseif X._highlight then
                        pcall(function()
                            X._highlight.FillColor = f
                            X._highlight.OutlineColor = f
                        end)
                    end
                else
                    if X._highlight then
                        pcall(function()
                            X._highlight:Destroy()
                        end)
                        X._highlight = nil
                    end
                end
            end
            if T then
                for i, i in ipairs(T) do
                    z._tracked[i] = nil
                    z._trackedCount = z._trackedCount - 1
                end
            end
        end
    end,
    wU = function(i, l, f, Q, g, p)
        local z
        for T = 1.0, #l[26], 3.0 do
            l[26][T][l[26][T + 1.0]] = g[l[26][T + 2.0]]
        end
        p = nil
        for T = 10, 191, 91 do
            z, p = i:eU(f, p, g, l, T)
            if z ~= 44006 then
            else
                break
            end
        end
        if Q == l[45] then
            if l[50] then
                return -1, p
            end
        end
        return nil, p
    end,
    eU = function(i, i, l, f, Q, g)
        if g == 101.0 then
            l = f[Q[44]()]
            return 44006, l
        else
            if i then
                Q[52][12] = Q[23]
                Q[52][18] = f
            end
        end
        return nil, l
    end,
    kU = function(i) end,
    kp = function(i)
        local l = i[1]
        local f = i[5]
        local Q = i[2]
        local g = i[3]
        local p = i[4]
        local z = i[0]
        return function()
            if not z.Config.LookEnabled then
                return
            end
            if not ConflictManager.CanRun("Look\65\x74Player") then
                return
            end
            local i = os.clock()
            if i - f[1][f[3]] < 0.03333333333333333 then
                return
            end
            f[1][f[3]] = i
            local i = z.ApplyLookToSelected(false)
            if i then
                l[1][l[3]] = 0
                return
            end
            local i = z.Config.SelectedPlayer
            if not i or not i.Parent or i == g then
                z.StopLook()
                p.Notify("Pl\x61y\u{65}\114\x73", "\84\u{0061}rg\u{065}t lo\115t", 3)
                return
            end
            if l[1][l[3]] < 1 and Q.IsActive() then
                l[1][l[3]] = l[1][l[3]] + 1
                task.spawn(function()
                    if not z.ApplyLookToSelected(true) and z.Config.LookEnabled then
                        z.StopLook()
                        p.Notify(
                            "P\108aye\u{0072}s",
                            "\z  \84arget lo\x73t \40\x73tr\101a\z \x6D\z  \105\u{6E}\103\u{0029}",
                            3
                        )
                    else
                        l[1][l[3]] = 0
                    end
                end)
            end
        end
    end,
    ip = function(i)
        local l = i[1]
        local f = i[2]
        local Q = i[0]
        return function()
            if not Q.Config.Enabled then
                return
            end
            if Q._dirty then
                l()
            end
            local i = f[Q.Config.Material] or Enum.Material.Neon
            local l = Q.Config.Color
            local f = Q.Config.Transparency
            local g = Q._cachedParts
            local p = 1
            while p <= #g do
            __qv_tick()
                local z = g[p]
                if not z.Parent then
                    Q._cachedSet[z] = nil
                    Q._originals[z] = nil
                    g[p] = g[#g]
                    g[#g] = nil
                else
                    z.Material = i
                    z.Color = l
                    z.Transparency = f
                    p = p + 1
                end
            end
        end
    end,
    yU = function(i, l, f)
        l[52][22.0] = i.Zp.countrz
        f = 5
        return f
    end,
    K = function(i)
        local l = i[0]
        return function(i)
            if i:IsA("\72um\u{61}n\x6Fid") then
                l[1][l[3]][i] = true
            end
        end
    end,
    PZ = function(i, l)
        l[54] = function(f, Q, g)
            local p = f[4]
            g = f[7]
            local z, T, I, x, e, X, D, F = f[2.0], f[11.0], f[8.0], f[9.0], f[6.0], f[3.0], f[1.0]
            if g ~= 1 then
                F = function(...)
                    local g, B, n, L, v, S, M, C, y, w, U, J = l[51](p), 0.0, 1.0, (l[11]())
                    local K, H, N, W, E, u, h, c, Y, _, r = 1.0, 1.0
                    while true do
                    __qv_tick()
                        local k = x[K]
                        if not (k >= 121) then
                            if not (k >= 60) then
                                if k >= 30 then
                                    if l[44] ~= l[32] then
                                    else
                                        if not -l[44] then
                                        else
                                            l[30] = 119
                                        end
                                        while -l[46] do
                                        __qv_tick()
                                            return
                                        end
                                    end
                                    if not (k >= 45) then
                                        if not (k >= 37) then
                                            if k >= 33 then
                                                if not (k < 35) then
                                                    if k == 36 then
                                                        (g)[T[K]] = l[4]
                                                    else
                                                        c = N
                                                        C = 1
                                                    end
                                                else
                                                    if k ~= 34 then
                                                        N = Q[T[K]];
                                                        (N[1][N[3]])[g[z[K]]] = e[K]
                                                    else
                                                        (N)[c] = C
                                                    end
                                                end
                                            else
                                                if not (k < 31) then
                                                    if k == 32 then
                                                        c = I[K]
                                                        N = N[c]
                                                        c = N
                                                    else
                                                        N = I[K]
                                                    end
                                                else
                                                    g[T[K]] = (l[27](g[z[K]], e[K]))
                                                end
                                            end
                                        else
                                            if k < 41 then
                                                if k >= 39 then
                                                    if k == 40 then
                                                        (g)[T[K]] = Q[z[K]][g[I[K]]]
                                                    else
                                                        if l[47] == l[32] then
                                                            if -75 > l[53] then
                                                                (l)[1], l[50] = F > l[44], l[21]
                                                                l[6], l[40] = l[47], l[44]
                                                            end
                                                        end
                                                        g[z[K]] = -g[T[K]]
                                                    end
                                                else
                                                    if l[30] == l[3] then
                                                        l[30] = 141
                                                    else
                                                        if k == 38 then
                                                            c = c[C]
                                                            C = N
                                                        else
                                                            (N)[c] = C
                                                        end
                                                    end
                                                end
                                            else
                                                if not (k < 43) then
                                                    if k ~= 44 then
                                                        C = C[N]
                                                        N = g
                                                        _ = T[K]
                                                    else
                                                        C = g
                                                        _ = z[K]
                                                        C = C[_]
                                                    end
                                                else
                                                    if l[36] ~= l[1] then
                                                        if k ~= 42 then
                                                            N = I[K]
                                                            c = J - B - 1.0
                                                            if c < 0.0 then
                                                                if l[38] ~= l[6] then
                                                                else
                                                                    return 247 and 23 / 12
                                                                end
                                                                c = -1.0
                                                            end
                                                            C = 0.0
                                                            for s = N, N + c do
                                                                (g)[s] = M[H + C]
                                                                C += 1.0
                                                            end
                                                            n = (N + c)
                                                        else
                                                            N = g
                                                            c = I[K]
                                                            C = D[K]
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    else
                                        if not (k < 52) then
                                            if not (k >= 56) then
                                                if not (k < 54) then
                                                    if k == 55 then
                                                        C = C();
                                                        (N)[c] = C
                                                    else
                                                        (g)[I[K]] = g[T[K]] + X[K]
                                                    end
                                                else
                                                    if l[47] == l[35] then
                                                        l[46] = l[47]
                                                    else
                                                        if k == 53 then
                                                            (N)[c] = C
                                                        else
                                                            C = C[_]
                                                            N[c] = C
                                                        end
                                                    end
                                                end
                                            else
                                                if k < 58 then
                                                    if k ~= 57 then
                                                        N = I[K]
                                                        c = z[K]
                                                        C = g[N]
                                                        l[42](g, N + 1.0, N + T[K], c + 1.0, C)
                                                    else
                                                        if l[38] ~= l[35] then
                                                        else
                                                            return
                                                        end
                                                        N = nil
                                                        c = nil
                                                        C = nil
                                                        _ = 58
                                                        while true do
                                                        __qv_tick()
                                                            if l[36] == l[52] then
                                                            elseif _ == 81.0 then
                                                                if l[1] ~= l[45] then
                                                                else
                                                                    if not l[49] then
                                                                    else
                                                                        (l)[1] = c
                                                                        return
                                                                    end
                                                                    while 250 do
                                                                    __qv_tick()
                                                                        (l)[46], l[21] = -l[44], -17
                                                                    end
                                                                end
                                                                if F ~= l[3] then
                                                                else
                                                                    (l)[53], l[52] = l[49], l[21]
                                                                    return
                                                                end
                                                                c = 0
                                                                C = 4503599627370495
                                                                break
                                                            else
                                                                if _ ~= 58.0 then
                                                                else
                                                                    N = -31.0
                                                                    _ = 56
                                                                        + (
                                                                            l[52][26.0](
                                                                                (
                                                                                    (k - _ + k > _ and _ or _) ~= _ and _
                                                                                    or k
                                                                                )
                                                                                    + k
                                                                            )
                                                                        )
                                                                    continue
                                                                end
                                                            end
                                                        end
                                                        c *= C
                                                        u = nil
                                                        _ = 116
                                                        repeat
                                                        __qv_tick()
                                                            if _ < 116.0 and _ > 67.0 then
                                                                C = C[u]
                                                                break
                                                            elseif _ > 70.0 then
                                                                if l[44] == l[21] then
                                                                    (l)[8], l[37] = l[40], l[47] >= l[52]
                                                                    return (219 or 13) % (205 == 193)
                                                                end
                                                                C = l[52]
                                                                _ = (
                                                                    -61865801
                                                                    + (
                                                                        (
                                                                            l[52][28.0](
                                                                                (
                                                                                    (l[52][28.0](_, 17))
                                                                                                + _
                                                                                            > k
                                                                                        and _
                                                                                    or k
                                                                                )
                                                                                    - k,
                                                                                12
                                                                            )
                                                                        )
                                                                        - _
                                                                    )
                                                                )
                                                                continue
                                                            else
                                                                if _ < 70.0 then
                                                                    u = 22.0
                                                                    _ = (
                                                                        -44
                                                                        + (
                                                                            l[52][23.0](
                                                                                (
                                                                                    l[52][28.0](
                                                                                        (
                                                                                            l[52][24.0](
                                                                                                (
                                                                                                    l[52][27.0](
                                                                                                        (l[52][20.0](k)),
                                                                                                        k,
                                                                                                        _
                                                                                                    )
                                                                                                )
                                                                                                    + k,
                                                                                                18
                                                                                            )
                                                                                        ),
                                                                                        5
                                                                                    )
                                                                                ),
                                                                                20
                                                                            )
                                                                        )
                                                                    )
                                                                end
                                                            end
                                                        until false
                                                        U = nil
                                                        _ = 111
                                                        while true do
                                                        __qv_tick()
                                                            if _ < 121.0 and _ > 2.0 then
                                                                if l[39] == l[6] then
                                                                else
                                                                    u = l[52]
                                                                    _ = (
                                                                        -4294966398
                                                                        + (
                                                                            l[52][24.0](
                                                                                (
                                                                                    l[52][21.0](
                                                                                        (
                                                                                            l[52][20.0](
                                                                                                (_ ~= k and _ or _) + _
                                                                                                            == k
                                                                                                        and _
                                                                                                    or _
                                                                                            )
                                                                                        )
                                                                                    )
                                                                                ),
                                                                                3
                                                                            )
                                                                        )
                                                                    )
                                                                    continue
                                                                end
                                                            elseif _ > 111.0 then
                                                                u = u[U]
                                                                U = l[52]
                                                                break
                                                            else
                                                                if not (_ < 111.0) then
                                                                else
                                                                    U = 21.0
                                                                    _ = -349
                                                                        + (
                                                                            (
                                                                                l[52][23.0](
                                                                                    (
                                                                                        l[52][21.0](
                                                                                            (l[52][21.0](k, k, _)),
                                                                                            k,
                                                                                            k
                                                                                        )
                                                                                    )
                                                                                        + _
                                                                                        + k,
                                                                                    _
                                                                                )
                                                                            )
                                                                            - _
                                                                        )
                                                                end
                                                            end
                                                        end
                                                        if l[53] ~= l[1] then
                                                            E = 22.0
                                                        end
                                                        U = U[E]
                                                        if l[50] ~= l[21] then
                                                            E = l[52]
                                                            r = nil
                                                            _ = 11
                                                            while true do
                                                            __qv_tick()
                                                                if _ ~= 110.0 then
                                                                    r = 27.0
                                                                    _ = (
                                                                        -139108
                                                                        + (
                                                                            (
                                                                                l[52][24.0](
                                                                                    (k - k == k and _ or _) + k,
                                                                                    _
                                                                                )
                                                                            )
                                                                            + _
                                                                            - k
                                                                        )
                                                                    )
                                                                else
                                                                    E = E[r]
                                                                    break
                                                                end
                                                            end
                                                            r = l[52]
                                                            y = nil
                                                            v = nil
                                                            _ = 22
                                                            while true do
                                                            __qv_tick()
                                                                if not (_ > 42.0) then
                                                                    if _ == 22.0 then
                                                                        if l[32] == l[36] then
                                                                        else
                                                                            y = 26.0
                                                                            r = r[y]
                                                                            _ = (
                                                                                68
                                                                                + (
                                                                                    (
                                                                                                l[52][27.0](
                                                                                                    (
                                                                                                        l[52][20.0](
                                                                                                            _ == k and _
                                                                                                                or k
                                                                                                        )
                                                                                                    )
                                                                                                        + _
                                                                                                        + k
                                                                                                )
                                                                                            )
                                                                                            ~= _
                                                                                        and k
                                                                                    or _
                                                                                )
                                                                            )
                                                                            continue
                                                                        end
                                                                    else
                                                                        if not not y then
                                                                        else
                                                                            y = x[K]
                                                                        end
                                                                        break
                                                                    end
                                                                else
                                                                    if l[45] == l[52] then
                                                                        (l)[21] = 236
                                                                    end
                                                                    if _ <= 55.0 then
                                                                        if not y then
                                                                        else
                                                                            y = k
                                                                        end
                                                                        _ = 42
                                                                            + (
                                                                                l[52][24.0](
                                                                                    (
                                                                                        l[52][28.0](
                                                                                            (
                                                                                                l[52][25.0](
                                                                                                    k - _ == k and k
                                                                                                        or k
                                                                                                )
                                                                                            )
                                                                                                + k,
                                                                                            (
                                                                                                l[52][29.0](
                                                                                                    "<i\56",
                                                                                                    "\21\0\0\x00\z\0\z \0\z \0\0"
                                                                                                )
                                                                                            )
                                                                                        )
                                                                                    ),
                                                                                    29
                                                                                )
                                                                            )
                                                                        continue
                                                                    else
                                                                        if not (_ >= 125.0) then
                                                                            v = x[K]
                                                                            y = (y == v)
                                                                            _ = (
                                                                                -2
                                                                                + (
                                                                                    (
                                                                                                    l[52][21.0](
                                                                                                        (
                                                                                                            l[52][28.0](
                                                                                                                (
                                                                                                                    l[52][21.0](
                                                                                                                        k
                                                                                                                                    > _
                                                                                                                                and k
                                                                                                                            or _,
                                                                                                                        k
                                                                                                                    )
                                                                                                                ),
                                                                                                                31
                                                                                                            )
                                                                                                        )
                                                                                                    )
                                                                                                )
                                                                                                - k
                                                                                            ~= _
                                                                                        and k
                                                                                    or k
                                                                                )
                                                                            )
                                                                        else
                                                                            if l[38] ~= l[52] then
                                                                            else
                                                                                if l[36] then
                                                                                    l[32], F = l[47], l[30]
                                                                                end
                                                                            end
                                                                            y = k
                                                                            _ = (
                                                                                -400
                                                                                + (
                                                                                    l[52][19.0](
                                                                                        (
                                                                                            l[52][28.0](
                                                                                                (l[52][21.0](_, k))
                                                                                                                + _
                                                                                                                - _
                                                                                                            == _
                                                                                                        and k
                                                                                                    or _,
                                                                                                19
                                                                                            )
                                                                                        ),
                                                                                        10
                                                                                    )
                                                                                )
                                                                            )
                                                                        end
                                                                    end
                                                                end
                                                            end
                                                        end
                                                        if l[35] ~= l[6] then
                                                        else
                                                            l[32] = 216
                                                        end
                                                        r = r(y)
                                                        E = E(r)
                                                        U = U(E)
                                                        _ = 117
                                                        while true do
                                                        __qv_tick()
                                                            if _ < 117.0 then
                                                                u = u(U, E)
                                                                U = x[K]
                                                                break
                                                            else
                                                                if not (_ > 80.0) then
                                                                else
                                                                    E = x[K]
                                                                    _ = -4294967298
                                                                        + (
                                                                            (
                                                                                l[52][20.0](
                                                                                    (l[52][20.0]((l[52][26.0](_)))) + k
                                                                                )
                                                                            )
                                                                            + k
                                                                            + k
                                                                        )
                                                                end
                                                            end
                                                        end
                                                        u -= U
                                                        _ = 81
                                                        while true do
                                                        __qv_tick()
                                                            if _ > 81.0 then
                                                                if C then
                                                                    C = x[K]
                                                                end
                                                                if l[1] ~= F then
                                                                else
                                                                    return l[28]
                                                                end
                                                                _ = 11
                                                                    + (
                                                                        l[52][22.0](
                                                                            (
                                                                                l[52][26.0](
                                                                                    (k - _ > _ and _ or k) - _ - _
                                                                                )
                                                                            )
                                                                        )
                                                                    )
                                                            elseif _ < 124.0 and _ > 43.0 then
                                                                C = C(u)
                                                                u = k
                                                                C = (C > u)
                                                                _ = (
                                                                    43
                                                                    + (
                                                                        (
                                                                            l[52][24.0](
                                                                                (l[52][19.0]((l[52][26.0](k)), 6)),
                                                                                25
                                                                            )
                                                                        )
                                                                        + k
                                                                        + _
                                                                        - k
                                                                    )
                                                                )
                                                            else
                                                                if not (_ < 81.0) then
                                                                else
                                                                    if not not C then
                                                                    else
                                                                        C = k
                                                                    end
                                                                    if l[36] == l[52] then
                                                                        (l)[3], l[53] = l[47], -l[39]
                                                                    end
                                                                    break
                                                                end
                                                            end
                                                        end
                                                        c += C
                                                        _ = 16
                                                        repeat
                                                        __qv_tick()
                                                            if _ < 57.0 and _ > 16.0 then
                                                                x[K] = N
                                                                _ = -106430
                                                                    + (
                                                                        l[52][23.0](
                                                                            (
                                                                                (
                                                                                            l[52][28.0](
                                                                                                (
                                                                                                    l[52][21.0](
                                                                                                        _ - _,
                                                                                                        _,
                                                                                                        k
                                                                                                    )
                                                                                                ),
                                                                                                3
                                                                                            )
                                                                                        )
                                                                                        ~= k
                                                                                    and _
                                                                                or _
                                                                            )
                                                                                + k,
                                                                            10
                                                                        )
                                                                    )
                                                                continue
                                                            elseif _ < 83.0 and _ > 66.0 then
                                                                C = l[52]
                                                                _ = (
                                                                    -16781485
                                                                    + (
                                                                        l[52][28.0](
                                                                            (
                                                                                l[52][28.0](
                                                                                    (
                                                                                        l[52][26.0](
                                                                                            (l[52][23.0](_ - _, 5))
                                                                                        )
                                                                                    ),
                                                                                    19
                                                                                )
                                                                            )
                                                                                + _,
                                                                            26
                                                                        )
                                                                    )
                                                                )
                                                            elseif _ < 68.0 and _ > 57.0 then
                                                                if l[39] ~= l[35] then
                                                                    N = g
                                                                end
                                                                _ = (
                                                                    42 + (
                                                                        l[52][19.0](
                                                                            (l[52][19.0](k - k - k, 18)) - _ + k,
                                                                            10
                                                                        )
                                                                    )
                                                                )
                                                                continue
                                                            else
                                                                if _ < 47.0 then
                                                                    if l[38] == l[1] then
                                                                    else
                                                                        N += c
                                                                    end
                                                                    _ = (
                                                                        -1048529
                                                                        + (
                                                                            l[52][24.0](
                                                                                (l[52][20.0](
                                                                                                _ < k and k or k
                                                                                            )) + k - k
                                                                                            == k
                                                                                        and k
                                                                                    or _,
                                                                                _
                                                                            )
                                                                        )
                                                                    )
                                                                    continue
                                                                else
                                                                    if _ > 68.0 then
                                                                        u = T[K]
                                                                        break
                                                                    else
                                                                        if _ < 66.0 and _ > 47.0 then
                                                                            if l[6] ~= l[40] then
                                                                            else
                                                                                (l)[6] = F;
                                                                                (l)[8], l[49] = 118, l[28]
                                                                            end
                                                                            c = z[K]
                                                                            _ = 38
                                                                                + (
                                                                                    l[52][20.0](
                                                                                        (
                                                                                            l[52][26.0](
                                                                                                (
                                                                                                    l[52][21.0](
                                                                                                        (
                                                                                                            l[52][19.0](
                                                                                                                k,
                                                                                                                3
                                                                                                            )
                                                                                                        ),
                                                                                                        k
                                                                                                    )
                                                                                                )
                                                                                                            ~= k
                                                                                                        and k
                                                                                                    or _
                                                                                            )
                                                                                        )
                                                                                            - k
                                                                                    )
                                                                                )
                                                                        end
                                                                    end
                                                                end
                                                            end
                                                        until false
                                                        _ = 117
                                                        while true do
                                                        __qv_tick()
                                                            if _ < 117.0 then
                                                                (N)[c] = C
                                                                break
                                                            else
                                                                if not (_ > 80.0) then
                                                                else
                                                                    C = C[u]
                                                                    _ = (
                                                                        -4294967215
                                                                        + (
                                                                            l[52][21.0](
                                                                                ((l[52][20.0](k + k)) >= k and _ or _)
                                                                                    - k
                                                                                    - _,
                                                                                k
                                                                            )
                                                                        )
                                                                    )
                                                                end
                                                            end
                                                        end
                                                    end
                                                else
                                                    if k == 59 then
                                                        if l[53] == l[35] then
                                                        else
                                                            N = I[K]
                                                            c = z[K]
                                                            n = N + c - 1.0
                                                            if Y then
                                                                for s, R, O in Y do
                                                                    if s >= 1.0 then
                                                                        R[1] = R;
                                                                        (R)[2] = g[s]
                                                                        R[3] = 2
                                                                        Y[s] = nil
                                                                    end
                                                                end
                                                            end
                                                        end
                                                        return g[N](l[31](N + 1.0, g, n))
                                                    else
                                                        N[c] = C
                                                    end
                                                end
                                            end
                                        else
                                            if not (k >= 48) then
                                                if l[28] == l[1] then
                                                    if l[30] then
                                                        F = l[53]
                                                        l[53] = l[44]
                                                    end
                                                    return -(109 <= 138)
                                                else
                                                    if l[45] == l[52] then
                                                        l[43] = 234
                                                    else
                                                        if not (k >= 46) then
                                                            K = z[K]
                                                        else
                                                            if k == 47 then
                                                                if l[45] ~= l[35] then
                                                                else
                                                                    return l[46]
                                                                end
                                                                if l[36] == l[6] then
                                                                    return l[39]
                                                                end
                                                                if l[53] ~= l[32] then
                                                                    N = z[K];
                                                                    (g[N])(g[N + 1.0], g[N + 2.0])
                                                                end
                                                                n = N - 1.0
                                                            else
                                                                g[T[K]] = e[K] * g[z[K]]
                                                            end
                                                        end
                                                    end
                                                end
                                            else
                                                if not (k >= 50) then
                                                    if k == 49 then
                                                        g[T[K]] = g[z[K]] .. e[K]
                                                    else
                                                        (g)[I[K]] = (g[T[K]] * X[K])
                                                    end
                                                else
                                                    if k ~= 51 then
                                                        if l[52] == l[43] then
                                                            return l[3]
                                                        end
                                                        g[T[K]] = (l[10](g[I[K]], g[z[K]]))
                                                    else
                                                        u = I[K]
                                                        _ = _[u]
                                                    end
                                                end
                                            end
                                        end
                                    end
                                else
                                    if not (k >= 15) then
                                        if not (k < 7) then
                                            if not (k >= 11) then
                                                if l[8] ~= l[21] then
                                                    if not (k < 9) then
                                                        if k == 10 then
                                                            c = N
                                                            C = 1
                                                            c = c[C]
                                                        else
                                                            if l[46] == l[35] then
                                                            else
                                                                c = I[K]
                                                            end
                                                        end
                                                    else
                                                        if k == 8 then
                                                            if not (g[z[K]] <= e[K]) then
                                                                K = T[K]
                                                            end
                                                        else
                                                            c = I[K]
                                                            N = N[c]
                                                            c = X[K]
                                                        end
                                                    end
                                                end
                                            else
                                                if not (k < 13) then
                                                    if l[32] == l[52] then
                                                        while true do
                                                        __qv_tick()
                                                            (l)[44], l[21] = l[6], l[28]
                                                        end
                                                        l[39], l[44] = l[46], 83
                                                    end
                                                    if l[47] == l[3] then
                                                        if not l[53] then
                                                        else
                                                            (l)[44] = l[47]
                                                            return
                                                        end
                                                    else
                                                        if k ~= 14 then
                                                            (g)[z[K]] = e[K] - g[T[K]]
                                                        else
                                                            if l[53] == l[35] then
                                                            else
                                                                N = g
                                                            end
                                                            c = z[K]
                                                            C = g
                                                        end
                                                    end
                                                else
                                                    if k == 12 then
                                                        (g)[I[K]] = D[K]
                                                    else
                                                        C = C[_]
                                                        _ = e[K]
                                                    end
                                                end
                                            end
                                        else
                                            if k < 3 then
                                                if l[21] == l[8] then
                                                else
                                                    if k < 1 then
                                                        u = N
                                                        N = 3
                                                    else
                                                        if k == 2 then
                                                            N = nil
                                                            c = nil
                                                            C = nil
                                                            _ = 104
                                                            while true do
                                                            __qv_tick()
                                                                if _ == 113.0 then
                                                                    c *= C
                                                                    break
                                                                elseif _ == 39.0 then
                                                                    c = 0
                                                                    _ = 94 + ((k <= k and _ or k) - _ - _ - k + _ - k)
                                                                elseif _ == 90.0 then
                                                                    C = 4503599627370495
                                                                    _ = (
                                                                        108 + (
                                                                            (l[52][21.0]((l[52][22.0](k)) + _ + k))
                                                                            + k
                                                                            - _
                                                                        )
                                                                    )
                                                                elseif _ == 104.0 then
                                                                    N = 89.0
                                                                    _ = 7
                                                                        + (
                                                                            l[52][22.0](
                                                                                (
                                                                                    l[52][23.0](
                                                                                        (
                                                                                            l[52][24.0](
                                                                                                (
                                                                                                    l[52][19.0](
                                                                                                        (l[52][22.0](k))
                                                                                                                    ~= _
                                                                                                                and k
                                                                                                            or k,
                                                                                                        k
                                                                                                    )
                                                                                                ),
                                                                                                k
                                                                                            )
                                                                                        ),
                                                                                        k
                                                                                    )
                                                                                )
                                                                            )
                                                                        )
                                                                end
                                                            end
                                                            if l[40] == l[30] then
                                                            else
                                                                C = l[52]
                                                                u = 19.0
                                                                C = C[u]
                                                                u = l[52]
                                                                U = nil
                                                                _ = 90
                                                            end
                                                            while true do
                                                            __qv_tick()
                                                                if _ > 90.0 then
                                                                    U = x[K]
                                                                    break
                                                                elseif not (_ < 113.0) then
                                                                else
                                                                    if l[35] ~= l[40] then
                                                                    else
                                                                        if l[39] ^ l[31] then
                                                                            (l)[8] = -19 > l[50]
                                                                            return
                                                                        end
                                                                        if -(34 * 227) then
                                                                            return 133
                                                                        end
                                                                    end
                                                                    U = 20.0
                                                                    u = u[U]
                                                                    _ = (
                                                                        25
                                                                        + (
                                                                            (
                                                                                l[52][20.0](
                                                                                    (
                                                                                        l[52][21.0](
                                                                                            (l[52][22.0](k)) - _ + k
                                                                                        )
                                                                                    )
                                                                                )
                                                                            )
                                                                            + k
                                                                        )
                                                                    )
                                                                end
                                                            end
                                                            E = nil
                                                            if l[6] ~= l[36] then
                                                                _ = 27
                                                                while true do
                                                                __qv_tick()
                                                                    if _ == 82.0 then
                                                                        if not U then
                                                                        else
                                                                            U = x[K]
                                                                        end
                                                                        _ = (
                                                                            89
                                                                            + (
                                                                                (
                                                                                    (
                                                                                                (
                                                                                                            _
                                                                                                                    < _
                                                                                                                and k
                                                                                                            or k
                                                                                                        )
                                                                                                        < k
                                                                                                    and k
                                                                                                or k
                                                                                            )
                                                                                            ~= k
                                                                                        and k
                                                                                    or _
                                                                                )
                                                                                + k
                                                                                - _
                                                                                - _
                                                                            )
                                                                        )
                                                                    elseif _ == 5.0 then
                                                                        E = x[K]
                                                                        _ = (
                                                                            28 + (
                                                                                (k ~= _ and k or k)
                                                                                - _
                                                                                - k
                                                                                + k
                                                                                + k
                                                                                + _
                                                                            )
                                                                        )
                                                                    elseif _ == 9.0 then
                                                                        if not U then
                                                                            U = k
                                                                        end
                                                                        break
                                                                    elseif _ == 32.0 then
                                                                        U = (U > E)
                                                                        _ = (
                                                                            50
                                                                            + (
                                                                                (
                                                                                            l[52][25.0](
                                                                                                (
                                                                                                    l[52][22.0](
                                                                                                        (
                                                                                                            l[52][23.0](
                                                                                                                (
                                                                                                                    l[52][26.0](
                                                                                                                        _
                                                                                                                    )
                                                                                                                ),
                                                                                                                k
                                                                                                            )
                                                                                                        )
                                                                                                            + k
                                                                                                    )
                                                                                                ),
                                                                                                _
                                                                                            )
                                                                                        )
                                                                                        == _
                                                                                    and _
                                                                                or _
                                                                            )
                                                                        )
                                                                        continue
                                                                    elseif _ == 27.0 then
                                                                        E = k
                                                                        _ = 62 + (l[52][24.0](_ - _ + _ + k - _ - k, k))
                                                                        continue
                                                                    elseif _ == 62.0 then
                                                                        U += E
                                                                        _ = (
                                                                            4
                                                                            + (
                                                                                l[52][22.0](
                                                                                    (
                                                                                        l[52][25.0](
                                                                                            (l[52][25.0](k + _, k)),
                                                                                            _,
                                                                                            _
                                                                                        )
                                                                                    )
                                                                                        - _
                                                                                        - _
                                                                                )
                                                                            )
                                                                        )
                                                                    end
                                                                end
                                                            end
                                                            E = k
                                                            U += E
                                                            _ = 70
                                                            while true do
                                                            __qv_tick()
                                                                if _ > 39.0 and _ < 104.0 then
                                                                    E = k
                                                                    _ = (
                                                                        107
                                                                        + (
                                                                            (
                                                                                        (
                                                                                                        l[52][26.0](
                                                                                                            _ == _ and k
                                                                                                                or _
                                                                                                        )
                                                                                                    )
                                                                                                    - _
                                                                                                    - _
                                                                                                > k
                                                                                            and _
                                                                                        or k
                                                                                    )
                                                                                    == k
                                                                                and k
                                                                            or k
                                                                        )
                                                                    )
                                                                elseif _ < 109.0 and _ > 70.0 then
                                                                    if l[39] == l[1] then
                                                                    else
                                                                        E = k
                                                                        _ = (
                                                                            39
                                                                            + (
                                                                                l[52][26.0](
                                                                                    (
                                                                                        l[52][20.0](
                                                                                            (
                                                                                                (
                                                                                                            l[52][19.0](
                                                                                                                k + k,
                                                                                                                k
                                                                                                            )
                                                                                                        )
                                                                                                        > k
                                                                                                    and k
                                                                                                or k
                                                                                            )
                                                                                                - k
                                                                                        )
                                                                                    )
                                                                                )
                                                                            )
                                                                        )
                                                                        continue
                                                                    end
                                                                elseif _ < 70.0 then
                                                                    U -= E
                                                                    break
                                                                elseif _ > 104.0 then
                                                                    U += E
                                                                    _ = (
                                                                        -4
                                                                        + (
                                                                            l[52][27.0](
                                                                                (
                                                                                    l[52][24.0](
                                                                                        (
                                                                                            l[52][19.0](
                                                                                                (
                                                                                                    l[52][21.0](
                                                                                                        (
                                                                                                            l[52][27.0](
                                                                                                                k,
                                                                                                                k,
                                                                                                                k
                                                                                                            )
                                                                                                        ),
                                                                                                        k
                                                                                                    )
                                                                                                ),
                                                                                                k
                                                                                            )
                                                                                        ),
                                                                                        k
                                                                                    )
                                                                                )
                                                                                    - k,
                                                                                _
                                                                            )
                                                                        )
                                                                    )
                                                                end
                                                            end
                                                            if l[31] == l[3] then
                                                                while l[45] do
                                                                __qv_tick()
                                                                    return
                                                                end
                                                                (l)[28] = l[6]
                                                            end
                                                            u = u(U)
                                                            _ = 47
                                                            while true do
                                                            __qv_tick()
                                                                if l[39] == l[3] then
                                                                    while 106 do
                                                                    __qv_tick()
                                                                        (l)[53] = -147
                                                                    end
                                                                    while l[38] do
                                                                    __qv_tick()
                                                                        (l)[31] = 51
                                                                    end
                                                                end
                                                                if l[43] == l[52] then
                                                                else
                                                                    if _ == 68.0 then
                                                                        C = C >= u
                                                                        if not C then
                                                                        else
                                                                            if l[8] ~= l[6] then
                                                                                C = x[K]
                                                                            end
                                                                        end
                                                                        break
                                                                    elseif _ == 57.0 then
                                                                        if l[53] ~= l[32] then
                                                                        else
                                                                            if not l[43] then
                                                                            else
                                                                                (l)[21] = l[3]
                                                                            end
                                                                            return 106
                                                                        end
                                                                        u = x[K]
                                                                        _ = 68
                                                                            + (
                                                                                l[52][26.0](
                                                                                    (
                                                                                        l[52][20.0](
                                                                                            (
                                                                                                l[52][21.0](
                                                                                                    (l[52][27.0](k, k))
                                                                                                                >= _
                                                                                                            and _
                                                                                                        or k,
                                                                                                    k,
                                                                                                    _
                                                                                                )
                                                                                            )
                                                                                        )
                                                                                    )
                                                                                        - _
                                                                                )
                                                                            )
                                                                    elseif _ == 66.0 then
                                                                        if l[32] ~= l[35] then
                                                                        else
                                                                            l[52] = l[53]
                                                                        end
                                                                        C = C(u, U)
                                                                        _ = (
                                                                            -26
                                                                            + (
                                                                                l[52][20.0](
                                                                                    (
                                                                                        l[52][20.0](
                                                                                            (
                                                                                                l[52][28.0](
                                                                                                    (l[52][21.0](k + _)),
                                                                                                    k
                                                                                                )
                                                                                            )
                                                                                        )
                                                                                    )
                                                                                        - _
                                                                                )
                                                                            )
                                                                        )
                                                                        continue
                                                                    elseif _ == 47.0 then
                                                                        U = k
                                                                        _ = 62
                                                                            + (
                                                                                (
                                                                                    (
                                                                                                    l[52][22.0](
                                                                                                        (
                                                                                                            l[52][19.0](
                                                                                                                _ - _,
                                                                                                                k
                                                                                                            )
                                                                                                        )
                                                                                                    )
                                                                                                )
                                                                                                - k
                                                                                            ~= k
                                                                                        and k
                                                                                    or _
                                                                                )
                                                                                + k
                                                                            )
                                                                    end
                                                                end
                                                            end
                                                            _ = 33
                                                            while true do
                                                            __qv_tick()
                                                                if not (_ < 33.0) then
                                                                    if not not C then
                                                                    else
                                                                        if l[1] ~= l[38] then
                                                                        else
                                                                            if l[46] then
                                                                                l[37] = 215
                                                                            end
                                                                            if not l[40] then
                                                                            else
                                                                                return l[47]
                                                                            end
                                                                        end
                                                                        C = x[K]
                                                                    end
                                                                    _ = -13
                                                                        + (
                                                                            (
                                                                                l[52][26.0](
                                                                                    (
                                                                                        l[52][22.0](
                                                                                            (
                                                                                                l[52][22.0](
                                                                                                    (
                                                                                                        l[52][25.0](
                                                                                                            _,
                                                                                                            k,
                                                                                                            k
                                                                                                        )
                                                                                                    )
                                                                                                )
                                                                                            )
                                                                                        )
                                                                                    )
                                                                                        - k
                                                                                )
                                                                            )
                                                                            - k
                                                                        )
                                                                    continue
                                                                else
                                                                    c += C
                                                                    break
                                                                end
                                                            end
                                                            N += c
                                                            _ = 86
                                                            while true do
                                                            __qv_tick()
                                                                if _ == 61.0 then
                                                                    N = D[K]
                                                                    _ = (
                                                                        l[52][23.0](
                                                                            (
                                                                                l[52][26.0](
                                                                                    (
                                                                                        l[52][25.0](
                                                                                            (l[52][27.0](k - k, _))
                                                                                        )
                                                                                    )
                                                                                                >= _
                                                                                            and k
                                                                                        or k
                                                                                )
                                                                            ),
                                                                            k
                                                                        )
                                                                    )
                                                                    continue
                                                                elseif _ == 86.0 then
                                                                    x[K] = N
                                                                    _ = 59
                                                                        + (
                                                                            l[52][21.0](
                                                                                (
                                                                                    l[52][24.0](
                                                                                        (l[52][21.0](k, _)) + k,
                                                                                        k
                                                                                    )
                                                                                )
                                                                                                - k
                                                                                            > k
                                                                                        and k
                                                                                    or _,
                                                                                k
                                                                            )
                                                                        )
                                                                    continue
                                                                elseif _ ~= 120.0 then
                                                                else
                                                                    c = g
                                                                    break
                                                                end
                                                            end
                                                            if l[31] ~= l[1] then
                                                            else
                                                                return
                                                            end
                                                            _ = 2
                                                            while true do
                                                            __qv_tick()
                                                                if _ ~= 121.0 then
                                                                    if l[32] ~= l[47] then
                                                                        C = z[K]
                                                                    end
                                                                    _ = (
                                                                        119
                                                                        + (
                                                                            (
                                                                                            l[52][21.0](
                                                                                                (
                                                                                                    l[52][28.0](
                                                                                                        (l[52][20.0](k))
                                                                                                            - _,
                                                                                                        _
                                                                                                    )
                                                                                                ),
                                                                                                k
                                                                                            )
                                                                                        )
                                                                                        - _
                                                                                    == _
                                                                                and k
                                                                            or _
                                                                        )
                                                                    )
                                                                    continue
                                                                else
                                                                    if l[46] ~= l[30] then
                                                                        c = c[C]
                                                                        break
                                                                    end
                                                                end
                                                            end
                                                            N = N < c
                                                            N = not N
                                                            if N then
                                                                c = 99
                                                                while true do
                                                                __qv_tick()
                                                                    if l[31] == l[30] then
                                                                        return -l[35]
                                                                    end
                                                                    if c == 99.0 then
                                                                        N = I[K]
                                                                        c = 102
                                                                        continue
                                                                    elseif c ~= 102.0 then
                                                                    else
                                                                        K = N
                                                                        break
                                                                    end
                                                                end
                                                            end
                                                        else
                                                            g[I[K]] = (l[16](g[z[K]], g[T[K]]))
                                                        end
                                                    end
                                                end
                                            else
                                                if k >= 5 then
                                                    if l[39] == l[6] then
                                                        return l[31]
                                                    else
                                                        if l[31] == l[35] then
                                                            return
                                                        else
                                                            if k == 6 then
                                                                if l[31] ~= l[3] then
                                                                    B = T[K]
                                                                    J, M = l[53](...)
                                                                end
                                                                for s = 1.0, B, 1 do
                                                                    if l[6] == l[30] then
                                                                        (l)[28], l[35] = 207, -l[21]
                                                                        return l[50]
                                                                    end
                                                                    g[s] = M[s]
                                                                end
                                                                H = (B + 1.0)
                                                            else
                                                                (g)[z[K]] = (g[T[K]] <= g[I[K]])
                                                            end
                                                        end
                                                    end
                                                else
                                                    if k == 4 then
                                                        N = N[c]
                                                        c = X[K]
                                                        C = g
                                                    else
                                                        c = z[K]
                                                        C = g
                                                        _ = N
                                                    end
                                                end
                                            end
                                        end
                                    else
                                        if k < 22 then
                                            if l[36] ~= l[3] then
                                                if k < 18 then
                                                    if k < 16 then
                                                        N = g
                                                        c = I[K]
                                                    else
                                                        if k == 17 then
                                                            if not Y then
                                                            else
                                                                for B, H in Y do
                                                                    if B >= 1.0 then
                                                                        if l[31] ~= l[32] then
                                                                            (H)[1] = H
                                                                            H[2] = g[B]
                                                                        end
                                                                        H[3] = 2
                                                                        (Y)[B] = nil
                                                                    end
                                                                end
                                                            end
                                                            return g[z[K]]
                                                        else
                                                            if not (g[T[K]] < e[K]) then
                                                                K = z[K]
                                                            end
                                                        end
                                                    end
                                                else
                                                    if k >= 20 then
                                                        if k ~= 21 then
                                                            C = D[K]
                                                        else
                                                            if g[T[K]] ~= g[I[K]] then
                                                                K = z[K]
                                                            end
                                                        end
                                                    else
                                                        if k == 19 then
                                                            if l[31] ~= l[1] then
                                                                g[z[K]] = L[D[K]]
                                                            end
                                                        else
                                                            if l[32] ~= l[38] then
                                                            else
                                                                while l[32] > -67 do
                                                                __qv_tick()
                                                                    return
                                                                end
                                                            end
                                                            w = { [4] = w, [2] = h, [3] = S, [1] = W }
                                                            N = z[K]
                                                            h = g[N + 2.0] + 0.0
                                                            S = (g[N + 1.0] + 0.0)
                                                            W = (g[N] - h)
                                                            K = I[K]
                                                        end
                                                    end
                                                end
                                            end
                                        else
                                            if k < 26 then
                                                if k >= 24 then
                                                    if k == 25 then
                                                        N = g
                                                    else
                                                        N = { ... }
                                                        for B = 1.0, I[K], 1 do
                                                            (g)[B] = N[B]
                                                        end
                                                    end
                                                else
                                                    if l[50] ~= l[35] then
                                                    else
                                                        return l[50] % l[32]
                                                    end
                                                    if k == 23 then
                                                        g[T[K]] = (g[z[K]] * g[I[K]])
                                                    else
                                                        n = N
                                                        N = g
                                                    end
                                                end
                                            else
                                                if k < 28 then
                                                    if k ~= 27 then
                                                        g[z[K]] = l[52][T[K]]
                                                    else
                                                        _ = D[K]
                                                        C = C[_]
                                                    end
                                                else
                                                    if k ~= 29 then
                                                        if l[50] == l[35] then
                                                            if not l[40] then
                                                            else
                                                                (l)[30] = (10 * 176 / l[37])
                                                            end
                                                        end
                                                        if l[45] == l[3] then
                                                        else
                                                            N = T[K]
                                                            c = I[K]
                                                            for B = N, c, 1 do
                                                                C = g
                                                                _ = B
                                                                B = nil
                                                                C[_] = B
                                                            end
                                                        end
                                                    else
                                                        N = N[_]
                                                        c[C] = N
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            else
                                if k < 90 then
                                    if k >= 75 then
                                        if l[39] == l[3] then
                                        else
                                            if k < 82 then
                                                if k >= 78 then
                                                    if not (k < 80) then
                                                        if k ~= 81 then
                                                            (g)[T[K]] = (g[I[K]] % X[K])
                                                        else
                                                            if l[40] ~= l[35] then
                                                                w = { [4] = w, [2] = h, [3] = S, [1] = W }
                                                                n = T[K]
                                                                N = l[34](function(...)
                                                                    (l[20])()
                                                                    for B, H, s in ... do
                                                                        (l[20])(true, B, H)
                                                                    end
                                                                end)
                                                            end
                                                            (N)(g[n], g[n + 1.0], g[n + 2.0])
                                                            W = N
                                                            K = I[K]
                                                        end
                                                    else
                                                        if k ~= 79 then
                                                            C = 1
                                                        else
                                                            N = T[K]
                                                            c, C, _ = W()
                                                            if c then
                                                                g[N + 1.0] = C
                                                                g[N + 2.0] = _
                                                                K = z[K]
                                                            end
                                                        end
                                                    end
                                                else
                                                    if not (k < 76) then
                                                        if l[40] == l[21] then
                                                            if 178 then
                                                                l[53], l[21] = 20, l[36]
                                                            end
                                                        elseif l[37] == l[52] then
                                                            return l[52]
                                                        else
                                                            if k ~= 77 then
                                                                c = z[K]
                                                                N = N[c]
                                                            else
                                                                if l[35] == l[28] then
                                                                else
                                                                    c = I[K]
                                                                end
                                                                C = D[K]
                                                            end
                                                        end
                                                    else
                                                        C = N
                                                        N = 3
                                                        C = C[N]
                                                    end
                                                end
                                            else
                                                if k >= 86 then
                                                    if k >= 88 then
                                                        if k ~= 89 then
                                                            n = z[K];
                                                            (g[n])()
                                                            n -= 1.0
                                                        else
                                                            l[4] = g[z[K]]
                                                        end
                                                    else
                                                        if k ~= 87 then
                                                            if g[z[K]] == D[K] then
                                                            else
                                                                K = I[K]
                                                            end
                                                        else
                                                            if l[37] == l[21] then
                                                                repeat
                                                                __qv_tick()
                                                                    l[8], l[52] = l[28], l[31]
                                                                until false
                                                            else
                                                                if g[I[K]] ~= g[z[K]] then
                                                                else
                                                                    K = T[K]
                                                                end
                                                            end
                                                        end
                                                    end
                                                else
                                                    if k >= 84 then
                                                        if l[1] ~= l[44] then
                                                        else
                                                            while -l[45] do
                                                            __qv_tick()
                                                                return
                                                            end
                                                            if not l[43] then
                                                            else
                                                                return
                                                            end
                                                        end
                                                        if k ~= 85 then
                                                            C = C[_]
                                                        else
                                                            N = X[K];
                                                            (c)[C] = N
                                                        end
                                                    else
                                                        if k ~= 83 then
                                                            N = N[c]
                                                            c = g
                                                        else
                                                            (g)[I[K]] = g[z[K]] == g[T[K]]
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    else
                                        if not (k >= 67) then
                                            if k >= 63 then
                                                if k < 65 then
                                                    if l[50] == l[21] then
                                                        (l)[6], l[38] = l[52], l[35]
                                                    end
                                                    if k == 64 then
                                                        if l[31] == l[30] then
                                                        else
                                                            _ = I[K]
                                                        end
                                                        C = C[_]
                                                    else
                                                        _ = T[K]
                                                        C = C[_]
                                                        N[c] = C
                                                    end
                                                else
                                                    if k == 66 then
                                                        c = e[K]
                                                        C = D[K];
                                                        (N)[c] = C
                                                    else
                                                        g[z[K]] = g[T[K]] ~= e[K]
                                                    end
                                                end
                                            else
                                                if l[50] == l[1] then
                                                    return l[21]
                                                else
                                                    if not (k < 61) then
                                                        if k ~= 62 then
                                                            c = c[C]
                                                            C = N
                                                            N = 3
                                                        else
                                                            N = D[K]
                                                            c = N[5]
                                                            N = #c
                                                            C = (N > 0.0 and {})
                                                            if C then
                                                                for B = 1.0, N, 1 do
                                                                    _ = c[B]
                                                                    u = _[1]
                                                                    U = _[3]
                                                                    if l[52] == l[50] then
                                                                        (l)[21], l[49] = l[8], (230 ^ 79 - l[32])
                                                                    elseif u == 0 then
                                                                        if not not Y then
                                                                        else
                                                                            Y = {}
                                                                        end
                                                                        _ = Y[U]
                                                                        if not _ then
                                                                            _ = { [3] = U, [1] = g }
                                                                            Y[U] = _
                                                                        end
                                                                        if l[36] ~= l[21] then
                                                                        else
                                                                            if not l[6] then
                                                                            else
                                                                                C = -(177 == 237);
                                                                                (l)[52], l[6] =
                                                                                    l[21], (133 + 18) % l[36]
                                                                            end
                                                                        end
                                                                        C[B - 1.0] = _
                                                                    else
                                                                        if u == 2 then
                                                                            (C)[B - 1.0] = Q[U]
                                                                        else
                                                                            if l[38] == l[32] then
                                                                                while l[47] do
                                                                                __qv_tick()
                                                                                    (l)[52], l[45] = l[39], l[32];
                                                                                    (l)[44], l[38] = C or l[44], l[36]
                                                                                end
                                                                                return
                                                                            else
                                                                                if u ~= 3 then
                                                                                else
                                                                                    (C)[B - 1.0] = g[U]
                                                                                end
                                                                            end
                                                                        end
                                                                    end
                                                                end
                                                            end
                                                            c = i[e[K]](C);
                                                            (l[41])(c, L);
                                                            (g)[z[K]] = c
                                                        end
                                                    else
                                                        if not g[T[K]] then
                                                            K = I[K]
                                                        end
                                                    end
                                                end
                                            end
                                        else
                                            if not (k >= 71) then
                                                if k < 69 then
                                                    if k ~= 68 then
                                                        if g[I[K]] then
                                                            K = z[K]
                                                        end
                                                    else
                                                        (g)[z[K]] = f
                                                    end
                                                else
                                                    if k == 70 then
                                                        if l[52] ~= l[43] then
                                                            N = g[z[K]]
                                                            c = N[5]
                                                            C = #c
                                                        end
                                                        _ = (C > 0.0 and {})
                                                        if l[1] == l[6] then
                                                            (l)[43] = 10
                                                            while 50 + _ do
                                                            __qv_tick()
                                                                (l)[3] = l[52]
                                                            end
                                                        end
                                                        u = l[54](N, _);
                                                        (l[41])(u, L)
                                                        g[I[K]] = u
                                                        if not _ then
                                                        else
                                                            for i = 1.0, C do
                                                                if F ~= l[6] then
                                                                    u = c[i]
                                                                end
                                                                N = u[1]
                                                                U = u[3]
                                                                if N == 2 then
                                                                    if l[39] ~= l[1] then
                                                                        _[i - 1.0] = Q[U]
                                                                    end
                                                                elseif N == 0 then
                                                                    if not not Y then
                                                                    else
                                                                        Y = {}
                                                                    end
                                                                    E = Y[U]
                                                                    if not not E then
                                                                    else
                                                                        E = { [1] = g, [3] = U }
                                                                        (Y)[U] = E
                                                                    end
                                                                    if l[32] == l[52] then
                                                                        (l)[43], l[30] = l[6], -l[21]
                                                                    end
                                                                    _[i - 1.0] = E
                                                                elseif N == 3 then
                                                                    (_)[i - 1.0] = g[U]
                                                                end
                                                            end
                                                        end
                                                    else
                                                        if l[53] ~= l[32] then
                                                            g[z[K]] = (e[K] / g[T[K]])
                                                        end
                                                    end
                                                end
                                            else
                                                if F ~= l[1] then
                                                    if not (k < 73) then
                                                        if k ~= 74 then
                                                            g[I[K]] = (l[16](g[z[K]], D[K]))
                                                        else
                                                            L[D[K]] = g[z[K]]
                                                        end
                                                    else
                                                        if k == 72 then
                                                            Q[T[K]][g[z[K]]] = e[K]
                                                        else
                                                            b = g[T[K]]
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                else
                                    if not (k < 105) then
                                        if not (k < 113) then
                                            if not (k < 117) then
                                                if l[21] ~= l[38] then
                                                else
                                                    l[1] = 95
                                                    (l)[8], l[43] = l[28], l[1]
                                                end
                                                if not (k >= 119) then
                                                    if k == 118 then
                                                        g[I[K]] = g[T[K]] // X[K]
                                                    else
                                                        N = Q[z[K]]
                                                        N[1][N[3]] = g[T[K]]
                                                    end
                                                else
                                                    if k ~= 120 then
                                                        if l[28] == l[35] then
                                                        else
                                                            _ = T[K]
                                                        end
                                                        N = N[_]
                                                        c[C] = N
                                                    else
                                                        N = nil
                                                        c = nil
                                                        C = nil
                                                        _ = nil
                                                        u = 77
                                                        while true do
                                                        __qv_tick()
                                                            if u > 72.0 then
                                                                N = 148.0
                                                                c = 0
                                                                u = -206569400
                                                                    + (
                                                                        l[52][24.0](
                                                                            ((l[52][22.0](u + u + u)) >= u and u or u)
                                                                                + k,
                                                                            20
                                                                        )
                                                                    )
                                                            else
                                                                if u > 7.0 and u < 72.0 then
                                                                    C = l[52]
                                                                    _ = 19.0
                                                                    break
                                                                else
                                                                    if u > 58.0 and u < 77.0 then
                                                                        C = 4503599627370495
                                                                        u = (
                                                                            -4294967240 + (
                                                                                (l[52][20.0](k - u + k - k))
                                                                                + u
                                                                                - u
                                                                            )
                                                                        )
                                                                    else
                                                                        if u < 58.0 then
                                                                            c *= C
                                                                            u = -70
                                                                                + (
                                                                                    l[52][24.0](
                                                                                        (
                                                                                            l[52][28.0](
                                                                                                (
                                                                                                    (
                                                                                                                l[52][21.0](
                                                                                                                    u
                                                                                                                        + k,
                                                                                                                    u,
                                                                                                                    k
                                                                                                                )
                                                                                                            )
                                                                                                            > k
                                                                                                        and k
                                                                                                    or u
                                                                                                )
                                                                                                    + k,
                                                                                                u
                                                                                            )
                                                                                        ),
                                                                                        u
                                                                                    )
                                                                                )
                                                                        end
                                                                    end
                                                                end
                                                            end
                                                        end
                                                        if l[38] == l[21] then
                                                            return (-219) ^ l[47]
                                                        end
                                                        if l[53] == l[21] then
                                                            if not l[39] then
                                                            else
                                                                return l[46] - -185
                                                            end
                                                            (l)[3] = 167
                                                        end
                                                        if l[39] == l[6] then
                                                        else
                                                            C = C[_]
                                                            _ = l[52]
                                                        end
                                                        U = nil
                                                        E = nil
                                                        u = 9
                                                        while true do
                                                        __qv_tick()
                                                            if u == 84.0 then
                                                                U = l[52]
                                                                u = (
                                                                    -25
                                                                    + (
                                                                        l[52][25.0](
                                                                            (l[52][21.0]((l[52][27.0](u + k)), u, u))
                                                                                - u
                                                                                - k,
                                                                            u,
                                                                            k
                                                                        )
                                                                    )
                                                                )
                                                            elseif u == 38.0 then
                                                                if l[38] ~= l[52] then
                                                                    U = U[E]
                                                                end
                                                                u = -37
                                                                    + (
                                                                        (l[52][21.0]((l[52][21.0](k)) + u - k, u, u))
                                                                        + u
                                                                        + u
                                                                    )
                                                            else
                                                                if u == 35.0 then
                                                                    E = 23.0
                                                                    u = 3 + ((k + k + u + k >= k and k or u) + u - k)
                                                                else
                                                                    if u == 9.0 then
                                                                        U = 20.0
                                                                        _ = _[U]
                                                                        u = 75
                                                                            + (
                                                                                (
                                                                                            l[52][25.0](
                                                                                                (
                                                                                                    l[52][26.0](
                                                                                                        (
                                                                                                            l[52][22.0](
                                                                                                                (
                                                                                                                    l[52][24.0](
                                                                                                                        k,
                                                                                                                        u
                                                                                                                    )
                                                                                                                )
                                                                                                            )
                                                                                                        )
                                                                                                    )
                                                                                                )
                                                                                                    + k,
                                                                                                u,
                                                                                                k
                                                                                            )
                                                                                        )
                                                                                        > k
                                                                                    and u
                                                                                or k
                                                                            )
                                                                        continue
                                                                    else
                                                                        if u ~= 77.0 then
                                                                        else
                                                                            E = l[52]
                                                                            break
                                                                        end
                                                                    end
                                                                end
                                                            end
                                                        end
                                                        r = 27.0
                                                        E = E[r]
                                                        u = 34
                                                        while true do
                                                        __qv_tick()
                                                            if u < 34.0 then
                                                                E = E(r)
                                                                r = k
                                                                break
                                                            else
                                                                if u > 25.0 then
                                                                    r = x[K]
                                                                    u = (
                                                                        -98 + (
                                                                            (l[52][25.0]((l[52][22.0](k)), k))
                                                                            - k
                                                                            + k
                                                                            + k
                                                                            - k
                                                                        )
                                                                    )
                                                                end
                                                            end
                                                        end
                                                        E = E <= r
                                                        if l[30] == l[3] then
                                                            if not l[53] then
                                                            else
                                                                F = l[40]
                                                                return l[6]
                                                            end
                                                            while true do
                                                            __qv_tick()
                                                                return
                                                            end
                                                        else
                                                            if not E then
                                                            else
                                                                E = x[K]
                                                            end
                                                        end
                                                        if not E then
                                                            E = x[K]
                                                        end
                                                        u = 61
                                                        repeat
                                                        __qv_tick()
                                                            if u > 61.0 then
                                                                if u <= 119.0 then
                                                                    r = k
                                                                    break
                                                                else
                                                                    E -= r
                                                                    u = -3288334216
                                                                        + (
                                                                            l[52][20.0](
                                                                                (
                                                                                    l[52][23.0](
                                                                                        (
                                                                                            l[52][21.0](
                                                                                                (
                                                                                                    l[52][22.0](
                                                                                                        (
                                                                                                            l[52][21.0](
                                                                                                                u,
                                                                                                                u,
                                                                                                                u
                                                                                                            )
                                                                                                        )
                                                                                                    )
                                                                                                )
                                                                                                            < u
                                                                                                        and u
                                                                                                    or k,
                                                                                                k,
                                                                                                k
                                                                                            )
                                                                                        ),
                                                                                        23
                                                                                    )
                                                                                )
                                                                            )
                                                                        )
                                                                end
                                                            else
                                                                r = x[K]
                                                                u = (
                                                                    59
                                                                    + (
                                                                        (
                                                                            l[52][19.0](
                                                                                (l[52][27.0](k - u)) - k <= k and k or k,
                                                                                20
                                                                            )
                                                                        )
                                                                        + u
                                                                    )
                                                                )
                                                            end
                                                        until false
                                                        E -= r
                                                        if l[47] ~= l[30] then
                                                            r = 2
                                                            U = U(E, r)
                                                            u = 112
                                                        end
                                                        repeat
                                                        __qv_tick()
                                                            if not (u > 15.0) then
                                                                U -= E
                                                                break
                                                            else
                                                                E = k
                                                                u = (
                                                                    3
                                                                    + (
                                                                        l[52][24.0](
                                                                            (
                                                                                l[52][21.0](
                                                                                    (l[52][22.0](u + u > u and u or u)),
                                                                                    u,
                                                                                    k
                                                                                )
                                                                            )
                                                                                - u,
                                                                            0
                                                                        )
                                                                    )
                                                                )
                                                            end
                                                        until false
                                                        _ = _(U)
                                                        u = 115
                                                        while true do
                                                        __qv_tick()
                                                            if u < 54.0 then
                                                                c += C
                                                                u = -37
                                                                    + (
                                                                        l[52][21.0](
                                                                            (
                                                                                l[52][27.0](
                                                                                    (
                                                                                        l[52][27.0](
                                                                                            (l[52][21.0](u, k)) > k and u
                                                                                                or u,
                                                                                            u,
                                                                                            u
                                                                                        )
                                                                                    )
                                                                                )
                                                                            )
                                                                                        >= k
                                                                                    and u
                                                                                or k,
                                                                            u
                                                                        )
                                                                    )
                                                            else
                                                                if u > 54.0 and u < 115.0 then
                                                                    if l[30] == l[40] then
                                                                    else
                                                                        N += c
                                                                    end
                                                                    break
                                                                elseif u > 29.0 and u < 88.0 then
                                                                    if l[45] == l[6] then
                                                                    else
                                                                        C = C(_, U)
                                                                        u = (
                                                                            -133
                                                                            + (
                                                                                (l[52][25.0]((l[52][27.0](u)), k, k))
                                                                                - k
                                                                                + k
                                                                                + u
                                                                                + u
                                                                            )
                                                                        )
                                                                    end
                                                                    continue
                                                                else
                                                                    if u > 88.0 then
                                                                        U = 26
                                                                        u = -4294966990
                                                                            + (
                                                                                (l[52][20.0]((l[52][25.0](k, u))))
                                                                                - u
                                                                                - k
                                                                                + u
                                                                                - k
                                                                            )
                                                                        continue
                                                                    end
                                                                end
                                                            end
                                                        end
                                                        u = 23
                                                        repeat
                                                        __qv_tick()
                                                            if u < 23.0 then
                                                                if l[45] == l[32] then
                                                                    return 254
                                                                end
                                                                N = g
                                                                u = -112543
                                                                    + (
                                                                        l[52][23.0](
                                                                            ((k - u + k < k and u or u) == u and k or u)
                                                                                - u,
                                                                            u
                                                                        )
                                                                    )
                                                                continue
                                                            elseif u < 97.0 and u > 23.0 then
                                                                C = g
                                                                break
                                                            else
                                                                if u > 76.0 then
                                                                    c = T[K]
                                                                    u = (
                                                                        -24
                                                                        + (
                                                                            l[52][23.0](
                                                                                (
                                                                                    l[52][25.0](
                                                                                        (
                                                                                            l[52][26.0](
                                                                                                (l[52][23.0](u, 25))
                                                                                                                + u
                                                                                                            ~= u
                                                                                                        and u
                                                                                                    or u
                                                                                            )
                                                                                        )
                                                                                    )
                                                                                ),
                                                                                2
                                                                            )
                                                                        )
                                                                    )
                                                                    continue
                                                                else
                                                                    if not (u < 76.0 and u > 10.0) then
                                                                    else
                                                                        x[K] = N
                                                                        u = (
                                                                            -13
                                                                            + (
                                                                                (
                                                                                            l[52][26.0](
                                                                                                (u - u == k and k or k)
                                                                                                    - u
                                                                                                    + k
                                                                                            )
                                                                                        )
                                                                                        > k
                                                                                    and u
                                                                                or u
                                                                            )
                                                                        )
                                                                        continue
                                                                    end
                                                                end
                                                            end
                                                        until false
                                                        _ = z[K]
                                                        C = C[_]
                                                        u = 29
                                                        while true do
                                                        __qv_tick()
                                                            if u < 88.0 then
                                                                _ = g
                                                                U = I[K]
                                                                u = (
                                                                    30
                                                                    + (
                                                                        l[52][21.0](
                                                                            (
                                                                                l[52][25.0](
                                                                                    (l[52][19.0](u + u, u)) + u,
                                                                                    k,
                                                                                    k
                                                                                )
                                                                            )
                                                                                + u
                                                                        )
                                                                    )
                                                                )
                                                                continue
                                                            else
                                                                if l[39] == l[6] then
                                                                    return l[36]
                                                                end
                                                                _ = _[U]
                                                                C = (C < _)
                                                                break
                                                            end
                                                        end
                                                        if l[21] ~= l[43] then
                                                        else
                                                            return
                                                        end
                                                        N[c] = C
                                                    end
                                                end
                                            else
                                                if k >= 115 then
                                                    if l[31] == l[21] then
                                                        return
                                                    end
                                                    if k == 116 then
                                                        if l[50] == l[35] then
                                                            (l)[49] = 78
                                                        end
                                                        if l[3] == l[46] then
                                                        else
                                                            _ = X[K]
                                                            C += _
                                                        end
                                                        N[c] = C
                                                    else
                                                        g[I[K]] = (g[z[K]] >= D[K])
                                                    end
                                                else
                                                    if k ~= 114 then
                                                        N = Q[I[K]];
                                                        (g)[z[K]] = N[1][N[3]][g[T[K]]]
                                                    else
                                                        N = -106.0
                                                        c = nil
                                                        C = nil
                                                        _ = 96
                                                        while true do
                                                        __qv_tick()
                                                            if _ > 63.0 then
                                                                c = 0
                                                                _ = 38
                                                                    + (
                                                                        l[52][26.0](
                                                                            (
                                                                                l[52][21.0](
                                                                                    (
                                                                                        l[52][22.0](
                                                                                            (l[52][20.0](_)) > k and k
                                                                                                or k
                                                                                        )
                                                                                    )
                                                                                )
                                                                            )
                                                                                + _
                                                                        )
                                                                    )
                                                            else
                                                                if _ > 18.0 and _ < 96.0 then
                                                                    C = 4503599627370495
                                                                    _ = (
                                                                        -4294967214
                                                                        + (
                                                                            l[52][20.0](
                                                                                (l[52][25.0](
                                                                                            (l[52][20.0](k)) - _ + k
                                                                                        )) <= k
                                                                                        and _
                                                                                    or _
                                                                            )
                                                                        )
                                                                    )
                                                                else
                                                                    if not (_ < 63.0) then
                                                                    else
                                                                        c *= C
                                                                        break
                                                                    end
                                                                end
                                                            end
                                                        end
                                                        if l[21] == l[8] then
                                                        else
                                                            C = l[52]
                                                            u = nil
                                                        end
                                                        U = nil
                                                        _ = 103
                                                        repeat
                                                        __qv_tick()
                                                            if _ == 49.0 then
                                                                u = l[52]
                                                                _ = 141 + (
                                                                        (l[52][22.0](k - k - _ - _ <= _ and _ or k)) - _
                                                                    )
                                                            elseif _ == 26.0 then
                                                                if l[6] ~= F then
                                                                    C = C[u]
                                                                end
                                                                _ = (
                                                                    -91
                                                                    + (
                                                                        (
                                                                            (
                                                                                        l[52][26.0](
                                                                                            (
                                                                                                l[52][19.0](
                                                                                                    (
                                                                                                        l[52][19.0](
                                                                                                            _ + _,
                                                                                                            _
                                                                                                        )
                                                                                                    ),
                                                                                                    _
                                                                                                )
                                                                                            )
                                                                                        )
                                                                                    )
                                                                                    >= _
                                                                                and k
                                                                            or k
                                                                        )
                                                                        + _
                                                                    )
                                                                )
                                                            else
                                                                if _ == 92.0 then
                                                                    U = 21.0
                                                                    _ = (
                                                                        -4294967398
                                                                        + (
                                                                            (
                                                                                l[52][20.0](
                                                                                    (
                                                                                        (_ + _ <= k and k or k) < _
                                                                                            and _
                                                                                        or _
                                                                                    )
                                                                                        - _
                                                                                )
                                                                            )
                                                                            + k
                                                                        )
                                                                    )
                                                                    continue
                                                                else
                                                                    if _ == 11.0 then
                                                                        u = u[U]
                                                                        break
                                                                    else
                                                                        if _ == 103.0 then
                                                                            u = 25.0
                                                                            _ = (
                                                                                -1143
                                                                                + (
                                                                                    (
                                                                                        l[52][24.0](
                                                                                            (l[52][21.0](_, k)) - _ + _,
                                                                                            3
                                                                                        )
                                                                                    )
                                                                                    + _
                                                                                    + k
                                                                                )
                                                                            )
                                                                        end
                                                                    end
                                                                end
                                                            end
                                                        until false
                                                        U = l[52]
                                                        E = nil
                                                        r = nil
                                                        _ = 42
                                                        while true do
                                                        __qv_tick()
                                                            if _ == 42.0 then
                                                                E = 22.0
                                                                U = U[E]
                                                                E = x[K]
                                                                _ = (
                                                                    41
                                                                    + (
                                                                        (
                                                                            l[52][22.0](
                                                                                (
                                                                                    l[52][28.0](
                                                                                        (
                                                                                            l[52][28.0](
                                                                                                _,
                                                                                                (
                                                                                                    l[52][29.0](
                                                                                                        "<\z i\u{038}",
                                                                                                        "\16\0\x00\0\0\0\0\0"
                                                                                                    )
                                                                                                )
                                                                                            )
                                                                                        ),
                                                                                        6
                                                                                    )
                                                                                )
                                                                                    + _
                                                                                    + _
                                                                            )
                                                                        )
                                                                        - _
                                                                    )
                                                                )
                                                                continue
                                                            else
                                                                r = x[K]
                                                                break
                                                            end
                                                        end
                                                        if l[31] ~= l[52] then
                                                        else
                                                            if 113 then
                                                                return
                                                            end
                                                            (l)[46], l[1] = l[53], l[32]
                                                        end
                                                        E -= r
                                                        _ = 7
                                                        while true do
                                                        __qv_tick()
                                                            if l[50] ~= l[6] then
                                                                if _ == 58.0 then
                                                                    E -= r
                                                                    break
                                                                else
                                                                    if l[46] ~= l[52] then
                                                                    else
                                                                        return
                                                                    end
                                                                    r = x[K]
                                                                    E += r
                                                                    r = k
                                                                    _ = (
                                                                        -4038
                                                                        + (
                                                                            l[52][23.0](
                                                                                (
                                                                                    l[52][26.0](
                                                                                        (l[52][22.0](_ >= k and k or _))
                                                                                    )
                                                                                )
                                                                                    + _
                                                                                    - _,
                                                                                _
                                                                            )
                                                                        )
                                                                    )
                                                                end
                                                            end
                                                        end
                                                        if l[37] ~= l[32] then
                                                            r = k
                                                            _ = 20
                                                        end
                                                        repeat
                                                        __qv_tick()
                                                            if _ == 20.0 then
                                                                E += r
                                                                _ = (
                                                                    -536870699
                                                                    + (
                                                                        (
                                                                            l[52][28.0](
                                                                                (
                                                                                    l[52][21.0](
                                                                                        (
                                                                                            l[52][28.0](
                                                                                                (l[52][22.0](k - k)),
                                                                                                _
                                                                                            )
                                                                                        )
                                                                                    )
                                                                                ),
                                                                                _
                                                                            )
                                                                        )
                                                                        - k
                                                                    )
                                                                )
                                                                continue
                                                            else
                                                                U = U(E)
                                                                break
                                                            end
                                                        until false
                                                        E = k
                                                        _ = 67
                                                        while true do
                                                        __qv_tick()
                                                            if _ > 67.0 and _ < 109.0 then
                                                                if l[40] == l[52] then
                                                                    return
                                                                else
                                                                    if U then
                                                                        U = x[K]
                                                                    end
                                                                end
                                                                _ = -5
                                                                    + (
                                                                        (
                                                                                    (
                                                                                                    _
                                                                                                                + _
                                                                                                                - _
                                                                                                            <= _
                                                                                                        and k
                                                                                                    or k
                                                                                                )
                                                                                                + _
                                                                                            > _
                                                                                        and _
                                                                                    or _
                                                                                )
                                                                                <= _
                                                                            and k
                                                                        or _
                                                                    )
                                                                continue
                                                            else
                                                                if _ > 70.0 then
                                                                    if not U then
                                                                        if l[49] == l[21] then
                                                                            while l[8] do
                                                                            __qv_tick()
                                                                                l[32], l[28] = l[46], l[37]
                                                                            end
                                                                            return
                                                                        end
                                                                        U = x[K]
                                                                    end
                                                                    break
                                                                else
                                                                    if not (_ < 70.0) then
                                                                    else
                                                                        U = (U == E)
                                                                        _ = (
                                                                            70
                                                                            + (
                                                                                l[52][22.0](
                                                                                    (
                                                                                        l[52][21.0](
                                                                                            (
                                                                                                l[52][22.0](
                                                                                                    k + _ - k >= _ and _
                                                                                                        or k
                                                                                                )
                                                                                            ),
                                                                                            k,
                                                                                            _
                                                                                        )
                                                                                    )
                                                                                )
                                                                            )
                                                                        )
                                                                    end
                                                                end
                                                            end
                                                        end
                                                        _ = 94
                                                        while true do
                                                        __qv_tick()
                                                            if _ > 37.0 then
                                                                if _ == 64.0 then
                                                                    if l[37] ~= l[30] then
                                                                        u = u(U, E, r)
                                                                    end
                                                                    C = C(u)
                                                                    if l[30] == l[47] then
                                                                    else
                                                                        break
                                                                    end
                                                                else
                                                                    if l[49] ~= l[21] then
                                                                    else
                                                                        return 200
                                                                    end
                                                                    E = k
                                                                    _ = (
                                                                        -57 + ((_ - k >= k and _ or k) - k + k - k + _)
                                                                    )
                                                                end
                                                            else
                                                                r = x[K]
                                                                _ = (
                                                                    64
                                                                    + (
                                                                        l[52][25.0](
                                                                            (
                                                                                l[52][25.0](
                                                                                    (k - k - _ == k and _ or k) < _ and k
                                                                                        or _,
                                                                                    k
                                                                                )
                                                                            ),
                                                                            _,
                                                                            k
                                                                        )
                                                                    )
                                                                )
                                                            end
                                                        end
                                                        c += C
                                                        _ = 0
                                                        repeat
                                                        __qv_tick()
                                                            if l[37] ~= l[6] then
                                                            else
                                                                if not 123 then
                                                                else
                                                                    return
                                                                end
                                                                if l[49] then
                                                                    l[53], l[53] = l[44] or 187, l[45];
                                                                    (l)[32], l[32] = 3, 195
                                                                end
                                                            end
                                                            if _ > 95.0 then
                                                                c = z[K]
                                                                break
                                                            else
                                                                if _ > 50.0 and _ < 105.0 then
                                                                    (x)[K] = N
                                                                    _ = 69
                                                                        + (
                                                                            (
                                                                                l[52][28.0](
                                                                                    (
                                                                                        l[52][25.0](
                                                                                            (
                                                                                                l[52][23.0](
                                                                                                    (
                                                                                                        l[52][19.0](
                                                                                                            k,
                                                                                                            (
                                                                                                                l[52][29.0](
                                                                                                                    ">\1058",
                                                                                                                    "\z\0\0\0\0\z  \0\0\0\31"
                                                                                                                )
                                                                                                            )
                                                                                                        )
                                                                                                    ),
                                                                                                    11
                                                                                                )
                                                                                            ),
                                                                                            _,
                                                                                            _
                                                                                        )
                                                                                    ),
                                                                                    21
                                                                                )
                                                                            )
                                                                            - k
                                                                            + _
                                                                        )
                                                                elseif _ < 50.0 then
                                                                    N += c
                                                                    _ = (
                                                                        -132
                                                                        + (
                                                                            l[52][20.0](
                                                                                (l[52][25.0]((l[52][21.0](k)), _, k))
                                                                                    - k
                                                                                    - k
                                                                                    + _
                                                                            )
                                                                        )
                                                                    )
                                                                    continue
                                                                else
                                                                    if not (_ < 95.0 and _ > 0.0) then
                                                                    else
                                                                        if l[52] ~= F then
                                                                        else
                                                                            if 234 then
                                                                                (l)[45], l[45] = l[52], -l[40]
                                                                                l[28], l[8] = -(223 < 245), l[35]
                                                                            end
                                                                            while -l[1] do
                                                                            __qv_tick()
                                                                                return
                                                                            end
                                                                        end
                                                                        N = g
                                                                        _ = -3816832804
                                                                            + (
                                                                                (
                                                                                    l[52][21.0](
                                                                                        (
                                                                                            l[52][23.0](
                                                                                                (
                                                                                                    l[52][24.0](
                                                                                                        (
                                                                                                            l[52][19.0](
                                                                                                                _,
                                                                                                                31
                                                                                                            )
                                                                                                        )
                                                                                                            - k,
                                                                                                        8
                                                                                                    )
                                                                                                ),
                                                                                                14
                                                                                            )
                                                                                        )
                                                                                    )
                                                                                )
                                                                                - k
                                                                            )
                                                                        continue
                                                                    end
                                                                end
                                                            end
                                                        until false
                                                        N = N[c]
                                                        _ = 52
                                                        repeat
                                                        __qv_tick()
                                                            if _ > 6.0 then
                                                                if _ == 52.0 then
                                                                    c = e[K]
                                                                    _ = -111
                                                                        + (
                                                                            (
                                                                                (l[52][19.0](k - k, 29)) - _ ~= k
                                                                                    and k
                                                                                or k
                                                                            )
                                                                            - k
                                                                            + k
                                                                        )
                                                                else
                                                                    if N then
                                                                        if l[39] ~= l[21] then
                                                                        else
                                                                            if l[35] then
                                                                                return
                                                                            end
                                                                            l[32] = (-113 + l[28])
                                                                        end
                                                                        N = T[K]
                                                                        K = N
                                                                    end
                                                                    break
                                                                end
                                                            else
                                                                if _ == 3.0 then
                                                                    N = N <= c
                                                                    _ = -23
                                                                        + (
                                                                            (
                                                                                l[52][22.0](
                                                                                    (
                                                                                        l[52][26.0](
                                                                                            (
                                                                                                l[52][21.0](
                                                                                                    (
                                                                                                        l[52][24.0](
                                                                                                            _ - k,
                                                                                                            _
                                                                                                        )
                                                                                                    )
                                                                                                )
                                                                                            )
                                                                                        )
                                                                                    )
                                                                                )
                                                                            )
                                                                            - _
                                                                        )
                                                                else
                                                                    N = not N
                                                                    _ = -4294967181
                                                                        + (
                                                                            l[52][27.0](
                                                                                (
                                                                                    l[52][23.0](
                                                                                        (l[52][19.0](k - _ - k, _)),
                                                                                        _
                                                                                    )
                                                                                )
                                                                                    - _
                                                                            )
                                                                        )
                                                                end
                                                            end
                                                        until false
                                                    end
                                                end
                                            end
                                        else
                                            if l[39] ~= l[30] then
                                                if not (k >= 109) then
                                                    if l[52] == l[49] then
                                                    else
                                                        if k < 107 then
                                                            if k == 106 then
                                                                g[T[K]] = g[z[K]][g[I[K]]]
                                                            else
                                                                _ = T[K]
                                                            end
                                                        else
                                                            if k == 108 then
                                                                (g)[z[K]] = g[I[K]][D[K]]
                                                            else
                                                                (g)[I[K]] = g[z[K]] >= g[T[K]]
                                                            end
                                                        end
                                                    end
                                                else
                                                    if not (k >= 111) then
                                                        if k ~= 110 then
                                                            N = g
                                                            c = n
                                                        else
                                                            c = g
                                                            C = I[K]
                                                        end
                                                    else
                                                        if k ~= 112 then
                                                            if l[47] == l[30] then
                                                                (l)[30], l[50] = 23, (-98 <= l[46])
                                                            end
                                                            N = z[K];
                                                            (g)[N] = g[N](l[31](N + 1.0, g, n))
                                                            n = N
                                                        else
                                                            N = z[K]
                                                            c = g[T[K]]
                                                            g[N + 1.0] = c;
                                                            (g)[N] = c[e[K]]
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    else
                                        if not (k < 97) then
                                            if not (k < 101) then
                                                if k >= 103 then
                                                    if k == 104 then
                                                        c = e[K]
                                                    else
                                                        N = g
                                                        c = I[K]
                                                        C = D[K]
                                                    end
                                                else
                                                    if k ~= 102 then
                                                        N = X[K]
                                                        c[C] = N
                                                    else
                                                        g[I[K]] = (g[T[K]] ~= g[z[K]])
                                                    end
                                                end
                                            else
                                                if k < 99 then
                                                    if k ~= 98 then
                                                        N = g
                                                        c = T[K]
                                                    else
                                                        C = g
                                                    end
                                                else
                                                    if k ~= 100 then
                                                        g[z[K]] = g[I[K]] / D[K]
                                                    else
                                                        if l[43] ~= l[30] then
                                                            N = T[K]
                                                        end
                                                        (g)[N] = g[N](g[N + 1.0], g[N + 2.0])
                                                        n = N
                                                    end
                                                end
                                            end
                                        else
                                            if k >= 93 then
                                                if not (k < 95) then
                                                    if k == 96 then
                                                        if not not (e[K] <= g[T[K]]) then
                                                        else
                                                            K = z[K]
                                                        end
                                                    else
                                                        if l[1] == l[8] then
                                                            l[35], l[39] = l[39], l[32]
                                                            repeat
                                                            __qv_tick()
                                                                return l[38]
                                                            until false
                                                        else
                                                            if l[37] == l[52] then
                                                                repeat
                                                                __qv_tick()
                                                                    F = -l[50]
                                                                until false
                                                                while l[31] do
                                                                __qv_tick()
                                                                    return -63
                                                                end
                                                            else
                                                                if not (e[K] <= g[T[K]]) then
                                                                else
                                                                    K = z[K]
                                                                end
                                                            end
                                                        end
                                                    end
                                                else
                                                    if l[30] == l[47] then
                                                        l[44], l[32] = 186, (-187 or l[52])
                                                    end
                                                    if k ~= 94 then
                                                        (g)[T[K]] = g[z[K]]
                                                    else
                                                        c = T[K]
                                                        C = g
                                                    end
                                                end
                                            else
                                                if not (k < 91) then
                                                    if k ~= 92 then
                                                        if not not (D[K] < g[z[K]]) then
                                                        else
                                                            K = I[K]
                                                        end
                                                    else
                                                        N = nil
                                                        c = nil
                                                        C = nil
                                                        _ = nil
                                                        u = nil
                                                        U = 56
                                                        while true do
                                                        __qv_tick()
                                                            if U == 108.0 then
                                                                if l[49] ~= l[6] then
                                                                else
                                                                    l[6] = ((178 and 176) == l[49])
                                                                end
                                                                C = l[52]
                                                                _ = 22.0
                                                                U = (
                                                                    -17
                                                                    + (
                                                                        (
                                                                                        l[52][26.0](
                                                                                            (l[52][26.0](U)) + k + U
                                                                                        )
                                                                                    )
                                                                                    - U
                                                                                <= U
                                                                            and U
                                                                        or k
                                                                    )
                                                                )
                                                            else
                                                                if U == 42.0 then
                                                                    C = 4503599627370495
                                                                    U = (
                                                                        -167
                                                                        + (
                                                                            (
                                                                                l[52][21.0](
                                                                                    (
                                                                                        l[52][25.0](
                                                                                            (l[52][23.0](k - U + U, 31)),
                                                                                            U,
                                                                                            U
                                                                                        )
                                                                                    ),
                                                                                    k,
                                                                                    k
                                                                                )
                                                                            )
                                                                            + U
                                                                        )
                                                                    )
                                                                else
                                                                    if U == 56.0 then
                                                                        N = 94.0
                                                                        U = (
                                                                            86
                                                                            + (
                                                                                (
                                                                                    l[52][26.0](
                                                                                        (
                                                                                            (l[52][26.0](k)) > k
                                                                                                and k
                                                                                            or U
                                                                                        )
                                                                                                        - U
                                                                                                    <= k
                                                                                                and k
                                                                                            or k
                                                                                    )
                                                                                )
                                                                                - U
                                                                            )
                                                                        )
                                                                    elseif U == 55.0 then
                                                                        c = 0
                                                                        U = (
                                                                            10
                                                                            + (
                                                                                l[52][26.0](
                                                                                    (
                                                                                        l[52][19.0](
                                                                                            (
                                                                                                l[52][20.0](
                                                                                                    (
                                                                                                        l[52][20.0](
                                                                                                            U - k + U
                                                                                                        )
                                                                                                    )
                                                                                                )
                                                                                            ),
                                                                                            14
                                                                                        )
                                                                                    )
                                                                                )
                                                                            )
                                                                        )
                                                                        continue
                                                                    elseif U == 69.0 then
                                                                        u = 21.0
                                                                        break
                                                                    elseif U == 1.0 then
                                                                        if F == l[3] then
                                                                            if l[36] then
                                                                                (l)[44], l[43] =
                                                                                    132 / 225 / (85 < 242),
                                                                                    (113 / 21 * 211)
                                                                                return l[21] ~= 154
                                                                            end
                                                                        end
                                                                        c *= C
                                                                        U = (
                                                                            -167
                                                                            + (
                                                                                (
                                                                                    l[52][21.0](
                                                                                        (l[52][23.0](k - k - U + k, U)),
                                                                                        U,
                                                                                        U
                                                                                    )
                                                                                )
                                                                                + k
                                                                            )
                                                                        )
                                                                    else
                                                                        if U == 126.0 then
                                                                            _ = l[52]
                                                                            U = (
                                                                                41
                                                                                + (
                                                                                    l[52][27.0](
                                                                                        (
                                                                                            l[52][26.0](
                                                                                                (l[52][27.0](k - k)) + U
                                                                                            )
                                                                                        )
                                                                                            - k,
                                                                                        k,
                                                                                        U
                                                                                    )
                                                                                )
                                                                            )
                                                                            continue
                                                                        else
                                                                            if U ~= 91.0 then
                                                                            else
                                                                                C = C[_]
                                                                                U = 34
                                                                                    + (
                                                                                        (
                                                                                                    l[52][22.0](
                                                                                                        (
                                                                                                            l[52][23.0](
                                                                                                                (
                                                                                                                    l[52][21.0](
                                                                                                                        (
                                                                                                                            l[52][25.0](
                                                                                                                                k,
                                                                                                                                k,
                                                                                                                                k
                                                                                                                            )
                                                                                                                        ),
                                                                                                                        U,
                                                                                                                        U
                                                                                                                    )
                                                                                                                )
                                                                                                                    - k,
                                                                                                                (
                                                                                                                    l[52][29.0](
                                                                                                                        "\x3C\105\u{038}",
                                                                                                                        "\14\0\u{000}\0\z \0\0\0\x00"
                                                                                                                    )
                                                                                                                )
                                                                                                            )
                                                                                                        )
                                                                                                    )
                                                                                                )
                                                                                                >= k
                                                                                            and k
                                                                                        or k
                                                                                    )
                                                                            end
                                                                        end
                                                                    end
                                                                end
                                                            end
                                                        end
                                                        _ = _[u]
                                                        u = k
                                                        E = x[K]
                                                        U = 44
                                                        repeat
                                                        __qv_tick()
                                                            if U == 44.0 then
                                                                if l[8] ~= l[30] then
                                                                else
                                                                    while l[47] do
                                                                    __qv_tick()
                                                                        return
                                                                    end
                                                                    return 199
                                                                end
                                                                u -= E
                                                                U = (
                                                                    -65
                                                                    + (
                                                                        (
                                                                                    l[52][27.0](
                                                                                        (
                                                                                            l[52][22.0](
                                                                                                k + U < k and U or U
                                                                                            )
                                                                                        )
                                                                                            + k
                                                                                    )
                                                                                )
                                                                                ~= k
                                                                            and k
                                                                        or U
                                                                    )
                                                                )
                                                            elseif U == 62.0 then
                                                                if l[47] == l[52] then
                                                                else
                                                                    u = x[K]
                                                                    U = 5
                                                                        + (
                                                                            l[52][19.0](
                                                                                (
                                                                                    l[52][26.0](
                                                                                        (
                                                                                            l[52][28.0](
                                                                                                k,
                                                                                                (
                                                                                                    l[52][29.0](
                                                                                                        "<\u{69}\56",
                                                                                                        "\u{0011}\0\0\0\0\z \0\u{000}\0"
                                                                                                    )
                                                                                                )
                                                                                            )
                                                                                        )
                                                                                            + k
                                                                                            - U
                                                                                    )
                                                                                )
                                                                                    + U,
                                                                                29
                                                                            )
                                                                        )
                                                                end
                                                                continue
                                                            else
                                                                if U == 5.0 then
                                                                    _ = (_ >= u)
                                                                    if l[53] == l[35] then
                                                                        if 232 then
                                                                            return
                                                                        end
                                                                    else
                                                                        if not _ then
                                                                        else
                                                                            _ = x[K]
                                                                        end
                                                                    end
                                                                    if not _ then
                                                                        _ = k
                                                                    end
                                                                    break
                                                                else
                                                                    if U == 27.0 then
                                                                        _ = _(u)
                                                                        U = -4294967114
                                                                            + (
                                                                                (
                                                                                    l[52][20.0](
                                                                                        (
                                                                                            l[52][22.0](
                                                                                                (l[52][19.0](k, U)) + U
                                                                                            )
                                                                                        )
                                                                                            + k
                                                                                    )
                                                                                )
                                                                                - U
                                                                            )
                                                                        continue
                                                                    end
                                                                end
                                                            end
                                                        until false
                                                        u = k
                                                        U = 21
                                                        repeat
                                                        __qv_tick()
                                                            if not (U <= 15.0) then
                                                                if U ~= 21.0 then
                                                                    _ = x[K]
                                                                    U = (
                                                                        -77
                                                                        + (
                                                                            l[52][25.0](
                                                                                (
                                                                                    l[52][21.0](
                                                                                        (
                                                                                            l[52][25.0](
                                                                                                (l[52][22.0](
                                                                                                                U
                                                                                                            )) - k
                                                                                                            ~= k
                                                                                                        and k
                                                                                                    or k,
                                                                                                k,
                                                                                                U
                                                                                            )
                                                                                        ),
                                                                                        U
                                                                                    )
                                                                                ),
                                                                                k,
                                                                                U
                                                                            )
                                                                        )
                                                                    )
                                                                    continue
                                                                else
                                                                    _ += u
                                                                    C = C(_)
                                                                    U = (
                                                                        37 + (
                                                                            l[52][21.0](
                                                                                (l[52][26.0](k - U)) - U + k - U
                                                                            )
                                                                        )
                                                                    )
                                                                    continue
                                                                end
                                                            else
                                                                C -= _
                                                                _ = k
                                                                C = (C ~= _)
                                                                break
                                                            end
                                                        until false
                                                        U = 80
                                                        repeat
                                                        __qv_tick()
                                                            if l[53] == l[1] then
                                                                l[47] = l[44] / l[8]
                                                                while l[28] do
                                                                __qv_tick()
                                                                    (l)[53] = -l[6]
                                                                    return 228
                                                                end
                                                            else
                                                                if U < 111.0 then
                                                                    if l[49] ~= l[30] then
                                                                        if C then
                                                                            C = k
                                                                        end
                                                                    end
                                                                    U = (
                                                                        -1610612550
                                                                        + (
                                                                            (
                                                                                l[52][28.0](
                                                                                    (l[52][20.0]((l[52][23.0](U, 6))))
                                                                                        + U
                                                                                        + k,
                                                                                    5
                                                                                )
                                                                            )
                                                                            + U
                                                                        )
                                                                    )
                                                                    continue
                                                                else
                                                                    if U > 80.0 then
                                                                        if not not C then
                                                                        else
                                                                            C = k
                                                                        end
                                                                        if l[46] ~= l[6] then
                                                                            _ = k
                                                                        end
                                                                        break
                                                                    end
                                                                end
                                                            end
                                                        until false
                                                        U = 61
                                                        while true do
                                                        __qv_tick()
                                                            if U > 65.0 then
                                                                if not (U > 106.0) then
                                                                    c += C
                                                                    U = (
                                                                        -81
                                                                        + (
                                                                            (
                                                                                l[52][25.0](
                                                                                    (l[52][23.0](U, 10)) + k + k >= k
                                                                                            and U
                                                                                        or U,
                                                                                    k
                                                                                )
                                                                            )
                                                                            + k
                                                                        )
                                                                    )
                                                                    continue
                                                                else
                                                                    if not (U > 119.0) then
                                                                        if not C then
                                                                            if l[35] ~= l[39] then
                                                                            else
                                                                                (l)[30], l[47] = l[52], l[53]
                                                                            end
                                                                            C = k
                                                                        end
                                                                        U = -13
                                                                            + (
                                                                                l[52][19.0](
                                                                                    (
                                                                                        (
                                                                                                    l[52][23.0](
                                                                                                        (l[52][26.0](U))
                                                                                                            - U,
                                                                                                        15
                                                                                                    )
                                                                                                )
                                                                                                > U
                                                                                            and k
                                                                                        or U
                                                                                    )
                                                                                                >= k
                                                                                            and U
                                                                                        or U,
                                                                                    0
                                                                                )
                                                                            )
                                                                    else
                                                                        if not C then
                                                                        else
                                                                            if l[47] ~= l[21] then
                                                                                C = x[K]
                                                                            end
                                                                        end
                                                                        U = (
                                                                            27
                                                                            + (
                                                                                (
                                                                                            (
                                                                                                            l[52][23.0](
                                                                                                                (
                                                                                                                    l[52][28.0](
                                                                                                                        k
                                                                                                                            - k,
                                                                                                                        17
                                                                                                                    )
                                                                                                                ),
                                                                                                                11
                                                                                                            )
                                                                                                        )
                                                                                                        + k
                                                                                                    == k
                                                                                                and U
                                                                                            or U
                                                                                        )
                                                                                        >= U
                                                                                    and k
                                                                                or k
                                                                            )
                                                                        )
                                                                    end
                                                                end
                                                            elseif U > 61.0 then
                                                                N += c
                                                                break
                                                            else
                                                                C = C <= _
                                                                U = 120
                                                                    + (
                                                                        l[52][26.0](
                                                                            (l[52][25.0]((l[52][26.0](U)) + U, U))
                                                                                - k
                                                                                - U
                                                                        )
                                                                    )
                                                            end
                                                        end
                                                        (x)[K] = N
                                                        U = 114
                                                        while true do
                                                        __qv_tick()
                                                            if not (U <= 41.0) then
                                                                N = g
                                                                c = T[K]
                                                                U = 41
                                                                    + (
                                                                        l[52][26.0](
                                                                            (
                                                                                l[52][21.0](
                                                                                    (
                                                                                        l[52][24.0](
                                                                                            (l[52][21.0](k - U)),
                                                                                            12
                                                                                        )
                                                                                    ),
                                                                                    k,
                                                                                    k
                                                                                )
                                                                            )
                                                                                - k
                                                                        )
                                                                    )
                                                            else
                                                                N = N[c]
                                                                break
                                                            end
                                                        end
                                                        U = 42
                                                        while true do
                                                        __qv_tick()
                                                            if l[8] ~= l[35] then
                                                            else
                                                                return
                                                            end
                                                            if U == 91.0 then
                                                                if l[43] ~= l[52] then
                                                                    C = e[K]
                                                                    break
                                                                end
                                                            else
                                                                if U == 1.0 then
                                                                    C = z[K]
                                                                    U = 108
                                                                        + (
                                                                            ((l[52][20.0](U)) + U > k and k or U)
                                                                            - k
                                                                            + U
                                                                            - U
                                                                        )
                                                                    continue
                                                                elseif U == 108.0 then
                                                                    c = c[C]
                                                                    U = 199
                                                                        + (
                                                                            (
                                                                                l[52][24.0](
                                                                                    (
                                                                                        l[52][25.0](
                                                                                            (
                                                                                                l[52][27.0](
                                                                                                    U > k and k or U
                                                                                                )
                                                                                            ),
                                                                                            U,
                                                                                            k
                                                                                        )
                                                                                    )
                                                                                        - U,
                                                                                    (
                                                                                        l[52][29.0](
                                                                                            "<\z\u{69}8",
                                                                                            "\x11\0\u{000}\0\0\0\0\0"
                                                                                        )
                                                                                    )
                                                                                )
                                                                            )
                                                                            - U
                                                                        )
                                                                else
                                                                    if U ~= 42.0 then
                                                                    else
                                                                        if l[1] ~= l[8] then
                                                                        else
                                                                            if l[38] then
                                                                                return l[47]
                                                                            end
                                                                            l[39] = l[38]
                                                                        end
                                                                        c = g
                                                                        U = (
                                                                            -91 + (
                                                                                (l[52][22.0](U + k))
                                                                                            - k
                                                                                            - k
                                                                                            + k
                                                                                        >= k
                                                                                    and U
                                                                                or k
                                                                            )
                                                                        )
                                                                    end
                                                                end
                                                            end
                                                        end
                                                        N[c] = C
                                                    end
                                                else
                                                    N = e[K]
                                                    c = N[5]
                                                    C = #c
                                                    _ = (C > 0.0 and {})
                                                    u = l[54](N, _)
                                                    l[41](u, L);
                                                    (g)[z[K]] = u
                                                    if not _ then
                                                    else
                                                        for i = 1.0, C, 1 do
                                                            if l[35] ~= l[32] then
                                                            else
                                                                while l[50] do
                                                                __qv_tick()
                                                                    l[35] = l[36] * (91 / 209)
                                                                    return
                                                                end
                                                            end
                                                            N = c[i]
                                                            u = N[1]
                                                            U = N[3]
                                                            if u == 3 then
                                                                _[i - 1.0] = g[U]
                                                            elseif u == 0 then
                                                                if not not Y then
                                                                else
                                                                    Y = {}
                                                                end
                                                                E = Y[U]
                                                                if not not E then
                                                                else
                                                                    E = { [3] = U, [1] = g }
                                                                    (Y)[U] = E
                                                                end
                                                                (_)[i - 1.0] = E
                                                            else
                                                                if u ~= 2 then
                                                                else
                                                                    _[i - 1.0] = Q[U]
                                                                end
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        else
                            if not (k < 181) then
                                if not (k < 211) then
                                    if not (k >= 226) then
                                        if k >= 218 then
                                            if not (k >= 222) then
                                                if k < 220 then
                                                    if l[3] == l[53] then
                                                        if not -l[1] then
                                                        else
                                                            l[3] = -l[38]
                                                        end
                                                        (l)[47] = l[3]
                                                    else
                                                        if k == 219 then
                                                            if l[35] == l[36] then
                                                                if l[39] then
                                                                    return
                                                                end
                                                                if l[47] then
                                                                    l[53] = l[36]
                                                                    return -159
                                                                end
                                                            end
                                                            if l[43] == l[21] then
                                                                return
                                                            end
                                                            _ = l[42]
                                                            u = g
                                                            U = N
                                                            E = 1.0
                                                            U += E
                                                            E = N
                                                            r = T[K]
                                                            E += r
                                                            r = c
                                                            y = 1.0
                                                            r += y
                                                            y = C
                                                            _(u, U, E, r, y)
                                                        else
                                                            local i = T[K]
                                                            if not Y then
                                                            else
                                                                for f, B in Y do
                                                                    if f >= i then
                                                                        if l[30] ~= l[6] then
                                                                            B[1] = B;
                                                                            (B)[2] = g[f];
                                                                            (B)[3] = 2
                                                                            Y[f] = nil
                                                                        end
                                                                    end
                                                                end
                                                            end
                                                        end
                                                    end
                                                else
                                                    if k == 221 then
                                                        N = g
                                                        c = z[K]
                                                    else
                                                        for i = T[K], I[K] do
                                                            (g)[i] = nil
                                                        end
                                                    end
                                                end
                                            else
                                                if l[37] ~= l[3] then
                                                else
                                                    if not -l[43] then
                                                    else
                                                        (l)[31] = 25
                                                    end
                                                    return
                                                end
                                                if k < 224 then
                                                    if k == 223 then
                                                        N = N[c]
                                                    else
                                                        J, M = l[53](...)
                                                    end
                                                else
                                                    if l[1] == l[32] then
                                                        while l[46] do
                                                        __qv_tick()
                                                            (l)[50], F = l[45], l[35]
                                                        end
                                                    else
                                                        if k == 225 then
                                                            if l[30] ~= l[46] then
                                                            else
                                                                if not l[40] then
                                                                else
                                                                    (l)[50] = 115
                                                                    (l)[52] = l[40]
                                                                end
                                                                return
                                                            end
                                                            Q[T[K]][X[K]] = g[I[K]]
                                                        else
                                                            N = T[K]
                                                            c = I[K]
                                                            for i = N, c do
                                                                C = g
                                                                _ = i
                                                                i = nil
                                                                (C)[_] = i
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                        else
                                            if not (k >= 214) then
                                                if not (k >= 212) then
                                                    g[T[K]] = g[z[K]] % g[I[K]]
                                                else
                                                    if k ~= 213 then
                                                        _ = z[K]
                                                        C = C[_]
                                                    else
                                                        if not (g[T[K]] < g[z[K]]) then
                                                            K = I[K]
                                                        end
                                                    end
                                                end
                                            else
                                                if not (k >= 216) then
                                                    if k == 215 then
                                                        N = -155.0
                                                        c = nil
                                                        C = nil
                                                        _ = nil
                                                        u = 67
                                                        while true do
                                                        __qv_tick()
                                                            if u == 67.0 then
                                                                c = 0
                                                                u = -428 + (
                                                                        (l[52][22.0]((l[52][27.0](u, k)) + k))
                                                                        + k
                                                                        + k
                                                                        + u
                                                                    )
                                                                continue
                                                            elseif u == 70.0 then
                                                                if l[52] ~= l[8] then
                                                                else
                                                                    if not 177 then
                                                                    else
                                                                        return -(242 < 135)
                                                                    end
                                                                end
                                                                C = 4503599627370495
                                                                c *= C
                                                                u = (
                                                                    179
                                                                    + (
                                                                        (
                                                                            (
                                                                                            (u ~= u and u or k)
                                                                                                    <= u
                                                                                                and k
                                                                                            or u
                                                                                        )
                                                                                        + k
                                                                                    <= u
                                                                                and k
                                                                            or u
                                                                        )
                                                                        - u
                                                                        - u
                                                                    )
                                                                )
                                                                continue
                                                            elseif u == 109.0 then
                                                                C = l[52]
                                                                _ = 24.0
                                                                break
                                                            end
                                                        end
                                                        if l[21] == l[50] then
                                                            return
                                                        end
                                                        if l[43] == l[32] then
                                                        else
                                                            U = nil
                                                        end
                                                        u = 45
                                                        while true do
                                                        __qv_tick()
                                                            if l[32] ~= l[39] then
                                                                if u > 40.0 then
                                                                    if u ~= 45.0 then
                                                                        if l[44] ~= l[32] then
                                                                            U = 24.0
                                                                            _ = _[U]
                                                                            U = l[52]
                                                                            break
                                                                        end
                                                                    else
                                                                        if l[50] ~= l[21] then
                                                                        else
                                                                            if l[38] then
                                                                                l[39] = l[45]
                                                                            end
                                                                            while l[6] do
                                                                            __qv_tick()
                                                                                (l)[38], l[38] = l[8], 60 + l[28]
                                                                            end
                                                                        end
                                                                        C = C[_]
                                                                        u = (
                                                                            -4
                                                                            + (
                                                                                l[52][27.0](
                                                                                    (
                                                                                        l[52][20.0](
                                                                                            (
                                                                                                l[52][26.0](
                                                                                                    k - u <= u and k
                                                                                                        or k
                                                                                                )
                                                                                            )
                                                                                        )
                                                                                    )
                                                                                        + k,
                                                                                    u
                                                                                )
                                                                            )
                                                                        )
                                                                        continue
                                                                    end
                                                                else
                                                                    _ = l[52]
                                                                    u = -4294926112
                                                                        + (
                                                                            (l[52][28.0]((l[52][20.0](u + u)), 23))
                                                                            - u
                                                                            - u
                                                                            - u
                                                                        )
                                                                end
                                                            end
                                                        end
                                                        E = 21.0
                                                        r = nil
                                                        u = 104
                                                        while true do
                                                        __qv_tick()
                                                            if u == 104.0 then
                                                                U = U[E]
                                                                u = -65
                                                                    + (
                                                                        (
                                                                            l[52][27.0](
                                                                                ((k == k and u or k) >= k and u or k) > u
                                                                                        and u
                                                                                    or u,
                                                                                u,
                                                                                u
                                                                            )
                                                                        )
                                                                        + u
                                                                        - u
                                                                    )
                                                                continue
                                                            else
                                                                E = k
                                                                r = k
                                                                break
                                                            end
                                                        end
                                                        if l[28] ~= l[52] then
                                                        else
                                                            (l)[40] = l[38]
                                                            N, l[36] = l[44], 141
                                                        end
                                                        y = x[K]
                                                        u = 51
                                                        while true do
                                                        __qv_tick()
                                                            if u ~= 118.0 then
                                                                U = U(E, r, y)
                                                                E = x[K]
                                                                u = (
                                                                    -4294966885
                                                                    + (
                                                                        (
                                                                            l[52][21.0](
                                                                                ((l[52][27.0](k)) == u and u or u) - k,
                                                                                u
                                                                            )
                                                                        )
                                                                        - k
                                                                        + u
                                                                    )
                                                                )
                                                                continue
                                                            else
                                                                U += E
                                                                break
                                                            end
                                                        end
                                                        E = 8
                                                        _ = _(U, E)
                                                        U = x[K]
                                                        u = 34
                                                        while true do
                                                        __qv_tick()
                                                            if u > 34.0 then
                                                                C = C(_, U)
                                                                break
                                                            elseif u < 34.0 then
                                                                U = 22
                                                                u = -179
                                                                    + (
                                                                        l[52][21.0](
                                                                            (
                                                                                l[52][19.0](
                                                                                    (
                                                                                        l[52][24.0](
                                                                                            (l[52][24.0](u - k, u)),
                                                                                            u
                                                                                        )
                                                                                    ),
                                                                                    u
                                                                                )
                                                                            )
                                                                                + k
                                                                        )
                                                                    )
                                                                continue
                                                            elseif not (u > 25.0 and u < 36.0) then
                                                            else
                                                                _ += U
                                                                u = -3607109383
                                                                    + (
                                                                        l[52][28.0](
                                                                            (
                                                                                l[52][21.0](
                                                                                    (
                                                                                        l[52][25.0](
                                                                                            (l[52][23.0](k, 19)) + u
                                                                                        )
                                                                                    )
                                                                                        + k
                                                                                )
                                                                            ),
                                                                            27
                                                                        )
                                                                    )
                                                                continue
                                                            end
                                                        end
                                                        _ = k
                                                        u = 12
                                                        while true do
                                                        __qv_tick()
                                                            if u == 123.0 then
                                                                _ = x[K]
                                                                C += _
                                                                u = (
                                                                    -93
                                                                    + (
                                                                        (
                                                                                        l[52][23.0](
                                                                                            (l[52][25.0](k - u, k)) - k,
                                                                                            13
                                                                                        )
                                                                                    )
                                                                                    - u
                                                                                <= u
                                                                            and k
                                                                        or u
                                                                    )
                                                                )
                                                                continue
                                                            elseif u == 30.0 then
                                                                _ = k
                                                                break
                                                            elseif u ~= 12.0 then
                                                            else
                                                                C += _
                                                                u = (
                                                                    -4294966970
                                                                    + (
                                                                        (
                                                                            l[52][20.0](
                                                                                (
                                                                                    l[52][20.0](
                                                                                        (l[52][27.0](u + k, u, u))
                                                                                    )
                                                                                )
                                                                                    + k
                                                                            )
                                                                        )
                                                                        + u
                                                                    )
                                                                )
                                                            end
                                                        end
                                                        C = C > _
                                                        if C then
                                                            C = x[K]
                                                        end
                                                        if not not C then
                                                        else
                                                            C = k
                                                        end
                                                        c += C
                                                        u = 105
                                                        while true do
                                                        __qv_tick()
                                                            if u > 52.0 then
                                                                N += c
                                                                u = (
                                                                    52
                                                                    + (
                                                                        l[52][27.0](
                                                                            (
                                                                                l[52][27.0](
                                                                                    (l[52][23.0](k < u and k or k, 24)),
                                                                                    u,
                                                                                    u
                                                                                )
                                                                            )
                                                                                - k
                                                                                + u,
                                                                            u
                                                                        )
                                                                    )
                                                                )
                                                                continue
                                                            elseif l[45] == l[1] then
                                                                while 135 do
                                                                __qv_tick()
                                                                    (l)[52], l[44] = 77 >= 51 and 248 < 4, l[53]
                                                                    l[47], l[35] = -102 <= l[47], F
                                                                end
                                                                if E == -124 then
                                                                else
                                                                    E, l[21] = 16, l[35]
                                                                end
                                                            elseif l[28] == l[6] then
                                                                if l[40] then
                                                                    return 18
                                                                end
                                                                return l[35]
                                                            elseif u < 105.0 then
                                                                if F ~= l[6] then
                                                                else
                                                                    l[39] = -5
                                                                end
                                                                (x)[K] = N
                                                                break
                                                            end
                                                        end
                                                        N = g
                                                        c = T[K]
                                                        N = N[c]
                                                        N = not N
                                                        if not N then
                                                        else
                                                            if l[50] ~= l[30] then
                                                                u = 23
                                                            end
                                                            while true do
                                                            __qv_tick()
                                                                if u > 10.0 then
                                                                    u = 10
                                                                    N = I[K]
                                                                    continue
                                                                elseif not (u < 23.0) then
                                                                else
                                                                    if l[45] == l[21] then
                                                                    else
                                                                        K = N
                                                                        break
                                                                    end
                                                                end
                                                            end
                                                        end
                                                    else
                                                        _ = D[K]
                                                        C = C[_]
                                                    end
                                                elseif k ~= 217 then
                                                    if not Y then
                                                    else
                                                        for i, f, B in Y do
                                                            if l[28] ~= l[32] then
                                                                if not (i >= 1.0) then
                                                                else
                                                                    (f)[1] = f
                                                                    f[2] = g[i]
                                                                    f[3] = 2
                                                                    (Y)[i] = nil
                                                                end
                                                            end
                                                        end
                                                    end
                                                    N = I[K]
                                                    return g[N](g[N + 1.0])
                                                else
                                                    if l[49] ~= l[3] then
                                                    else
                                                        (l)[35] = 132
                                                        (l)[47], l[47] = 5 % -153, 67
                                                    end
                                                    (g)[z[K]] = D[K] ^ g[I[K]]
                                                end
                                            end
                                        end
                                    else
                                        if not (k >= 234) then
                                            if k >= 230 then
                                                if k >= 232 then
                                                    if k == 233 then
                                                        if l[45] == l[6] then
                                                        else
                                                            (g)[T[K]] = g
                                                        end
                                                    else
                                                        N = g
                                                        c = T[K]
                                                        C = g
                                                    end
                                                else
                                                    if l[50] == l[3] then
                                                        repeat
                                                        __qv_tick()
                                                            (l)[30] = l[43]
                                                        until false
                                                        l[3] = -(-253)
                                                    else
                                                        if k == 231 then
                                                            g[I[K]] = Q[T[K]]
                                                        else
                                                            c = z[K]
                                                        end
                                                    end
                                                end
                                            else
                                                if not (k < 228) then
                                                    if k == 229 then
                                                        g[T[K]] = (g[I[K]] - X[K])
                                                    else
                                                        g[I[K]] = (g[z[K]] == D[K])
                                                    end
                                                else
                                                    if l[53] == l[52] then
                                                    else
                                                        if l[31] == l[1] then
                                                            return -l[39]
                                                        else
                                                            if l[43] == l[30] then
                                                                while l[35] do
                                                                __qv_tick()
                                                                    return l[46]
                                                                end
                                                                return
                                                            elseif k ~= 227 then
                                                                C = g
                                                                _ = n
                                                                C = C[_]
                                                            else
                                                                g[T[K]] = (g[z[K]] + g[I[K]])
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                        else
                                            if l[44] == l[21] then
                                                if 185 then
                                                    return -154 - l[36]
                                                end
                                            else
                                                if l[39] == l[30] then
                                                    l[31], l[31] = 166, 201
                                                    while l[3] do
                                                    __qv_tick()
                                                        return l[31]
                                                    end
                                                else
                                                    if k >= 238 then
                                                        if not (k >= 240) then
                                                            if k ~= 239 then
                                                                C = C[N]
                                                            else
                                                                N = Q[I[K]];
                                                                (N[1][N[3]])[g[T[K]]] = g[z[K]]
                                                            end
                                                        else
                                                            if k == 241 then
                                                                if l[38] == l[6] then
                                                                else
                                                                    N = Q
                                                                end
                                                            else
                                                                g[z[K]] = (g[T[K]] - g[I[K]])
                                                            end
                                                        end
                                                    else
                                                        if k >= 236 then
                                                            if k ~= 237 then
                                                                g[I[K]] = b
                                                            else
                                                                if l[52] == l[21] then
                                                                else
                                                                    N = Q[I[K]];
                                                                    (N[1])[N[3]] = X[K]
                                                                end
                                                            end
                                                        else
                                                            if k ~= 235 then
                                                                _ = N
                                                                u = 1
                                                                _ = _[u]
                                                            else
                                                                if l[50] ~= l[35] then
                                                                    N = T[K]
                                                                    c = I[K]
                                                                end
                                                                for b = N, c do
                                                                    C = g
                                                                    _ = b
                                                                    b = nil
                                                                    C[_] = b
                                                                end
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                else
                                    if l[21] == l[46] then
                                        (l)[50] = l[43]
                                    else
                                        if k < 196 then
                                            if k < 188 then
                                                if l[30] == l[8] then
                                                    return
                                                else
                                                    if not (k >= 184) then
                                                        if not (k >= 182) then
                                                            _ = g
                                                            u = z[K]
                                                            _ = _[u]
                                                        else
                                                            if k == 183 then
                                                                N = g
                                                            else
                                                                (g)[z[K]] = Q[T[K]][e[K]]
                                                            end
                                                        end
                                                    else
                                                        if k < 186 then
                                                            if k ~= 185 then
                                                                n = I[K];
                                                                (g)[n] = g[n]()
                                                            else
                                                                (g)[T[K]] = g[z[K]] / g[I[K]]
                                                            end
                                                        else
                                                            if k == 187 then
                                                                if F ~= l[6] then
                                                                else
                                                                    while true do
                                                                    __qv_tick()
                                                                        (l)[37], l[45] = l[32], l[36]
                                                                    end
                                                                end
                                                                N = nil
                                                                c = nil
                                                                C = nil
                                                                _ = nil
                                                                u = 60
                                                                repeat
                                                                __qv_tick()
                                                                    if u > 60.0 then
                                                                        if u <= 78.0 then
                                                                            if l[44] == l[6] then
                                                                            else
                                                                                C = 4503599627370495
                                                                            end
                                                                            u = 61
                                                                                + (
                                                                                    l[52][26.0](
                                                                                        (
                                                                                            l[52][21.0](
                                                                                                (
                                                                                                    z[K] - u
                                                                                                            == k
                                                                                                        and z[K]
                                                                                                    or u
                                                                                                )
                                                                                                    + u
                                                                                                    + u
                                                                                            )
                                                                                        )
                                                                                    )
                                                                                )
                                                                        elseif u ~= 85.0 then
                                                                            c = 0
                                                                            u = -920
                                                                                + (
                                                                                    (
                                                                                        l[52][23.0](
                                                                                            (
                                                                                                l[52][20.0](
                                                                                                    (
                                                                                                        l[52][20.0](
                                                                                                            u < u
                                                                                                                    and I[K]
                                                                                                                or I[K]
                                                                                                        )
                                                                                                    )
                                                                                                )
                                                                                            ),
                                                                                            I[K]
                                                                                        )
                                                                                    )
                                                                                    + u
                                                                                    - z[K]
                                                                                )
                                                                        else
                                                                            c *= C
                                                                            C = l[52]
                                                                            u = (
                                                                                48
                                                                                + (
                                                                                    l[52][19.0](
                                                                                        (
                                                                                            l[52][24.0](
                                                                                                (l[52][22.0](k - u)),
                                                                                                z[K]
                                                                                            )
                                                                                        )
                                                                                            + u
                                                                                            - u,
                                                                                        I[K]
                                                                                    )
                                                                                )
                                                                            )
                                                                            continue
                                                                        end
                                                                    elseif l[40] == l[6] then
                                                                        (l)[1] = (l[30] * l[8])
                                                                    else
                                                                        if u > 48.0 then
                                                                            N = 115.0
                                                                            u = -201326485
                                                                                + (
                                                                                    l[52][28.0](
                                                                                        (
                                                                                            l[52][28.0](
                                                                                                (
                                                                                                    l[52][24.0](
                                                                                                        (
                                                                                                            l[52][21.0](
                                                                                                                (
                                                                                                                    l[52][26.0](
                                                                                                                        k
                                                                                                                            + I[K]
                                                                                                                    )
                                                                                                                )
                                                                                                            )
                                                                                                        ),
                                                                                                        z[K]
                                                                                                    )
                                                                                                ),
                                                                                                I[K]
                                                                                            )
                                                                                        ),
                                                                                        I[K]
                                                                                    )
                                                                                )
                                                                        else
                                                                            _ = 22.0
                                                                            break
                                                                        end
                                                                    end
                                                                until false
                                                                C = C[_]
                                                                U = nil
                                                                E = nil
                                                                u = 62
                                                                while true do
                                                                __qv_tick()
                                                                    if u == 62.0 then
                                                                        _ = l[52]
                                                                        U = 19.0
                                                                        _ = _[U]
                                                                        u = -4294967060
                                                                            + (
                                                                                l[52][25.0](
                                                                                    (
                                                                                        l[52][26.0](
                                                                                            (
                                                                                                l[52][27.0](
                                                                                                    (
                                                                                                        l[52][24.0](
                                                                                                            k,
                                                                                                            z[K]
                                                                                                        )
                                                                                                    ),
                                                                                                    I[K]
                                                                                                )
                                                                                            )
                                                                                        )
                                                                                    )
                                                                                        - u
                                                                                        - k,
                                                                                    u
                                                                                )
                                                                            )
                                                                        continue
                                                                    else
                                                                        if l[31] ~= E then
                                                                            U = l[52]
                                                                            E = 25.0
                                                                            break
                                                                        end
                                                                    end
                                                                end
                                                                r = nil
                                                                u = 17
                                                                while true do
                                                                __qv_tick()
                                                                    if u > 78.0 then
                                                                        r = 24.0
                                                                        u = -4190109623
                                                                            + (
                                                                                l[52][28.0](
                                                                                    (
                                                                                        l[52][20.0](
                                                                                            (
                                                                                                l[52][28.0](
                                                                                                    u - I[K],
                                                                                                    I[K]
                                                                                                )
                                                                                            )
                                                                                        )
                                                                                    )
                                                                                        + k
                                                                                        + z[K],
                                                                                    z[K]
                                                                                )
                                                                            )
                                                                    elseif u < 60.0 then
                                                                        U = U[E]
                                                                        u = (
                                                                            67
                                                                            + (
                                                                                (
                                                                                    l[52][19.0](
                                                                                        (l[52][26.0](k)) + u - u >= u
                                                                                                and u
                                                                                            or z[K],
                                                                                        I[K]
                                                                                    )
                                                                                )
                                                                                - I[K]
                                                                            )
                                                                        )
                                                                        continue
                                                                    elseif u < 78.0 and u > 17.0 then
                                                                        E = l[52]
                                                                        u = 100
                                                                            + (
                                                                                (l[52][26.0](u))
                                                                                            + u
                                                                                            + I[K]
                                                                                            - k
                                                                                            - z[K]
                                                                                        >= u
                                                                                    and I[K]
                                                                                or I[K]
                                                                            )
                                                                        continue
                                                                    else
                                                                        if u > 60.0 and u < 107.0 then
                                                                            E = E[r]
                                                                            break
                                                                        end
                                                                    end
                                                                end
                                                                r = l[52]
                                                                y = 20.0
                                                                v = nil
                                                                u = 121
                                                                repeat
                                                                __qv_tick()
                                                                    if not (u > 4.0) then
                                                                        y = x[K]
                                                                        u = 22
                                                                            + (
                                                                                (
                                                                                    l[52][27.0](
                                                                                        (
                                                                                            l[52][21.0](
                                                                                                (
                                                                                                    l[52][21.0](
                                                                                                        u,
                                                                                                        I[K],
                                                                                                        I[K]
                                                                                                    )
                                                                                                )
                                                                                                    - I[K],
                                                                                                z[K],
                                                                                                z[K]
                                                                                            )
                                                                                        )
                                                                                            - u,
                                                                                        I[K],
                                                                                        k
                                                                                    )
                                                                                )
                                                                                - u
                                                                            )
                                                                    else
                                                                        if l[38] ~= l[1] then
                                                                        else
                                                                            return
                                                                        end
                                                                        if u ~= 121.0 then
                                                                            v = z[K]
                                                                            y = (y == v)
                                                                            break
                                                                        else
                                                                            if l[50] ~= l[21] then
                                                                                r = r[y]
                                                                                u = 4
                                                                                    + (
                                                                                        l[52][19.0](
                                                                                            (
                                                                                                (
                                                                                                            (
                                                                                                                        l[52][19.0](
                                                                                                                            u,
                                                                                                                            I[K]
                                                                                                                        )
                                                                                                                    )
                                                                                                                    <= z[K]
                                                                                                                and I[K]
                                                                                                            or I[K]
                                                                                                        )
                                                                                                        <= k
                                                                                                    and I[K]
                                                                                                or z[K]
                                                                                            )
                                                                                                + u
                                                                                                - u,
                                                                                            I[K]
                                                                                        )
                                                                                    )
                                                                            end
                                                                        end
                                                                    end
                                                                until false
                                                                if not y then
                                                                else
                                                                    y = I[K]
                                                                end
                                                                u = 75
                                                                repeat
                                                                __qv_tick()
                                                                    if u > 53.0 then
                                                                        if not not y then
                                                                        else
                                                                            y = z[K]
                                                                        end
                                                                        r = r(y)
                                                                        u = -8594
                                                                            + (
                                                                                l[52][23.0](
                                                                                    (
                                                                                        l[52][19.0](
                                                                                            (l[52][27.0](u, u, u)) + k,
                                                                                            z[K]
                                                                                        )
                                                                                    )
                                                                                        + k
                                                                                        + u,
                                                                                    z[K]
                                                                                )
                                                                            )
                                                                        continue
                                                                    elseif u > 16.0 and u < 53.0 then
                                                                        y = I[K]
                                                                        u = (
                                                                            49
                                                                            + (
                                                                                l[52][27.0](
                                                                                    (
                                                                                        l[52][20.0](
                                                                                            I[K] + k - I[K] - u + u
                                                                                        )
                                                                                    ),
                                                                                    u,
                                                                                    u
                                                                                )
                                                                            )
                                                                        )
                                                                        continue
                                                                    elseif u > 46.0 and u < 75.0 then
                                                                        E = E(r, y)
                                                                        u = -277
                                                                            + (
                                                                                l[52][25.0](
                                                                                    (
                                                                                        (
                                                                                                        l[52][21.0](
                                                                                                            k,
                                                                                                            I[K],
                                                                                                            u
                                                                                                        )
                                                                                                    )
                                                                                                    - k
                                                                                                <= z[K]
                                                                                            and k
                                                                                        or k
                                                                                    )
                                                                                        + u
                                                                                        + u
                                                                                )
                                                                            )
                                                                    else
                                                                        if not (u < 46.0) then
                                                                        else
                                                                            r = I[K]
                                                                            break
                                                                        end
                                                                    end
                                                                until false
                                                                if l[50] == l[32] then
                                                                    return
                                                                end
                                                                E += r
                                                                u = 101
                                                                repeat
                                                                __qv_tick()
                                                                    if l[31] ~= l[3] then
                                                                    else
                                                                        u, l[21] = l[3], l[40]
                                                                        return l[53]
                                                                    end
                                                                    if not (u <= 0.0) then
                                                                        if u == 95.0 then
                                                                            r = z[K]
                                                                            break
                                                                        else
                                                                            r = k
                                                                            u = (
                                                                                -96
                                                                                + (
                                                                                    l[52][24.0](
                                                                                        (
                                                                                            l[52][22.0](
                                                                                                (
                                                                                                    l[52][27.0](
                                                                                                        (
                                                                                                            l[52][26.0](
                                                                                                                z[K]
                                                                                                                            == u
                                                                                                                        and u
                                                                                                                    or u
                                                                                                            )
                                                                                                        ),
                                                                                                        u,
                                                                                                        u
                                                                                                    )
                                                                                                )
                                                                                                    + I[K]
                                                                                            )
                                                                                        ),
                                                                                        z[K]
                                                                                    )
                                                                                )
                                                                            )
                                                                            continue
                                                                        end
                                                                    else
                                                                        E = (E ~= r)
                                                                        if l[3] == l[35] then
                                                                            (l)[50] = (l[30] <= -158)
                                                                        else
                                                                            if l[35] == l[45] then
                                                                                if l[32] then
                                                                                    F, l[8] = l[35] <= 222, 45
                                                                                end
                                                                            else
                                                                                if not E then
                                                                                else
                                                                                    E = I[K]
                                                                                end
                                                                            end
                                                                        end
                                                                        if l[6] ~= l[1] then
                                                                        else
                                                                            if not 220 then
                                                                            else
                                                                                l[28], l[49] = l[40], -110 > l[8]
                                                                            end
                                                                            while true do
                                                                            __qv_tick()
                                                                                (l)[37], l[37] = -178, l[46]
                                                                                l[8], l[53] = l[40], F
                                                                            end
                                                                        end
                                                                        if not not E then
                                                                        else
                                                                            E = x[K]
                                                                        end
                                                                        u = 95
                                                                            + (
                                                                                (
                                                                                    l[52][22.0](
                                                                                        k + u > I[K] and I[K] or k
                                                                                    )
                                                                                )
                                                                                - u
                                                                                - u
                                                                                - u
                                                                            )
                                                                    end
                                                                until false
                                                                if F ~= l[32] then
                                                                    y = x[K]
                                                                    U = U(E, r, y)
                                                                    E = z[K]
                                                                    _ = _(U, E)
                                                                    C = C(_)
                                                                    u = 23
                                                                    while true do
                                                                    __qv_tick()
                                                                        if u <= 10.0 then
                                                                            N += c
                                                                            u = (
                                                                                -4294967197
                                                                                + (
                                                                                    l[52][27.0](
                                                                                        (
                                                                                            l[52][21.0](
                                                                                                (l[52][22.0](u + z[K]))
                                                                                                    + z[K]
                                                                                            )
                                                                                        )
                                                                                            - I[K]
                                                                                    )
                                                                                )
                                                                            )
                                                                            continue
                                                                        elseif l[6] ~= l[30] then
                                                                            if u == 97.0 then
                                                                                x[K] = N
                                                                                break
                                                                            else
                                                                                if l[36] == l[21] then
                                                                                else
                                                                                    c += C
                                                                                end
                                                                                u = (
                                                                                    407
                                                                                    + (
                                                                                        (l[52][19.0](z[K], u))
                                                                                        - u
                                                                                        - k
                                                                                        + z[K]
                                                                                        - k
                                                                                        - z[K]
                                                                                    )
                                                                                )
                                                                            end
                                                                        end
                                                                    end
                                                                    N = g
                                                                    c = I[K]
                                                                end
                                                                C = g
                                                                _ = z[K]
                                                                u = 39
                                                                repeat
                                                                __qv_tick()
                                                                    if u == 39.0 then
                                                                        C = C[_]
                                                                        u = 129
                                                                            + (
                                                                                (
                                                                                    (
                                                                                                l[52][26.0](
                                                                                                    (
                                                                                                        l[52][21.0](
                                                                                                            u,
                                                                                                            u,
                                                                                                            u
                                                                                                        )
                                                                                                    )
                                                                                                        + k
                                                                                                )
                                                                                            )
                                                                                            == u
                                                                                        and u
                                                                                    or I[K]
                                                                                )
                                                                                - I[K]
                                                                                - u
                                                                            )
                                                                        continue
                                                                    else
                                                                        if u == 90.0 then
                                                                            _ = D[K]
                                                                            u = (
                                                                                -52
                                                                                + (
                                                                                    (
                                                                                        l[52][21.0](
                                                                                            (
                                                                                                l[52][22.0](
                                                                                                    (
                                                                                                        l[52][28.0](
                                                                                                            u,
                                                                                                            I[K]
                                                                                                        )
                                                                                                    )
                                                                                                        + k
                                                                                                )
                                                                                            )
                                                                                                + z[K],
                                                                                            u,
                                                                                            k
                                                                                        )
                                                                                    )
                                                                                    - u
                                                                                )
                                                                            )
                                                                            continue
                                                                        else
                                                                            if u ~= 113.0 then
                                                                            else
                                                                                C = (C >= _)
                                                                                break
                                                                            end
                                                                        end
                                                                    end
                                                                until false
                                                                if l[6] == l[36] then
                                                                else
                                                                    N[c] = C
                                                                end
                                                            else
                                                                (g[T[K]])[g[z[K]]] = e[K]
                                                            end
                                                        end
                                                    end
                                                end
                                            else
                                                if l[40] ~= l[6] then
                                                else
                                                    return l[8]
                                                end
                                                if k < 192 then
                                                    if not (k < 190) then
                                                        if k == 191 then
                                                            N = g
                                                            c = z[K]
                                                            N = N[c]
                                                        else
                                                            g[z[K]] = nil
                                                        end
                                                    else
                                                        if k ~= 189 then
                                                            _ = g
                                                        else
                                                            if l[38] ~= l[3] then
                                                                C = z[K]
                                                                c = c[C]
                                                                C = g
                                                            end
                                                        end
                                                    end
                                                else
                                                    if k < 194 then
                                                        if k == 193 then
                                                            _ = g
                                                            u = I[K]
                                                            _ = _[u]
                                                        else
                                                            _ = D[K]
                                                            C = C[_]
                                                        end
                                                    else
                                                        if k ~= 195 then
                                                            N = false
                                                            W += h
                                                            if h <= 0.0 then
                                                                N = (W >= S)
                                                            else
                                                                N = (W <= S)
                                                            end
                                                            if l[39] == l[32] then
                                                                while true do
                                                                __qv_tick()
                                                                    (l)[31], F = -l[45], l[31] * F
                                                                end
                                                            elseif l[40] == l[35] then
                                                                (l)[37] = -l[6]
                                                                return
                                                            else
                                                                if N then
                                                                    g[z[K] + 3.0] = W
                                                                    K = T[K]
                                                                end
                                                            end
                                                        else
                                                            N = T[K]
                                                            n = N + I[K] - 1.0
                                                            g[N](l[31](N + 1.0, g, n))
                                                            n = N - 1.0
                                                        end
                                                    end
                                                end
                                            end
                                        else
                                            if not (k >= 203) then
                                                if k >= 199 then
                                                    if l[53] == l[1] then
                                                        return 155
                                                    else
                                                        if l[52] == l[44] then
                                                            (l)[6] = 27
                                                            if not 225 then
                                                            else
                                                                return
                                                            end
                                                        else
                                                            if k < 201 then
                                                                if k == 200 then
                                                                    N = Q
                                                                else
                                                                    C = Q
                                                                end
                                                            else
                                                                if k ~= 202 then
                                                                    C = C()
                                                                else
                                                                    if l[36] == l[3] then
                                                                    else
                                                                        N = z[K]
                                                                        c = T[K]
                                                                    end
                                                                    C = g[N]
                                                                    l[42](g, N + 1.0, n, c + 1.0, C)
                                                                end
                                                            end
                                                        end
                                                    end
                                                else
                                                    if k < 197 then
                                                        N = g
                                                        c = z[K]
                                                    else
                                                        if k == 198 then
                                                            (g)[I[K]] = (g[z[K]] > g[T[K]])
                                                        else
                                                            N = N[c]
                                                        end
                                                    end
                                                end
                                            else
                                                if not (k >= 207) then
                                                    if l[49] == l[30] then
                                                        if not (l[46] < 166) then
                                                        else
                                                            l[8] = l[37]
                                                            return 102
                                                        end
                                                    else
                                                        if l[47] == l[6] then
                                                            while l[38] do
                                                            __qv_tick()
                                                                l[6] = l[50]
                                                            end
                                                        else
                                                            if k >= 205 then
                                                                if k == 206 then
                                                                    if Y then
                                                                        for b, i, f in Y do
                                                                            if b >= 1.0 then
                                                                                if l[52] ~= l[37] then
                                                                                else
                                                                                    l[28], l[45] = -50, l[36]
                                                                                end
                                                                                i[1] = i;
                                                                                (i)[2] = g[b];
                                                                                (i)[3] = 2
                                                                                (Y)[b] = nil
                                                                            end
                                                                        end
                                                                    end
                                                                    N = I[K]
                                                                    return l[31](N, g, N + z[K] - 2.0)
                                                                else
                                                                    g[T[K]] = x
                                                                end
                                                            else
                                                                if k == 204 then
                                                                    (g)[I[K]] = #g[z[K]]
                                                                else
                                                                    N = I[K]
                                                                    n = (N + z[K] - 1.0);
                                                                    (g)[N] = g[N](l[31](N + 1.0, g, n))
                                                                    n = N
                                                                end
                                                            end
                                                        end
                                                    end
                                                else
                                                    if k >= 209 then
                                                        if l[6] == l[37] then
                                                            return l[3] >= l[53]
                                                        else
                                                            if k ~= 210 then
                                                                if not (g[T[K]] < g[I[K]]) then
                                                                else
                                                                    K = z[K]
                                                                end
                                                            else
                                                                (g[z[K]])[e[K]] = D[K]
                                                            end
                                                        end
                                                    else
                                                        if k ~= 208 then
                                                            _ = T[K]
                                                            C = C[_]
                                                        else
                                                            g[T[K]] = l[51](I[K])
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            else
                                if k >= 151 then
                                    if k >= 166 then
                                        if l[39] == l[30] then
                                            while -(168 * 27) do
                                            __qv_tick()
                                                return -(-110)
                                            end
                                            while -49 do
                                            __qv_tick()
                                                (l)[45], y = 214, -l[28];
                                                (l)[37], v = l[1], l[53]
                                            end
                                        elseif l[35] == l[6] then
                                            repeat
                                            __qv_tick()
                                                return
                                            until false
                                        else
                                            if k < 173 then
                                                local b = 88
                                                if k >= 169 then
                                                    if b == 141 then
                                                        return -233 / b
                                                    else
                                                        if k < 171 then
                                                            if b == 175 then
                                                                l[21], v = b, U
                                                            elseif b == 193 then
                                                                if not (-95 * b) then
                                                                else
                                                                    l[32] = -E
                                                                    return
                                                                end
                                                            else
                                                                if k ~= 170 then
                                                                    _ = I[K]
                                                                else
                                                                    C = D[K];
                                                                    (N)[c] = C
                                                                end
                                                            end
                                                        else
                                                            if k == 172 then
                                                                g[z[K]] = (e[K] .. g[T[K]])
                                                            else
                                                                N = I[K]
                                                                g[N](g[N + 1.0])
                                                                n = N - 1.0
                                                            end
                                                        end
                                                    end
                                                else
                                                    if k >= 167 then
                                                        if k == 168 then
                                                            g[I[K]] = (g[z[K]] < D[K])
                                                        else
                                                            N = g
                                                            c = T[K]
                                                            C = g
                                                        end
                                                    else
                                                        N = I[K]
                                                        if l[43] ~= l[3] then
                                                        else
                                                            l[43], E = b, b
                                                            return
                                                        end
                                                        if l[44] ~= l[3] then
                                                            n = N
                                                        end
                                                    end
                                                end
                                            else
                                                if k < 177 then
                                                    if k < 175 then
                                                        if k ~= 174 then
                                                            if not Y then
                                                            else
                                                                for b, i, f in Y do
                                                                    if not (b >= 1.0) then
                                                                    else
                                                                        (i)[1] = i;
                                                                        (i)[2] = g[b];
                                                                        (i)[3] = 2
                                                                        Y[b] = nil
                                                                    end
                                                                end
                                                            end
                                                            return
                                                        else
                                                            N = Q[T[K]]
                                                            N[1][N[3]][e[K]] = g[z[K]]
                                                        end
                                                    else
                                                        if k ~= 176 then
                                                            N = Q[z[K]]
                                                            N[1][N[3]][D[K]] = e[K]
                                                        else
                                                            (g)[I[K]] = z
                                                        end
                                                    end
                                                else
                                                    if k >= 179 then
                                                        if k ~= 180 then
                                                            C = C[_]
                                                            _ = X[K]
                                                            C -= _
                                                        else
                                                            (l[52])[z[K]] = g[T[K]]
                                                        end
                                                    else
                                                        if k ~= 178 then
                                                            N = T[K]
                                                            g[N] = g[N](g[N + 1.0])
                                                            n = N
                                                        else
                                                            C = C[_]
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    else
                                        if l[46] == l[52] then
                                            while l[28] do
                                            __qv_tick()
                                                (l)[37] = -(-136)
                                            end
                                        else
                                            if l[35] == l[21] then
                                                return 182
                                            else
                                                if not (k >= 158) then
                                                    if l[36] == l[30] then
                                                    elseif k >= 154 then
                                                        if k < 156 then
                                                            if k == 155 then
                                                                if l[47] == l[3] then
                                                                else
                                                                    if Y then
                                                                        for b, i in Y do
                                                                            if l[1] ~= l[40] then
                                                                            else
                                                                                while v do
                                                                                __qv_tick()
                                                                                    l[39], l[47] = y, l[30];
                                                                                    (l)[43], l[30] =
                                                                                        -208, (3 == 143 < l[28])
                                                                                end
                                                                            end
                                                                            if l[30] == l[46] then
                                                                            else
                                                                                if b >= 1.0 then
                                                                                    (i)[1] = i;
                                                                                    (i)[2] = g[b]
                                                                                    i[3] = 2
                                                                                    (Y)[b] = nil
                                                                                end
                                                                            end
                                                                        end
                                                                    end
                                                                end
                                                                return g[z[K]]()
                                                            else
                                                                W = w[1]
                                                                S = w[3]
                                                                h = w[2]
                                                                w = w[4]
                                                            end
                                                        else
                                                            if k ~= 157 then
                                                                N = Q
                                                                c = I[K]
                                                                N = N[c]
                                                            else
                                                                (g)[z[K]] = (g[I[K]] .. g[T[K]])
                                                            end
                                                        end
                                                    else
                                                        if not (k >= 152) then
                                                            if l[50] == l[6] then
                                                            else
                                                                if g[I[K]] ~= X[K] then
                                                                else
                                                                    K = T[K]
                                                                end
                                                            end
                                                        else
                                                            if k == 153 then
                                                            else
                                                                c = z[K]
                                                                N = N[c]
                                                            end
                                                        end
                                                    end
                                                else
                                                    if not (k < 162) then
                                                        if not (k < 164) then
                                                            if k == 165 then
                                                                if l[36] ~= l[21] then
                                                                else
                                                                    if l[52] / (160 > 149) then
                                                                        (l)[47], r = v, l[44];
                                                                        (l)[39] = l[40]
                                                                    end
                                                                end
                                                                N = Q[T[K]]
                                                                g[z[K]] = N[1][N[3]][e[K]]
                                                            else
                                                                N = Q[T[K]];
                                                                (g)[I[K]] = N[1][N[3]]
                                                            end
                                                        elseif k ~= 163 then
                                                            g[I[K]] = (D[K] + g[z[K]])
                                                        else
                                                            (Q[T[K]])[g[z[K]]] = g[I[K]]
                                                        end
                                                    else
                                                        if k < 160 then
                                                            if k ~= 159 then
                                                                _ = T[K]
                                                                C = C[_];
                                                                (N)[c] = C
                                                            else
                                                                C = N
                                                                N = 3
                                                            end
                                                        else
                                                            if k == 161 then
                                                                N = z[K]
                                                                g[N](l[31](N + 1.0, g, n))
                                                                n = (N - 1.0)
                                                            else
                                                                N = 3
                                                                C = C[N]
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                else
                                    if k < 136 then
                                        if k < 128 then
                                            if not (k < 124) then
                                                if k >= 126 then
                                                    if k == 127 then
                                                        (g)[T[K]] = T
                                                    else
                                                        if Y then
                                                            if l[43] == l[1] then
                                                                if not l[21] then
                                                                else
                                                                    return l[31]
                                                                end
                                                            end
                                                            for b, i in Y do
                                                                if not (b >= 1.0) then
                                                                else
                                                                    if F == l[3] then
                                                                    else
                                                                        (i)[1] = i
                                                                        i[2] = g[b]
                                                                        i[3] = 2
                                                                        (Y)[b] = nil
                                                                    end
                                                                end
                                                            end
                                                        end
                                                        N = I[K]
                                                        return g[N](l[31](N + 1.0, g, n))
                                                    end
                                                else
                                                    if k == 125 then
                                                        N = I[K]
                                                        c = z[K]
                                                        C = T[K]
                                                        if c == 0.0 then
                                                        else
                                                            n = N + c - 1.0
                                                        end
                                                        if l[47] ~= l[1] then
                                                            _, u = nil
                                                            if c ~= 1.0 then
                                                                _, u = l[53](g[N](l[31](N + 1.0, g, n)))
                                                            else
                                                                _, u = l[53](g[N]())
                                                            end
                                                        end
                                                        if C == 1.0 then
                                                            n = N - 1.0
                                                        else
                                                            if C == 0.0 then
                                                                _ = (_ + N - 1.0)
                                                                n = _
                                                            else
                                                                _ = N + C - 2.0
                                                                n = _ + 1.0
                                                            end
                                                            c = 0.0
                                                            for b = N, _, 1 do
                                                                c += 1.0
                                                                (g)[b] = u[c]
                                                            end
                                                        end
                                                    else
                                                        g[I[K]] = I
                                                    end
                                                end
                                            else
                                                if k >= 122 then
                                                    if k == 123 then
                                                        g[T[K]][g[z[K]]] = g[I[K]]
                                                    else
                                                        C = C[_]
                                                        N[c] = C
                                                    end
                                                else
                                                    if l[39] == l[3] then
                                                        if -31 or l[37] then
                                                            return
                                                        end
                                                        return l[44] < l[1]
                                                    end
                                                    if not (g[z[K]] <= g[T[K]]) then
                                                        K = I[K]
                                                    end
                                                end
                                            end
                                        else
                                            if k < 132 then
                                                if k >= 130 then
                                                    if k ~= 131 then
                                                        _ = I[K]
                                                        C = C[_]
                                                    else
                                                        C = g
                                                        _ = I[K]
                                                        C = C[_]
                                                    end
                                                else
                                                    if l[40] == l[21] then
                                                        if -101 then
                                                            (l)[43], l[39] = l[32], -79
                                                            return l[44]
                                                        end
                                                        F = 94
                                                    elseif l[50] == l[52] then
                                                        while l[43] do
                                                        __qv_tick()
                                                            (l)[52] = v
                                                        end
                                                    else
                                                        if k ~= 129 then
                                                            if l[1] == l[28] then
                                                            else
                                                                _ = z[K]
                                                                C = C[_]
                                                            end
                                                            N[c] = C
                                                        else
                                                            (g)[z[K]] = (l[10](g[T[K]], e[K]))
                                                        end
                                                    end
                                                end
                                            else
                                                if not (k < 134) then
                                                    if k == 135 then
                                                        if l[53] ~= l[30] then
                                                        else
                                                            l[32] = 231
                                                        end
                                                        C = g
                                                        _ = n
                                                        C = C[_]
                                                    else
                                                        local b = 101
                                                        N = nil
                                                        c = nil
                                                        C = nil
                                                        _ = nil
                                                        u = nil
                                                        U = 100
                                                        repeat
                                                        __qv_tick()
                                                            if U < 88.0 and U > 74.0 then
                                                                _ = l[52]
                                                                U = -194 + (
                                                                        ((l[52][20.0](U)) - U + k + k <= U and k or k) + k
                                                                    )
                                                            elseif U > 54.0 and U < 87.0 then
                                                                u = 25.0
                                                                break
                                                            elseif U > 88.0 and U < 115.0 then
                                                                if l[28] ~= l[35] then
                                                                    N = -28.0
                                                                end
                                                                U = -19
                                                                    + (
                                                                        (
                                                                                    (
                                                                                                l[52][25.0](
                                                                                                    (
                                                                                                        l[52][19.0](
                                                                                                            (
                                                                                                                l[52][27.0](
                                                                                                                    k
                                                                                                                        - k,
                                                                                                                    k
                                                                                                                )
                                                                                                            ),
                                                                                                            9
                                                                                                        )
                                                                                                    ),
                                                                                                    k,
                                                                                                    U
                                                                                                )
                                                                                            )
                                                                                            <= U
                                                                                        and U
                                                                                    or k
                                                                                )
                                                                                ~= U
                                                                            and k
                                                                        or k
                                                                    )
                                                            elseif U > 100.0 then
                                                                c = 0
                                                                C = 4503599627370495
                                                                U = 29
                                                                    + (
                                                                        l[52][26.0](
                                                                            (
                                                                                l[52][26.0](
                                                                                    (
                                                                                        l[52][26.0](
                                                                                            (l[52][19.0](U - k, 12))
                                                                                        )
                                                                                    )
                                                                                )
                                                                            )
                                                                                        ~= k
                                                                                    and U
                                                                                or U
                                                                        )
                                                                    )
                                                            else
                                                                if U < 74.0 and U > 29.0 then
                                                                    c *= C
                                                                    U = (
                                                                        -68633
                                                                        + (
                                                                            (
                                                                                l[52][28.0](
                                                                                    (
                                                                                        l[52][28.0](
                                                                                            (
                                                                                                l[52][25.0](
                                                                                                    (k == U and k or U)
                                                                                                                > k
                                                                                                            and U
                                                                                                        or U,
                                                                                                    U,
                                                                                                    k
                                                                                                )
                                                                                            ),
                                                                                            18
                                                                                        )
                                                                                    ),
                                                                                    5
                                                                                )
                                                                            )
                                                                            + U
                                                                        )
                                                                    )
                                                                    continue
                                                                elseif U < 54.0 then
                                                                    if b == 101 then
                                                                    else
                                                                        v = -(-58)
                                                                    end
                                                                    C = l[52]
                                                                    U = -3221225384
                                                                        + (
                                                                            l[52][24.0](
                                                                                (
                                                                                    l[52][24.0](
                                                                                        (
                                                                                            l[52][27.0](
                                                                                                (l[52][23.0](k, U))
                                                                                            )
                                                                                        ),
                                                                                        U
                                                                                    )
                                                                                )
                                                                                                - U
                                                                                            <= U
                                                                                        and k
                                                                                    or U,
                                                                                U
                                                                            )
                                                                        )
                                                                    continue
                                                                else
                                                                    if U > 87.0 and U < 100.0 then
                                                                        _ = 22.0
                                                                        C = C[_]
                                                                        U = -4119855016
                                                                            + (
                                                                                l[52][23.0](
                                                                                    (
                                                                                        l[52][24.0](
                                                                                            (l[52][21.0](k - U - U, U)),
                                                                                            0
                                                                                        )
                                                                                    )
                                                                                        - k,
                                                                                    20
                                                                                )
                                                                            )
                                                                        continue
                                                                    end
                                                                end
                                                            end
                                                        until false
                                                        E = nil
                                                        U = 24
                                                        repeat
                                                        __qv_tick()
                                                            if U > 23.0 then
                                                                if U ~= 97.0 then
                                                                    _ = _[u]
                                                                    U = 205
                                                                        + (
                                                                            (l[52][23.0]((l[52][27.0](k - k)), U))
                                                                            - U
                                                                            - k
                                                                            - U
                                                                        )
                                                                else
                                                                    u = u[E]
                                                                    break
                                                                end
                                                            else
                                                                if U == 10.0 then
                                                                    E = 21.0
                                                                    U = -4194082
                                                                        + (
                                                                            (l[52][19.0]((U < U and U or k) - U - k, U))
                                                                            - k
                                                                            + U
                                                                        )
                                                                    continue
                                                                else
                                                                    u = l[52]
                                                                    U = -68598
                                                                        + (
                                                                            l[52][21.0](
                                                                                (
                                                                                    l[52][28.0](
                                                                                        (
                                                                                            l[52][21.0](
                                                                                                (
                                                                                                    l[52][22.0](
                                                                                                        (
                                                                                                            l[52][21.0](
                                                                                                                U,
                                                                                                                U
                                                                                                            )
                                                                                                        )
                                                                                                    )
                                                                                                )
                                                                                            )
                                                                                        )
                                                                                                    >= U
                                                                                                and k
                                                                                            or k,
                                                                                        U
                                                                                    )
                                                                                )
                                                                            )
                                                                        )
                                                                end
                                                            end
                                                        until false
                                                        if b ~= 6 then
                                                        else
                                                            while b do
                                                            __qv_tick()
                                                                l[43], l[39] = 4, l[44]
                                                                return l[28]
                                                            end
                                                        end
                                                        E = l[52]
                                                        r = nil
                                                        y = nil
                                                        U = 9
                                                        while true do
                                                        __qv_tick()
                                                            if U == 72.0 then
                                                                y = 18
                                                                U = -119
                                                                    + (
                                                                        l[52][21.0](
                                                                            (
                                                                                l[52][21.0](
                                                                                    (
                                                                                        l[52][19.0](
                                                                                            (l[52][23.0](U, 14)),
                                                                                            28
                                                                                        )
                                                                                    ),
                                                                                    U,
                                                                                    k
                                                                                )
                                                                            )
                                                                                - U
                                                                                - U,
                                                                            U,
                                                                            U
                                                                        )
                                                                    )
                                                                continue
                                                            elseif U == 7.0 then
                                                                E = E(r, y)
                                                                break
                                                            elseif U == 38.0 then
                                                                y = x[K]
                                                                U = -402653147
                                                                    + (
                                                                        (
                                                                            l[52][28.0](
                                                                                ((l[52][22.0](k - k)) <= U and k or U) >= U
                                                                                        and k
                                                                                    or k,
                                                                                6
                                                                            )
                                                                        )
                                                                        + U
                                                                    )
                                                                continue
                                                            elseif U == 84.0 then
                                                                E = E[r]
                                                                U = -4294967042
                                                                    + (
                                                                        l[52][23.0](
                                                                            (
                                                                                l[52][26.0](
                                                                                    (l[52][25.0](U - k == k and k or k))
                                                                                )
                                                                            )
                                                                                - k,
                                                                            1
                                                                        )
                                                                    )
                                                            elseif U == 77.0 then
                                                                r -= y
                                                                U = (
                                                                    -4294966550
                                                                    + (
                                                                        l[52][20.0](
                                                                            (
                                                                                l[52][21.0](
                                                                                    (l[52][28.0](U, 29)) - k + k,
                                                                                    k
                                                                                )
                                                                            )
                                                                                - U
                                                                        )
                                                                    )
                                                                )
                                                                continue
                                                            elseif U == 35.0 then
                                                                r = x[K]
                                                                U = (
                                                                    -33975
                                                                    + (
                                                                        (
                                                                            l[52][23.0](
                                                                                (
                                                                                    l[52][20.0](
                                                                                        (l[52][23.0](k - k - k, 19))
                                                                                    )
                                                                                ),
                                                                                21
                                                                            )
                                                                        )
                                                                        - U
                                                                    )
                                                                )
                                                                continue
                                                            else
                                                                if U == 9.0 then
                                                                    r = 24.0
                                                                    U = (
                                                                        -4649
                                                                        + (
                                                                            (l[52][23.0](U + k + k < U and U or U, U))
                                                                            - U
                                                                            + k
                                                                        )
                                                                    )
                                                                    continue
                                                                end
                                                            end
                                                        end
                                                        if b == 101 then
                                                            u = u(E)
                                                            U = 24
                                                            while true do
                                                            __qv_tick()
                                                                if U == 24.0 then
                                                                    E = k
                                                                    U = -4294966894
                                                                        + (
                                                                            l[52][20.0](
                                                                                (k - k > U and k or k) + k - U + k
                                                                            )
                                                                        )
                                                                    continue
                                                                else
                                                                    if U ~= 23.0 then
                                                                    else
                                                                        u += E
                                                                        break
                                                                    end
                                                                end
                                                            end
                                                            E = x[K]
                                                            U = 123
                                                            while true do
                                                            __qv_tick()
                                                                if U == 101.0 then
                                                                    if not u then
                                                                        u = x[K]
                                                                    end
                                                                    U = (
                                                                        -23
                                                                        + (
                                                                            l[52][26.0](
                                                                                (
                                                                                    l[52][20.0](
                                                                                        (l[52][20.0](k > U and k or k))
                                                                                            - k
                                                                                            - U
                                                                                    )
                                                                                )
                                                                            )
                                                                        )
                                                                    )
                                                                elseif b == 46 then
                                                                    while -(-183) do
                                                                    __qv_tick()
                                                                        return l[52]
                                                                    end
                                                                    l[39] = l[31]
                                                                elseif U == 30.0 then
                                                                    if not u then
                                                                    else
                                                                        u = x[K]
                                                                    end
                                                                    U = 101
                                                                        + (
                                                                            (
                                                                                (
                                                                                            l[52][23.0](
                                                                                                (l[52][22.0](U)) - U + k,
                                                                                                U
                                                                                            )
                                                                                        )
                                                                                        <= k
                                                                                    and k
                                                                                or U
                                                                            )
                                                                            - U
                                                                        )
                                                                elseif U == 95.0 then
                                                                    C = C(_)
                                                                    break
                                                                elseif U == 0.0 then
                                                                    _ = _(u)
                                                                    U = (
                                                                        -39
                                                                        + (
                                                                            (
                                                                                        l[52][21.0](
                                                                                            (
                                                                                                (
                                                                                                                l[52][21.0](
                                                                                                                    k,
                                                                                                                    U,
                                                                                                                    k
                                                                                                                )
                                                                                                            )
                                                                                                            - k
                                                                                                        ~= k
                                                                                                    and k
                                                                                                or k
                                                                                            )
                                                                                                        >= k
                                                                                                    and k
                                                                                                or k,
                                                                                            U,
                                                                                            U
                                                                                        )
                                                                                    )
                                                                                    == k
                                                                                and k
                                                                            or U
                                                                        )
                                                                    )
                                                                else
                                                                    if b == 148 then
                                                                        if -(-232) then
                                                                            F, l[36] = l[50], b
                                                                        end
                                                                    else
                                                                        if U ~= 123.0 then
                                                                        else
                                                                            u = (u >= E)
                                                                            U = -4093640677
                                                                                + (
                                                                                    l[52][28.0](
                                                                                        (
                                                                                            l[52][25.0](
                                                                                                (
                                                                                                    l[52][26.0](
                                                                                                        (
                                                                                                            l[52][28.0](
                                                                                                                U,
                                                                                                                18
                                                                                                            )
                                                                                                        )
                                                                                                            + U
                                                                                                    )
                                                                                                )
                                                                                                    + U,
                                                                                                U
                                                                                            )
                                                                                        ),
                                                                                        6
                                                                                    )
                                                                                )
                                                                        end
                                                                    end
                                                                end
                                                            end
                                                            U = 26
                                                            while true do
                                                            __qv_tick()
                                                                if not (U > 26.0) then
                                                                    if b ~= 101 then
                                                                    else
                                                                        if b == 108 then
                                                                            (l)[49] = b
                                                                            while -175 do
                                                                            __qv_tick()
                                                                                v, l[28] = l[43], l[49] * b
                                                                            end
                                                                        else
                                                                            if not (U >= 26.0) then
                                                                                N += c
                                                                                break
                                                                            else
                                                                                _ = x[K]
                                                                                U = (
                                                                                    -85
                                                                                    + (
                                                                                        (
                                                                                                    l[52][21.0](
                                                                                                        (
                                                                                                            l[52][25.0](
                                                                                                                (
                                                                                                                    l[52][20.0](
                                                                                                                        (
                                                                                                                            l[52][27.0](
                                                                                                                                U
                                                                                                                                    - U,
                                                                                                                                U
                                                                                                                            )
                                                                                                                        )
                                                                                                                    )
                                                                                                                )
                                                                                                            )
                                                                                                        ),
                                                                                                        k
                                                                                                    )
                                                                                                )
                                                                                                == k
                                                                                            and k
                                                                                        or k
                                                                                    )
                                                                                )
                                                                            end
                                                                        end
                                                                    end
                                                                else
                                                                    if U == 92.0 then
                                                                        c += C
                                                                        U = (
                                                                            11
                                                                            + (
                                                                                ((U ~= U and U or U) + k > U and U or k)
                                                                                - k
                                                                                + k
                                                                                - U
                                                                            )
                                                                        )
                                                                        continue
                                                                    else
                                                                        C += _
                                                                        U = 90
                                                                            + (
                                                                                l[52][22.0](
                                                                                    (
                                                                                        l[52][21.0](
                                                                                            (l[52][20.0](U - k - U))
                                                                                        )
                                                                                    )
                                                                                        - U
                                                                                )
                                                                            )
                                                                    end
                                                                end
                                                            end
                                                            U = 104
                                                            repeat
                                                            __qv_tick()
                                                                if U ~= 39.0 then
                                                                    (x)[K] = N
                                                                    N = g
                                                                    U = (-65 + ((U - k < U and k or k) - k + U + k - k))
                                                                    continue
                                                                else
                                                                    c = I[K]
                                                                    break
                                                                end
                                                            until false
                                                        end
                                                        U = 101
                                                        repeat
                                                        __qv_tick()
                                                            if U == 101.0 then
                                                                C = g
                                                                _ = z[K]
                                                                U = (
                                                                    101
                                                                    + (
                                                                        (
                                                                            l[52][26.0](
                                                                                (l[52][26.0]((l[52][25.0](U - k)))) - U
                                                                            )
                                                                        )
                                                                        - U
                                                                    )
                                                                )
                                                                continue
                                                            else
                                                                if U == 95.0 then
                                                                    _ = g
                                                                    break
                                                                else
                                                                    if U == 0.0 then
                                                                        C = C[_]
                                                                        U = (
                                                                            94
                                                                            + (
                                                                                (
                                                                                    l[52][22.0](
                                                                                        (U <= k and U or U) - U + k
                                                                                    )
                                                                                )
                                                                                - U
                                                                                - U
                                                                            )
                                                                        )
                                                                        continue
                                                                    end
                                                                end
                                                            end
                                                        until false
                                                        u = T[K]
                                                        U = 89
                                                        repeat
                                                        __qv_tick()
                                                            if U == 89.0 then
                                                                _ = _[u]
                                                                U = 96
                                                                    + (
                                                                        (
                                                                            l[52][27.0](
                                                                                (l[52][20.0](k <= k and U or U)) - U,
                                                                                k,
                                                                                k
                                                                            )
                                                                        )
                                                                        - k
                                                                        + k
                                                                    )
                                                            else
                                                                C = (C >= _);
                                                                (N)[c] = C
                                                                break
                                                            end
                                                        until false
                                                    end
                                                else
                                                    if k == 133 then
                                                        C = L
                                                    else
                                                        N = g
                                                        c = I[K]
                                                        C = g
                                                    end
                                                end
                                            end
                                        end
                                    else
                                        if k < 143 then
                                            if l[50] ~= l[1] then
                                                if not (k >= 139) then
                                                    if k >= 137 then
                                                        if k == 138 then
                                                            (g)[T[K]] = g[I[K]] > X[K]
                                                        else
                                                            _ = z[K]
                                                        end
                                                    else
                                                        if l[3] == l[36] then
                                                        else
                                                            g[z[K]] = g[I[K]] // g[T[K]]
                                                        end
                                                    end
                                                else
                                                    if k >= 141 then
                                                        if k ~= 142 then
                                                            _ = z[K]
                                                            C = C[_]
                                                            _ = g
                                                        else
                                                            N = Q
                                                            c = T[K]
                                                        end
                                                    else
                                                        if l[28] ~= l[32] then
                                                        elseif -l[47] then
                                                            l[36] = -(54 - 122)
                                                            return 37 ~= 51 >= l[50]
                                                        end
                                                        if k ~= 140 then
                                                            C = g
                                                        else
                                                            (Q[T[K]])[e[K]] = X[K]
                                                        end
                                                    end
                                                end
                                            end
                                        else
                                            if l[31] ~= l[32] then
                                            else
                                                if not l[46] then
                                                else
                                                    return
                                                end
                                                while -(-165) do
                                                __qv_tick()
                                                    (l)[45], l[6] = -l[32], -l[49]
                                                end
                                            end
                                            if not (k < 147) then
                                                if k < 149 then
                                                    if l[52] ~= l[36] then
                                                    else
                                                        return
                                                    end
                                                    if l[8] ~= l[1] then
                                                        if l[38] == l[21] then
                                                            (l)[53], l[44] = v, -82
                                                            return F
                                                        else
                                                            if k ~= 148 then
                                                                _ = I[K]
                                                                C = C[_]
                                                            else
                                                                (g)[T[K]] = (g[z[K]] < g[I[K]])
                                                            end
                                                        end
                                                    end
                                                else
                                                    if k ~= 150 then
                                                        if l[1] == l[8] then
                                                        else
                                                            g[I[K]] = not g[z[K]]
                                                        end
                                                    else
                                                        C += _
                                                        N[c] = C
                                                    end
                                                end
                                            else
                                                if l[30] == l[44] then
                                                    while -l[47] do
                                                    __qv_tick()
                                                        l[53] = l[46]
                                                    end
                                                else
                                                    if not (k < 145) then
                                                        if k == 146 then
                                                            c = n
                                                        else
                                                            (g[I[K]])[X[K]] = g[T[K]]
                                                        end
                                                    else
                                                        if l[50] == l[3] then
                                                            (l)[30] = -l[38]
                                                        end
                                                        if k ~= 144 then
                                                            g[z[K]] = {}
                                                        else
                                                            u = u[N]
                                                            _ = _[u]
                                                            c[C] = _
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                        K += 1.0
                    end
                end
            else
                F = function(...)
                    local b, i, f, g, I, B, n = l[51](p), 1.0
                    local p
                    if l[37] ~= l[35] then
                    else
                        while l[39] do
                        __qv_tick()
                            return
                        end
                        return l[45]
                    end
                    repeat
                    __qv_tick()
                        local L = x[i]
                        if L >= 3 then
                            if not (L >= 5) then
                                if L == 4 then
                                    if l[21] == l[50] then
                                        l[49] = l[47]
                                    else
                                        if l[32] == l[38] then
                                            return l[45]
                                        else
                                            if not p then
                                            else
                                                for x, v, S in p do
                                                    if l[36] == l[3] then
                                                    else
                                                        if x >= 1.0 then
                                                            (v)[1] = v;
                                                            (v)[2] = b[x]
                                                            v[3] = 2
                                                            p[x] = nil
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                    return
                                else
                                    if l[31] ~= l[6] then
                                    else
                                        if not l[49] then
                                        else
                                            (l)[47], l[44] = -l[44], l[38]
                                        end
                                        repeat
                                        __qv_tick()
                                            (l)[53], l[28] = 63, l[49]
                                            return -218 > 2
                                        until false
                                    end
                                    if l[21] == l[38] then
                                    else
                                        I = { ... }
                                        b[1.0] = I[1.0];
                                        (b)[2.0] = I[2.0]
                                        i += 1.0
                                        b[3.0] = Q[T[i]][e[i]]
                                        i += 1.0
                                        b[4.0] = b[1.0][e[i]]
                                    end
                                    i += 1.0
                                    b[5.0] = D[i];
                                    (b)[6.0] = b[2.0]
                                    i += 2.0
                                    (b)[7.0] = D[i]
                                    i += 1.0
                                    n = { [2] = g, [4] = n, [3] = f, [1] = B }
                                    g = b[7.0]
                                    f = b[6.0]
                                    B = b[5.0] - g
                                    i = z[i]
                                end
                            else
                                if L == 6 then
                                    if l[52] ~= l[39] then
                                        b[13.0] = b[3.0][b[12.0]]
                                        i += 1.0
                                        (b)[14.0] = b[12.0] + e[i];
                                        (b)[14.0] = b[3.0][b[14.0]]
                                        i += 2.0
                                        (b)[15.0] = b[12.0] + X[i]
                                    end
                                    (b)[15.0] = b[3.0][b[15.0]]
                                    if l[43] ~= l[52] then
                                        i += 2.0
                                        b[16.0] = b[12.0] + X[i]
                                        b[16.0] = b[3.0][b[16.0]]
                                        b[17.0] = b[1.0][b[13.0]]
                                    end
                                    b[18.0] = b[1.0][b[14.0]]
                                    if l[49] ~= l[21] then
                                        b[19.0] = b[1.0][b[15.0]];
                                        (b)[20.0] = b[1.0][b[16.0]]
                                        b[21.0] = nil
                                        b[22.0] = (b[17.0] + b[18.0])
                                        i += 8.0
                                        (b)[17.0] = b[22.0] % e[i]
                                        i += 1.0
                                        b[21.0] = (l[16](b[20.0], b[17.0]))
                                        i += 1.0
                                        b[22.0] = (l[5](b[21.0], e[i]))
                                        i += 1.0
                                        (b)[23.0] = (l[10](b[21.0], e[i]))
                                        i += 1.0
                                        (b)[22.0] = (l[29](b[22.0], b[23.0]))
                                        i += 1.0
                                        b[20.0] = (b[22.0] % X[i]);
                                        (b)[22.0] = (b[19.0] + b[20.0])
                                    end
                                    i += 2.0
                                    if l[6] == l[8] then
                                        while l[49] do
                                        __qv_tick()
                                            return
                                        end
                                    end
                                    if i ~= l[37] then
                                        (b)[19.0] = (b[22.0] % X[i])
                                        i += 1.0
                                        (b)[21.0] = (l[16](b[18.0], b[19.0]))
                                        i += 1.0
                                        b[22.0] = (l[5](b[21.0], X[i]))
                                        i += 1.0
                                        b[23.0] = (l[10](b[21.0], X[i]))
                                        i += 1.0
                                        b[22.0] = (l[29](b[22.0], b[23.0]))
                                        i += 1.0
                                        b[18.0] = b[22.0] % X[i]
                                    end
                                    b[22.0] = (b[17.0] + b[18.0])
                                    if l[44] ~= l[30] then
                                        i += 2.0
                                    end
                                    (b)[17.0] = (l[27](b[22.0], X[i]))
                                    if l[43] ~= p then
                                    else
                                        if not l[31] then
                                        else
                                            return
                                        end
                                        if not (l[28] or (225 or 81)) then
                                        else
                                            (l)[3] = 31
                                            return
                                        end
                                    end
                                    if l[53] == l[52] then
                                    else
                                        i += 1.0
                                        (b)[21.0] = (l[16](b[20.0], b[17.0]))
                                        i += 1.0
                                        b[22.0] = (l[5](b[21.0], X[i]))
                                        i += 1.0
                                        (b)[23.0] = (l[10](b[21.0], X[i]))
                                        i += 1.0
                                        (b)[22.0] = (l[29](b[22.0], b[23.0]))
                                        i += 1.0
                                        (b)[20.0] = b[22.0] % X[i];
                                        (b)[22.0] = b[19.0] + b[20.0]
                                        i += 2.0
                                        (b)[19.0] = (b[22.0] % X[i])
                                    end
                                    i += 1.0
                                    if l[52] ~= l[6] then
                                    else
                                        if not -l[30] then
                                        else
                                            return
                                        end
                                    end
                                    if l[37] ~= l[35] then
                                        (b)[21.0] = (l[16](b[18.0], b[19.0]))
                                        i += 1.0
                                        b[22.0] = (l[5](b[21.0], X[i]))
                                        i += 1.0
                                    end
                                    (b)[23.0] = (l[10](b[21.0], X[i]))
                                    i += 1.0
                                    (b)[22.0] = (l[29](b[22.0], b[23.0]))
                                    i += 1.0
                                    b[18.0] = (b[22.0] % X[i]);
                                    (b[1.0])[b[13.0]] = b[17.0];
                                    (b[1.0])[b[14.0]] = b[18.0]
                                    b[1.0][b[15.0]] = b[19.0]
                                    b[1.0][b[16.0]] = b[20.0]
                                    i += 5.0
                                    i = T[i]
                                else
                                    i = T[i]
                                end
                            end
                        else
                            if L < 1 then
                                if l[6] == l[49] then
                                    while -(46 % 199) do
                                    __qv_tick()
                                        return
                                    end
                                    return
                                end
                                B = n[1]
                                f = n[3]
                                g = n[2]
                                n = n[4]
                            else
                                if l[8] ~= l[52] then
                                    if L ~= 2 then
                                        b[9.0] = D[i]
                                        if l[35] == l[53] then
                                        else
                                            i += 1.0
                                            (b)[10.0] = D[i]
                                            i += 1.0
                                            (b)[11.0] = D[i]
                                            i += 1.0
                                            n = { [2] = g, [4] = n, [3] = f, [1] = B }
                                        end
                                        g = b[11.0]
                                        f = b[10.0]
                                        B = (b[9.0] - g)
                                        i = z[i]
                                    else
                                        I = false
                                        B += g
                                        if l[39] == l[52] then
                                        else
                                            if not (g <= 0.0) then
                                                I = B <= f
                                            else
                                                I = (B >= f)
                                            end
                                        end
                                        if not I then
                                        else
                                            (b)[z[i] + 3.0] = B
                                            i = T[i]
                                        end
                                    end
                                end
                            end
                        end
                        i += 1.0
                    until false
                end
            end
            return F
        end
    end,
    W = function(b)
        local i = b[0]
        local l = b[1]
        local f = b[2]
        local Q = b[4]
        local g = b[5]
        local p = b[3]
        return function(b, z)
            if not b or not b.rootPart then
                return false
            end
            local T = os.clock()
            local I = p and p.VisCacheTTLOverride or 0.15
            local p = l._visCacheTime[z]
            if p and T - p < I then
                return l._visCacheResult[z] or false
            end
            local p = f[1][f[3]]
            if not p then
                l._visCacheResult[z] = false
                l._visCacheTime[z] = T
                return false
            end
            local f = b.rootPart.Position
            local I = f - p
            local f = I.Magnitude
            if f <= 5 then
                l._visCacheResult[z] = true
                l._visCacheTime[z] = T
                return true
            end
            if f >= 2000 then
                l._visCacheResult[z] = false
                l._visCacheTime[z] = T
                return false
            end
            if i[1][i[3]] <= 0 then
                return l._visCacheResult[z] or false
            end
            i[1][i[3]] = i[1][i[3]] - 1
            local i = Q:Raycast(p, I, g.SharedVisRayParams)
            local f
            if i then
                local Q = i.Instance
                f = Q and Q:IsDescendantOf(b.character)
            else
                f = true
            end
            l._visCacheResult[z] = f
            l._visCacheTime[z] = T
            return f
        end
    end,
    X = function(b)
        local i = b[4]
        local l = b[1]
        local f = b[0]
        local Q = b[2]
        local g = b[7]
        local p = b[5]
        local z = b[3]
        local T = b[8]
        local I = b[6]
        return function()
            local b = p.CharResolver or T
            local p = b and b.Get and b.Get(Q) or Q.Character
            if p ~= I[1][I[3]] then
                I[1][I[3]] = p
                f[1][f[3]] = true
                g(p)
            end
            if not f[1][f[3]] and i[1][i[3]][1] then
                return i[1][i[3]]
            end
            local b = {}
            local g = {}
            local T = 0
            local function I(x)
                if x and not g[x] then
                    g[x] = true
                    T = T + 1
                    b[T] = x
                end
            end
            I(p)
            I(l[1][l[3]])
            local l = Q:FindFirstChildOfClass("Back\u{0070}a\z \99k")
            I(l)
            if p then
                pcall(function()
                    for l, l in ipairs(p:GetDescendants()) do
                        if
                            l:IsA("J\z \111i\110t\z\u{49}\x6Es\zt\97n\u{0063}e")
                            or l:IsA("\x57\z  eld\67\x6F\110s\u{74}r\x61\x69\110t")
                        then
                            local Q, g = l.Part0, l.Part1
                            for l = 1, 2 do
                                local T = l == 1 and Q or g
                                if T and T.Parent and not T:IsDescendantOf(p) then
                                    local l = T
                                    while l.Parent and l.Parent ~= z and not l.Parent:IsA("\u{057}\111r\107sp\97ce") do
                                    __qv_tick()
                                        l = l.Parent
                                    end
                                    I(l)
                                end
                            end
                        end
                    end
                end)
            end
            i[1][i[3]] = b
            f[1][f[3]] = false
            return b
        end
    end,
    u = function(b)
        local i = b[0]
        local l = b[1]
        local f = b[2]
        return function(b)
            if not b or b == f then
                return false
            end
            local f = i.CharResolver or l
            local i = f and f.Get and f.Get(b) or b.Character
            if not i or not i.Parent then
                return false
            end
            local b = i:FindFirstChildOfClass("Hu\x6Da\u{6E}\x6Fid")
            if b then
                return b.Health > 0
            end
            local b = i:FindFirstChild("\x48\z  ealt\x68")
            if b and b:IsA("\u{4E}\z \u{75}\x6D\98\101r\x56\97\u{6C}ue") then
                return b.Value > 0
            end
            local b = i:GetAttribute("Hea\108t\z  h")
            if b and type(b) == "\110\117mb\101\z r" then
                return b > 0
            end
            return i:FindFirstChildWhichIsA("B\z  \x61seP\u{61}\114\u{74}") ~= nil
        end
    end,
    d = function(b)
        local i, l, f, Q = {}
        Q, f = b:GZ(i, Q, f)
        local g
        Q, g = b:wZ(f, i, Q, g)
        g = b:fZ(Q, i, g)
        g = b:xZ(g, i, Q, f)
        local p
        p, g = b:nZ(f, g, p, i, Q)
        g, p = b:vZ(Q, i, p, g, f)
        g = b:bZ(i, f, g, Q)
        g = b:hZ(g, i, f)
        g = b:mZ(i, f, g, p)
        b:aZ(i)
        g = b:OZ(i, f, g)
        p = nil
        g, p = b:U0(p, f, g, i)
        p, l, g = b:MU(f, i, p, g)
        return b.BZ(l)
    end,
    v0 = function(b, b, i, l)
        b[l] = l - i
    end,
    Q = function(b)
        local i = b[0]
        local l = b[1]
        return function(b)
            if not b then
                return nil
            end
            local f = i[b]
            if
                f
                and f.character
                and f.character.Parent
                and f.humanoid
                and f.humanoid.Parent
                and f.rootPart
                and f.rootPart.Parent
                and f.head
                and f.head.Parent
            then
                return f
            end
            i[b] = nil
            local f = l.CharResolver or CharResolver
            local l = f and f.Get and f.Get(b) or b.Character
            if not l or not l.Parent then
                return nil
            end
            local f = {
                character = l,
                humanoid = l:FindFirstChildOfClass("H\u{075}m\x61noi\x64"),
                rootPart = l:FindFirstChild("Hu\u{006D}\97n\111\u{069}d\82\111o\z  tP\z \u{061}r\x74")
                    or l:FindFirstChild("Root")
                    or l:FindFirstChild("\84o\u{72}so"),
                head = l:FindFirstChild("\x48ead"),
                isR15 = l:FindFirstChild("Upp\101\zrTo\114so") ~= nil,
            }
            if f.isR15 then
                f.upperTorso = l:FindFirstChild("\85ppe\114\u{54}\111\u{72}\115o")
                f.lowerTorso = l:FindFirstChild("Low\x65\114\x54\111rs\u{6F}")
                f.leftUpperArm = l:FindFirstChild("\z  \x4C\x65ft\x55\z\x70p\u{065}\114Arm")
                f.rightUpperArm = l:FindFirstChild("\z RightU\112\x70\z \x65rA\z r\109")
                f.leftLowerArm = l:FindFirstChild("L\z\101\102tL\111\119er\x41rm")
                f.rightLowerArm = l:FindFirstChild("\82i\u{067}htL\u{006F}\u{0077}\u{65}\114\z  \x41\114\x6D")
                f.leftHand = l:FindFirstChild("L\101ftH\97n\100")
                f.rightHand = l:FindFirstChild("Rig\u{0068}tH\97\u{006E}d")
                f.leftUpperLeg = l:FindFirstChild("Le\z ftU\u{70}\112er\x4Ce\103")
                f.rightUpperLeg = l:FindFirstChild("R\z ight\u{55}pperLeg")
                f.leftLowerLeg = l:FindFirstChild("L\u{065}\u{0066}tLower\u{4C}e\u{67}")
                f.rightLowerLeg = l:FindFirstChild("\x52\105g\u{68}tLo\u{077}\u{065}rLe\u{067}")
                f.leftFoot = l:FindFirstChild("Lef\116\70\z \111ot")
                f.rightFoot = l:FindFirstChild("\82\x69g\x68tF\x6F\x6F\u{74}")
            else
                f.torso = l:FindFirstChild("\zT\111\114\115\z  o")
                f.leftArm = l:FindFirstChild("L\101\u{0066}t\x20A\u{072}m")
                f.rightArm = l:FindFirstChild("Righ\116 Arm")
                f.leftLeg = l:FindFirstChild("\x4Ceft \76\101\zg")
                f.rightLeg = l:FindFirstChild("\82ight \u{004C}\u{65}\zg")
            end
            i[b] = f
            return f
        end
    end,
    jp = function(b)
        local i = b[1]
        local l = b[0]
        return function(b, b)
            if not i.Config.AutoRejoinEnabled then
                return
            end
            if b == nil then
                task.delay(1, l)
            end
        end
    end,
    w0 = function(b, i, l, f, Q, g, p)
        if Q >= 67.0 then
            i, f, Q = b:G0(g, l, Q, i, f)
            b:e0()
            return 11927, f, i, p, Q
        else
            Q = 116
            p = g[45]()
            return 11927, f, i, p, Q
        end
        return nil, f, i, p, Q
    end,
    S9 = function(b)
        local i = b[0]
        local l = b[2]
        local f = b[3]
        local Q = b[1]
        return function(b)
            local g = i.Get(l)
            if not g then
                return nil
            end
            local i = g:FindFirstChild("H\u{075}ma\x6EoidRoot\u{050}\97rt") or g:FindFirstChild("R\111o\u{074}")
            if not i then
                return nil
            end
            local l = i.Position
            local i = b - l
            local b = math.sqrt(i.X * i.X + i.Z * i.Z)
            if b > Q.Config.MaxDistance then
                return nil
            end
            local b = Q.Config.Size
            local l = b / 2 / Q.Config.MaxDistance
            local g, p
            if Q.Config.RotateWithPlayer then
                local Q = f[1][f[3]].CFrame
                local f = Q.LookVector
                local z = Q.RightVector
                local Q = Vector3.new(f.X, 0, f.Z)
                if Q.Magnitude > 0.001 then
                    Q = Q.Unit
                else
                    Q = Vector3.new(0, 0, -1.0)
                end
                local f = Vector3.new(z.X, 0, z.Z)
                if f.Magnitude > 0.001 then
                    f = f.Unit
                else
                    f = Vector3.new(1, 0, 0)
                end
                g = (i.X * f.X + i.Z * f.Z) * l
                p = -(i.X * Q.X + i.Z * Q.Z) * l
            else
                g = i.X * l
                p = i.Z * l
            end
            return Vector2.new(b / 2 + g, b / 2 + p)
        end
    end,
    E = function()
        return function(b)
            if not b or b == "" then
                return Color3.fromRGB(200, 200, 200)
            end
            local i = 0
            for l = 1, #b do
                i = (i * 31 + string.byte(b, l)) % 16777216
            end
            local b = i % 360 / 360
            local i, l = 0.6, 0.9
            local f = l * i
            local i = f * (1 - math.abs(b * 6 % 2 - 1))
            local Q = l - f
            local l, g, p
            local z = math.floor(b * 6) % 6
            if z == 0 then
                l, g, p = f, i, 0
            elseif z == 1 then
                l, g, p = i, f, 0
            elseif z == 2 then
                l, g, p = 0, f, i
            elseif z == 3 then
                l, g, p = 0, i, f
            elseif z == 4 then
                l, g, p = i, 0, f
            else
                l, g, p = f, 0, i
            end
            return Color3.new(l + Q, g + Q, p + Q)
        end
    end,
    cp = function(b)
        local i = b[0]
        local l = b[1]
        return function()
            pcall(function()
                local b = queue_on_teleport or syn and syn.queue_on_teleport
                if b then
                    pcall(function()
                        b(
                            'p\z  ca\u{006C}\x6C\u{028}fun\99\116i\z  o\z  \110(\x29\10      \x20    \32 \u{0020} \u{20}  \u{0020}\32    \32   if g\x65t\z  \x67\101nv\40).\95_\zQua\u{69}\x6CA\117t\z oRej\u{6F}\z  \x69nR\z  a\110\32\x74h\101\u{6E} \x72etu\x72\110 \101\110\100\n\x20\32   \x20\32\x20 \x20  \x20  \u{20} \32 \32   \u{20}\32 \32 \u{67}et\103e\110v()._\u{5F}Q\u{0075}\u{0061}il\u{041}\x75to\x52\z \x65jo\105n\x52\97\x6E\u{020}\61\u{020}\116r\u{75}e\10          \x20  \x20   \32\u{0020}\x20\x20\32    \u{020} tas\107.w\97i\u{0074}\0403\41\10\32           \u{020}\32 \x20 \x20    \u{20}\32\32\x20  i\u{066} \x69sfile an\100\x20is\102\105\x6Ce(\34\81\117\97\u{069}\x6C\85\110i\z  v\101r\115al\z/Au\116o\82\x65\z  j\111i\x6E.tx\z  \x74") a\110\100 \u{072}e\x61d\102i\x6C\x65\x28\x22Quai\x6CU\z  n\105\x76e\x72\z\x73\97l/\z \65\117toRejoin\46t\x78t\u{022}\41 \61\x3D "1\34 t\104en\10  \32 \x20\u{0020} \x20   \32\x20   \x20\32    \32    \u{20} \u{20}  loadstring(ga\109e:\z\u{48}\x74tpGe\zt\u{0028}"\u{68}tt\u{70}\zs:/\x2F\114aw.\z \u{0067}i\x74\z  hu\z\98\117\u{073}e\114co\z n\z\116\101\110t.co\z  m/Qu\z a\z ilL\111\118er\x2Fs\99r\z ip\116s\z /r\101f\zs\47\x68\101ads/\x6Da\105\110/un\105v\101\114sa\108.lu\97\z\34\41)\u{28}\z  )\10   \x20\x20  \32 \32 \x20\x20     \32  \x20\32\32\32\32 \x20\x65n\100\10\u{020}\u{20}   \x20   \u{020}\x20      \x20    \32 \101n\x64\x29'
                        )
                    end)
                end
                i:Teleport(l)
            end)
        end
    end,
    sU = function(b, i, l)
        local f, Q
        l[23] = nil
        l[26] = nil
        local g = 18
        repeat
        __qv_tick()
            f, g, Q = b:xU(g, i, l)
            if f == 11679 then
                continue
            else
                if f == -2 then
                    return -2, Q
                end
            end
        until false
        return nil
    end,
    g0 = function(b, i, l, f, Q, g, p, z, T, I, x)
        local e, X
        z = nil
        local D, F
        x = nil
        local B
        Q = nil
        l = nil
        f = nil
        local n = 31
        while true do
        __qv_tick()
            B, n, l, Q, e, D, X, z, f, x, F = b:s0(f, X, n, i, F, x, Q, T, l, B, D, g, z)
            if e == 4132 then
                break
            else
                if e ~= 56217 then
                else
                    continue
                end
            end
        end
        p = ((B - l) / 8);
        (I)[g] = f
        return l, x, p, z, Q, f
    end,
    R = function(b)
        local i = b[3]
        local l = b[4]
        local f = b[2]
        local Q = b[5]
        local g = b[1]
        local p = b[0]
        return function(b)
            if not b then
                return false
            end
            if g._resolvedSet[b] then
                return true
            end
            for z, z in ipairs(p:GetPlayers()) do
                if z.Name == b.Name then
                    local p = g.Get(z)
                    if p == b then
                        return true
                    end
                end
            end
            if Q[1][Q[3]] and b.Name == i[1][i[3]] then
                local i = l()
                if i == b then
                    g._resolvedSet[b] = f
                    return true
                end
            end
            return false
        end
    end,
    n0 = function(b, i, l, f, Q, g, p)
        if g[25] then
            local z, T, I = 82
            repeat
            __qv_tick()
                if z == 82.0 then
                    z = 9
                    T = g[23][f]
                else
                    if z == 9.0 then
                        z, I = b:l0(I, z, T)
                    elseif z == 35.0 then
                        T[I + 3.0] = 6.0
                        break
                    else
                        if z == 84.0 then
                            if g[54] == l then
                            else
                                T[I + 1.0] = p
                            end
                            z = 35
                            (T)[I + 2.0] = i
                            continue
                        end
                    end
                end
            until false
        else
            Q[i] = g[23][f]
        end
    end,
    UZ = function(b, b, i, l)
        if l == 0.0 then
            return -2, l, b
        else
            if not (l >= i[3]) then
            else
                l -= i[6]
            end
        end
        return nil, l
    end,
    Pp = type,
    S = function(b)
        local i = b[0]
        local l = b[1]
        return function(b)
            local f, Q = pcall(function()
                local g = i.CharResolver or l
                local i = b and (g and g.Get and g.Get(b) or b.Character)
                if not i or not i.Parent then
                    return nil
                end
                return i:FindFirstChildOfClass("\z  \x48um\97\110\u{6F}\z  id")
            end)
            return f and Q or nil
        end
    end,
    Bp = function(b)
        local i = b[0]
        return function(b, ...)
            local l = i._handlers
            for f = 1, #l do
                local Q = l[f].fn(b, ...)
                if Q ~= i.PASS then
                    return table.unpack(Q, 1, Q.n)
                end
            end
            return i._old(b, ...)
        end
    end,
    aZ = function(b, i)
        (i)[43] = function()
            return (b:DZ(i))
        end
        i[44] = function()
            local l, f, Q, g, p = 65
            repeat
            __qv_tick()
                if l > 27.0 then
                    if l < 65.0 then
                        p, l = b:SZ(p, l)
                        continue
                    else
                        g = 0.0
                        l = 44
                        continue
                    end
                else
                    if i[35] == i[28] then
                        local l = 73
                        repeat
                        __qv_tick()
                            f, l, p, Q = b:AZ(i, l, p)
                            if f == 42092 then
                                break
                            elseif f == 46849 then
                                continue
                            else
                                if f ~= -2 then
                                else
                                    return Q
                                end
                            end
                        until false
                    end
                    break
                end
            until false
            repeat
            __qv_tick()
                local l
                l, g, p = b:pZ(i, g, p, l)
            until l < 128.0
            return g
        end
        i[45] = function()
            local b
            for l = 72, 197, 26 do
                if l > 72.0 then
                    if l > 98.0 then
                        return b
                    else
                        if i[6] == i[39] then
                        elseif not (b >= i[21]) then
                        else
                            return b - i[32]
                        end
                        continue
                    end
                else
                    b = i[44]()
                    continue
                end
            end
        end
        i[46] = nil
        (i)[47] = nil
        (i)[48] = nil
    end,
    xU = function(b, i, l, f)
        if i ~= 18.0 then
            return -2, i, l
        else
            i = b:fU(f, i)
            return 11679, i
        end
        return nil, i
    end,
    Y0 = function(b, i, l, f)
        local Q = l[44]()
        if l[48][Q] then
            f[i] = l[48][Q]
        else
            b:X0(Q, l, i, f)
        end
    end,
    jU = bit32.countlz,
    f0 = function(b, b, i, l)
        l = 67
        b = i[45]()
        return b, l
    end,
    O = function(b)
        local i = b[0]
        return function(b, l)
            if b.isR15 then
                l.Head = b.head and b.head.Position
                l.Neck = b.upperTorso and b.upperTorso.Position + i.Up08
                l.Spine = b.upperTorso and b.upperTorso.Position
                l.LeftShoulder = b.leftUpperArm and b.leftUpperArm.Position
                l.RightShoulder = b.rightUpperArm and b.rightUpperArm.Position
                l.LeftElbow = b.leftLowerArm and b.leftLowerArm.Position
                l.RightElbow = b.rightLowerArm and b.rightLowerArm.Position
                l.LeftHand = b.leftHand and b.leftHand.Position
                l.RightHand = b.rightHand and b.rightHand.Position
                l.LeftHip = b.leftUpperLeg and b.leftUpperLeg.Position
                l.RightHip = b.rightUpperLeg and b.rightUpperLeg.Position
                l.LeftKnee = b.leftLowerLeg and b.leftLowerLeg.Position
                l.RightKnee = b.rightLowerLeg and b.rightLowerLeg.Position
                l.LeftFoot = b.leftFoot and b.leftFoot.Position
                l.RightFoot = b.rightFoot and b.rightFoot.Position
            else
                l.Head = b.head and b.head.Position
                l.Neck = b.torso and b.torso.Position + i.Up10
                l.Spine = b.torso and b.torso.Position
                l.LeftShoulder = b.leftArm and b.leftArm.Position + i.Up05
                l.RightShoulder = b.rightArm and b.rightArm.Position + i.Up05
                l.LeftElbow = b.leftArm and b.leftArm.Position
                l.RightElbow = b.rightArm and b.rightArm.Position
                l.LeftHand = b.leftArm and b.leftArm.Position + i.Dn10
                l.RightHand = b.rightArm and b.rightArm.Position + i.Dn10
                l.LeftHip = b.leftLeg and b.leftLeg.Position + i.Up05
                l.RightHip = b.rightLeg and b.rightLeg.Position + i.Up05
                l.LeftKnee = b.leftLeg and b.leftLeg.Position
                l.RightKnee = b.rightLeg and b.rightLeg.Position
                l.LeftFoot = b.leftLeg and b.leftLeg.Position + i.Dn10
                l.RightFoot = b.rightLeg and b.rightLeg.Position + i.Dn10
            end
            return l
        end
    end,
    EZ = bit32.lrotate,
    qU = bit32.bor,
    KZ = function(b, b)
        b[37], b[36] = b[38], b[6]
    end,
    S0 = function(b, b)
        return b[21]
    end,
    A9 = function(b)
        local i = b[0]
        return function(b)
            local l = 1 / math.max(b, 0.001)
            local b = i._ringIndex % i.MaxSamples + 1
            local f = i.FPSHistory[b] or 0
            i._runningSum = i._runningSum - f + l
            i.FPSHistory[b] = l
            i._ringIndex = b
            if i._ringCount < i.MaxSamples then
                i._ringCount = i._ringCount + 1
            end
        end
    end,
    a9 = function(b)
        local i = b[5]
        local l = b[0]
        local f = b[4]
        local Q = b[1]
        local g = b[2]
        local p = b[3]
        return function(b)
            i[1][i[3]] = Q.CurrentCamera
            f.RefreshVisRayParams()
            l.RecordFPS(b)
            local b = os.clock()
            if b - l.LastAdapt > l.AdaptInterval then
                l.LastAdapt = b
                l.Adapt()
            end
            if b - g[1][g[3]] >= 0.2 then
                g[1][g[3]] = b
                pcall(p.Update)
            end
        end
    end,
    s = function(b)
        local i = b[3]
        local l = b[0]
        local f = b[2]
        local Q = b[1]
        return function()
            local b = os.clock()
            if Q._methodCache and b - Q._cacheTime < Q._cacheTTL then
                return Q._methodCache
            end
            local g = i:GetPlayers()
            for i, i in ipairs(f) do
                local f = 0
                for p, p in ipairs(g) do
                    local z, T = pcall(i.fn, p)
                    if z and T then
                        f = f + 1
                    end
                end
                if f >= 2 or f >= 1 and #g <= 2 then
                    Q._methodCache = i
                    Q._cacheTime = b
                    if l.DebugMode then
                        warn(
                            "\x5BTe\97\z\u{06D}D\zetect\x69\u{06F}n] \z Usin\z g met\u{68}od\58 "
                                .. i.name
                                .. "\32("
                                .. f
                                .. "\z\x2F"
                                .. #g
                                .. "\32pla\121ers ma\116ch\u{065}\u{64})"
                        )
                    end
                    return i
                end
            end
            Q._methodCache = nil
            Q._cacheTime = b
            return nil
        end
    end,
    T9 = function(b)
        local i = b[2]
        local l = b[7]
        local f = b[6]
        local Q = b[5]
        local g = b[3]
        local p = b[0]
        local z = b[4]
        local T = b[1]
        return function()
            if not i.Config.NoClip then
                return
            end
            local b = f.Get(p)
            l[1][l[3]] = b
            if not b then
                return
            end
            if b ~= T[1][T[3]] then
                T[1][T[3]] = b
                i.NoClipParts = {}
                g(b)
                z(b)
            end
            for b = 1, #Q do
                local i = Q[b]
                if i and i.Parent then
                    i.CanCollide = false
                end
            end
        end
    end,
    NZ = function(b, i, l, f)
        if i == 4.0 then
            b:PZ(f)
            return 21367, i
        else
            (f)[53] = function(...)
                local Q = f[15]("\35", ...)
                if Q == 0.0 then
                    return Q, f[35]
                end
                return Q, { ... }
            end
            if not l[24885] then
                i = (-14 + ((b.hU((b.jU((b.hU((b.jU(l[30433])) + l[12197])))))) <= b.mp[9] and l[5550] or l[27059]));
                (l)[24885] = i
            else
                i = l[24885]
            end
        end
        return nil, i
    end,
    B9 = function(b)
        local i = b[3]
        local l = b[0]
        local f = b[1]
        local Q = b[2]
        local g = b[4]
        return function()
            local b = os.clock()
            if l[1][l[3]] and b - g[1][g[3]] < 0.0033333333333333335 then
                return l[1][l[3]]
            end
            local p = f.State.Platform
            local z = f.Config.AimMethod
            local T
            if z == "\x53i\z\108\101nt Aim" then
                if p == "P\z\67" then
                    T = i:GetMouseLocation()
                else
                    T = Vector2.new(Q[1][Q[3]].ViewportSize.X / 2, Q[1][Q[3]].ViewportSize.Y / 2)
                end
            elseif z == "C\x61m\u{0065}r\x61" then
                T = Vector2.new(Q[1][Q[3]].ViewportSize.X / 2, Q[1][Q[3]].ViewportSize.Y / 2)
            elseif p ~= "\80C" then
                if f.State._mouseMoveAvailable then
                    T = i:GetMouseLocation()
                else
                    T = Vector2.new(Q[1][Q[3]].ViewportSize.X / 2, Q[1][Q[3]].ViewportSize.Y / 2)
                end
            else
                T = i:GetMouseLocation()
            end
            l[1][l[3]] = T
            g[1][g[3]] = b
            return T
        end
    end,
    v9 = function(b)
        local i = b[0]
        local l = b[1]
        return function()
            if i[1][i[3]] then
                return l.State._silentSelfRay == true
            end
            return checkcaller()
        end
    end,
    O0 = function(b) end,
    Np = coroutine.wrap,
    G = function(b)
        local i = b[1]
        local l = b[0]
        return function(b)
            for f, f in ipairs(i) do
                local i = b:FindFirstChild(f)
                if i then
                    if i:IsA("\u{053}tr\105\u{06E}\103V\97\x6C\u{75}\z \101") and i.Value ~= "" then
                        return { id = i.Value, name = i.Value, color = l(i.Value) }
                    elseif i:IsA("I\110t\x56a\x6C\117e") or i:IsA("\u{004E}um\98\101rValue") then
                        local b = tostring(i.Value)
                        return { id = i.Value, name = f .. "\32" .. b, color = l(b) }
                    elseif i:IsA("\x4Fb\u{06A}\101\99tV\97l\x75e") and i.Value then
                        local b = i.Value.Name or tostring(i.Value)
                        return { id = i.Value, name = b, color = l(b) }
                    elseif i:IsA("\x42o\z olVa\108ue") then
                        local b = i.Value and f or "Not\32" .. f
                        return { id = i.Value, name = b, color = l(b) }
                    end
                end
            end
            return nil
        end
    end,
    yZ = function(b, i, l, f, Q)
        (i)[19] = l.readf64
        if not f[8908] then
            Q = (120 + (((b.YU(f[9078] + b.mp[8] + f[28324] + b.mp[7], b.mp[5])) < b.mp[6] and Q or b.mp[7]) - Q))
            f[8908] = Q
        else
            Q = f[8908]
        end
        return Q
    end,
    FZ = function(b, i, l)
        i = (
            -2991151384
            + (
                (b.cU((b.YU(b.mp[6] + l[29150] - b.mp[6], b.mp[4], l[8908])), l[27059])) + b.mp[6] >= l[17501]
                    and b.mp[2]
                or l[29150]
            )
        )
        l[7360] = i
        return i
    end,
    s9 = function(b)
        local i = b[6]
        local l = b[1]
        local f = b[0]
        local Q = b[2]
        local g = b[5]
        local p = b[4]
        local z = b[3]
        return function(b)
            if not b or b == p then
                return false
            end
            if not l.IsAliveUniversal(b) then
                return false
            end
            if g.IsFriend(b) then
                return false
            end
            local g = Q.GetAimPart(b)
            if not g then
                return false
            end
            if Q.IsRespawnGraced(f.Get(b)) then
                return false
            end
            if Q.Config.TeamCheck and l.IsSameTeam(b) then
                return false
            end
            if Q.Config.ForcefieldCheck and l.HasForceField(b) then
                return false
            end
            if Q.Config.WallCheck then
                local l = f.Get(p)
                if l then
                    local l = z[1][z[3]].CFrame.Position
                    local p = g.Position - l
                    local g = Q.GuardedRaycast(l, p, i)
                    local i = f.Get(b)
                    if g and i and not g.Instance:IsDescendantOf(i) then
                        return false
                    end
                end
            end
            return true
        end
    end,
    Z = function()
        return function(b, i, l, f)
            if math.abs(b - i) < 0.01 then
                return i
            end
            return b + (i - b) * math.min(l * (f or 8), 1)
        end
    end,
    cU = bit32.rrotate,
    h0 = function(b, b, i, l)
        l = 84
        i = #b[26]
        return l, i
    end,
    M = function(b)
        local i = b[3]
        local l = b[2]
        local f = b[0]
        local Q = b[1]
        local g = b[4]
        return function(b)
            if not b:IsA("Mod\101\108") then
                return
            end
            local p = b:FindFirstChildOfClass("Hu\109\97\110o\zid")
            if not p then
                return
            end
            if i[1][i[3]] and b.Name == l[1][l[3]] then
                NPCDetection._cacheTime = 0
                return
            end
            if not i[1][i[3]] and not b:FindFirstChild("\u{0048}u\z manoi\u{064}R\x6F\111\u{074}Pa\114t") then
                g[1][g[3]] = 0
            end
            local i = b.Name
            for b, b in ipairs(Q:GetPlayers()) do
                if b.Name == i then
                    local i = f._cache[b]
                    if i then
                        if i.char then
                            f._resolvedSet[i.char] = nil
                        end
                        f._cache[b] = nil
                    end
                    f.Get(b)
                    break
                end
            end
        end
    end,
    Vp = "re\z\97du32",
    yp = function(b)
        local i = b[1]
        local l = b[0]
        return function()
            if not l.Config.Enabled then
                l._disconnectUpdateLoop()
                return
            end
            local b = os.clock()
            if b - i[1][i[3]] < 0.02 then
                return
            end
            i[1][i[3]] = b
            l.UpdateRadar()
        end
    end,
    Y = function(b)
        local i = b[0]
        local l = b[1]
        return function()
            local b = l.BuildWallCheckFilter()
            if b ~= i[1][i[3]] then
                l.SharedVisRayParams.FilterDescendantsInstances = b
                i[1][i[3]] = b
            end
        end
    end,
    Z9 = function(b)
        local i = b[0]
        local l = b[2]
        local f = b[4]
        local Q = b[6]
        local g = b[5]
        local p = b[3]
        local z = b[1]
        return function()
            if not i.Config.Enabled then
                return
            end
            if not i.Objects.MainFrame then
                return
            end
            i.Objects.MainFrame.Position = i.GetRadarPosition()
            i.Objects.MainFrame.Size = UDim2.new(0, i.Config.Size, 0, i.Config.Size)
            table.clear(z)
            local b = i.Config.DotSize
            local T = b / 2
            local I = i.Config.UseTeamColors
            local x = i.Config.ShowNames
            local e = i.Config.PlayerColor
            local X = i.Config.TeamColor
            for D, D in ipairs(g:GetPlayers()) do
                if D ~= p then
                    z[D] = true
                    local g = f.Get(D)
                    if g then
                        local f = g:FindFirstChild("Hu\109an\111\z i\zdR\z oo\z \u{074}Par\116")
                            or g:FindFirstChild("\zRoo\z t")
                        local p = g:FindFirstChildOfClass("Hum\u{61}\x6Eo\u{069}d")
                        if f and p and p.Health > 0 then
                            local g = i.GetOrCreatePlayerDot(D)
                            if g then
                                local p = i.WorldToRadar(f.Position)
                                if p then
                                    g.Container.Position = UDim2.new(0, p.X - T, 0, p.Y - T)
                                    g.Container.Size = UDim2.new(0, b, 0, b)
                                    if not g._visible then
                                        g.Container.Visible = true
                                        g._visible = true
                                    end
                                    if l.IsFriend(D) and l.Config.IgnoreFromESP then
                                        if g._visible then
                                            g.Container.Visible = false
                                            g._visible = false
                                        end
                                        continue
                                    end
                                    local b
                                    if l.IsFriend(D) then
                                        b = l.Config.FriendColor
                                    elseif I then
                                        b = Q.GetTeamColor(D) or (i.IsSameTeam(D) and X or e)
                                    elseif i.IsSameTeam(D) then
                                        b = X
                                    else
                                        b = e
                                    end
                                    if g._lastColor ~= b then
                                        g.Dot.BackgroundColor3 = b
                                        g._lastColor = b
                                    end
                                    g.NameLabel.Visible = x
                                else
                                    if g._visible ~= false then
                                        g.Container.Visible = false
                                        g._visible = false
                                    end
                                end
                            end
                        else
                            local b = i.Objects.PlayerDots[D]
                            if b and b._visible ~= false then
                                b.Container.Visible = false
                                b._visible = false
                            end
                        end
                    else
                        local b = i.Objects.PlayerDots[D]
                        if b and b._visible ~= false then
                            b.Container.Visible = false
                            b._visible = false
                        end
                    end
                end
            end
            local b = {}
            for l in pairs(i.Objects.PlayerDots) do
                if not z[l] then
                    b[#b + 1] = l
                end
            end
            for l, l in ipairs(b) do
                i.RemovePlayerDot(l)
            end
        end
    end,
    X0 = function(b, i, l, f, Q)
        local g, p
        for z = 56, 63, 7 do
            g, p = b:_0(i, f, Q, p, l, z, g)
        end
    end,
    lp = function(b)
        local i = b[2]
        local l = b[0]
        local f = b[3]
        local Q = b[1]
        return function()
            local b = os.clock()
            if not l.Config.Enabled then
                l._disconnectUpdateLoop()
                return
            end
            if b - Q[1][Q[3]] >= 5 then
                Q[1][Q[3]] = b
                pcall(l.CleanLocalPlayerParts)
            end
            if b - i[1][i[3]] < 0.5 then
                return
            end
            i[1][i[3]] = b
            local b, i = pcall(l.UpdateAllHitboxes)
            if not b and f.DebugMode then
                warn("[Qu\u{061}i\x6C\u{020}H\105tb\111x]", i)
            end
        end
    end,
    Y9 = function(b)
        local i = b[3]
        local l = b[5]
        local f = b[0]
        local Q = b[2]
        local g = b[1]
        local p = b[4]
        return function(b)
            if not b then
                return
            end
            if b == Q then
                return
            end
            if b.UserId == Q.UserId then
                return
            end
            if b.Name == Q.Name then
                return
            end
            if p.NPCOnly then
                return
            end
            local z = f.Get(b)
            if not z then
                return
            end
            local T = f.Get(Q)
            if T then
                if z == T then
                    return
                end
                if z.Name == T.Name then
                    return
                end
            end
            local f = z:FindFirstChildOfClass("\zH\z u\109\u{61}noi\u{64}")
            if not f or f.Health <= 0 then
                g.ResetHitbox(b)
                return
            end
            if l.IsFriend(b) then
                g.ResetHitbox(b)
                return
            end
            if g.Config.TeamCheck and i.IsSameTeam(b) then
                g.ResetHitbox(b)
                return
            end
            local b = g.GetTargetParts(z)
            local i = g._currentExpandSize or Vector3.new(g.Config.Size, g.Config.Size, g.Config.Size)
            for l, l in pairs(b) do
                if g.IsOwnedByLocalPlayer(l) then
                    if p.DebugMode then
                        warn(
                            "[\u{048}\105\z \116\x62\u{6F}\120\z  Module]\32\x42\x4C\x4F\67\z  KE\x44\58 \65\116\116\z  \101\zm\112ted\32to \u{006D}od\105\u{66}\121\x20\z \76\u{06F}c\zalPla\u{0079}\101r p\z ar\u{74}:",
                            l:GetFullName()
                        )
                    end
                    continue
                end
                g.SaveOriginalSize(l)
                pcall(g._applyExpand, l, i)
                if l.Name == "He\97d" then
                    for b, b in ipairs(l:GetChildren()) do
                        if b:IsA("\68eca\x6C") or b:IsA("T\101x\116\117\114e") then
                            b.Transparency = 1
                        end
                    end
                end
                if not g._collisionConns then
                    g._collisionConns = setmetatable({}, { __mode = "\u{006B}" })
                end
                if not g._collisionConns[l] then
                    g._collisionConns[l] = l:GetPropertyChangedSignal("\u{043}\u{61}nCollid\x65"):Connect(function()
                        if g.Config.Enabled and g.OriginalSizes[l] then
                            l.CanCollide = false
                        end
                    end)
                end
                if g.Config.ShowHitbox then
                    g.CreateVisualization(l)
                    g.UpdateVisualization(l)
                else
                    g.RemoveVisualization(l)
                end
            end
        end
    end,
    H = function(b)
        local i = b[1]
        local l = b[0]
        return function(b)
            if not b then
                return nil
            end
            local f = i.CharDataCache[b]
            if f then
                if f.character and f.character.Parent and f.humanoid and f.rootPart and f.rootPart.Parent then
                    local Q = f.humanoid.Health
                    if Q and Q > 0 then
                        return f
                    end
                end
                i.CharDataCache[b] = nil
            end
            local f = l.GetCharacter(b)
            if not f then
                return nil
            end
            if not f.humanoid or not f.rootPart then
                return nil
            end
            local l = f.humanoid.Health
            if not l or l <= 0 then
                return nil
            end
            i.CharDataCache[b] = f
            return f
        end
    end,
    pZ = function(b, i, l, f, Q)
        Q = nil
        for g = 77, 164, 29 do
            if g > 135.0 then
                f *= 128.0
            else
                if g < 164.0 and g > 106.0 then
                    Q, l = b:CZ(f, Q, l, i)
                    continue
                else
                    if g < 135.0 and g > 77.0 then
                        continue
                    else
                        if not (g < 106.0) then
                        else
                        end
                    end
                end
            end
        end
        return Q, l, f
    end,
    N = function(b)
        local i = b[1]
        local l = b[0]
        local f = b[2]
        return function(b, Q, g)
            local p = g.OOVArrow
            if not p or not i.Config.OOVArrowsEnabled then
                i.HideOOVArrow(g)
                return
            end
            local z = Q.rootPart
            if not z or not z.Parent then
                i.HideOOVArrow(g)
                return
            end
            local T = l.IsFriend(b)
            if T and l.Config.IgnoreFromESP then
                i.HideOOVArrow(g)
                return
            end
            local l = f[1][f[3]].ViewportSize
            local I, x = l.X * 0.5, l.Y * 0.5
            local l = f[1][f[3]]:WorldToViewportPoint(z.Position)
            local f, z = l.X - I, l.Y - x
            if l.Z <= 0 then
                f, z = -f, -z
            end
            local l = math.sqrt(f * f + z * z)
            if l < 0.001 then
                i.HideOOVArrow(g)
                return
            end
            local e, X = f / l, z / l
            local l, f = -X, e
            local z = i.Config.OOVArrowRadius
            local D = i.Config.OOVArrowSize
            local F = D * 0.5
            local B, n = I + e * (z - D), x + X * (z - D)
            local D = Vector2.new(I + e * z, x + X * z)
            local z = Vector2.new(B + l * F, n + f * F)
            local I = Vector2.new(B - l * F, n - f * F)
            local l = g.OOVArrowOutline
            if l then
                l.PointA = D
                l.PointB = z
                l.PointC = I
                l.Visible = true
            end
            p.PointA = D
            p.PointB = z
            p.PointC = I
            p.Color = i.ResolveColor(b, Q, T)
            p.Visible = true
            g._oovVisible = true
        end
    end,
    z9 = function(b)
        local i = b[0]
        return function()
            local b = i.State
            if b.Platform == "Mobile" then
                return true
            end
            return b._silentFireHeld or os.clock() - b._silentLastFireTime < 0.2
        end
    end,
    U = function(b)
        local i = b[0]
        return function(b)
            local l = b or 12
            for b = 1, l do
                local f = math.random(1, 52)
                i[b] = string.sub(
                    "\97\98cd\z\101\102gh\105jk\108m\x6Eopq\114stuvw\u{78}\z y\u{007A}\65B\zCDEFG\x48I\z JK\u{004C}\x4DNO\x50QR\u{053}T\zU\86\u{057}XY\z  \90",
                    f,
                    f
                )
            end
            return table.concat(i, "", 1, l)
        end
    end,
    Yp = function(b)
        local i = b[0]
        return function()
            local b = 736435
            local l = i[16]
            b = b * l
            l = 8271913
            b = b + l
            l = 16777216
            b = b % l
            i[16] = b
        end
    end,
    w9 = function(b)
        local i = b[0]
        local l = b[1]
        return function(b)
            if not b then
                return nil
            end
            local f = i.Get(b)
            if not f then
                return nil
            end
            local b = f:FindFirstChildOfClass("\x48u\109an\x6Fi\u{064}")
            local i = f:FindFirstChild("Hu\x6D\97\u{06E}\111i\100R\u{06F}\111t\80a\114\z \116")
                or f:FindFirstChild("Ro\u{006F}t")
                or f:FindFirstChild("Torso")
                or f:FindFirstChild("\85p\112\101rTo\114s\u{006F}")
                or f:FindFirstChild("\u{004C}\111w\101r\x54\u{6F}\z \114s\u{006F}")
                or f:FindFirstChildWhichIsA("B\97s\u{065}Pa\x72t")
            if not i then
                return nil
            end
            local Q = true
            if b then
                Q = b.Health > 0
            else
                local g = f:FindFirstChild("\72ealth")
                if g and g:IsA("N\117\109b\101\114\x56al\117\101") then
                    Q = g.Value > 0
                else
                    Q = f.Parent == l or f.Parent ~= nil
                end
            end
            if not Q then
                return nil
            end
            return { character = f, humanoid = b, rootPart = i }
        end
    end,
    AZ = function(b, i, l, f)
        if l == 73.0 then
            l = 20
            while -i[37] do
            __qv_tick()
                local Q = 56
                repeat
                __qv_tick()
                    if Q ~= 56.0 then
                        return -2, l, f, i[39]
                    else
                        Q, f = b:ZZ(Q, f, i)
                        continue
                    end
                until false
            end
            return 46849, l, f
        else
            if l ~= 20.0 then
            else
                b:KZ(i)
                return 42092, l, f
            end
        end
        return nil, l, f
    end,
    JZ = function(b, i, l, f)
        if not (f > 6.0) then
            (l)[25] = b.Ip
            return 64277, f
        else
            f = b:RZ(l, i, f)
        end
        return nil, f
    end,
    x9 = function(b)
        local i = b[0]
        local l = b[1]
        return function(b)
            local f, Q = i[1][i[3]]:WorldToViewportPoint(b)
            if not Q then
                return math.huge
            end
            local b = Vector2.new(f.X, f.Y)
            local i = l.GetScreenCenter()
            return (b - i).Magnitude
        end
    end,
    i = function(b)
        local i = b[0]
        return function(b)
            local l, f = i[1][i[3]]:WorldToViewportPoint(b)
            return f, Vector2.new(l.X, l.Y), l.Z
        end
    end,
    B = function(b)
        local i = b[1]
        local l = b[0]
        return function(b)
            for f, f in ipairs(l) do
                local l = b:GetAttribute(f)
                if l ~= nil and l ~= "" then
                    local b = tostring(l)
                    return { id = b, name = b, color = i(b) }
                end
            end
            return nil
        end
    end,
}):d()
