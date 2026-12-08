--[[
    ============================================================
    Grondex Hub — Main Logic
    ============================================================
    Author: Noxis-spec
    GitHub: https://github.com/Noxis-spec/project-lazarus-script
    Version: 2.8.0 (Bypass & GC Ammo)
    ============================================================
--]]

if not game:IsLoaded() then game.Loaded:Wait() end

local Players    = game:GetService("Players")
local Workspace  = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local player     = Players.LocalPlayer

local ONE_SHOT_DMG = 999999
local MAX_AMMO     = 67 -- Фиксируем на 67 как в том скрипте

local ZOMBIE_ESP_COLOR = Color3.fromRGB(255, 0, 0)
local BOX_ESP_COLOR    = Color3.fromRGB(255, 255, 255)
local PAP_ESP_COLOR    = Color3.fromRGB(100, 150, 255)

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
-- BYPASS & HOOKS
-- ==========================================
-- Хук на Namecall для блокировки античита и подмены данных
local oldNamecall
oldNamecall = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
    local method = getnamecallmethod()
    local args = {...}
    
    -- Блокируем проверки античита
    if self.Name == "SendData" and (method == "FireServer" or method == "fireServer") then
        local eventName = args[1]
        if type(eventName) == "string" then
            if eventName == "AC Tamper" or eventName == "MemCheck" or eventName == "ZombieBox" or eventName == "ESP" then
                return -- Игнорируем проверку
            end
        end
    end

    -- Instant Kill
    if self.Name == "Damage" and (method == "FireServer" or method == "fireServer") and Flags.InstantKill then
        if type(args[1]) == "table" and args[1]["Damage"] ~= nil then
            args[1]["Damage"] = ONE_SHOT_DMG
            return oldNamecall(self, unpack(args))
        end
    end
    
    return oldNamecall(self, ...)
end))

-- Хук на NewIndex для блокировки сброса скорости
local oldNewIndex
oldNewIndex = hookmetamethod(game, "__newindex", newcclosure(function(self, idx, val)
    if not checkcaller() and self:IsA("Humanoid") then
        if idx == "WalkSpeed" and Flags.Speed then
            return oldNewIndex(self, idx, 60)
        end
    end
    return oldNewIndex(self, idx, val)
end))

-- ==========================================
-- GC SCAN (ПАТРОНЫ)
-- ==========================================
local activeWeaponTable = nil
local ammoUpvalues = {}

local function scanAndModifyGC()
    if not getgc then return end
    local getinfo = debug.getinfo or getinfo
    if not getinfo then return end
    
    local tempAmmoUpvalues = {}
    
    for _, f in ipairs(getgc()) do
        if type(f) == "function" then
            local infoOk, info = pcall(getinfo, f)
            if infoOk and info and info.source and info.source:find("WeaponScript") then
                for i = 1, 60 do
                    local ok, name, val = pcall(debug.getupvalue, f, i)
                    if not ok or not name then break end
                    
                    if type(val) == "table" and val.WeaponName and (val.FireTime or val.Semi ~= nil) then
                        activeWeaponTable = val
                    end
                    
                    if name == "Ammo" then
                        table.insert(tempAmmoUpvalues, {func = f, index = i})
                    elseif name == "MagSize" then
                        table.insert(tempAmmoUpvalues, {func = f, index = i})
                    end
                    
                    if Flags.InfAmmo then
                        if name == "Ammo" then pcall(debug.setupvalue, f, i, MAX_AMMO) end
                        if name == "MagSize" then pcall(debug.setupvalue, f, i, MAX_AMMO) end
                    end
                end
            end
        end
    end
    
    if #tempAmmoUpvalues > 0 then
        ammoUpvalues = tempAmmoUpvalues
    end
end

RunService.RenderStepped:Connect(function()
    if Flags.InfAmmo then
        if activeWeaponTable then
            activeWeaponTable.Ammo = MAX_AMMO
            activeWeaponTable.MagSize = MAX_AMMO
        end
        for _, loc in ipairs(ammoUpvalues) do
            pcall(debug.setupvalue, loc.func, loc.index, MAX_AMMO)
        end
    end
end)

task.spawn(function()
    while task.wait(0.3) do
        if Flags.InfAmmo then
            scanAndModifyGC()
        end
    end
end)

-- ==========================================
-- ОСТАЛЬНОЙ КОД (ESP, FOV, SPEED, NOCLIP)
-- ==========================================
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
        if Flags.Speed then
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

-- ESP LOGIC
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
    while task.wait(1) do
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

-- TELEPORT FUNCTIONS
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
        end
    end
end

function TeleportToCoords(coordName)
    if coordName == "School_MysteryBox" then
        TeleportToMysteryBox()
        return
    end
    local targetPos = TeleportCoords[coordName]
    if not targetPos then return end
    local char = player.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    hrp.CFrame = CFrame.new(targetPos + Vector3.new(0, 3, 0))
end

-- TRIGGERBOT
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

print("[Grondex Hub] main loaded — v2.8.0")