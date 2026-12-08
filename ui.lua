--[[
    ============================================================
    Grondex Hub — UI Menu
    ============================================================
    Author: Noxis-spec
    GitHub: https://github.com/Noxis-spec/project-lazarus-script
    Version: 3.1.1 (Stable)
    ============================================================
--]]

if not game:IsLoaded() then game.Loaded:Wait() end

-- 1. ЗАГРУЖАЕМ БИБЛИОТЕКУ
local WindUI = loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"))()

-- 2. СОЗДАЕМ ОКНО (ОБЯЗАТЕЛЬНО ДО ВКЛАДОК)
local Window = WindUI:CreateWindow({
    Title       = "Grondex Hub",
    Icon        = "skull",
    Author      = "By Noxis",
    Folder      = "GrondexHub",
    Size        = UDim2.fromOffset(500, 520),
    Transparent = true,
    Theme       = "Dark",
    Resizable   = true,
})

-- 3. СОЗДАЕМ ФЛАГИ (если их нет, они создадутся)
_G.LazarusFlags = _G.LazarusFlags or {
    InstantKill = false, InfAmmo = false, NoRecoil = false,
    FOVEnabled = false, FOVValue = 70, ZombieESP = false, BoxESP = false,
    PaPESP = false, PerkESP = false, Noclip = false, Speed = false,
    RainbowGun = false, QuickRevive = false, DoubleTap = false,
    SpeedCola = false, Juggernog = false, MuleKick = false,
    DoublePoints = false, Triggerbot = false,
    RapidFire = false,
}
local Flags = _G.LazarusFlags

-- ==========================================
-- ВКЛАДКА MAIN
-- ==========================================
local MainTab = Window:Tab({ Title = "Main", Icon = "home" })

MainTab:Toggle({
    Title    = "Instant Kill",
    Desc     = "Zombies die from one bullet",
    Icon     = "sword",
    Value    = false,
    Callback = function(state) Flags.InstantKill = state end,
})

MainTab:Toggle({
    Title    = "Triggerbot",
    Desc     = "Automatically aims and shoots",
    Icon     = "target",
    Value    = false,
    Callback = function(state) Flags.Triggerbot = state end,
})

MainTab:Toggle({
    Title    = "Double Points",
    Desc     = "Tries to multiply points",
    Icon     = "star",
    Value    = false,
    Callback = function(state) Flags.DoublePoints = state end,
})

MainTab:Toggle({
    Title    = "Infinite Ammo",
    Desc     = "Magazine always full",
    Icon     = "package",
    Value    = false,
    Callback = function(state) Flags.InfAmmo = state end,
})

MainTab:Toggle({
    Title    = "No Recoil",
    Desc     = "Camera stays stable",
    Icon     = "crosshair",
    Value    = false,
    Callback = function(state) Flags.NoRecoil = state end,
})

-- ==========================================
-- ВКЛАДКА WEAPONS (Пока только Rapid Fire)
-- ==========================================
local WeaponTab = Window:Tab({ Title = "Weapons", Icon = "crosshair" })

WeaponTab:Toggle({
    Title    = "Rapid Fire (Test)",
    Desc     = "Shoot very fast",
    Icon     = "zap",
    Value    = false,
    Callback = function(state) Flags.RapidFire = state end,
})

-- ==========================================
-- ВКЛАДКА PERKS
-- ==========================================
local PerksTab = Window:Tab({ Title = "Perks", Icon = "beer" })

PerksTab:Toggle({
    Title    = "Quick Revive",
    Desc     = "Visual icon in HUD",
    Icon     = "heart",
    Value    = false,
    Callback = function(state) Flags.QuickRevive = state end,
})

PerksTab:Toggle({
    Title    = "Double Tap",
    Desc     = "Visual icon in HUD",
    Icon     = "zap",
    Value    = false,
    Callback = function(state) Flags.DoubleTap = state end,
})

PerksTab:Toggle({
    Title    = "Speed Cola",
    Desc     = "Visual icon in HUD",
    Icon     = "wind",
    Value    = false,
    Callback = function(state) Flags.SpeedCola = state end,
})

PerksTab:Toggle({
    Title    = "Juggernog",
    Desc     = "Visual icon in HUD",
    Icon     = "shield",
    Value    = false,
    Callback = function(state) Flags.Juggernog = state end,
})

PerksTab:Toggle({
    Title    = "Mule Kick",
    Desc     = "Visual icon in HUD",
    Icon     = "box",
    Value    = false,
    Callback = function(state) Flags.MuleKick = state end,
})

-- ==========================================
-- ВКЛАДКА TELEPORTS
-- ==========================================
local TeleportTab = Window:Tab({ Title = "Teleports", Icon = "map-pin" })

TeleportTab:Paragraph({
    Title = "Graduation (School)",
    Desc  = "Teleports for the School map"
})

TeleportTab:Button({
    Title    = "Power Switch",
    Icon     = "power",
    Callback = function() TeleportToCoords("School_Power") end,
})

