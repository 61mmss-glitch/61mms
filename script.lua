local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local MyHumanoid = Character:WaitForChild("Humanoid")
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- Clean up any existing instances
if PlayerGui:FindFirstChild("HitboxDupeSystemGui") then
    PlayerGui:FindFirstChild("HitboxDupeSystemGui"):Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "HitboxDupeSystemGui"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = PlayerGui

local ToggleGUIButton = Instance.new("TextButton")
ToggleGUIButton.Size = UDim2.new(0, 30, 0, 20)
ToggleGUIButton.Position = UDim2.new(0.01, 0.025, 0.02, 0)
ToggleGUIButton.AnchorPoint = Vector2.new(0.5, 0.5)
ToggleGUIButton.Text = "Show GUI"
ToggleGUIButton.BackgroundTransparency = 1
ToggleGUIButton.TextTransparency = 1
ToggleGUIButton.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
ToggleGUIButton.TextColor3 = Color3.new(1, 1, 1)
ToggleGUIButton.Parent = ScreenGui

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 220, 0, 635)
MainFrame.Position = UDim2.new(0.5, -110, 0.1, 0)
MainFrame.AnchorPoint = Vector2.new(0.5, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
MainFrame.Visible = false
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local HitboxToggle = Instance.new("TextButton")
HitboxToggle.Size = UDim2.new(0, 200, 0, 25)
HitboxToggle.Position = UDim2.new(0, 10, 0, 10)
HitboxToggle.Text = "Hitbox Dupe: Enabled"
HitboxToggle.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
HitboxToggle.TextColor3 = Color3.new(1, 1, 1)
HitboxToggle.Parent = MainFrame

local SizeBox = Instance.new("TextBox")
SizeBox.Size = UDim2.new(0, 200, 0, 25)
SizeBox.Position = UDim2.new(0, 10, 0, 45)
SizeBox.PlaceholderText = "hitbox size lvl (default 2)"
SizeBox.Text = "1.3"
SizeBox.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
SizeBox.TextColor3 = Color3.new(1, 1, 1)
SizeBox.Parent = MainFrame

local TransparencyBox = Instance.new("TextBox")
TransparencyBox.Size = UDim2.new(0, 200, 0, 25)
TransparencyBox.Position = UDim2.new(0, 10, 0, 80)
TransparencyBox.PlaceholderText = "transparency (default 1)"
TransparencyBox.Text = "1"
TransparencyBox.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
TransparencyBox.TextColor3 = Color3.new(1, 1, 1)
TransparencyBox.Parent = MainFrame

local JumpToggle = Instance.new("TextButton")
JumpToggle.Size = UDim2.new(0, 200, 0, 25)
JumpToggle.Position = UDim2.new(0, 10, 0, 115)
JumpToggle.Text = "Jump Power: Enabled"
JumpToggle.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
JumpToggle.TextColor3 = Color3.new(1, 1, 1)
JumpToggle.Parent = MainFrame

local JumpPowerBox = Instance.new("TextBox")
JumpPowerBox.Size = UDim2.new(0, 200, 0, 25)
JumpPowerBox.Position = UDim2.new(0, 10, 0, 150)
JumpPowerBox.PlaceholderText = "jump power (default 1.3)"
JumpPowerBox.Text = "0.3"
JumpPowerBox.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
JumpPowerBox.TextColor3 = Color3.new(1, 1, 1)
JumpPowerBox.Parent = MainFrame

local FallSpeedBox = Instance.new("TextBox")
FallSpeedBox.Size = UDim2.new(0, 200, 0, 25)
FallSpeedBox.Position = UDim2.new(0, 10, 0, 185)
FallSpeedBox.PlaceholderText = "fall speed multiplier (default 1.0)"
FallSpeedBox.Text = "1.0"
FallSpeedBox.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
FallSpeedBox.TextColor3 = Color3.new(1, 1, 1)
FallSpeedBox.Parent = MainFrame

local BoostToggle = Instance.new("TextButton")
BoostToggle.Size = UDim2.new(0, 200, 0, 25)
BoostToggle.Position = UDim2.new(0, 10, 0, 220)
BoostToggle.Text = "Collision Boost: Disabled"
BoostToggle.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
BoostToggle.TextColor3 = Color3.new(1, 1, 1)
BoostToggle.Parent = MainFrame

local BoostPowerBox = Instance.new("TextBox")
BoostPowerBox.Size = UDim2.new(0, 200, 0, 25)
BoostPowerBox.Position = UDim2.new(0, 10, 0, 255)
BoostPowerBox.PlaceholderText = "boost power (default 200, max 800)"
BoostPowerBox.Text = "200"
BoostPowerBox.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
BoostPowerBox.TextColor3 = Color3.new(1, 1, 1)
BoostPowerBox.Parent = MainFrame

local BoostDelayBox = Instance.new("TextBox")
BoostDelayBox.Size = UDim2.new(0, 200, 0, 25)
BoostDelayBox.Position = UDim2.new(0, 10, 0, 290)
BoostDelayBox.PlaceholderText = "boost delay (default 0.0065)"
BoostDelayBox.Text = "0.0065"
BoostDelayBox.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
BoostDelayBox.TextColor3 = Color3.new(1, 1, 1)
BoostDelayBox.Parent = MainFrame

local DiveToggle = Instance.new("TextButton")
DiveToggle.Size = UDim2.new(0, 200, 0, 25)
DiveToggle.Position = UDim2.new(0, 10, 0, 325)
DiveToggle.Text = "Dive Boost: Enabled (Starting in 15s)"
DiveToggle.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
DiveToggle.TextColor3 = Color3.new(1, 1, 1)
DiveToggle.Parent = MainFrame

local ForwardBoostBox = Instance.new("TextBox")
ForwardBoostBox.Size = UDim2.new(0, 200, 0, 25)
ForwardBoostBox.Position = UDim2.new(0, 10, 0, 360)
ForwardBoostBox.PlaceholderText = "forward boost speed (default 5.5)"
ForwardBoostBox.Text = "5.5"
ForwardBoostBox.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
ForwardBoostBox.TextColor3 = Color3.new(1, 1, 1)
ForwardBoostBox.Parent = MainFrame

local UpwardBoostBox = Instance.new("TextBox")
UpwardBoostBox.Size = UDim2.new(0, 200, 0, 25)
UpwardBoostBox.Position = UDim2.new(0, 10, 0, 395)
UpwardBoostBox.PlaceholderText = "upward boost speed (default 1)"
UpwardBoostBox.Text = "1"
UpwardBoostBox.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
UpwardBoostBox.TextColor3 = Color3.new(1, 1, 1)
UpwardBoostBox.Parent = MainFrame

local DetectionToggle = Instance.new("TextButton")
DetectionToggle.Size = UDim2.new(0, 200, 0, 25)
DetectionToggle.Position = UDim2.new(0, 10, 0, 430)
DetectionToggle.Text = "Detection: Size Based"
DetectionToggle.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
DetectionToggle.TextColor3 = Color3.new(1, 1, 1)
DetectionToggle.Parent = MainFrame

local StatusLabel = Instance.new("TextLabel")
StatusLabel.Size = UDim2.new(0, 200, 0, 40)
StatusLabel.Position = UDim2.new(0, 10, 0, 465)
StatusLabel.Text = "ready - 0 hitboxes active"
StatusLabel.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
StatusLabel.TextColor3 = Color3.new(1, 1, 1)
StatusLabel.TextScaled = true
StatusLabel.Parent = MainFrame

local DebugLabel = Instance.new("TextLabel")
DebugLabel.Size = UDim2.new(0, 200, 0, 30)
DebugLabel.Position = UDim2.new(0, 10, 0, 510)
DebugLabel.Text = "Balls found: 0"
DebugLabel.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
DebugLabel.TextColor3 = Color3.new(0.8, 0.8, 0.8)
DebugLabel.TextScaled = true
DebugLabel.Parent = MainFrame

local JumpDebugLabel = Instance.new("TextLabel")
JumpDebugLabel.Size = UDim2.new(0, 200, 0, 25)
JumpDebugLabel.Position = UDim2.new(0, 10, 0, 545)
JumpDebugLabel.Text = "jump: ready"
JumpDebugLabel.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
JumpDebugLabel.TextColor3 = Color3.new(0.8, 0.8, 0.8)
JumpDebugLabel.TextScaled = true
JumpDebugLabel.Parent = MainFrame

local BoostDebugLabel = Instance.new("TextLabel")
BoostDebugLabel.Size = UDim2.new(0, 200, 0, 25)
BoostDebugLabel.Position = UDim2.new(0, 10, 0, 575)
BoostDebugLabel.Text = "collision boost: ready"
BoostDebugLabel.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
BoostDebugLabel.TextColor3 = Color3.new(0.8, 0.8, 0.8)
BoostDebugLabel.TextScaled = true
BoostDebugLabel.Parent = MainFrame

-- Configuration variables
local ENABLED = true
local JUMP_ENABLED = true
local BOOST_ENABLED = false
local DIVE_ENABLED = true
local DIVE_READY = false

local USE_SIZE_DETECTION = true

local originalJumpPower = nil
local originalJumpHeight = nil

-- Custom Jump Power system
_G.JumpPower = 0.3
_G.FallSpeedMultiplier = 0.95

local JumpDebounce = false

local activeJumpBoosts = {}
local lastJumpTime = 0
local JUMP_COOLDOWN = 2

local JUMP_SPEED_MULTIPLIER = 1.4

-- ENHANCED COLLISION BOOST SYSTEM
_G.BoostPower = 200
_G.BoostDelay = 0.0065

local collisionBoostData = {}
local boostConnections = {}
local isPlayerJumping = false
local contactTracker = {}
local wasJumpingLastFrame = false

local playerJumpStates = {}

local function getPlayerFromRootPart(rootPart)
    for _, player in pairs(Players:GetPlayers()) do
        if player.Character and player.Character:FindFirstChild("HumanoidRootPart") == rootPart then
            return player
        end
    end
    return nil
end

local function updateContactTracking()
    if not LocalPlayer.Character then return end
    
    local myRootPart = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not myRootPart then return end
    
    local currentlyJumping = playerJumpStates[LocalPlayer] or false
    
    if currentlyJumping and not wasJumpingLastFrame then
        for hitboxPart, contactData in pairs(contactTracker) do
            if contactData.inContact and hitboxPart.Parent then
                local hitboxOwner = getPlayerFromRootPart(hitboxPart)
                if hitboxOwner then
                    local theirJumping = playerJumpStates[hitboxOwner] or false
                    
                    if theirJumping then
                        local collisionId = tostring(hitboxOwner.UserId) .. "_" .. tostring(LocalPlayer.UserId) .. "_contact"
                        local currentTime = tick()
                        
                        if collisionBoostData[collisionId] and (currentTime - collisionBoostData[collisionId].lastBoost < 0.8) then
                            return
                        end
                        
                        collisionBoostData[collisionId] = {
                            lastBoost = currentTime,
                            part = hitboxPart,
                            hitboxOwner = hitboxOwner
                        }
                        
                        BoostDebugLabel.Text = string.format("collision boost: contact jump prep... (%.1fs)", _G.BoostDelay)
                        BoostDebugLabel.TextColor3 = Color3.fromRGB(255, 200, 100)
                        
                        task.spawn(function()
                            task.wait(_G.BoostDelay)
                            
                            if not BOOST_ENABLED or not LocalPlayer.Character then return end
                            
                            local currentRootPart = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                            if not currentRootPart then return end
                            
                            local currentVel = currentRootPart.AssemblyLinearVelocity
                            local boostVelocity = Vector3.new(
                                currentVel.X,
                                _G.BoostPower,
                                currentVel.Z
                            )
                            
                            currentRootPart.AssemblyLinearVelocity = boostVelocity
                            
                            BoostDebugLabel.Text = string.format("collision boost: CONTACT BOOST! (%d)", _G.BoostPower)
                            BoostDebugLabel.TextColor3 = Color3.fromRGB(100, 255, 200)
                            
                            task.spawn(function()
                                task.wait(1.5)
                                updatePlayerJumpingStates()
                            end)
                        end)
                        
                        break
                    end
                end
            end
        end
    end
    
    wasJumpingLastFrame = currentlyJumping
end

local function updatePlayerJumpingStates()
    playerJumpStates = {}
    
    for _, player in pairs(Players:GetPlayers()) do
        if player.Character then
            local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
            local rootPart = player.Character:FindFirstChild("HumanoidRootPart")
            
            if humanoid and rootPart then
                local velocity = rootPart.AssemblyLinearVelocity
                local isInAir = humanoid.FloorMaterial == Enum.Material.Air
                local isMovingUp = velocity.Y > 2
                local jumpState = humanoid:GetState()
                
                local isJumping = (jumpState == Enum.HumanoidStateType.Jumping or 
                                 jumpState == Enum.HumanoidStateType.Freefall or 
                                 (isInAir and isMovingUp and velocity.Y > 5))
                
                playerJumpStates[player] = isJumping
            else
                playerJumpStates[player] = false
            end
        else
            playerJumpStates[player] = false
        end
    end
    
    updateContactTracking()
    
    isPlayerJumping = playerJumpStates[LocalPlayer] or false
    
    if BOOST_ENABLED then
        if not isPlayerJumping then
            local inContact = false
            for _, contactData in pairs(contactTracker) do
                if contactData.inContact then
                    inContact = true
                    break
                end
            end
            
            if inContact then
                BoostDebugLabel.Text = "collision boost: on collision (ready to jump)"
                BoostDebugLabel.TextColor3 = Color3.fromRGB(200, 200, 100)
            else
                BoostDebugLabel.Text = "collision boost: not jumping"
                BoostDebugLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
            end
        else
            BoostDebugLabel.Text = "collision boost: jumping (ready)"
            BoostDebugLabel.TextColor3 = Color3.fromRGB(100, 255, 100)
        end
    else
        BoostDebugLabel.Text = "collision boost: disabled"
        BoostDebugLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
    end
end

local function createImprovedBoostConnection(part, humanoidRootPart)
    if boostConnections[part] then return end
    
    local hitboxOwner = getPlayerFromRootPart(humanoidRootPart)
    if not hitboxOwner then return end
    
    contactTracker[part] = {
        inContact = false,
        lastContactTime = 0
    }
    
    local connection = part.Touched:Connect(function(hit)
        if not BOOST_ENABLED or not LocalPlayer.Character then return end
        
        local myRootPart = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not myRootPart then return end
        
        if hit.Parent == LocalPlayer.Character or hit:IsDescendantOf(LocalPlayer.Character) then
            
            contactTracker[part].inContact = true
            contactTracker[part].lastContactTime = tick()
            
            local myJumping = playerJumpStates[LocalPlayer] or false
            local theirJumping = playerJumpStates[hitboxOwner] or false
            
            if myJumping and theirJumping then
                local collisionId = tostring(hitboxOwner.UserId) .. "_" .. tostring(LocalPlayer.UserId)
                local currentTime = tick()
                
                if collisionBoostData[collisionId] and (currentTime - collisionBoostData[collisionId].lastBoost < 0.8) then
                    return
                end
                
                collisionBoostData[collisionId] = {
                    lastBoost = currentTime,
                    part = part,
                    hit = hit,
                    hitboxOwner = hitboxOwner
                }
                
                BoostDebugLabel.Text = string.format("collision boost: both jumping prep... (%.1fs)", _G.BoostDelay)
                BoostDebugLabel.TextColor3 = Color3.fromRGB(255, 255, 100)
                
                task.spawn(function()
                    task.wait(_G.BoostDelay)
                    
                    if not BOOST_ENABLED or not LocalPlayer.Character then return end
                    
                    local currentRootPart = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                    if not currentRootPart then return end
                    
                    updatePlayerJumpingStates()
                    local stillMyJumping = playerJumpStates[LocalPlayer] or false
                    local stillTheirJumping = playerJumpStates[hitboxOwner] or false
                    
                    if not stillMyJumping or not stillTheirJumping then
                        BoostDebugLabel.Text = "collision boost: someone stopped jumping"
                        BoostDebugLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
                        return
                    end
                    
                    local currentVel = currentRootPart.AssemblyLinearVelocity
                    local boostVelocity = Vector3.new(
                        currentVel.X,
                        _G.BoostPower,
                        currentVel.Z
                    )
                    
                    currentRootPart.AssemblyLinearVelocity = boostVelocity
                    
                    BoostDebugLabel.Text = string.format("collision boost: BOTH JUMP BOOST! (%d)", _G.BoostPower)
                    BoostDebugLabel.TextColor3 = Color3.fromRGB(100, 255, 255)
                    
                    task.spawn(function()
                        task.wait(1.5)
                        updatePlayerJumpingStates()
                    end)
                end)
            elseif not myJumping then
                BoostDebugLabel.Text = "collision boost: you not jumping"
                BoostDebugLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
            elseif not theirJumping then
                BoostDebugLabel.Text = "collision boost: they not jumping"
                BoostDebugLabel.TextColor3 = Color3.fromRGB(255, 150, 100)
            end
        end
    end)
    
    local touchEndedConnection = part.TouchEnded:Connect(function(hit)
        if hit.Parent == LocalPlayer.Character or hit:IsDescendantOf(LocalPlayer.Character) then
            task.spawn(function()
                task.wait(0.1)
                if contactTracker[part] and tick() - contactTracker[part].lastContactTime > 0.05 then
                    contactTracker[part].inContact = false
                end
            end)
        end
    end)
    
    boostConnections[part] = connection
    boostConnections[part .. "_touchEnded"] = touchEndedConnection
end

local function removeBoostConnection(part)
    local connection = boostConnections[part]
    if connection then
        connection:Disconnect()
        boostConnections[part] = nil
    end
    
    local touchEndedConnection = boostConnections[part .. "_touchEnded"]
    if touchEndedConnection then
        touchEndedConnection:Disconnect()
        boostConnections[part .. "_touchEnded"] = nil
    end
    
    if contactTracker[part] then
        contactTracker[part] = nil
    end
end

local function cleanupCollisionData()
    task.spawn(function()
        while true do
            task.wait(5)
            local currentTime = tick()
            
            for collisionId, data in pairs(collisionBoostData) do
                if currentTime - data.lastBoost > 10 then
                    collisionBoostData[collisionId] = nil
                end
            end
        end
    end)
end

-- Dive boost variables
local boost = {
    forward = 5.5,
    upward = 1,
}

local boosted = false
local diveConnection = nil

local SizeLevel = 1.3
local RADIUS = 12
local MIN_Y_DIFFERENCE = 2
local MAX_Y_DIFFERENCE = 8
local HITBOX_TRANSPARENCY = 1

local targetSizes = {
    Vector3.new(0.9206262826919556, 1.617432713508606, 0.9134196639060974),
    Vector3.new(1, 1.7, 1),
    Vector3.new(0.92, 1.62, 0.91),
}
local SIZE_TOLERANCE = 0.15

local activeHitboxes = {}
local originalPartData = {}
local hitboxUpdateTime = 0
local HITBOX_UPDATE_INTERVAL = 1/120

local connections = {}

-- Jump system functions with separated rise and fall speeds
local function applySmoothJumpBoost(character, targetJumpPower)
    local humanoidRootPart = character.PrimaryPart
    if not humanoidRootPart then return end
    
    if activeJumpBoosts[character] then
        activeJumpBoosts[character].active = false
        if activeJumpBoosts[character].connection then
            activeJumpBoosts[character].connection:Disconnect()
        end
    end
    
    local currentVelocity = humanoidRootPart.AssemblyLinearVelocity
    -- MASSIVE HEIGHT: Changed from 4.5 to 6.25 for INSANE jump height
    local desiredHeight = targetJumpPower * 6.25
    local exactVelocity = math.sqrt(2 * 196.2 * desiredHeight)
    
    humanoidRootPart.AssemblyLinearVelocity = Vector3.new(
        currentVelocity.X, 
        exactVelocity,
        currentVelocity.Z
    )
    
    activeJumpBoosts[character] = {
        active = true,
        startTime = tick(),
        reachedPeak = false,
        connection = nil
    }
    
    local connection
    connection = RunService.Heartbeat:Connect(function(deltaTime)
        if not activeJumpBoosts[character] or not activeJumpBoosts[character].active or 
           not character.Parent or not humanoidRootPart.Parent then
            if activeJumpBoosts[character] then
                activeJumpBoosts[character] = nil
            end
            connection:Disconnect()
            return
        end
        
        local currentVel = humanoidRootPart.AssemblyLinearVelocity
        
        if not activeJumpBoosts[character].reachedPeak and currentVel.Y <= 0 then
            activeJumpBoosts[character].reachedPeak = true
        end
        
        if not activeJumpBoosts[character].reachedPeak then
            if currentVel.Y > -20 then
                local extraGravityMultiplier = (JUMP_SPEED_MULTIPLIER - 1) * 2
                local extraGravity = -196.2 * extraGravityMultiplier * deltaTime
                
                humanoidRootPart.AssemblyLinearVelocity = Vector3.new(
                    currentVel.X,
                    currentVel.Y + extraGravity,
                    currentVel.Z
                )
            end
        else
            if currentVel.Y > -20 then
                local fallGravityMultiplier = (_G.FallSpeedMultiplier - 1)
                local fallGravity = -196.2 * fallGravityMultiplier * deltaTime
                
                humanoidRootPart.AssemblyLinearVelocity = Vector3.new(
                    currentVel.X,
                    currentVel.Y + fallGravity,
                    currentVel.Z
                )
            end
        end
        
        if currentVel.Y < -20 then
            local raycast = workspace:Raycast(humanoidRootPart.Position, Vector3.new(0, -10, 0))
            if raycast and raycast.Distance < 5 then
                activeJumpBoosts[character] = nil
                connection:Disconnect()
                return
            end
        end
        
        if tick() - activeJumpBoosts[character].startTime > 3 then
            activeJumpBoosts[character] = nil
            connection:Disconnect()
        end
    end)
    
    activeJumpBoosts[character].connection = connection
end

local function storeOriginalJumpProperties()
    local character = LocalPlayer.Character
    if character then
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if humanoid then
            originalJumpPower = humanoid.JumpPower
            originalJumpHeight = humanoid.JumpHeight
        end
    end
end

local function onCharacterAdded(character)
    MyHumanoid = character:WaitForChild("Humanoid")
    
    local humanoid = character:WaitForChild("Humanoid")
    if humanoid then
        originalJumpPower = humanoid.JumpPower
        originalJumpHeight = humanoid.JumpHeight
    end
    
    for char in pairs(activeJumpBoosts) do
        if char ~= character then
            if activeJumpBoosts[char] and activeJumpBoosts[char].connection then
                activeJumpBoosts[char].connection:Disconnect()
            end
            activeJumpBoosts[char] = nil
        end
    end
    
    task.spawn(function()
        for humanoidRootPart in pairs(activeHitboxes) do
            if humanoidRootPart and humanoidRootPart.Parent then
                restoreOriginalProperties(humanoidRootPart)
            end
        end
        
        activeHitboxes = {}
        originalPartData = {}
        
        for connection in pairs(boostConnections) do
            if connection then
                connection:Disconnect()
            end
        end
        boostConnections = {}
        
        contactTracker = {}
        
        JumpDebounce = false
        lastJumpTime = 0
    end)
end

local function setupJumpConnection()
    if connections.jumpConnection then 
        connections.jumpConnection:Disconnect()
    end
    
    connections.jumpConnection = UserInputService.JumpRequest:Connect(function()
        local currentTime = tick()
        
        if currentTime - lastJumpTime < JUMP_COOLDOWN then
            local remainingTime = JUMP_COOLDOWN - (currentTime - lastJumpTime)
            JumpDebugLabel.Text = string.format("jump: cooldown %.1fs", remainingTime)
            return 
        end
        
        if JumpDebounce then 
            return 
        end
        
        local character = LocalPlayer.Character
        if not character or not character.PrimaryPart then 
            return 
        end
        
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if not humanoid then
            return
        end
        
        if not JUMP_ENABLED then
            return
        end
        
        if _G.JumpPower <= 0 then
            return
        end
        
        local balls = findAllBallsInWorkspace()
        if #balls == 0 then
            return
        end
        
        local playerPosition = character.PrimaryPart.Position
        local hasAvailableBall = false
        
        for _, ball in pairs(balls) do
            if ball and ball.Parent then
                local distance = (ball.Position - playerPosition).Magnitude
                if distance <= 80 and not isBallOwned(ball) then
                    hasAvailableBall = true
                    break
                end
            end
        end
        
        if not hasAvailableBall then
            return
        end
        
        JumpDebounce = true
        lastJumpTime = currentTime
        
        applySmoothJumpBoost(character, _G.JumpPower)
        
        JumpDebugLabel.Text = string.format("jump: boosted! (%.1f)", _G.JumpPower)
        
        task.spawn(function()
            task.wait(0.1)
            JumpDebounce = false
        end)
    end)
end

local function startJumpDebugUpdater()
    task.spawn(function()
        while true do
            task.wait(0.1)
            
            if not JumpDebounce then
                local currentTime = tick()
                local timeSinceLastJump = currentTime - lastJumpTime
                
                if not JUMP_ENABLED then
                    JumpDebugLabel.Text = "jump: disabled"
                elseif _G.JumpPower <= 0 then
                    JumpDebugLabel.Text = "jump: power is 0"
                elseif timeSinceLastJump < JUMP_COOLDOWN then
                    local remainingTime = JUMP_COOLDOWN - timeSinceLastJump
                    JumpDebugLabel.Text = string.format("jump: cooldown %.1fs", remainingTime)
                else
                    local character = LocalPlayer.Character
                    if not character or not character.PrimaryPart then
                        JumpDebugLabel.Text = "jump: no character"
                    else
                        local balls = findAllBallsInWorkspace()
                        
                        if #balls == 0 then
                            JumpDebugLabel.Text = "jump: no balls found"
                        else
                            local playerPosition = character.PrimaryPart.Position
                            local availableBalls = 0
                            
                            for _, ball in pairs(balls) do
                                if ball and ball.Parent then
                                    local distance = (ball.Position - playerPosition).Magnitude
                                    if distance <= 80 and not isBallOwned(ball) then
                                        availableBalls = availableBalls + 1
                                    end
                                end
                            end
                            
                            if availableBalls > 0 then
                                JumpDebugLabel.Text = string.format("jump: ready (%d balls)", availableBalls)
                            else
                                JumpDebugLabel.Text = "jump: no available balls"
                            end
                        end
                    end
                end
            end
        end
    end)
end

storeOriginalJumpProperties()
connections.characterAdded = LocalPlayer.CharacterAdded:Connect(onCharacterAdded)

local function setupDiveSystem()
    task.spawn(function()
        for i = 15, 1, -1 do
            DiveToggle.Text = string.format("Dive Boost: Starting in %ds", i)
            task.wait(1)
        end
        
        DIVE_READY = true
        DiveToggle.Text = DIVE_ENABLED and "Dive Boost: Enabled" or "Dive Boost: Disabled"
        
        diveConnection = RunService.Heartbeat:Connect(function()
            if not DIVE_ENABLED or not DIVE_READY then return end
            
            local char = LocalPlayer.Character
            if not char then return end
            local hum = char:FindFirstChildOfClass("Humanoid")
            local hrp = char:FindFirstChild("HumanoidRootPart")
            if not hum or not hrp then return end

            local animator = hum:FindFirstChildOfClass("Animator")
            if animator then
                local isDiving = false
                for _, track in pairs(animator:GetPlayingAnimationTracks()) do
                    if track.Name == "UF_Dive" then
                        isDiving = true
                        break
                    end
                end

                if isDiving and not boosted then
                    boosted = true
                    local forward = hrp.CFrame.LookVector
                    hrp.Velocity = hrp.Velocity + forward * boost.forward + Vector3.new(0, boost.upward, 0)
                elseif not isDiving then
                    boosted = false
                end
            end
        end)
    end)
end

function findAllBallsInWorkspace()
    local balls = {}
    
    if not LocalPlayer.Character or not LocalPlayer.Character.PrimaryPart then
        return balls
    end
    
    local playerPosition = LocalPlayer.Character.PrimaryPart.Position
    
    for _, obj in pairs(workspace:GetDescendants()) do
        if obj:IsA("BasePart") then
            local isValidBall = false
            
            if USE_SIZE_DETECTION then
                local size = obj.Size
                for _, targetSize in pairs(targetSizes) do
                    if math.abs(size.X - targetSize.X) <= SIZE_TOLERANCE and 
                       math.abs(size.Y - targetSize.Y) <= SIZE_TOLERANCE and 
                       math.abs(size.Z - targetSize.Z) <= SIZE_TOLERANCE then
                        isValidBall = true
                        break
                    end
                end
            else
                local name = string.lower(obj.Name)
                if string.find(name, "ball") or string.find(name, "football") or 
                   string.find(name, "soccer") or obj.Name == "Part" then
                    local size = obj.Size
                    if size.X > 0.5 and size.X < 3 and size.Y > 0.5 and size.Y < 3 and 
                       size.Z > 0.5 and size.Z < 3 then
                        isValidBall = true
                    end
                end
            end
            
            if isValidBall then
                local distance = (obj.Position - playerPosition).Magnitude
                if distance <= 120 then
                    table.insert(balls, obj)
                end
            end
        end
    end
    
    DebugLabel.Text = string.format("Balls found: %d (%s)", #balls, USE_SIZE_DETECTION and "Size" or "Name")
    
    return balls
end

function isBallOwned(ball)
    if not ball or not ball.Parent then return true end
    local ballPosition = ball.Position
    
    for _, player in pairs(Players:GetPlayers()) do
        if player.Character then
            local rootPart = player.Character:FindFirstChild("HumanoidRootPart")
            local humanoid = player.Character:FindFirstChild("Humanoid")
            
            if rootPart and humanoid then
                local distance = (rootPart.Position - ballPosition).Magnitude
                local ballVelocity = ball.AssemblyLinearVelocity
                local playerVelocity = rootPart.AssemblyLinearVelocity
                
                if distance < 3 then
                    local velocityDiff = (ballVelocity - playerVelocity).Magnitude
                    if velocityDiff < 5 then
                        return true
                    end
                end
            end
        end
    end
    
    return false
end

local function getHitboxSize()
    local baseSize = Vector3.new(1.2, 4.2, 1.2)
    local additionalSize = Vector3.new(0.5, 0.5, 0.5) * (SizeLevel - 1)
    local finalSize = baseSize + additionalSize
    
    return finalSize
end

function restoreOriginalProperties(humanoidRootPart)
    if not humanoidRootPart then 
        return 
    end
    
    activeHitboxes[humanoidRootPart] = nil
    local originalData = originalPartData[humanoidRootPart]
    originalPartData[humanoidRootPart] = nil
    
    if not humanoidRootPart.Parent or not originalData then 
        return 
    end
    
    removeBoostConnection(humanoidRootPart)
    
    humanoidRootPart.Size = originalData.originalSize
    humanoidRootPart.Transparency = originalData.originalTransparency
    humanoidRootPart.CanCollide = originalData.originalCanCollide
    humanoidRootPart.Material = originalData.originalMaterial
end

local function isPartInPlayerCollisionGroup(part)
    if not part or not part:IsA("BasePart") then return false end
    
    local PhysicsService = game:GetService("PhysicsService")
    
    local success, collisionGroupName = pcall(function()
        return PhysicsService:GetCollisionGroupName(part.CollisionGroupId)
    end)
    
    if success and collisionGroupName then
        local groupName = string.lower(collisionGroupName)
        if string.find(groupName, "player") then
            return true
        end
    end
    
    return false
end

local function modifyHitboxCollision(humanoidRootPart)
    if not humanoidRootPart or not humanoidRootPart:IsA("BasePart") then return end
    if isPartInPlayerCollisionGroup(humanoidRootPart) then return end
    
    if not originalPartData[humanoidRootPart] then
        originalPartData[humanoidRootPart] = {
            originalSize = humanoidRootPart.Size,
            originalTransparency = humanoidRootPart.Transparency,
            originalCanCollide = humanoidRootPart.CanCollide,
            originalMaterial = humanoidRootPart.Material
        }
    end
    
    local newSize = getHitboxSize()
    humanoidRootPart.Size = newSize
    
    if HITBOX_TRANSPARENCY < 1 then
        humanoidRootPart.Transparency = HITBOX_TRANSPARENCY
    end
    
    humanoidRootPart.CanCollide = true
    
    if BOOST_ENABLED then
        createImprovedBoostConnection(humanoidRootPart, humanoidRootPart)
    end
    
    activeHitboxes[humanoidRootPart] = true
end

local function updateStatus()
    local activeCount = 0
    for _ in pairs(activeHitboxes) do activeCount = activeCount + 1 end
    
    if not ENABLED then
        StatusLabel.Text = "disabled - 0 hitboxes active"
    else
        StatusLabel.Text = "active - " .. activeCount .. " hitboxes duped"
    end
end

local function validateMyHumanoid()
    if not MyHumanoid or not MyHumanoid:IsDescendantOf(workspace) then
        Character = LocalPlayer.Character
        if Character then MyHumanoid = Character:FindFirstChild("Humanoid") end
        return MyHumanoid ~= nil
    end
    return true
end

local function findValidHitboxes()
    local validHitboxes = {}
    
    if not validateMyHumanoid() then return validHitboxes end
    
    local myCharacter = LocalPlayer.Character
    if not myCharacter then return validHitboxes end
    
    local myHumanoidRootPart = myCharacter:FindFirstChild("HumanoidRootPart")
    if not myHumanoidRootPart then return validHitboxes end
    
    local myHumanoidPosition = myHumanoidRootPart.Position
    
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local humanoidRootPart = player.Character:FindFirstChild("HumanoidRootPart")
            
            if humanoidRootPart and humanoidRootPart.Parent and humanoidRootPart:IsDescendantOf(workspace) then
                if not isPartInPlayerCollisionGroup(humanoidRootPart) then
                    local distance = (myHumanoidPosition - humanoidRootPart.Position).Magnitude
                    local yDiff = myHumanoidPosition.Y - humanoidRootPart.Position.Y
                    
                    if distance <= RADIUS and yDiff >= MIN_Y_DIFFERENCE and yDiff <= MAX_Y_DIFFERENCE then
                        validHitboxes[humanoidRootPart] = true
                    end
                end
            end
        end
    end

    for _, obj in pairs(workspace:GetChildren()) do
        if obj:IsA("BasePart") and obj.Name == "HumanoidRootPart" and obj ~= myHumanoidRootPart then
            if not isPartInPlayerCollisionGroup(obj) then
                local distance = (myHumanoidPosition - obj.Position).Magnitude
                local yDiff = myHumanoidPosition.Y - obj.Position.Y
                
                if distance <= RADIUS and yDiff >= MIN_Y_DIFFERENCE and yDiff <= MAX_Y_DIFFERENCE then
                    validHitboxes[obj] = true
                end
            end
        end
    end
    
    return validHitboxes
end

local function startMainLoop()
    connections.mainLoop = RunService.Heartbeat:Connect(function()
        local currentTime = tick()
        if currentTime - hitboxUpdateTime < HITBOX_UPDATE_INTERVAL then return end
        hitboxUpdateTime = currentTime
        
        if not ENABLED then
            for humanoidRootPart in pairs(activeHitboxes) do
                restoreOriginalProperties(humanoidRootPart)
            end
            updateStatus()
            return
        end

        local validHitboxes = findValidHitboxes()
        
        for humanoidRootPart in pairs(activeHitboxes) do
            if not humanoidRootPart or not humanoidRootPart:IsDescendantOf(workspace) or not validHitboxes[humanoidRootPart] then
                restoreOriginalProperties(humanoidRootPart)
            end
        end
        
        for humanoidRootPart in pairs(validHitboxes) do
            modifyHitboxCollision(humanoidRootPart)
        end
        
        if math.random() < 0.1 then updateStatus() end
    end)
    
    connections.cleanupLoop = RunService.Heartbeat:Connect(function()
        local toCleanup = {}
        for humanoidRootPart in pairs(activeHitboxes) do
            if not humanoidRootPart or not humanoidRootPart.Parent or not humanoidRootPart:IsDescendantOf(workspace) then
                table.insert(toCleanup, humanoidRootPart)
            end
        end
        
        for _, humanoidRootPart in pairs(toCleanup) do
            activeHitboxes[humanoidRootPart] = nil
            originalPartData[humanoidRootPart] = nil
        end
    end)
    
    connections.jumpingStateUpdater = RunService.Heartbeat:Connect(updatePlayerJumpingStates)
end

-- GUI Event Handlers
ToggleGUIButton.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
    ToggleGUIButton.Text = MainFrame.Visible and "Hide GUI" or "Show GUI"
end)

HitboxToggle.MouseButton1Click:Connect(function()
    ENABLED = not ENABLED
    HitboxToggle.Text = ENABLED and "Hitbox Dupe: Enabled" or "Hitbox Dupe: Disabled"
    
    if not ENABLED then
        for humanoidRootPart in pairs(activeHitboxes) do
            restoreOriginalProperties(humanoidRootPart)
        end
    end
    updateStatus()
end)

JumpToggle.MouseButton1Click:Connect(function()
    JUMP_ENABLED = not JUMP_ENABLED
    JumpToggle.Text = JUMP_ENABLED and "Jump Power: Enabled" or "Jump Power: Disabled"
    
    if not JUMP_ENABLED then
        for character in pairs(activeJumpBoosts) do
            if activeJumpBoosts[character] and activeJumpBoosts[character].connection then
                activeJumpBoosts[character].connection:Disconnect()
            end
            activeJumpBoosts[character] = nil
        end
        
        local character = LocalPlayer.Character
        if character then
            local humanoid = character:FindFirstChildOfClass("Humanoid")
            if humanoid and originalJumpPower and originalJumpHeight then
                humanoid.JumpPower = originalJumpPower
                humanoid.JumpHeight = originalJumpHeight
            end
        end
    end
end)

BoostToggle.MouseButton1Click:Connect(function()
    BOOST_ENABLED = not BOOST_ENABLED
    BoostToggle.Text = BOOST_ENABLED and "Collision Boost: Enabled" or "Collision Boost: Disabled"
    
    if not BOOST_ENABLED then
        for connection in pairs(boostConnections) do
            if connection then
                connection:Disconnect()
            end
        end
        boostConnections = {}
        
        collisionBoostData = {}
        
        contactTracker = {}
        
        BoostDebugLabel.Text = "collision boost: disabled"
        BoostDebugLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
    else
        for humanoidRootPart in pairs(activeHitboxes) do
            if humanoidRootPart and humanoidRootPart.Parent then
                createImprovedBoostConnection(humanoidRootPart, humanoidRootPart)
            end
        end
        updatePlayerJumpingStates()
    end
end)

DiveToggle.MouseButton1Click:Connect(function()
    DIVE_ENABLED = not DIVE_ENABLED
    if DIVE_READY then
        DiveToggle.Text = DIVE_ENABLED and "Dive Boost: Enabled" or "Dive Boost: Disabled"
    end
end)

DetectionToggle.MouseButton1Click:Connect(function()
    USE_SIZE_DETECTION = not USE_SIZE_DETECTION
    DetectionToggle.Text = USE_SIZE_DETECTION and "Detection: Size Based" or "Detection: Name Based"
end)

SizeBox.FocusLost:Connect(function()
    local newSize = tonumber(SizeBox.Text)
    if newSize and newSize >= 0.5 and newSize <= 20 then
        SizeLevel = newSize
    else
        SizeBox.Text = tostring(SizeLevel)
    end
end)

TransparencyBox.FocusLost:Connect(function()
    local newTransparency = tonumber(TransparencyBox.Text)
    if newTransparency and newTransparency >= 0 and newTransparency <= 1 then
        HITBOX_TRANSPARENCY = newTransparency
        
        for humanoidRootPart in pairs(activeHitboxes) do
            if humanoidRootPart and humanoidRootPart.Parent then
                if HITBOX_TRANSPARENCY < 1 then
                    humanoidRootPart.Transparency = HITBOX_TRANSPARENCY
                else
                    local originalData = originalPartData[humanoidRootPart]
                    if originalData then
                        humanoidRootPart.Transparency = originalData.originalTransparency
                    end
                end
            end
        end
    else
        TransparencyBox.Text = tostring(HITBOX_TRANSPARENCY)
    end
end)

JumpPowerBox.FocusLost:Connect(function()
    local newJumpPower = tonumber(JumpPowerBox.Text)
    if newJumpPower and newJumpPower >= 0 and newJumpPower <= 20 then
        _G.JumpPower = newJumpPower
    else
        JumpPowerBox.Text = tostring(_G.JumpPower)
    end
end)

FallSpeedBox.FocusLost:Connect(function()
    local newFallSpeed = tonumber(FallSpeedBox.Text)
    if newFallSpeed and newFallSpeed >= 0.1 and newFallSpeed <= 5 then
        _G.FallSpeedMultiplier = newFallSpeed
    else
        FallSpeedBox.Text = tostring(_G.FallSpeedMultiplier)
    end
end)

BoostPowerBox.FocusLost:Connect(function()
    local newBoostPower = tonumber(BoostPowerBox.Text)
    if newBoostPower and newBoostPower >= 0 and newBoostPower <= 800 then
        _G.BoostPower = newBoostPower
    else
        BoostPowerBox.Text = tostring(_G.BoostPower)
    end
end)

BoostDelayBox.FocusLost:Connect(function()
    local newBoostDelay = tonumber(BoostDelayBox.Text)
    if newBoostDelay and newBoostDelay >= 0 and newBoostDelay <= 5 then
        _G.BoostDelay = newBoostDelay
    else
        BoostDelayBox.Text = tostring(_G.BoostDelay)
    end
end)

ForwardBoostBox.FocusLost:Connect(function()
    local newForwardBoost = tonumber(ForwardBoostBox.Text)
    if newForwardBoost and newForwardBoost >= 0 and newForwardBoost <= 50 then
        boost.forward = newForwardBoost
    else
        ForwardBoostBox.Text = tostring(boost.forward)
    end
end)

UpwardBoostBox.FocusLost:Connect(function()
    local newUpwardBoost = tonumber(UpwardBoostBox.Text)
    if newUpwardBoost and newUpwardBoost >= 0 and newUpwardBoost <= 50 then
        boost.upward = newUpwardBoost
    else
        UpwardBoostBox.Text = tostring(boost.upward)
    end
end)

local function cleanup()
    for character in pairs(activeJumpBoosts) do
        if activeJumpBoosts[character] and activeJumpBoosts[character].connection then
            activeJumpBoosts[character].connection:Disconnect()
        end
        activeJumpBoosts[character] = nil
    end
    
    for name, connection in pairs(connections) do
        if connection then
            connection:Disconnect()
        end
    end
    connections = {}
    
    if diveConnection then
        diveConnection:Disconnect()
        diveConnection = nil
    end
    
    for humanoidRootPart in pairs(activeHitboxes) do
        restoreOriginalProperties(humanoidRootPart)
    end
    
    for connection in pairs(boostConnections) do
        if connection then
            connection:Disconnect()
        end
    end
    boostConnections = {}
    
    collisionBoostData = {}
    contactTracker = {}
    
    local character = LocalPlayer.Character
    if character then
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if humanoid and originalJumpPower and originalJumpHeight then
            humanoid.JumpPower = originalJumpPower
            humanoid.JumpHeight = originalJumpHeight
        end
    end
    
    if ScreenGui then
        ScreenGui:Destroy()
    end
end

connections.playerRemoving = game.Players.PlayerRemoving:Connect(function(player)
    if player == LocalPlayer then
        cleanup()
    end
end)

setupJumpConnection()
startJumpDebugUpdater()
setupDiveSystem()
cleanupCollisionData()

startMainLoop()

updateStatus()

task.spawn(function()
    for i = 1, 1, -0.05 do
        if ToggleGUIButton then
            ToggleGUIButton.BackgroundTransparency = i
            ToggleGUIButton.TextTransparency = i
        end
        task.wait(0.01)
    end
end)
-- ===== EASING FUNCTIONS =====

local Easing = {}

function Easing.linear(t)
	return t
end

function Easing.easeOutQuad(t)
	return 1 - (1 - t) * (1 - t)
end

function Easing.easeInQuad(t)
	return t * t
end

function Easing.easeInOutQuad(t)
	if t < 0.5 then
		return 2 * t * t
	else
		return -1 + (4 - 2 * t) * t
	end
end

function Easing.easeOutCubic(t)
	local p = t - 1
	return p * p * p + 1
end

function Easing.easeInOutCubic(t)
	if t < 0.5 then
		return 4 * t * t * t
	else
		local p = 2 * t - 2
		return 0.5 * p * p * p + 1
	end
end
