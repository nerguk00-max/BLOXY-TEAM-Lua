-- BLOXY CLAN - SPIN FLINGER

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

repeat wait() until LocalPlayer.Character

local IMG = "https://www.roblox.com/asset-thumbnail/image?assetId=137926120226765&width=420&height=420&format=png"

-- ==================== GUI ====================
local screen = Instance.new("ScreenGui")
screen.Parent = game.CoreGui

local circle = Instance.new("ImageButton")
circle.Size = UDim2.new(0, 65, 0, 65)
circle.Position = UDim2.new(0.05, 0, 0.5, -32)
circle.Image = IMG
circle.BackgroundColor3 = Color3.fromRGB(150, 0, 255)
circle.BorderSizePixel = 2
circle.BorderColor3 = Color3.new(1, 1, 1)
circle.Parent = screen
Instance.new("UICorner", circle).CornerRadius = UDim.new(1, 0)

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 220, 0, 350)
frame.Position = UDim2.new(0.25, 0, 0.08, 0)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
frame.Visible = false
frame.Active = true
frame.Draggable = true
frame.Parent = screen

local bg = Instance.new("ImageLabel")
bg.Size = UDim2.new(1, 0, 1, 0)
bg.Position = UDim2.new(0, 0, 0, 0)
bg.BackgroundTransparency = 1
bg.Image = IMG
bg.ScaleType = Enum.ScaleType.Stretch
bg.ZIndex = 1
bg.Parent = frame

local shade = Instance.new("Frame")
shade.Size = UDim2.new(1, 0, 1, 0)
shade.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
shade.BackgroundTransparency = 0.5
shade.ZIndex = 2
shade.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 30)
title.Text = "BLOXY TEAM BETA"
title.BackgroundColor3 = Color3.fromRGB(150, 0, 255)
title.TextColor3 = Color3.new(1, 1, 1)
title.Font = Enum.Font.SourceSansBold
title.TextSize = 18
title.ZIndex = 3
title.Parent = frame

local hue = 0
spawn(function()
    while title and title.Parent do
        hue = (hue + 0.01) % 1
        title.TextColor3 = Color3.fromHSV(hue, 1, 1)
        wait(0.05)
    end
end)

-- TABS
local tabFrame = Instance.new("Frame")
tabFrame.Size = UDim2.new(1, 0, 0, 28)
tabFrame.Position = UDim2.new(0, 0, 0, 32)
tabFrame.BackgroundTransparency = 1
tabFrame.ZIndex = 3
tabFrame.Parent = frame

local flyPage = Instance.new("Frame")
flyPage.Size = UDim2.new(1, -10, 1, -65)
flyPage.Position = UDim2.new(0, 5, 0, 62)
flyPage.BackgroundTransparency = 1
flyPage.Visible = true
flyPage.ZIndex = 3
flyPage.Parent = frame

local playerPage = Instance.new("Frame")
playerPage.Size = UDim2.new(1, -10, 1, -65)
playerPage.Position = UDim2.new(0, 5, 0, 62)
playerPage.BackgroundTransparency = 1
playerPage.Visible = false
playerPage.ZIndex = 3
playerPage.Parent = frame

local function createTab(text, x)
    local t = Instance.new("TextButton")
    t.Size = UDim2.new(0, 90, 0, 26)
    t.Position = UDim2.new(0, x, 0, 0)
    t.Text = text
    t.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    t.TextColor3 = Color3.new(1, 1, 1)
    t.Font = Enum.Font.SourceSansBold
    t.TextSize = 12
    t.ZIndex = 3
    t.Parent = tabFrame
    return t
end

local tabFly = createTab("FLY", 5)
local tabPlayers = createTab("IGROKI", 100)

local function switchTab(tab, page)
    tabFly.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    tabPlayers.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    tab.BackgroundColor3 = Color3.fromRGB(150, 0, 255)
    flyPage.Visible = false
    playerPage.Visible = false
    page.Visible = true
end

tabFly.MouseButton1Click:Connect(function() switchTab(tabFly, flyPage) end)
tabPlayers.MouseButton1Click:Connect(function() switchTab(tabPlayers, playerPage) end)
tabFly.BackgroundColor3 = Color3.fromRGB(150, 0, 255)

-- ==================== TARGET SYSTEM ====================
local targetPlayer = nil
local targetName = ""
local chasing = false

local function setTarget(name)
    targetName = name
    targetPlayer = Players:FindFirstChild(name)
end