TeleportTab:Button({
    Title    = "Pack-a-Punch",
    Icon     = "zap",
    Callback = function() TeleportToCoords("School_PaP") end,
})

TeleportTab:Button({
    Title    = "Pack-a-Punch Key",
    Icon     = "key",
    Callback = function() TeleportToCoords("School_PaPKey") end,
})

TeleportTab:Button({
    Title    = "Mystery Box",
    Icon     = "box",
    Callback = function() TeleportToCoords("School_MysteryBox") end,
})

TeleportTab:Button({
    Title    = "Quick Revive",
    Icon     = "heart",
    Callback = function() TeleportToCoords("School_QuickRevive") end,
})

TeleportTab:Button({
    Title    = "Juggernog",
    Icon     = "shield",
    Callback = function() TeleportToCoords("School_Juggernog") end,
})

TeleportTab:Button({
    Title    = "Double Tap",
    Icon     = "zap",
    Callback = function() TeleportToCoords("School_DoubleTap") end,
})

TeleportTab:Button({
    Title    = "Speed Cola",
    Icon     = "wind",
    Callback = function() TeleportToCoords("School_SpeedCola") end,
})

TeleportTab:Button({
    Title    = "Mule Kick",
    Icon     = "box",
    Callback = function() TeleportToCoords("School_MuleKick") end,
})

-- ==========================================
-- ВКЛАДКА VISUAL
-- ==========================================
local VisualTab = Window:Tab({ Title = "Visual", Icon = "eye" })

VisualTab:Toggle({
    Title    = "FOV Changer",
    Icon     = "maximize",
    Value    = false,
    Callback = function(state) Flags.FOVEnabled = state end,
})

VisualTab:Slider({
    Title    = "FOV Value",
    Icon     = "move",
    Value    = { Min = 60, Max = 120, Default = 70 },
    Callback = function(value) Flags.FOVValue = value end,
})

VisualTab:Divider()

VisualTab:Toggle({
    Title    = "Rainbow Gun",
    Icon     = "sparkles",
    Value    = false,
    Callback = function(state) Flags.RainbowGun = state end,
})

-- ==========================================
-- ВКЛАДКА ESP
-- ==========================================
local EspTab = Window:Tab({ Title = "ESP", Icon = "scan" })

EspTab:Toggle({
    Title    = "Zombie ESP",
    Icon     = "skull",
    Value    = false,
    Callback = function(state) Flags.ZombieESP = state end,
})

EspTab:Toggle({
    Title    = "Mystery Box ESP",
    Icon     = "box",
    Value    = false,
    Callback = function(state) Flags.BoxESP = state end,
})

EspTab:Toggle({
    Title    = "Pack-a-Punch ESP",
    Icon     = "zap",
    Value    = false,
    Callback = function(state) Flags.PaPESP = state end,
})

EspTab:Toggle({
    Title    = "Perk Machines ESP",
    Icon     = "beer",
    Value    = false,
    Callback = function(state) Flags.PerkESP = state end,
})

-- ==========================================
-- ВКЛАДКА MISC
-- ==========================================
local MiscTab = Window:Tab({ Title = "Misc", Icon = "settings-2" })

MiscTab:Toggle({
    Title    = "Speed",
    Icon     = "wind",
    Value    = false,
    Callback = function(state) Flags.Speed = state end,
})

MiscTab:Toggle({
    Title    = "Noclip",
    Icon     = "ghost",
    Value    = false,
    Callback = function(state) Flags.Noclip = state end,
})

MiscTab:Divider()

MiscTab:Button({
    Title    = "Unload Script",
    Icon     = "power",
    Callback = function()
        Flags.InstantKill = false
        Flags.InfAmmo     = false
        Flags.RapidFire   = false
        pcall(function() Window:Destroy() end)
    end,
})

-- ==========================================
-- ВКЛАДКА CREDITS
-- ==========================================
local CreditsTab = Window:Tab({ Title = "Credits", Icon = "users" })

CreditsTab:Paragraph({
    Title = "Grondex Hub",
    Desc  = "A Project Lazarus: ZOMBIES script.",
})

CreditsTab:Divider()

CreditsTab:Paragraph({
    Title = "Creator",
    Desc  = "Noxis-spec",
})

CreditsTab:Paragraph({
    Title = "UI Design",
    Desc  = "Powered by WindUI",
})

-- ==========================================
-- ВКЛАДКА ABOUT
-- ==========================================
local AboutTab = Window:Tab({ Title = "About", Icon = "info" })

AboutTab:Paragraph({
    Title = "Version",
    Desc  = "3.1.1",
})

AboutTab:Paragraph({
    Title = "Features",
    Desc  = "Instant Kill, Triggerbot, Double Points, Inf Ammo, No Recoil, Rapid Fire, ESP, Teleports, Keybinds",
})

print("[Grondex Hub] UI loaded — v3.1.1")