--[[
    ============================================================
    Grondex Hub — Main Logic
    ============================================================
    Author: Noxis-spec
    GitHub: https://github.com/Noxis-spec/project-lazarus-script
    Version: 2.5.3 (Triggerbot Wall Check)
    ============================================================
--]]

if not game:IsLoaded() then game.Loaded:Wait() end

local Players    = game:GetService("Players")
local Workspace  = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local player     = Players.LocalPlayer

local ONE_SHOT_DMG = 999999
local MAX_AMMO     = 999

local ZOMBIE_ESP_COLOR = Color3.fromRGB(255, 0, 0)
local BOX_ESP_COLOR    = Color3.fromRGB(255, 255, 255)
local PAP_ESP_COLOR    = Color3.fromRGB(100, 150, 255)

local ESP_REFRESH  = 1
local AMMO_REFRESH = 0.2

-- ==========================================
-- FLAGS
-- ==========================================
_G.LazarusFlags = _G.LazarusFlags or {
    InstantKill = false,
    InfAmmo     = false,
    NoRecoil    = false,
    FOVEnabled  = false,
    FOVValue    = 70,
    ZombieESP   = false,
    BoxESP      = false,
    PaPESP      = false,
    PerkESP     = false,
    Noclip      = false,
    Speed       = false,
    RainbowGun  = false,
    QuickRevive = false,
    DoubleTap   = false,
    SpeedCola   = false,
    Juggernog   = false,
    MuleKick    = false,
    DoublePoints = false,
    Triggerbot  = false,
}
local Flags = _G.LazarusFlags

-- ==========================================
-- TELEPORT COORDINATES (SCHOOL ONLY)
-- ==========================================
local TeleportCoords = {
    School_Power       = Vector3.new(-4.60, 20.20, 89.54), 
    School_PaP         = Vector3.new(-55.10, 3.20, -34.70),
    School_PaPKey      = Vector3.new(-22.67, 20.20, 106.21),
    School_QuickRevive = Vector3.new(-29.51, 3.20, -16.75),
    School_Juggernog   = Vector3.new(37.06, 3.20, -45.75),
    School_DoubleTap   = Vector3.new(36.04, 20.20, 39.62),
    School_MuleKick    = Vector3.new(-63.18, 20.20, -13.60),
    School_SpeedCola   = Vector3.new(-74.01, 20.20, 65.32),
    School_Cassette    = Vector3.new(0, 0, 0),
}

-- ==========================================
-- CORE LOGIC
-- ==========================================
local hookedAmmo = {}

local mt = getrawmetatable and getrawmetatable(game)
if mt then
    local oldNamecall = mt.__namecall
    setreadonly(mt, false)
    mt.__namecall = newcclosure(function(self, ...)
        local method = getnamecallmethod()
        if method == "FireServer" and self.Name == "Damage" and Flags.InstantKill then
            local args = {...}
            if type(args[1]) == "table" and args[1]["Damage"] ~= nil then
                args[1]["Damage"] = ONE_SHOT_DMG
                return oldNamecall(self, unpack(args))
            end
        end
        return oldNamecall(self, ...)
    end)
    setreadonly(mt, true)
end

local function hookAmmoValue(v)
    if not v or hookedAmmo[v] then return end
    if not (v:IsA("IntValue") or v:IsA("NumberValue")) then return end
    local n = v.Name:lower()
    if n:find("ammo") or n:find("mag") or n:find("clip") then
        v.Value = MAX_AMMO
        hookedAmmo[v] = v.Changed:Connect(function()
            if Flags.InfAmmo and v.Parent and v.Value < MAX_AMMO then
                v.Value = MAX_AMMO
            end
        end)
    end
end

local function killReloadVars(tool)
    if not Flags.InfAmmo then return end
    if not tool or not tool:IsA("Tool") then return end
    pcall(function()
        for _, v in ipairs(tool:GetDescendants()) do
            if v:IsA("BoolValue") then
                local n = v.Name:lower()
                if n:find("reload") or n:find("reloading") then
                    v.Value = false
                end
            end
            if (v:IsA("NumberValue") or v:IsA("IntValue")) then
                local n = v.Name:lower()
                if n:find("reload") and not n:find("time") then
                    v.Value = 0
                end
            end
        end
    end)
end

local function scanChar(char)
    if not char or not Flags.InfAmmo then return end
    for _, d in ipairs(char:GetDescendants()) do
        hookAmmoValue(d)
    end
    local tool = char:FindFirstChildOfClass("Tool")
    if tool then killReloadVars(tool) end
end

