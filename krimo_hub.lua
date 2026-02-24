-- =============================================
--   KRIMO HUB
-- =============================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ProximityPromptService = game:GetService("ProximityPromptService")

local player = Players.LocalPlayer

-- =============================================
--   CLEANUP
-- =============================================
if _G.MergedSemiTPCleanup then pcall(_G.MergedSemiTPCleanup) end
_G.MergedSemiTPCleanup = function()
    if _G.MergedConnections then
        for _, c in ipairs(_G.MergedConnections) do pcall(function() c:Disconnect() end) end
        _G.MergedConnections = {}
    end
    for _, v in ipairs(workspace:GetChildren()) do
        if v.Name:find("ESPBox_") then pcall(function() v:Destroy() end) end
    end
    local pg = player:FindFirstChild("PlayerGui")
    if pg and pg:FindFirstChild("UGC_SemiTP") then
        pg.UGC_SemiTP:Destroy()
    end
end
pcall(_G.MergedSemiTPCleanup)

_G.MergedConnections = {}
_G.MergedSemiTPActive = true

-- =============================================
--   KRIMO HUB COLORS
-- =============================================
local NEON_MAIN   = Color3.fromRGB(80,170,255)
local ACCENT_MAIN = Color3.fromRGB(120,90,255)
local LIGHT_MAIN  = Color3.fromRGB(200,220,255)
local BG_DARK     = Color3.fromRGB(10,12,18)
local BTN_DARK    = Color3.fromRGB(18,22,35)

-- =============================================
--   POSITIONS (UNCHANGED)
-- =============================================
local pos1 = Vector3.new(-352.98,-7,74.30)
local pos2 = Vector3.new(-352.98,-6.49,45.76)
local standing1 = Vector3.new(-336.36,-4.59,99.51)
local standing2 = Vector3.new(-334.81,-4.59,18.90)

local spot1_sequence = {
    CFrame.new(-370.810913,-7.00000334,41.2687263,0.99984771,0,0.0174523517,0,1,0,-0.0174523517,0,0.99984771),
    CFrame.new(-336.355286,-5.10107088,17.2327671,-0.999883354,0,0.0152716246,0,1,0,-0.0152716246,0,-0.999883354)
}
local spot2_sequence = {
    CFrame.new(-354.782867,-7.00000334,92.8209305,-0.999997616,0,-0.00218066527,0,1,0,0.00218066527,0,-0.999997616),
    CFrame.new(-336.942902,-5.10106993,99.3276443,0.999914348,0,0.0130875716,0,1,0,-0.0130875716,0,0.999914348)
}

-- =============================================
--   ESP BOXES (KRIMO STYLE)
-- =============================================
local function createESPBox(pos, text)
    local f = Instance.new("Folder", workspace)
    f.Name = "ESPBox_"..text

    local p = Instance.new("Part", f)
    p.Anchored, p.CanCollide = true, false
    p.Size = Vector3.new(5,0.5,5)
    p.Position = pos
    p.Material = Enum.Material.Neon
    p.Transparency = 0.65
    p.Color = ACCENT_MAIN

    local sb = Instance.new("SelectionBox", p)
    sb.Adornee = p
    sb.LineThickness = 0.04
    sb.Color3 = NEON_MAIN

    local bb = Instance.new("BillboardGui", p)
    bb.Size = UDim2.new(0,160,0,30)
    bb.StudsOffset = Vector3.new(0,2,0)
    bb.AlwaysOnTop = true

    local tl = Instance.new("TextLabel", bb)
    tl.Size = UDim2.fromScale(1,1)
    tl.BackgroundTransparency = 1
    tl.Text = text
    tl.Font = Enum.Font.GothamBold
    tl.TextSize = 14
    tl.TextColor3 = LIGHT_MAIN
end

createESPBox(pos1,"Teleport")
createESPBox(pos2,"Teleport")
createESPBox(standing1,"Standing 1")
createESPBox(standing2,"Standing 2")

-- =============================================
--   GUI
-- =============================================
local sg = Instance.new("ScreenGui", player.PlayerGui)
sg.Name = "UGC_SemiTP"
sg.ResetOnSpawn = false

local main = Instance.new("Frame", sg)
main.Size = UDim2.new(0,280,0,380)
main.Position = UDim2.new(0.5,-140,0.5,-190)
main.BackgroundColor3 = BG_DARK
main.BackgroundTransparency = 0.1
Instance.new("UICorner", main).CornerRadius = UDim.new(0,16)

local stroke = Instance.new("UIStroke", main)
stroke.Color = NEON_MAIN
stroke.Thickness = 2

local title = Instance.new("TextLabel", main)
title.Size = UDim2.new(1,0,0,50)
title.BackgroundTransparency = 1
title.Text = "KRIMO HUB"
title.Font = Enum.Font.GothamBlack
title.TextSize = 18
title.TextColor3 = NEON_MAIN

local divider = Instance.new("Frame", main)
divider.Size = UDim2.new(0.85,0,0,1)
divider.Position = UDim2.new(0.075,0,0,50)
divider.BackgroundColor3 = NEON_MAIN
divider.BackgroundTransparency = 0.4

-- =============================================
--   BUTTON FACTORY
-- =============================================
local function createBtn(y,text)
    local b = Instance.new("TextButton", main)
    b.Size = UDim2.new(0.9,0,0,48)
    b.Position = UDim2.new(0.05,0,0,y)
    b.Text = text
    b.Font = Enum.Font.GothamBold
    b.TextSize = 13
    b.TextColor3 = Color3.fromRGB(240,240,240)
    b.BackgroundColor3 = BTN_DARK
    b.AutoButtonColor = false
    Instance.new("UICorner", b).CornerRadius = UDim.new(0,10)

    local s = Instance.new("UIStroke", b)
    s.Color = Color3.fromRGB(70,90,160)
    s.Thickness = 1.2

    b.MouseEnter:Connect(function()
        TweenService:Create(b,TweenInfo.new(0.15),{BackgroundColor3=ACCENT_MAIN}):Play()
        TweenService:Create(s,TweenInfo.new(0.15),{Color=NEON_MAIN}):Play()
    end)
    b.MouseLeave:Connect(function()
        TweenService:Create(b,TweenInfo.new(0.15),{BackgroundColor3=BTN_DARK}):Play()
        TweenService:Create(s,TweenInfo.new(0.15),{Color=Color3.fromRGB(70,90,160)}):Play()
    end)
    return b
end

local bActivate = createBtn(60,"ACTIVATE")
local bLeft = createBtn(170,"AUTO TP LEFT")
local bRight = createBtn(230,"AUTO TP RIGHT")

-- =============================================
--   FOOTER
-- =============================================
local footer = Instance.new("TextLabel", main)
footer.Size = UDim2.new(1,0,0,30)
footer.Position = UDim2.new(0,0,1,-30)
footer.BackgroundTransparency = 1
footer.Text = "Krimo Hub | by Nei"
footer.Font = Enum.Font.GothamBold
footer.TextSize = 11
footer.TextColor3 = LIGHT_MAIN

-- =============================================
--   DRAG
-- =============================================
local dragging, dragStart, startPos
main.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = i.Position
        startPos = main.Position
    end
end)
UserInputService.InputChanged:Connect(function(i)
    if dragging and i.UserInputType == Enum.UserInputType.MouseMovement then
        local d = i.Position - dragStart
        main.Position = startPos + UDim2.fromOffset(d.X,d.Y)
    end
end)
UserInputService.InputEnded:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
end)