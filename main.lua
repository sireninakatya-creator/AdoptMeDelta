Catherine, [28.01.2026 21:33]
-- Miami Fake Trade + Pet Spawner + Ban GUI + NPC (Adopt Me Edition)
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local TeleportService = game:GetService("TeleportService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- GUI Creation
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MiamiHub"
ScreenGui.Parent = PlayerGui
ScreenGui.ResetOnSpawn = false

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 400, 0, 500)
MainFrame.Position = UDim2.new(0.5, -200, 0.5, -250)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
MainFrame.BorderSizePixel = 0
MainFrame.Visible = false
MainFrame.Parent = ScreenGui

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 50)
Title.Position = UDim2.new(0, 0, 0, 0)
Title.BackgroundColor3 = Color3.fromRGB(0, 162, 255)
Title.BorderSizePixel = 0
Title.Text = "MIAMI HUB - ADOPT ME"
Title.TextColor3 = Color3.new(1,1,1)
Title.TextScaled = true
Title.Font = Enum.Font.GothamBold
Title.Parent = MainFrame

-- Toggle Button
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Size = UDim2.new(0, 100, 0, 40)
ToggleBtn.Position = UDim2.new(0, 10, 0, 10)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
ToggleBtn.Text = "OPEN"
ToggleBtn.TextColor3 = Color3.new(1,1,1)
ToggleBtn.TextScaled = true
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.Parent = ScreenGui

-- FAKE TRADE SYSTEM
local TradeFrame = Instance.new("ScrollingFrame")
TradeFrame.Size = UDim2.new(1, -20, 0, 120)
TradeFrame.Position = UDim2.new(0, 10, 0, 70)
TradeFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
TradeFrame.BorderSizePixel = 0
TradeFrame.ScrollBarThickness = 5
TradeFrame.Parent = MainFrame

local function CreateFakeTrade(playerName)
    local TradeBtn = Instance.new("TextButton")
    TradeBtn.Size = UDim2.new(1, -10, 0, 35)
    TradeBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
    TradeBtn.Text = "FAKE TRADE: " .. playerName
    TradeBtn.TextColor3 = Color3.new(1,1,1)
    TradeBtn.TextScaled = true
    TradeBtn.Font = Enum.Font.Gotham
    TradeBtn.Parent = TradeFrame
    
    TradeBtn.MouseButton1Click:Connect(function()
        spawnFakeTrade(playerName)
    end)
end

function spawnFakeTrade(targetName)
    local target = Players:FindFirstChild(targetName)
    if target then
        -- Create fake trade GUI
        local FakeTradeGui = Instance.new("ScreenGui")
        FakeTradeGui.Name = "FakeTrade"
        FakeTradeGui.Parent = target:WaitForChild("PlayerGui")
        
        local TradeWindow = Instance.new("Frame")
        TradeWindow.Size = UDim2.new(0, 600, 0, 400)
        TradeWindow.Position = UDim2.new(0.5, -300, 0.5, -200)
        TradeWindow.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
        TradeWindow.Parent = FakeTradeGui
        
        -- Your pets vs their pets (visual only)
        local YourPetsLabel = Instance.new("TextLabel")
        YourPetsLabel.Size = UDim2.new(0.5, -10, 0.4, 0)
        YourPetsLabel.Position = UDim2.new(0, 10, 0, 10)
        YourPetsLabel.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
        YourPetsLabel.Text = "YOUR PETS\nNeon Dragon\nFrost Dragon\n🦄"
        YourPetsLabel.TextScaled = true
        YourPetsLabel.Parent = TradeWindow
        
        local TheirPetsLabel = Instance.new("TextLabel")
        TheirPetsLabel.Size = UDim2.new(0.5, -10, 0.4, 0)
        TheirPetsLabel.Position = UDim2.new(0.5, 5, 0, 10)
        TheirPetsLabel.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
        TheirPetsLabel.Text = "THEIR PETS\nNormal Dog\n🧸"
        TheirPetsLabel.TextScaled = true
        TheirPetsLabel.Parent = TradeWindow
        
        -- Fake accept buttons
        local AcceptBtn1 = Instance.new("TextButton")
        AcceptBtn1.Size = UDim2.new(0.45, 0, 0, 40)
        AcceptBtn1.