local hasGetreg = getreg ~= nil
local function scanReg()
    if not hasGetreg or not Flags.InfAmmo then return end
    pcall(function()
        for _, v in next, getreg() do
            if type(v) == "table" then
                pcall(function()
                    if rawget(v, "Ammo") ~= nil then rawset(v, "Ammo", MAX_AMMO) end
                    if rawget(v, "CurrentAmmo") ~= nil then rawset(v, "CurrentAmmo", MAX_AMMO) end
                    if rawget(v, "MagAmmo") ~= nil then rawset(v, "MagAmmo", MAX_AMMO) end
                    if rawget(v, "Clip") ~= nil then rawset(v, "Clip", MAX_AMMO) end
                end)
            end
        end
    end)
end

local function scanWorkspace()
    if not Flags.InfAmmo then return end
    pcall(function()
        for _, v in ipairs(Workspace:GetDescendants()) do
            if (v:IsA("IntValue") or v:IsA("NumberValue")) then
                local n = v.Name:lower()
                if n:find("ammo") or n:find("mag") or n:find("clip") then
                    v.Value = MAX_AMMO
                end
            end
        end
    end)
end

player.CharacterAdded:Connect(function(char)
    for v, conn in pairs(hookedAmmo) do
        pcall(function() conn:Disconnect() end)
        hookedAmmo[v] = nil
    end
    task.wait(0.5)
    scanChar(char)
    char.ChildAdded:Connect(function(c)
        if c:IsA("Tool") then
            task.wait(0.3)
            scanChar(char)
        end
    end)
end)

if player.Character then
    scanChar(player.Character)
    player.Character.ChildAdded:Connect(function(c)
        if c:IsA("Tool") then
            task.wait(0.3)
            scanChar(player.Character)
        end
    end)
end

task.spawn(function()
    while task.wait(AMMO_REFRESH) do
        if not Flags.InfAmmo then continue end
        local char = player.Character
        if char then
            local tool = char:FindFirstChildOfClass("Tool")
            if tool then
                for _, d in ipairs(tool:GetDescendants()) do
                    hookAmmoValue(d)
                end
                killReloadVars(tool)
            end
        end
    end
end)

task.spawn(function()
    while task.wait(0.5) do scanReg() end
end)

task.spawn(function()
    while task.wait(1) do
        local char = player.Character
        if char then scanChar(char) end
        scanWorkspace()
    end
end)

local originalFOV = Workspace.CurrentCamera.FieldOfView

RunService.RenderStepped:Connect(function()
    local cam = Workspace.CurrentCamera
    if not cam then return end
    if Flags.FOVEnabled then
        pcall(function() cam.FieldOfView = Flags.FOVValue end)
    else
        pcall(function() cam.FieldOfView = originalFOV end)
    end
end)

RunService.RenderStepped:Connect(function()
    local char = player.Character
    if not char then return end

    local hum = char:FindFirstChildOfClass("Humanoid")
    if hum then
        if Flags.Speed and hum.WalkSpeed ~= 60 then
            hum.WalkSpeed = 60
        elseif not Flags.Speed and hum.WalkSpeed ~= 16 then
            hum.WalkSpeed = 16
        end
    end

    if Flags.Noclip then
        for _, p in ipairs(char:GetDescendants()) do
            if p:IsA("BasePart") then p.CanCollide = false end
        end
    end
end)

-- ==========================================
-- ESP LOGIC (ZOMBIE, BOX, PAP)
-- ==========================================
local zombieCache = {}

local function applyZombieESP(model)
    if zombieCache[model] then return end
    if not model:IsA("Model") then return end
    if Players:GetPlayerFromCharacter(model) then return end
    if not model:FindFirstChildOfClass("Humanoid") then return end
    local hl = Instance.new("Highlight")
    hl.FillColor = ZOMBIE_ESP_COLOR
    hl.OutlineColor = ZOMBIE_ESP_COLOR
    hl.FillTransparency = 1
    hl.OutlineTransparency = 0
    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    hl.Adornee = model
    hl.Parent = game:GetService("CoreGui")
    zombieCache[model] = hl
end

task.spawn(function()
    while task.wait(ESP_REFRESH) do
        if Flags.ZombieESP then
            pcall(function()
                local baddies = Workspace:FindFirstChild("Baddies")
                if baddies then
                    for _, m in ipairs(baddies:GetChildren()) do
                        if m:IsA("Model") then applyZombieESP(m) end
                    end
                end
            end)
            for model, hl in pairs(zombieCache) do
                if not model.Parent or not hl.Parent then
                    pcall(function() hl:Destroy() end)
                    zombieCache[model] = nil
                end
            end
        else
            for model, hl in pairs(zombieCache) do
                pcall(function() hl:Destroy() end)
                zombieCache[model] = nil
            end
        end
    end
end)

