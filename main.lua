--[[
    ============================================================
    Grondex Hub — Main Logic
    ============================================================
    Author: Noxis-spec
    GitHub: https://github.com/Noxis-spec/project-lazarus-script
    Version: 2.6.0 (Kill All Test)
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
    KillAll     = false, -- Новый флаг для Kill All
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
-- CORE LOGIC & BYPASS
-- ==========================================
local hookedAmmo = {}

local mt = getrawmetatable and getrawmetatable(game)
if mt then
    local oldNamecall = mt.__namecall
    setreadonly(mt, false)
    mt.__namecall = newcclosure(function(self, ...)
        local method = getnamecallmethod()
        local args = {...}
        
        -- БЛОКИРУЕМ АНТИЧИТ (Bypass)
        if self.Name == "SendData" and (method == "FireServer" or method == "fireServer") then
            local eventName = args[1]
            if type(eventName) == "string" then
                if eventName == "AC Tamper" or eventName == "MemCheck" or eventName == "ZombieBox" or eventName == "ESP" then
                    return
                end
            end
        end

        -- INSTANT KILL
        if method == "FireServer" and self.Name == "Damage" and Flags.InstantKill then
            if type(args[1]) == "table" and args[1]["Damage"] ~= nil then
                args[1]["Damage"] = ONE_SHOT_DMG
                return oldNamecall(self, unpack(args))
            end
        end
        return oldNamecall(self, ...)
    end)
    setreadonly(mt, true)
end

-- ==========================================
-- KILL ALL FUNCTION (ИЗ ОПЕНСОРСА)
-- ==========================================
local function KillAllZombies()
    local baddies = Workspace:FindFirstChild("Baddies")
    if not baddies then return false, "No zombies found" end
    
    local count = 0
    for _, z in ipairs(baddies:GetChildren()) do
        local hum = z:FindFirstChildOfClass("Humanoid")
        local head = z:FindFirstChild("Head") or z:FindFirstChild("Torso")
        if hum and head and hum.Health > 0 then
            local damageEvent = hum:FindFirstChild("Damage")
            if damageEvent then
                pcall(function()
                    damageEvent:FireServer({
                        Damage = hum.MaxHealth + 1000,
                        BodyPart = head,
                        GibPower = 3,
                        Force = 15,
                        Source = head.Position,
                        WeaponName = "Beretta M9"
                    })
                    count = count + 1
                end)
            end
        end
    end
    return true, "Killed " .. count .. " zombies"
end

-- ==========================================
-- INF AMMO (Оригинальный метод)
-- ==========================================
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
                if n:find("reload") or n:find("reloading") then v.Value = false end
            end
            if (v:IsA("NumberValue") or v:IsA("IntValue")) then
                local n = v.Name:lower()
                if n:find("reload") and not n:find("time") then v.Value = 0 end
            end
        end
    end)
end

local function scanChar(char)
    if not char or not Flags.InfAmmo then return end
    for _, d in ipairs(char:GetDescendants()) do hookAmmoValue(d) end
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
                if n:find("ammo") or n:find("mag") or n:find("clip") then v.Value = MAX_AMMO end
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
        if c:IsA("Tool") then task.wait(0.3) scanChar(char) end
    end)
end)

if player.Character then
    scanChar(player.Character)
    player.Character.ChildAdded:Connect(function(c)
        if c:IsA("Tool") then task.wait(0.3) scanChar(player.Character) end
    end)
end

task.spawn(function()
    while task.wait(AMMO_REFRESH) do
        if not Flags.InfAmmo then continue end
        local char = player.Character
        if char then
            local tool = char:FindFirstChildOfClass("Tool")
            if tool then
                for _, d in ipairs(tool:GetDescendants()) do hookAmmoValue(d) end
                killReloadVars(tool)
            end
        end
    end
end)

task.spawn(function() while task.wait(0.5) do scanReg() end end)
task.spawn(function()
    while task.wait(1) do
        local char = player.Character
        if char then scanChar(char) end
        scanWorkspace()
    end
end)

-- ==========================================
-- ОСТАЛЬНОЙ КОД (FOV, ESP, SPEED, NOCLIP, TP)
-- ==========================================
local originalFOV = Workspace.CurrentCamera.FieldOfView
RunService.RenderStepped:Connect(function()
    local cam = Workspace.CurrentCamera
    if not cam then return end
    if Flags.FOVEnabled then pcall(function() cam.FieldOfView = Flags.FOVValue end)
    else pcall(function() cam.FieldOfView = originalFOV end) end
end)

RunService.RenderStepped:Connect(function()
    local char = player.Character
    if not char then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if hum then
        if Flags.Speed and hum.WalkSpeed ~= 60 then hum.WalkSpeed = 60
        elseif not Flags.Speed and hum.WalkSpeed ~= 16 then hum.WalkSpeed = 16 end
    end
    if Flags.Noclip then
        for _, p in ipairs(char:GetDescendants()) do
            if p:IsA("BasePart") then p.CanCollide = false end
        end
    end
end)

-- ==========================================
-- ESP LOGIC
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
                if baddies then for _, m in ipairs(baddies:GetChildren()) do if m:IsA("Model") then applyZombieESP(m) end end end
            end)
            for model, hl in pairs(zombieCache) do
                if not model.Parent or not hl.Parent then pcall(function() hl:Destroy() end); zombieCache[model] = nil end
            end
        else
            for model, hl in pairs(zombieCache) do pcall(function() hl:Destroy() end); zombieCache[model] = nil end
        end
    end
end)

-- ==========================================
-- TRIGGERBOT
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
                local closestZombie = nil; local shortestDist = 30
                for _, zombie in ipairs(baddies:GetChildren()) do
                    if zombie:IsA("Model") then
                        local zHrp = zombie:FindFirstChild("HumanoidRootPart")
                        local zHum = zombie:FindFirstChildOfClass("Humanoid")
                        if zHrp and zHum and zHum.Health > 0 then
                            local dist = (zHrp.Position - hrp.Position).Magnitude
                            if dist < shortestDist then
                                local rayOrigin = hrp.Position
                                local rayDirection = (zHrp.Position - rayOrigin).Unit * dist
                                local raycastParams = RaycastParams.new()
                                raycastParams.FilterType = Enum.RaycastFilterType.Blacklist
                                raycastParams.FilterDescendantsInstances = {char, zombie}
                                local rayResult = Workspace:Raycast(rayOrigin, rayDirection, raycastParams)
                                if not rayResult or rayResult.Instance:IsDescendantOf(zombie) then
                                    shortestDist = dist; closestZombie = zHrp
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
        if v:IsA("Model") and v.Name:find("MysteryBox") then targetBox = v; break end
    end
    if targetBox then
        local boxPart = targetBox:FindFirstChildWhichIsA("BasePart")
        if boxPart then hrp.CFrame = CFrame.new(boxPart.Position + boxPart.CFrame.LookVector * 4 + Vector3.new(0, 3, 0)) end
    end
end

function TeleportToCoords(coordName)
    if coordName == "School_MysteryBox" then TeleportToMysteryBox(); return end
    local targetPos = TeleportCoords[coordName]
    if not targetPos then return end
    local char = player.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    hrp.CFrame = CFrame.new(targetPos + Vector3.new(0, 3, 0))
end

print("[Grondex Hub] main loaded — v2.6.0")