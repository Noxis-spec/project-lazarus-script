--[[
    ============================================================
    Grondex Hub — Main Logic
    ============================================================
    Author: Noxis-spec
    GitHub: https://github.com/Noxis-spec/project-lazarus-script
    Version: 3.1.0 (Weapon Mods)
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

-- Цвета для ESP
local ZOMBIE_ESP_COLOR = Color3.fromRGB(255, 0, 0)
local BOX_ESP_COLOR    = Color3.fromRGB(255, 255, 255)
local PAP_ESP_COLOR    = Color3.fromRGB(100, 150, 255)

-- ==========================================
-- FLAGS
-- ==========================================
_G.LazarusFlags = _G.LazarusFlags or {
    -- Main
    InstantKill = false,
    InfAmmo     = false,
    NoRecoil    = false,
    FOVEnabled  = false,
    FOVValue    = 70,
    Triggerbot  = false,
    DoublePoints = false,
    -- ESP
    ZombieESP   = false,
    BoxESP      = false,
    PaPESP      = false,
    PerkESP     = false,
    -- Perks
    QuickRevive = false,
    DoubleTap   = false,
    SpeedCola   = false,
    Juggernog   = false,
    MuleKick    = false,
    -- Misc
    Noclip      = false,
    Speed       = false,
    RainbowGun  = false,
    -- Weapon Mods
    WeaponModsEnabled = false,
    RapidFire   = false,
    AlwaysAuto  = false,
    NoSpread    = false,
    NoSway      = false,
    InstantReload = false,
    InfPenetration = false,
    DamageMode  = "Normal",
    CustomDamageVal = 1000,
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
-- WEAPON MODS (GC SCAN)
-- ==========================================
local activeWeaponTable = nil
local originalStats = {}

local function scanAndModifyGC()
    if not getgc then return end
    local getinfo = debug.getinfo or getinfo
    if not getinfo then return end
    
    for _, f in ipairs(getgc()) do
        if type(f) == "function" then
            local infoOk, info = pcall(getinfo, f)
            if infoOk and info and info.source and info.source:find("WeaponScript") then
                for i = 1, 60 do
                    local ok, name, val = pcall(debug.getupvalue, f, i)
                    if not ok or not name then break end
                    
                    if type(val) == "table" and val.WeaponName and (val.FireTime or val.Semi ~= nil) then
                        activeWeaponTable = val
                        local wName = val.WeaponName
                        
                        if not originalStats[wName] then
                            originalStats[wName] = {
                                Ammo = val.Ammo, MagSize = val.MagSize, StoredAmmo = val.StoredAmmo,
                                MaxAmmo = val.MaxAmmo, FireTime = val.FireTime, Semi = val.Semi,
                                ReloadTime = val.ReloadTime, Penetration = val.Penetration,
                                Sway = val.Sway, Spread = val.Spread and {Min = val.Spread.Min, Max = val.Spread.Max, Movement = val.Spread.Movement} or {Min=0,Max=0,Movement=0},
                                DamageMax = val.Damage and val.Damage.Max or 20, DamageMin = val.Damage and val.Damage.Min or 20
                            }
                        end
                        
                        local def = originalStats[wName]
                        
                        -- Применяем только если ГЛАВНЫЙ тумблер включен
                        if Flags.WeaponModsEnabled then
                            if Flags.RapidFire then val.FireTime = 0.05 else val.FireTime = def.FireTime end
                            if Flags.AlwaysAuto then val.Semi = false else val.Semi = def.Semi end
                            if Flags.InstantReload then val.ReloadTime = 0.01 else val.ReloadTime = def.ReloadTime end
                            if Flags.InfPenetration then val.Penetration = 99 else val.Penetration = def.Penetration end
                            if Flags.NoSway then val.Sway = 0 else val.Sway = def.Sway end
                            
                            if val.Spread then
                                if Flags.NoSpread then
                                    val.Spread.Min = 0; val.Spread.Max = 0; val.Spread.Movement = 0
                                else
                                    val.Spread.Min = def.Spread.Min; val.Spread.Max = def.Spread.Max; val.Spread.Movement = def.Spread.Movement
                                end
                            end
                            
                            if val.Damage then
                                if Flags.DamageMode == "One-Shot" then val.Damage.Max = 99999; val.Damage.Min = 99999
                                elseif Flags.DamageMode == "Custom" then val.Damage.Max = Flags.CustomDamageVal; val.Damage.Min = Flags.CustomDamageVal
                                else val.Damage.Max = def.DamageMax; val.Damage.Min = def.DamageMin end
                            end
                        else
                            -- Если главный выключен, возвращаем всё в норму
                            val.FireTime = def.FireTime
                            val.Semi = def.Semi
                            val.ReloadTime = def.ReloadTime
                            val.Penetration = def.Penetration
                            val.Sway = def.Sway
                            if val.Spread then
                                val.Spread.Min = def.Spread.Min; val.Spread.Max = def.Spread.Max; val.Spread.Movement = def.Spread.Movement
                            end
                            if val.Damage then
                                val.Damage.Max = def.DamageMax; val.Damage.Min = def.DamageMin
                            end
                        end
                    end
                end
            end
        end
    end
end

task.spawn(function()
    while task.wait(0.5) do
        scanAndModifyGC()
    end
end)

-- ==========================================
-- CORE LOGIC (Инф патроны)
-- ==========================================
local hookedAmmo = {}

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
    while task.wait(0.2) do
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

-- ==========================================
-- HOOKS (Instant Kill & Bypass)
-- ==========================================
local oldNamecall
oldNamecall = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
    local method = getnamecallmethod()
    local args = {...}
    
    if self.Name == "SendData" and (method == "FireServer" or method == "fireServer") then
        local eventName = args[1]
        if type(eventName) == "string" then
            if eventName == "AC Tamper" or eventName == "MemCheck" or eventName == "ZombieBox" or eventName == "ESP" then
                return
            end
        end
    end

    if self.Name == "Damage" and (method == "FireServer" or method == "fireServer") and Flags.InstantKill then
        if type(args[1]) == "table" and args[1]["Damage"] ~= nil then
            args[1]["Damage"] = ONE_SHOT_DMG
            return oldNamecall(self, unpack(args))
        end
    end
    
    return oldNamecall(self, ...)
end))

-- ==========================================
-- ОСТАЛЬНОЙ КОД (ESP, FOV, SPEED, NOCLIP, TP, TRIGGERBOT)
-- ==========================================
-- (Вставь сюда свои старые блоки для FOV, Speed, Noclip, ESP, Triggerbot и Teleports. 
-- Они не менялись.)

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
        if Flags.Speed and hum.WalkSpeed ~= 60 then hum.WalkSpeed = 60
        elseif not Flags.Speed and hum.WalkSpeed ~= 16 then hum.WalkSpeed = 16 end
    end
    if Flags.Noclip then
        for _, p in ipairs(char:GetDescendants()) do
            if p:IsA("BasePart") then p.CanCollide = false end
        end
    end
end)

-- ... (Остальной код ESP и Triggerbot) ...

print("[Grondex Hub] main loaded — v3.1.0")