local boxHighlight = nil

local function findActiveBox()
    for _, v in ipairs(Workspace:GetDescendants()) do
        if v:IsA("Model") and v.Name == "MysteryBox" then
            return v
        end
    end
    return nil
end

task.spawn(function()
    while task.wait(0.5) do
        if not Flags.BoxESP then
            if boxHighlight then boxHighlight:Destroy(); boxHighlight = nil end
            continue
        end
        local box = findActiveBox()
        if box then
            if not boxHighlight or boxHighlight.Adornee ~= box then
                if boxHighlight then boxHighlight:Destroy() end
                boxHighlight = Instance.new("Highlight")
                boxHighlight.FillColor = BOX_ESP_COLOR
                boxHighlight.OutlineColor = BOX_ESP_COLOR
                boxHighlight.FillTransparency = 1
                boxHighlight.OutlineTransparency = 0
                boxHighlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                boxHighlight.Adornee = box
                boxHighlight.Parent = game:GetService("CoreGui")
            end
            boxHighlight.Enabled = true
        else
            if boxHighlight then boxHighlight.Enabled = false end
        end
    end
end)

local papHighlight = nil

local function findActivePaP()
    for _, v in ipairs(Workspace:GetDescendants()) do
        if v:IsA("Model") then
            local n = v.Name:lower()
            if n:find("packapunch") or n:find("pack-a-punch") or n:find("pack_a_punch") or n == "pap" then
                return v
            end
        end
    end
    return nil
end

task.spawn(function()
    while task.wait(ESP_REFRESH) do
        if not Flags.PaPESP then
            if papHighlight then papHighlight:Destroy(); papHighlight = nil end
            continue
        end
        local pap = findActivePaP()
        if pap then
            if not papHighlight or papHighlight.Adornee ~= pap then
                if papHighlight then papHighlight:Destroy() end
                papHighlight = Instance.new("Highlight")
                papHighlight.FillColor = PAP_ESP_COLOR
                papHighlight.OutlineColor = PAP_ESP_COLOR
                papHighlight.FillTransparency = 1
                papHighlight.OutlineTransparency = 0
                papHighlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                papHighlight.Adornee = pap
                papHighlight.Parent = game:GetService("CoreGui")
            end
            papHighlight.Enabled = true
        else
            if papHighlight then papHighlight.Enabled = false end
        end
    end
end)

-- ==========================================
-- PERK ESP (MACHINES WITH TEXT)
-- ==========================================
local perkCache = {}

local function applyPerkESP(model, color, name)
    if perkCache[model] then return end
    if not model:IsA("Model") then return end

    -- Highlight
    local hl = Instance.new("Highlight")
    hl.FillColor = color
    hl.OutlineColor = color
    hl.FillTransparency = 1
    hl.OutlineTransparency = 0
    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    hl.Adornee = model
    hl.Parent = game:GetService("CoreGui")

    -- Text
    local billboard = Instance.new("BillboardGui")
    billboard.Name = "PerkText"
    billboard.Adornee = model
    billboard.Size = UDim2.new(0, 100, 0, 30)
    billboard.StudsOffset = Vector3.new(0, 4, 0)
    billboard.AlwaysOnTop = true
    billboard.Parent = game:GetService("CoreGui")

    local textLabel = Instance.new("TextLabel")
    textLabel.Size = UDim2.new(1, 0, 1, 0)
    textLabel.BackgroundTransparency = 1
    textLabel.Text = name
    textLabel.TextColor3 = color
    textLabel.TextSize = 14
    textLabel.Font = Enum.Font.GothamBold
    textLabel.TextStrokeTransparency = 0.5
    textLabel.Parent = billboard

    perkCache[model] = {hl = hl, billboard = billboard}
end

task.spawn(function()
    while task.wait(1) do
        if Flags.PerkESP then
            local interactFolder = Workspace:FindFirstChild("Interact")
            if interactFolder then
                local perkData = {
                    {name = "Juggernog", color = Color3.fromRGB(255, 0, 0)},
                    {name = "Speed Cola", color = Color3.fromRGB(0, 255, 0)},
                    {name = "Quick Revive", color = Color3.fromRGB(0, 150, 255)},
                    {name = "Double Tap Root Beer", color = Color3.fromRGB(255, 255, 0)},
                    {name = "Mule Kick", color = Color3.fromRGB(0, 100, 0)}
                }

                for _, perk in ipairs(perkData) do
                    local perkModel = interactFolder:FindFirstChild(perk.name)
                    if perkModel then
                        applyPerkESP(perkModel, perk.color, perk.name)
                    end
                end
            end
            -- Cleanup
            for model, data in pairs(perkCache) do
                if not model.Parent then
                    pcall(function() 
                        data.hl:Destroy() 
                        data.billboard:Destroy()
                    end)
                    perkCache[model] = nil
                end
            end
        else
            for model, data in pairs(perkCache) do
                pcall(function() 
                    data.hl:Destroy() 
                    data.billboard:Destroy()
                end)
                perkCache[model] = nil
            end
        end
    end
end)