Catherine, [28.01.2026 21:33]
Position = UDim2.new(0.05, 0, 0.6, 0)
        AcceptBtn1.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
        AcceptBtn1.Text = "ACCEPT"
        AcceptBtn1.TextScaled = true
        AcceptBtn1.Parent = TradeWindow
        
        local AcceptBtn2 = Instance.new("TextButton")
        AcceptBtn2.Size = UDim2.new(0.45, 0, 0, 40)
        AcceptBtn2.Position = UDim2.new(0.5, 0, 0.6, 0)
        AcceptBtn2.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
        AcceptBtn2.Text = "ACCEPT"
        AcceptBtn2.TextScaled = true
        AcceptBtn2.Parent = TradeWindow
        
        -- Auto-accept animation
        spawn(function()
            wait(3)
            AcceptBtn1.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
            AcceptBtn2.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
            wait(1)
            -- Fake success
            local SuccessLabel = Instance.new("TextLabel")
            SuccessLabel.Size = UDim2.new(1, 0, 1, 0)
            SuccessLabel.BackgroundTransparency = 1
            SuccessLabel.Text = "TRADE COMPLETED! 🎉"
            SuccessLabel.TextColor3 = Color3.new(1,1,1)
            SuccessLabel.TextScaled = true
            SuccessLabel.Font = Enum.Font.GothamBold
            SuccessLabel.Parent = TradeWindow
            wait(2)
            FakeTradeGui:Destroy()
        end)
    end
end

-- PET SP AWNER
local PetFrame = Instance.new("ScrollingFrame")
PetFrame.Size = UDim2.new(1, -20, 0, 120)
PetFrame.Position = UDim2.new(0, 10, 0, 200)
PetFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
PetFrame.BorderSizePixel = 0
PetFrame.ScrollBarThickness = 5
PetFrame.Parent = MainFrame

local Pets = {"Neon Dragon", "Frost Dragon", "Shadow Dragon", "Griffin", "Unicorn", "King Bee"}

for i, petName in pairs(Pets) do
    local PetBtn = Instance.new("TextButton")
    PetBtn.Size = UDim2.new(1, -10, 0, 35)
    PetBtn.Position = UDim2.new(0, 5, 0, (i-1)*40)
    PetBtn.BackgroundColor3 = Color3.fromRGB(0, 162, 255)
    PetBtn.Text = "SPAWN: " .. petName
    PetBtn.TextColor3 = Color3.new(1,1,1)
    PetBtn.TextScaled = true
    PetBtn.Font = Enum.Font.Gotham
    PetBtn.Parent = PetFrame
    
    PetBtn.MouseButton1Click:Connect(function()
        spawnPet(petName)
    end)
end

function spawnPet(petName)
    local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
    local humanoidRootPart = char:WaitForChild("HumanoidRootPart")
    
    -- Clone real pet model or create fake
    local petModel = Instance.new("Model")
    petModel.Name = petName
    petModel.Parent = workspace
    
    local petPart = Instance.new("Part")
    petPart.Name = "Body"
    petPart.Size = Vector3.new(4, 4, 4)
    petPart.Position = humanoidRootPart.Position + Vector3.new(0, 5, 0)
    petPart.BrickColor = BrickColor.Random()
    petPart.Shape = Enum.PartType.Ball
    petPart.Parent = petModel
    
    local bodyVelocity = Instance.new("BodyVelocity")
    bodyVelocity.MaxForce = Vector3.new(4000, 4000, 4000)
    bodyVelocity.Velocity = Vector3.new(math.random(-10,10), 10, math.random(-10,10))
    bodyVelocity.Parent = petPart
    
    local billboard = Instance.new("BillboardGui")
    billboard.Size = UDim2.new(0, 100, 0, 50)
    billboard.Parent = petPart
    
    local petLabel = Instance.new("TextLabel")
    petLabel.Size = UDim2.new(1, 0, 1, 0)
    petLabel.BackgroundTransparency = 1
    petLabel.Text = petName
    petLabel.TextColor3 = Color3.new(1,1,1)
    petLabel.TextScaled = true
    petLabel.Font = Enum.Font.GothamBold
    petLabel.Parent = billboard
    
    -- Follow player
    local connection
    connection = RunService.Heartbeat:Connect(function()
        if petPart and petPart.Parent then
            petPart.Position = humanoidRootPart.Position + Vector3.new(math.random(-5,5), 3, math.random(-5,5))
        else
            connection:Disconnect()
        end
    end)
end

-- BAN SYSTEM
local BanFrame = Instance.new("Frame")
BanFrame.Size = UDim2.new(1, -20, 0, 150)
BanFrame.Position = UDim2.new(0, 10, 0, 330)
BanFrame.BackgroundColor3 = Color3.fromRGB(60, 20, 20)
BanFrame.BorderSizePixel = 0
BanFrame.

Catherine, [28.01.2026 21:33]
Parent = MainFrame

local BanInput = Instance.new("TextBox")
BanInput.Size = UDim2.new(0.7, 0, 0, 40)
BanInput.Position = UDim2.new(0, 10, 0, 10)
BanInput.BackgroundColor3 = Color3.fromRGB(80, 30, 30)
BanInput.PlaceholderText = "Player name to BAN"
BanInput.TextColor3 = Color3.new(1,1,1)
BanInput.TextScaled = true
BanInput.Parent = BanFrame

