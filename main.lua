--[[
    ============================================================
    Grondex Hub — Main Logic
    ============================================================
    Author: Noxis-spec
    GitHub: https://github.com/Noxis-spec/project-lazarus-script
    Version: 3.1.0 (Step 1: Rapid Fire)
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

-- ==========================================
-- FLAGS
-- ==========================================
_G.LazarusFlags = _G.LazarusFlags or {
    InstantKill = false, InfAmmo = false, NoRecoil = false,
    FOVEnabled = false, FOVValue = 70, ZombieESP = false, BoxESP = false,
    PaPESP = false, PerkESP = false, Noclip = false, Speed = false,
    RainbowGun = false, QuickRevive = false, DoubleTap = false,
    SpeedCola = false, Juggernog = false, MuleKick = false,
    DoublePoints = false, Triggerbot = false,
    RapidFire   = false, -- Новый флаг
}
local Flags = _G.LazarusFlags

-- ==========================================
-- BYPASS (Блокируем проверки)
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
                                FireTime = val.FireTime,
                            }
                        end
                        
                        local def = originalStats[wName]
                        
                        -- Применяем только Rapid Fire
                        if Flags.RapidFire then 
                            val.FireTime = 0.05 
                        else 
                            val.FireTime = def.FireTime 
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
-- ОСТАЛЬНОЙ КОД (ИНФ ПАТРОНЫ)
-- ==========================================
-- (Оставил твою старую систему бесконечных патронов и код для ESP/Телепортов)

-- ... (вставь сюда свой старый код для бесконечных патронов, FOV, Speed, Noclip, ESP, Triggerbot и Teleports) ...

print("[Grondex Hub] main loaded — v3.1.0")