-- ==========================================
-- RAINBOW GUN & NO RECOIL
-- ==========================================
task.spawn(function()
    while task.wait(0.1) do
        if Flags.RainbowGun then
            local char = player.Character
            if char then
                local tool = char:FindFirstChildOfClass("Tool")
                if tool then
                    local hue = tick() % 5 / 5
                    local color = Color3.fromHSV(hue, 1, 1)
                    pcall(function()
                        for _, d in ipairs(tool:GetDescendants()) do
                            if d:IsA("BasePart") then
                                d.Color = color
                            end
                        end
                    end)
                end
            end
        end
    end
end)

if hookmetamethod and checkcaller then
    local old
    old = hookmetamethod(game, "__newindex", newcclosure(function(self, key, value)
        if not checkcaller() and key == "CFrame" and self == workspace.CurrentCamera and Flags.NoRecoil then
            local cur = workspace.CurrentCamera.CFrame
            local diff = (value.Position - cur.Position).Magnitude
            if diff < 0.01 then
                return
            end
        end
        return old(self, key, value)
    end))
end

-- ==========================================
-- VISUAL PERKS
-- ==========================================
local PerkImages = {
    ["Quick Revive"] = "rbxassetid://117533067630441",
    ["Double Tap Root Beer"] = "rbxassetid://135795018733117",
    ["Juggernog"] = "rbxassetid://131107751718470",
    ["Speed Cola"] = "rbxassetid://98657567920018",
    ["Mule Kick"] = "rbxassetid://86676370658126",
}

local function FixPerkOrder(perksBar)
    local correctOrder = {
        ["Quick Revive"] = 1,
        ["Double Tap Root Beer"] = 2,
        ["Speed Cola"] = 3,
        ["Juggernog"] = 4,
        ["Mule Kick"] = 5
    }

    for _, child in pairs(perksBar:GetChildren()) do
        if child:IsA("Frame") and child:FindFirstChild("Icon") then
            local name = child.Name
            if correctOrder[name] then
                child.LayoutOrder = correctOrder[name]
            else
                child.LayoutOrder = 10 
            end
        end
    end
end

local function ToggleFakePerk(perkName, state)
    local playerGui = player:FindFirstChild("PlayerGui")
    local backpack = player:FindFirstChild("Backpack")
    if not playerGui or not backpack then return end

    local HUD = playerGui:FindFirstChild("HUD")
    if not HUD then return end
    local perksBar = HUD:FindFirstChild("PerksBar")
    if not perksBar then return end
    
    local backpackPerks = backpack:FindFirstChild("Perks")
    if not backpackPerks then
        backpackPerks = Instance.new("Folder")
        backpackPerks.Name = "Perks"
        backpackPerks.Parent = backpack
    end

    if state then
        if not backpackPerks:FindFirstChild(perkName) then
            local bool = Instance.new("BoolValue")
            bool.Name = perkName
            bool.Value = true
            bool.Parent = backpackPerks
        end

        if not perksBar:FindFirstChild(perkName) then
            local imageId = PerkImages[perkName] or "rbxassetid://0"
            
            local template = nil
            for _, child in pairs(perksBar:GetChildren()) do
                if child:IsA("Frame") and child:FindFirstChild("Icon") then
                    template = child
                    break
                end
            end

            local newPerk
            if template then
                newPerk = template:Clone()
                newPerk.Name = perkName
                newPerk:FindFirstChild("Icon").Image = imageId
            else
                newPerk = Instance.new("Frame")
                newPerk.Name = perkName
                newPerk.Size = UDim2.new(0, 45, 0, 45) 
                newPerk.BackgroundTransparency = 1
                
                local icon = Instance.new("ImageLabel")
                icon.Name = "Icon"
                icon.Size = UDim2.new(1, 0, 1, 0)
                icon.BackgroundTransparency = 1
                icon.Image = imageId
                icon.Parent = newPerk
            end
            
            newPerk.Parent = perksBar
        end
    else
        local bool = backpackPerks:FindFirstChild(perkName)
        if bool then bool:Destroy() end

        local iconFrame = perksBar:FindFirstChild(perkName)
        if iconFrame then iconFrame:Destroy() end
    end
    
    task.wait(0.1)
    FixPerkOrder(perksBar)