local BanButton = Instance.new("TextButton")
BanButton.Size = UDim2.new(0.25, -5, 0, 40)
BanButton.Position = UDim2.new(0.72, 0, 0, 10)
BanButton.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
BanButton.Text = "BAN"
BanButton.TextColor3 = Color3.new(1,1,1)
BanButton.TextScaled = true
BanButton.Parent = BanFrame

BanButton.MouseButton1Click:Connect(function()
    local targetName = BanInput.Text
    local target = Players:FindFirstChild(targetName)
    if target then
        banPlayer(target)
    end
end)

function banPlayer(target)
    -- Fake ban screen
    local BanGui = Instance.new("ScreenGui")
    BanGui.Name = "YOU_ARE_BANNED"
    BanGui.Parent = target:WaitForChild("PlayerGui")
    
    local BanScreen = Instance.new("Frame")
    BanScreen.Size = UDim2.new(1, 0, 1, 0)
    BanScreen.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    BanScreen.Parent = BanGui
    
    local BanText = Instance.new("TextLabel")
    BanText.Size = UDim2.new(1, 0, 1, 0)
    BanText.BackgroundTransparency = 1
    BanText.Text = "🚫 YOU ARE BANNED FROM PRIVATE SERVER 🚫\nReason: Rule violation\nContact admin"
    BanText.TextColor3 = Color3.new(1, 0, 0)
    BanText.TextScaled = true
    BanText.Font = Enum.Font.GothamBold
    BanText.Parent = BanScreen
    
    -- Screen shake + kick effect
    spawn(function()
        for i = 1, 100 do
            BanScreen.Position = UDim2.new(math.random(-1,1)/10, 0, math.random(-1,1)/10, 0)
            wait(0.1)
        end
        -- TeleportService:Teleport(game.PlaceId, target) -- uncomment for real kick
    end)
end

-- NPC SP AWNER
local NPCButton = Instance.new("TextButton")
NPCButton.Size = UDim2.new(1, -20, 0, 40)
NPCButton.Position = UDim2.new(0, 10, 0, 490)
NPCButton.BackgroundColor3 = Color3.fromRGB(255, 165, 0)
NPCButton.Text = "SPAWN 10 NPCs"
NPCButton.TextColor3 = Color3.new(1,1,1)
NPCButton.TextScaled = true
NPCButton.Parent = MainFrame

NPCButton.MouseButton1Click:Connect(function()
    spawnNPCs(10)
end)

function spawnNPCs(count)
    for i = 1, count do
        local npc = Instance.new("Model")
        npc.Name = "NPC_" .. i
        npc.Parent = workspace
        
        local npcHead = Instance.new("Part")
        npcHead.Name = "Head"
        npcHead.Size = Vector3.new(2, 1, 1)
        npcHead.Position = Vector3.new(math.random(-50,50), 10, math.random(-50,50))
        npcHead.BrickColor = BrickColor.new("Bright yellow")
        npcHead.Shape = Enum.PartType.Block
        npcHead.Parent = npc
        
        local npcBody = Instance.new("Part")
        npcBody.Name = "Torso"
        npcBody.Size = Vector3.new(2, 2, 1)
        npcBody.Position = npcHead.Position - Vector3.new(0, 2, 0)
        npcBody.BrickColor = BrickColor.new("Bright blue")
        npcBody.Parent = npc
        
        local humanoid = Instance.new("Humanoid")
        humanoid.Parent = npc
        
        local nameGui = Instance.new("BillboardGui")
        nameGui.Parent = npcHead
        local nameLabel = Instance.new("TextLabel")
        nameLabel.Size = UDim2.new(1,0,1,0)
        nameLabel.BackgroundTransparency = 1
        nameLabel.Text = "NPC " .. i
        nameLabel.TextColor3 = Color3.new(1,1,1)
        nameLabel.Parent = nameGui
        
        -- Random walk
        spawn(function()
            while npc.Parent do
                humanoid:MoveTo(Vector3.new(math.random(-100,100), 5, math.random(-100,100)))
                wait(math.random(3,8))
            end
        end)
    end
end

-- Populate trade list
for _, player in pairs(Players:GetPlayers()) do
    if player ~= LocalPlayer then
        CreateFakeTrade(player.Name)
    end
end

Players.PlayerAdded:Connect(function(player)
    CreateFakeTrade(player.Name)
end)

-- Toggle GUI
local guiVisible = false

Catherine, [28.01.2026 21:33]
ToggleBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
    guiVisible = MainFrame.Visible
end)

UserInputService.InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.Insert then
        MainFrame.Visible = not MainFrame.Visible
    end
end)

-- Corner rounding
local function addCorner(parent, size)
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, size)
    corner.Parent = parent
end

addCorner(MainFrame, 12)
addCorner(Title, 12)
addCorner(ToggleBtn, 8)
addCorner(TradeFrame, 8)
addCorner(PetFrame, 8)
addCorner(BanFrame, 8)

print("MIAMI HUB LOADED! Insert to toggle