spawn(function()
    while true do
        if targetPlayer and targetPlayer.Character then
            local targetRoot = targetPlayer.Character:FindFirstChild("HumanoidRootPart")
            local myChar = LocalPlayer.Character
            if targetRoot and myChar then
                local myRoot = myChar:FindFirstChild("HumanoidRootPart")
                if myRoot then
                    local dist = (targetRoot.Position - myRoot.Position).Magnitude
                    if dist < 15 then
                        for i = 1, 10 do
                            spawn(function()
                                if targetPlayer.Character then
                                    local root = targetPlayer.Character:FindFirstChild("HumanoidRootPart")
                                    if root then
                                        root.Velocity = Vector3.new(math.random(-3000,3000), math.random(1000,5000), math.random(-3000,3000))
                                    end
                                end
                            end)
                        end
                    end
                end
            end
        end
        wait(0.5)
    end
end)

-- ==================== FLY PAGE ====================
local function fbtn(text, y)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, 0, 0, 28)
    b.Position = UDim2.new(0, 0, 0, y)
    b.Text = text
    b.BackgroundColor3 = Color3.fromRGB(80, 0, 0)
    b.BackgroundTransparency = 0.3
    b.TextColor3 = Color3.new(1, 1, 1)
    b.Font = Enum.Font.SourceSansBold
    b.TextSize = 12
    b.ZIndex = 3
    b.Parent = flyPage
    return b
end

local flyToggleBtn = fbtn("FLY: OFF", 5)
local speedBtn = fbtn("SPEED: OFF", 38)
local espBtn = fbtn("ESP: OFF", 71)
local invisBtn = fbtn("INVIS: OFF", 104)
local spinBtn = fbtn("SPIN FLING: OFF", 137)

local tiktokBtn = Instance.new("TextButton")
tiktokBtn.Size = UDim2.new(1, 0, 0, 25)
tiktokBtn.Position = UDim2.new(0, 0, 0, 240)
tiktokBtn.Text = "@antioder0000"
tiktokBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
tiktokBtn.BackgroundTransparency = 0.3
tiktokBtn.TextColor3 = Color3.fromRGB(255, 100, 150)
tiktokBtn.Font = Enum.Font.SourceSansBold
tiktokBtn.TextSize = 10
tiktokBtn.ZIndex = 3
tiktokBtn.Parent = flyPage

-- ==================== PLAYERS PAGE ====================
local playerList = Instance.new("ScrollingFrame")
playerList.Size = UDim2.new(1, 0, 1, -130)
playerList.Position = UDim2.new(0, 0, 0, 5)
playerList.BackgroundTransparency = 1
playerList.CanvasSize = UDim2.new(0, 0, 0, 0)
playerList.ScrollBarThickness = 5
playerList.ZIndex = 3
playerList.Parent = playerPage

local playerBtns = {}

local function refreshPlayers()
    for _, b in pairs(playerBtns) do b:Destroy() end
    playerBtns = {}
    local y = 0
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then
            local b = Instance.new("TextButton")
            b.Size = UDim2.new(1, -10, 0, 28)
            b.Position = UDim2.new(0, 5, 0, y)
            b.Text = p.Name
            b.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
            b.BackgroundTransparency = 0.3
            b.TextColor3 = Color3.new(1, 1, 1)
            b.Font = Enum.Font.SourceSansBold
            b.TextSize = 12
            b.ZIndex = 3
            b.Parent = playerList
            
            b.MouseButton1Click:Connect(function()
                local target = Players:FindFirstChild(p.Name)
                if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
                    local char = LocalPlayer.Character
                    if char and char:FindFirstChild("HumanoidRootPart") then
                        char.HumanoidRootPart.CFrame = target.Character.HumanoidRootPart.CFrame + Vector3.new(0, 3, 0)
                    end
                end
                setTarget(p.Name)
            end)
            
            table.insert(playerBtns, b)
            y = y + 30
        end
    end
    playerList.CanvasSize = UDim2.new(0, 0, 0, y)
end

local targetBtn = Instance.new("TextButton")
targetBtn.Size = UDim2.new(1, 0, 0, 28)
targetBtn.Position = UDim2.new(0, 0, 1, -120)
targetBtn.Text = "TARGET"
targetBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
targetBtn.BackgroundTransparency = 0.3
targetBtn.TextColor3 = Color3.new(1, 1, 1)
targetBtn.Font = Enum.Font.SourceSansBold
targetBtn.TextSize = 12
targetBtn.ZIndex = 3
targetBtn.Parent = playerPage

targetBtn.MouseButton1Click:Connect(function()
    if targetName ~= "" then setTarget(targetName) end
end)

local chaseBtn = Instance.new("TextButton")
chaseBtn.Size = UDim2.new(1, 0, 0, 28)
chaseBtn.Position = UDim2.new(0, 0, 1, -88)
chaseBtn.Text = "CHASE: OFF"
chaseBtn.BackgroundColor3 = Color3.fromRGB(150, 50, 0)
chaseBtn.BackgroundTransparency = 0.3
chaseBtn.TextColor3 = Color3.new(1, 1, 1)
chaseBtn.Font = Enum.Font.SourceSansBold
chaseBtn.TextSize = 12
chaseBtn.ZIndex = 3
chaseBtn.Parent = playerPage

