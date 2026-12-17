local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ProximityPromptService = game:GetService("ProximityPromptService")
local UserInputService = game:GetService("UserInputService")
local TeleportService = game:GetService("TeleportService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local StarterPack = game:GetService("StarterPack")
local Lighting = game:GetService("Lighting")
local LP = Players.LocalPlayer
local Cam = workspace.CurrentCamera

local ParentGui = (gethui and gethui()) or LP:WaitForChild("PlayerGui")
if ParentGui:FindFirstChild("IZ_Hub") then
    ParentGui.IZ_Hub:Destroy()
end

local SG = Instance.new("ScreenGui")
SG.Name = "IZ_Hub"
SG.ResetOnSpawn = false
SG.Parent = ParentGui

local function ShowBanner(tag, msg, col)
    if SG:FindFirstChild("IZ_B") then
        SG.IZ_B:Destroy()
    end
    local B = Instance.new("Frame", SG)
    B.Name = "IZ_B"
    B.Size = UDim2.new(0.7, 0, 0, 70)
    B.Position = UDim2.new(0.15, 0, 0.08, 0)
    B.BackgroundColor3 = Color3.fromRGB(15, 15, 22)
    Instance.new("UICorner", B).CornerRadius = UDim.new(0, 10)
    Instance.new("UIStroke", B).Color = col

    local H = Instance.new("TextLabel", B)
    H.Size = UDim2.new(1, -10, 0, 24)
    H.Position = UDim2.new(0, 5, 0, 4)
    H.BackgroundTransparency = 1
    H.Text = tag
    H.TextColor3 = col
    H.Font = Enum.Font.GothamBold
    H.TextSize = 13

    local T = Instance.new("TextLabel", B)
    T.Size = UDim2.new(1, -10, 0, 38)
    T.Position = UDim2.new(0, 5, 0, 28)
    T.BackgroundTransparency = 1
    T.Text = msg
    T.TextColor3 = Color3.new(1, 1, 1)
    T.Font = Enum.Font.GothamSemibold
    T.TextSize = 15
    T.TextWrapped = true

    task.delay(6, function()
        if B and B.Parent then
            B:Destroy()
        end
    end)
end

local KF = Instance.new("Frame", SG)
KF.Size = UDim2.new(0, 290, 0, 160)
KF.Position = UDim2.new(0.5, -145, 0.5, -80)
KF.BackgroundColor3 = Color3.fromRGB(20, 20, 28)
KF.Active = true
KF.Draggable = true
Instance.new("UICorner", KF).CornerRadius = UDim.new(0, 10)

local KT = Instance.new("TextLabel", KF)
KT.Size = UDim2.new(1, 0, 0, 38)
KT.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
KT.Text = "Infinix Zynex - Key System"
KT.TextColor3 = Color3.new(1, 1, 1)
KT.Font = Enum.Font.GothamBold
KT.TextSize = 15
Instance.new("UICorner", KT).CornerRadius = UDim.new(0, 10)

local KB = Instance.new("TextBox", KF)
KB.Size = UDim2.new(0.85, 0, 0, 36)
KB.Position = UDim2.new(0.075, 0, 0.34, 0)
KB.BackgroundColor3 = Color3.fromRGB(35, 35, 48)
KB.PlaceholderText = "Enter Password..."
KB.Text = ""
KB.TextColor3 = Color3.new(1, 1, 1)
KB.Font = Enum.Font.Gotham
KB.TextSize = 14
Instance.new("UICorner", KB).CornerRadius = UDim.new(0, 8)

local SB = Instance.new("TextButton", KF)
SB.Size = UDim2.new(0.6, 0, 0, 34)
SB.Position = UDim2.new(0.2, 0, 0.68, 0)
SB.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
SB.Text = "Unlock Hub"
SB.TextColor3 = Color3.new(1, 1, 1)
SB.Font = Enum.Font.GothamBold
SB.TextSize = 14
Instance.new("UICorner", SB).CornerRadius = UDim.new(0, 8)

local MF = Instance.new("Frame", SG)
MF.Size = UDim2.new(0, 360, 0, 270)
MF.Position = UDim2.new(0.5, -180, 0.5, -135)
MF.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
MF.Visible = false
MF.Active = true
MF.Draggable = true
Instance.new("UICorner", MF).CornerRadius = UDim.new(0, 10)

local TB = Instance.new("Frame", MF)
TB.Size = UDim2.new(1, 0, 0, 36)
TB.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
Instance.new("UICorner", TB).CornerRadius = UDim.new(0, 10)

local TL = Instance.new("TextLabel", TB)
TL.Size = UDim2.new(0.75, 0, 1, 0)
TL.Position = UDim2.new(0.04, 0, 0, 0)
TL.BackgroundTransparency = 1
TL.Text = "Infinix Zynex | Steal an Egg"
TL.TextColor3 = Color3.new(1, 1, 1)
TL.Font = Enum.Font.GothamBold
TL.TextSize = 14
TL.TextXAlignment = Enum.TextXAlignment.Left

local MB = Instance.new("TextButton", TB)
MB.Size = UDim2.new(0, 32, 0, 26)
MB.Position = UDim2.new(1, -38, 0, 5)
MB.BackgroundColor3 = Color3.fromRGB(235, 60, 60)
MB.Text = "-"
MB.TextColor3 = Color3.new(1, 1, 1)
MB.Font = Enum.Font.GothamBold
MB.TextSize = 16
Instance.new("UICorner", MB).CornerRadius = UDim.new(0, 6)

local LogoBtn = Instance.new("TextButton", SG)
LogoBtn.Name = "IZ_FloatingLogo"
LogoBtn.Size = UDim2.new(0, 54, 0, 54)
LogoBtn.Position = UDim2.new(0.04, 0, 0.22, 0)
LogoBtn.BackgroundColor3 = Color3.fromRGB(15, 18, 28)
LogoBtn.Text = "IZ"
LogoBtn.TextColor3 = Color3.fromRGB(0, 200, 255)
LogoBtn.Font = Enum.Font.GothamBlack
LogoBtn.TextSize = 20
LogoBtn.Visible = false
LogoBtn.Active = true
LogoBtn.Draggable = true
Instance.new("UICorner", LogoBtn).CornerRadius = UDim.new(1, 0)

local LogoStroke = Instance.new("UIStroke", LogoBtn)
LogoStroke.Color = Color3.fromRGB(0, 180, 255)
LogoStroke.Thickness = 2.5

local SubBadge = Instance.new("TextLabel", LogoBtn)
SubBadge.Size = UDim2.new(1, 0, 0, 12)
SubBadge.Position = UDim2.new(0, 0, 0.72, 0)
SubBadge.BackgroundTransparency = 1
SubBadge.Text = "ZYNEX"
SubBadge.TextColor3 = Color3.new(1, 1, 1)
SubBadge.Font = Enum.Font.GothamBold
SubBadge.TextSize = 7

MB.MouseButton1Click:Connect(function()
    MF.Visible = false
    LogoBtn.Visible = true
end)

LogoBtn.MouseButton1Click:Connect(function()
    MF.Visible = true
    LogoBtn.Visible = false
end)

local TabBar = Instance.new("Frame", MF)
TabBar.Size = UDim2.new(1, -16, 0, 30)
TabBar.Position = UDim2.new(0, 8, 0, 42)
TabBar.BackgroundTransparency = 1

local function MakeTab(name, pos)
    local b = Instance.new("TextButton", TabBar)
    b.Size = UDim2.new(0.235, 0, 1, 0)
    b.Position = UDim2.new(pos, 0, 0, 0)
    b.BackgroundColor3 = Color3.fromRGB(32, 32, 44)
    b.Text = name
    b.TextColor3 = Color3.new(1, 1, 1)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 12
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
    return b
end

local T1 = MakeTab("Main", 0)
local T2 = MakeTab("Troll", 0.255)
local T3 = MakeTab("Customize", 0.51)
local T4 = MakeTab("Admin", 0.765)

local function MakePage()
    local s = Instance.new("ScrollingFrame", MF)
    s.Size = UDim2.new(1, -16, 1, -82)
    s.Position = UDim2.new(0, 8, 0, 76)
    s.BackgroundTransparency = 1
    s.CanvasSize = UDim2.new(0, 0, 6.2, 0)
    s.ScrollBarThickness = 4
    s.Visible = false
    Instance.new("UIListLayout", s).Padding = UDim.new(0, 6)
    return s
end

local P1 = MakePage()
local P2 = MakePage()
local P3 = MakePage()
local P4 = MakePage()
P1.Visible = true

local function ShowP(p)
    P1.Visible = false
    P2.Visible = false
    P3.Visible = false
    P4.Visible = false
    p.Visible = true
end

T1.MouseButton1Click:Connect(function() ShowP(P1) end)
T2.MouseButton1Click:Connect(function() ShowP(P2) end)
T3.MouseButton1Click:Connect(function() ShowP(P3) end)
T4.MouseButton1Click:Connect(function() ShowP(P4) end)

local function Btn(par, txt, cb)
    local b = Instance.new("TextButton", par)
    b.Size = UDim2.new(0.96, 0, 0, 33)
    b.BackgroundColor3 = Color3.fromRGB(35, 35, 48)
    b.Text = txt
    b.TextColor3 = Color3.new(1, 1, 1)
    b.Font = Enum.Font.GothamSemibold
    b.TextSize = 12
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
    b.MouseButton1Click:Connect(function() cb(b) end)
    return b
end

local SavedBase = nil
local LastBiome = CFrame.new(0, 50, 1500)
local Speed = 50
local LockSpd = false
local Noclip = false
local Fly = false
local AntiHit = false
local God = false
local AutoHatch = false
local SkipTimer = false
local Treadmill = false
local InstSteal = false
local SlapFling = false
local InfJump = false
local Spin = false
local Invis = false
local FreeCam = false
local BringBusy = false
local FCPart = nil
local FakeClone = nil
local TgtPlr = nil
local PlrIdx = 0
local MultOn = false
local MultVal = 2

UserInputService.JumpRequest:Connect(function()
    if InfJump and LP.Character then
        local h = LP.Character:FindFirstChildOfClass("Humanoid")
        if h then
            h:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end)

ProximityPromptService.PromptButtonHoldBegan:Connect(function(pr)
    if InstSteal or SkipTimer then
        fireproximityprompt(pr)
        if InstSteal and SavedBase and LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") then
            task.wait(0.15)
            LP.Character.HumanoidRootPart.CFrame = SavedBase
        end
    end
end)

task.spawn(function()
    while task.wait(0.05) do
        if SlapFling and LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") then
            local my = LP.Character.HumanoidRootPart
            for _, p in pairs(Players:GetPlayers()) do
                if p ~= LP and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                    local th = p.Character.HumanoidRootPart
                    if (my.Position - th.Position).Magnitude <= 9 then
                        local dir = (LastBiome.Position - my.Position).Unit
                        local ov = my.Velocity
                        my.Velocity = (dir * 850) + Vector3.new(0, 350, 0)
                        RunService.RenderStepped:Wait()
                        my.Velocity = ov
                        th.CFrame = LastBiome
                    end
                end
            end
        end
    end
end)

RunService.RenderStepped:Connect(function()
    local c = LP.Character
    local h = c and c:FindFirstChildOfClass("Humanoid")
    if not h then
        return
    end
    if FreeCam and FCPart then
        local md = h.MoveDirection
        if md.Magnitude > 0 then
            local cf = Cam.CFrame
            local f = Vector3.new(cf.LookVector.X, 0, cf.LookVector.Z).Unit
            local r = Vector3.new(cf.RightVector.X, 0, cf.RightVector.Z).Unit
            FCPart.CFrame = FCPart.CFrame + (cf.LookVector * md:Dot(f) * 1.8) + (cf.RightVector * md:Dot(r) * 1.8)
        end
        return
    end
    if MultOn and TgtPlr and TgtPlr.Parent == Players then
        local th = TgtPlr.Character and TgtPlr.Character:FindFirstChildOfClass("Humanoid")
        local base = (th and th.WalkSpeed > 0) and th.WalkSpeed or 16
        h.WalkSpeed = base * MultVal
        Speed = h.WalkSpeed
    elseif LockSpd then
        h.WalkSpeed = Speed
    end
end)

RunService.Stepped:Connect(function()
    local c = LP.Character
    if not c then
        return
    end
    local h = c:FindFirstChildOfClass("Humanoid")
    local hrp = c:FindFirstChild("HumanoidRootPart")
    if Noclip then
        for _, p in pairs(c:GetDescendants()) do
            if p:IsA("BasePart") then
                p.CanCollide = false
            end
        end
    end
    if AntiHit and h then
        h:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
        h:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
        if hrp then
            hrp.AssemblyAngularVelocity = Vector3.zero
        end
    end
    if God and h then
        h.MaxHealth = math.huge
        h.Health = math.huge
    end
    if Spin and hrp then
        hrp.CFrame = hrp.CFrame * CFrame.Angles(0, math.rad(45), 0)
    end
end)

Btn(P1, "1. Save Base Position", function(b)
    if LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") then
        SavedBase = LP.Character.HumanoidRootPart.CFrame
        b.Text = "Base Saved!"
    end
end)

Btn(P1, "2. Instant Steal (Grab + Base TP): OFF", function(b)
    if not SavedBase then
        b.Text = "First Save Base Above!"
        return
    end
    InstSteal = not InstSteal
    b.Text = "2. Instant Steal: " .. (InstSteal and "ON" or "OFF")
end)

Btn(P1, "Teleport to Saved Base", function()
    if SavedBase and LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") then
        LP.Character.HumanoidRootPart.CFrame = SavedBase
    end
end)

Btn(P1, "Auto Hatch Eggs: OFF", function(b)
    AutoHatch = not AutoHatch
    b.Text = "Auto Hatch Eggs: " .. (AutoHatch and "ON" or "OFF")
    task.spawn(function()
        while AutoHatch do
            for _, v in pairs(workspace:GetDescendants()) do
                if v:IsA("ProximityPrompt") and v.Enabled then
                    local a = (v.ActionText .. " " .. v.ObjectText):lower()
                    if string.find(a, "hatch") or string.find(a, "open") or string.find(a, "egg") then
                        v.HoldDuration = 0
                        fireproximityprompt(v)
                    end
                end
            end
            task.wait(0.25)
        end
    end)
end)

Btn(P1, "Skip Egg Timer: OFF", function(b)
    SkipTimer = not SkipTimer
    b.Text = "Skip Egg Timer: " .. (SkipTimer and "ON" or "OFF")
    task.spawn(function()
        while SkipTimer do
            for _, v in pairs(workspace:GetDescendants()) do
                if v:IsA("ProximityPrompt") then
                    v.HoldDuration = 0
                elseif (v:IsA("NumberValue") or v:IsA("IntValue")) then
                    local n = v.Name:lower()
                    if (string.find(n, "hatch") or string.find(n, "egg") or string.find(n, "timer")) and v.Value > 0 then
                        v.Value = 0
                    end
                end
            end
            task.wait(0.3)
        end
    end)
end)

Btn(P1, "Bring All Eggs & Pets (10s No Sell)", function(b)
    if BringBusy or not LP.Character or not LP.Character:FindFirstChild("HumanoidRootPart") then
        return
    end
    BringBusy = true
    local data = {}
    for _, o in pairs(workspace:GetDescendants()) do
        if not o:IsDescendantOf(LP.Character) then
            local n = o.Name:lower()
            if (string.find(n, "egg") or string.find(n, "pet") or string.find(n, "brainrot")) and o:IsA("BasePart") and o.Size.Magnitude < 35 then
                table.insert(data, {p = o, cf = o.CFrame, col = o.CanCollide})
            end
        end
    end
    task.spawn(function()
        local t0 = tick()
        while tick() - t0 < 10 do
            b.Text = "Eggs/Pets (" .. math.ceil(10 - (tick() - t0)) .. "s)..."
            local c = LP.Character.HumanoidRootPart.Position
            for i, e in ipairs(data) do
                local ang = (i / math.max(#data, 1)) * 6.28 + tick() * 2
                if e.p and e.p.Parent then
                    e.p.CanCollide = false
                    e.p.CFrame = CFrame.new(c + Vector3.new(math.cos(ang) * 8, 2, math.sin(ang) * 8))
                end
            end
            RunService.RenderStepped:Wait()
        end
        for _, e in ipairs(data) do
            if e.p and e.p.Parent then
                e.p.CFrame = e.cf
                e.p.CanCollide = e.col
            end
        end
        b.Text = "Bring All Eggs & Pets (10s No Sell)"
        BringBusy = false
    end)
end)

Btn(P1, "Get All Game Bats / Tools", function(b)
    local bp = LP:FindFirstChildOfClass("Backpack")
    local cnt = 0
    for _, loc in ipairs({ReplicatedStorage, StarterPack, Lighting, workspace}) do
        for _, it in pairs(loc:GetDescendants()) do
            if it:IsA("Tool") and bp and not bp:FindFirstChild(it.Name) then
                local ok, cl = pcall(function()
                    return it:Clone()
                end)
                if ok and cl then
                    cl.Parent = bp
                    cnt = cnt + 1
                end
            end
        end
    end
    b.Text = cnt > 0 and ("Added " .. cnt .. " Bats!") or "No Extra Tools Found!"
end)

Btn(P1, "Invisible Toggle: OFF", function(b)
    Invis = not Invis
    b.Text = "Invisible Toggle: " .. (Invis and "ON" or "OFF")
    if LP.Character then
        for _, v in pairs(LP.Character:GetDescendants()) do
            if v:IsA("BasePart") and v.Name ~= "HumanoidRootPart" then
                v.Transparency = Invis and 1 or 0
            elseif v:IsA("Decal") then
                v.Transparency = Invis and 1 or 0
            end
        end
    end
end)

Btn(P1, "Free Cam: OFF", function(b)
    FreeCam = not FreeCam
    b.Text = "Free Cam: " .. (FreeCam and "ON" or "OFF")
    local hrp = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
    local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
    if FreeCam and hrp then
        hrp.Anchored = true
        FCPart = Instance.new("Part", workspace)
        FCPart.Size = Vector3.new(1, 1, 1)
        FCPart.Transparency = 1
        FCPart.Anchored = true
        FCPart.CanCollide = false
        FCPart.CFrame = hrp.CFrame + Vector3.new(0, 3, 0)
        Cam.CameraSubject = FCPart
    else
        if hrp then
            hrp.Anchored = false
        end
        if FCPart then
            FCPart:Destroy()
            FCPart = nil
        end
        if hum then
            Cam.CameraSubject = hum
        end
    end
end)

Btn(P1, "Anti-Hit: OFF", function(b)
    AntiHit = not AntiHit
    b.Text = "Anti-Hit: " .. (AntiHit and "ON" or "OFF")
end)

Btn(P1, "NoClip: OFF", function(b)
    Noclip = not Noclip
    b.Text = "NoClip: " .. (Noclip and "ON" or "OFF")
end)

Btn(P1, "Fly Toggle: OFF", function(b)
    Fly = not Fly
    b.Text = "Fly Toggle: " .. (Fly and "ON" or "OFF")
    local hrp = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
    if Fly and hrp then
        local bv = Instance.new("BodyVelocity", hrp)
        bv.Name = "IZ_Fly"
        bv.MaxForce = Vector3.new(9e9, 9e9, 9e9)
        task.spawn(function()
            while Fly and hrp:FindFirstChild("IZ_Fly") do
                local hum = LP.Character:FindFirstChildOfClass("Humanoid")
                bv.Velocity = (hum.MoveDirection * Speed) + Vector3.new(0, 2, 0)
                task.wait()
            end
            if hrp:FindFirstChild("IZ_Fly") then
                hrp.IZ_Fly:Destroy()
            end
        end)
    end
end)

Btn(P1, "God Mode: OFF", function(b)
    God = not God
    b.Text = "God Mode: " .. (God and "ON" or "OFF")
end)

Btn(P1, "Auto Treadmill: OFF", function(b)
    Treadmill = not Treadmill
    b.Text = "Auto Treadmill: " .. (Treadmill and "ON" or "OFF")
    task.spawn(function()
        while Treadmill do
            local h = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
            if h then
                h:Move(Vector3.new(0, 0, -1), true)
            end
            task.wait(0.1)
        end
    end)
end)

Btn(P2, "Spawn Fake Player Clone", function(b)
    local c = LP.Character
    if c then
        if FakeClone then
            FakeClone:Destroy()
        end
        c.Archivable = true
        FakeClone = c:Clone()
        FakeClone.Parent = workspace
        for _, v in pairs(FakeClone:GetDescendants()) do
            if v:IsA("BasePart") then
                v.Anchored = true
            end
        end
        b.Text = "Fake Player Spawned!"
    end
end)

Btn(P2, "Save Last Biome Pos", function(b)
    if LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") then
        LastBiome = LP.Character.HumanoidRootPart.CFrame
        b.Text = "Last Biome Saved!"
    end
end)

Btn(P2, "Slap Fling to Last Biome: OFF", function(b)
    SlapFling = not SlapFling
    b.Text = "Slap Fling: " .. (SlapFling and "ON" or "OFF")
end)

Btn(P2, "Void Trap Others (Local)", function()
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LP and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
            p.Character.HumanoidRootPart.CFrame = CFrame.new(0, -500, 0)
        end
    end
end)

Btn(P2, "Freeze Others (Local)", function()
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LP and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
            p.Character.HumanoidRootPart.Anchored = true
        end
    end
end)

Btn(P2, "Kill Others (Local)", function()
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LP and p.Character and p.Character:FindFirstChildOfClass("Humanoid") then
            p.Character:FindFirstChildOfClass("Humanoid").Health = 0
        end
    end
end)

local SpdBox = Instance.new("TextBox", 