end

local PerkFlagsMap = {
    ["Quick Revive"] = "QuickRevive",
    ["Double Tap Root Beer"] = "DoubleTap",
    ["Speed Cola"] = "SpeedCola",
    ["Juggernog"] = "Juggernog",
    ["Mule Kick"] = "MuleKick"
}

task.spawn(function()
    while task.wait(0.5) do
        for perkName, flagName in pairs(PerkFlagsMap) do
            local isEnabled = Flags[flagName]
            ToggleFakePerk(perkName, isEnabled)
        end
    end
end)

-- ==========================================
-- DOUBLE POINTS
-- ==========================================
task.spawn(function()
    while task.wait(0.5) do
        if Flags.DoublePoints then
            local clientRemotes = game.ReplicatedStorage:FindFirstChild("ClientRemotes")
            if clientRemotes then
                local clientDiff = clientRemotes:FindFirstChild("ClientDiff")
                if clientDiff then
                    pcall(function()
                        clientDiff:FireServer("AddPoints", 999999)
                        clientDiff:FireServer("Kill", 999999)
                        clientDiff:FireServer("Headshot", 999999)
                    end)
                end
            end
        end
    end
end)

-- ==========================================
-- TRIGGERBOT (AUTO-SHOOT WITH WALL CHECK)
-- ==========================================
task.spawn(function()
    while task.wait(0.1) do
        if Flags.Triggerbot then
            local char = player.Character
            if not char then continue end
            local hrp = char:FindFirstChild("HumanoidRootPart")
            if not hrp then continue end

            local baddies = Workspace:FindFirstChild("Baddies")
            if baddies then
                local closestZombie = nil
                local shortestDist = 30

                for _, zombie in ipairs(baddies:GetChildren()) do
                    if zombie:IsA("Model") then
                        local zHrp = zombie:FindFirstChild("HumanoidRootPart")
                        local zHum = zombie:FindFirstChildOfClass("Humanoid")
                        if zHrp and zHum and zHum.Health > 0 then
                            local dist = (zHrp.Position - hrp.Position).Magnitude
                            if dist < shortestDist then
                                -- WALL CHECK (RAYCAST)
                                local rayOrigin = hrp.Position
                                local rayDirection = (zHrp.Position - rayOrigin).Unit * dist
                                local raycastParams = RaycastParams.new()
                                raycastParams.FilterType = Enum.RaycastFilterType.Blacklist
                                raycastParams.FilterDescendantsInstances = {char, zombie}

                                local rayResult = Workspace:Raycast(rayOrigin, rayDirection, raycastParams)
                                
                                if not rayResult or rayResult.Instance:IsDescendantOf(zombie) then
                                    shortestDist = dist
                                    closestZombie = zHrp
                                end
                            end
                        end
                    end
                end

                if closestZombie then
                    workspace.CurrentCamera.CFrame = CFrame.new(workspace.CurrentCamera.CFrame.Position, closestZombie.Position)
                    VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 0)
                    task.wait(0.05)
                    VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 0)
                end
            end
        end
    end
end)

-- ==========================================
-- TELEPORT FUNCTIONS
-- ==========================================
function TeleportToMysteryBox()
    local char = player.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    local targetBox = nil
    for _, v in ipairs(Workspace:GetDescendants()) do
        if v:IsA("Model") and v.Name:find("MysteryBox") then
            targetBox = v
            break
        end
    end

    if targetBox then
        local boxPart = targetBox:FindFirstChildWhichIsA("BasePart")
        if boxPart then
            local forwardOffset = boxPart.CFrame.LookVector * 4
            local targetPos = boxPart.Position + forwardOffset
            hrp.CFrame = CFrame.new(targetPos + Vector3.new(0, 3, 0))
            print("[Teleport] Teleported to Mystery Box")
        end
    else
        warn("[Teleport] Mystery Box not found in Workspace!")
    end
end

function TeleportToCoords(coordName)
    if coordName == "School_MysteryBox" then
        TeleportToMysteryBox()
        return
    end
    
    local targetPos = TeleportCoords[coordName]
    if not targetPos then 
        warn("[Teleport] Coordinates not found for:", coordName)
        return 
    end

    local char = player.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    hrp.CFrame = CFrame.new(targetPos + Vector3.new(0, 3, 0))
    print("[Teleport] Teleported to:", coordName)
end

print("[Grondex Hub] main loaded — v2.5.3")