chaseBtn.MouseButton1Click:Connect(function()
    chasing = not chasing
    if chasing then
        chaseBtn.Text = "CHASE: ON"
        chaseBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
        spawn(function()
            while chasing and targetPlayer do
                if targetPlayer.Character and targetPlayer.Character:FindFirstChild("HumanoidRootPart") then
                    local char = LocalPlayer.Character
                    if char and char:FindFirstChild("HumanoidRootPart") then
                        char.HumanoidRootPart.CFrame = targetPlayer.Character.HumanoidRootPart.CFrame + Vector3.new(0, 5, 0)
                    end
                end
                wait(0.2)
            end
        end)
    else
        chaseBtn.Text = "CHASE: OFF"
        chaseBtn.BackgroundColor3 = Color3.fromRGB(150, 50, 0)
    end
end)

local refreshBtn = Instance.new("TextButton")
refreshBtn.Size = UDim2.new(1, 0, 0, 28)
refreshBtn.Position = UDim2.new(0, 0, 1, -55)
refreshBtn.Text = "REFRESH"
refreshBtn.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
refreshBtn.BackgroundTransparency = 0.3
refreshBtn.TextColor3 = Color3.new(1, 1, 1)
refreshBtn.Font = Enum.Font.SourceSansBold
refreshBtn.TextSize = 12
refreshBtn.ZIndex = 3
refreshBtn.Parent = playerPage
refreshBtn.MouseButton1Click:Connect(refreshPlayers)

-- ==================== FLY BUTTONS ====================
local btnUp = Instance.new("TextButton")
btnUp.Size = UDim2.new(0, 90, 0, 55)
btnUp.Position = UDim2.new(0.03, 0, 0.78, 0)
btnUp.Text = "/\\"
btnUp.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
btnUp.BackgroundTransparency = 0.4
btnUp.TextColor3 = Color3.new(1, 1, 1)
btnUp.Font = Enum.Font.SourceSansBold
btnUp.TextSize = 28
btnUp.Visible = false
btnUp.ZIndex = 20
btnUp.Parent = screen
Instance.new("UICorner", btnUp).CornerRadius = UDim.new(0.5, 0)

local btnDown = Instance.new("TextButton")
btnDown.Size = UDim2.new(0, 90, 0, 55)
btnDown.Position = UDim2.new(0.03, 0, 0.88, 0)
btnDown.Text = "\\/"
btnDown.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
btnDown.BackgroundTransparency = 0.4
btnDown.TextColor3 = Color3.new(1, 1, 1)
btnDown.Font = Enum.Font.SourceSansBold
btnDown.TextSize = 28
btnDown.Visible = false
btnDown.ZIndex = 20
btnDown.Parent = screen
Instance.new("UICorner", btnDown).CornerRadius = UDim.new(0.5, 0)

-- ==================== FLY ====================
local flying = false
local flyBodyGyro, flyBodyVelocity
local forwardPressed = false
local backPressed = false

btnUp.MouseButton1Down:Connect(function() forwardPressed = true end)
btnUp.MouseButton1Up:Connect(function() forwardPressed = false end)
btnUp.MouseLeave:Connect(function() forwardPressed = false end)

btnDown.MouseButton1Down:Connect(function() backPressed = true end)
btnDown.MouseButton1Up:Connect(function() backPressed = false end)
btnDown.MouseLeave:Connect(function() backPressed = false end)

local function startFly()
    flying = true
    flyToggleBtn.Text = "FLY: ON"
    flyToggleBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
    btnUp.Visible = true
    btnDown.Visible = true
    
    local char = LocalPlayer.Character
    local root = char:WaitForChild("HumanoidRootPart")
    local hum = char:WaitForChild("Humanoid")
    hum.PlatformStand = true
    
    flyBodyGyro = Instance.new("BodyGyro")
    flyBodyGyro.MaxTorque = Vector3.new(400000, 400000, 400000)
    flyBodyGyro.P = 30000
    flyBodyGyro.CFrame = root.CFrame
    flyBodyGyro.Parent = root
    
    flyBodyVelocity = Instance.new("BodyVelocity")
    flyBodyVelocity.MaxForce = Vector3.new(400000, 400000, 400000)
    flyBodyVelocity.Velocity = Vector3.new(0, 0, 0)
    flyBodyVelocity.Parent = root
end

local function stopFly()
    flying = false
    forwardPressed = false
    backPressed = false
    flyToggleBtn.Text = "FLY: OFF"
    flyToggleBtn.BackgroundColor3 = Color3.fromRGB(80, 0, 0)
    btnUp.Visible = false
    btnDown.Visible = false
    
    if flyBodyGyro then flyBodyGyro:Destroy(); flyBodyGyro = nil end
    if flyBodyVelocity then flyBodyVelocity:Destroy(); flyBodyVelocity = nil end
    
    local char = LocalPlayer.Character
    if char then
        local hum = char:FindFirstChild("Humanoid")
        if hum then hum.PlatformStand = false end
    end
end

flyToggleBtn.MouseButton1Click:Connect(function()
    if flying then stopFly() else startFly() end
end)

RunService.Heartbeat:Connect(function()
    if not flying then return end
    local char = LocalPlayer.Character
    if not char then return end
    local cam = workspace.CurrentCamera
    if not cam then return end
    
    if flyBodyGyro and flyBodyGyro.Parent then flyBodyGyro.CFrame = cam.CFrame end
    
    if flyBodyVelocity and flyBodyVelocity.Parent then
        if forwardPressed then
            flyBodyVelocity.Velocity = cam.CFrame.LookVector * 70
        elseif backPressed then
            flyBodyVelocity.Velocity = -cam.CFrame.LookVector * 70
        else
            flyBodyVelocity.Velocity = Vector3.new(0, 0, 0)
        end
    end
    
    for _, part in pairs(char:GetDescendants()) do
        if part:IsA("BasePart") then part.CanCollide = false end
    end
end)

-- ==================== SPEED ====================
local speedOn = false
speedBtn.MouseButton1Click:Connect(function()
    speedOn = not speedOn
    local hum = LocalPlayer.Character:FindFirstChild("Humanoid")
    if hum then
        if speedOn then
            hum.WalkSpeed = 100
            speedBtn.Text = "SPEED: ON"
            speedBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
        else
            hum.WalkSpeed = 16
            speedBtn.Text = "SPEED: OFF"
            speedBtn.BackgroundColor3 = Color3.fromRGB(80, 0, 0)
        end
    end
end)

-- ==================== ESP ====================
local espOn = false
local highlights = {}
espBtn.MouseButton1Click:Connect(function()
    espOn = not espOn
    if espOn then
        espBtn.Text = "ESP: ON"
        espBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer then
                local hl = Instance.new("Highlight")
                hl.FillColor = Color3.fromRGB(255, 0, 0)
                hl.OutlineColor = Color3.fromRGB(255, 255, 255)
                hl.FillTransparency = 0.5
                hl.Adornee = p.Character
                hl.Parent = game.CoreGui
                highlights[p] = hl
            end
        end
    else
        espBtn.Text = "ESP: OFF"
        espBtn.BackgroundColor3 = Color3.fromRGB(80, 0, 0)
        for _, hl in pairs(highlights) do hl:Destroy() end
        highlights = {}
    end
end)

-- ==================== INVIS ====================
local invisOn = false
invisBtn.MouseButton1Click:Connect(function()
    invisOn = not invisOn
    if invisOn then
        invisBtn.Text = "INVIS: ON"
        invisBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
        local char = LocalPlayer.Character
        if char then
            for _, part in pairs(char:GetDescendants()) do
                if part:IsA("BasePart") then part.Transparency = 1 end
            end
        end
    else
        invisBtn.Text = "INVIS: OFF"
        invisBtn.BackgroundColor3 = Color3.fromRGB(80, 0, 0)
        local char = LocalPlayer.Character
        if char then
            for _, part in pairs(char:GetDescendants()) do
                if part:IsA("BasePart") then part.Transparency = 0 end
            end
        end
    end
end)

-- ==================== SPIN FLING ====================
local spinOn = false
spinBtn.MouseButton1Click:Connect(function()
    spinOn = not spinOn
    if spinOn then
        spinBtn.Text = "SPIN FLING: ON"
        spinBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
        
        spawn(function()
            while spinOn do
                if targetPlayer and targetPlayer.Character then
                    local root = targetPlayer.Character:FindFirstChild("HumanoidRootPart")
                    if root then
                        for i = 1, 10 do
                            root.CFrame = root.CFrame * CFrame.Angles(0, math.rad(36), 0)
                            wait(0.02)
                        end
                        root.Velocity = Vector3.new(math.random(-5000,5000), 10000, math.random(-5000,5000))
                        root.RotVelocity = Vector3.new(100, 100, 100)
                    end
                end
                wait(0.3)
            end
        end)
    else
        spinBtn.Text = "SPIN FLING: OFF"
        spinBtn.BackgroundColor3 = Color3.fromRGB(80, 0, 0)
    end
end)

-- ==================== OPEN MENU ====================
circle.MouseButton1Click:Connect(function()
    frame.Visible = not frame.Visible
end)

-- ==================== RESPAWN ====================
LocalPlayer.CharacterAdded:Connect(function(c)
    wait(0.5)
    if flying then stopFly(); wait(0.2); startFly() end
    if speedOn then c:WaitForChild("Humanoid").WalkSpeed = 100 end
end)

refreshPlayers()
