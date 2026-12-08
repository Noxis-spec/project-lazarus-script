--[[
    ============================================================
    Grondex Hub — UI Menu
    ============================================================
    Author: Noxis-spec
    GitHub: https://github.com/Noxis-spec/project-lazarus-script
    Version: 3.1.0 (Weapon Mods Tab)
    ============================================================
--]]

if not game:IsLoaded() then game.Loaded:Wait() end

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
    -- Weapon Mods Flags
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

local WindUI = loadstring(game:HttpGet(
    "https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"
))()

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

-- ==========================================
-- MAIN TAB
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
-- WEAPONS TAB (НОВАЯ)
-- ==========================================
local WeaponTab = Window:Tab({ Title = "Weapons", Icon = "crosshair" })

WeaponTab:Toggle({
    Title    = "Enable Weapon Mods",
    Desc     = "Master switch for all weapon mods",
    Icon     = "power",
    Value    = false,
    Callback = function(state) Flags.WeaponModsEnabled = state end,
})

WeaponTab:Divider()

WeaponTab:Toggle({
    Title    = "Rapid Fire",
    Desc     = "Shoot very fast",
    Icon     = "zap",
    Value    = false,
    Callback = function(state) Flags.RapidFire = state end,
})

WeaponTab:Toggle({
    Title    = "Force Always Auto",
    Desc     = "Make all guns automatic",
    Icon     = "repeat",
    Value    = false,
    Callback = function(state) Flags.AlwaysAuto = state end,
})

WeaponTab:Toggle({
    Title    = "No Weapon Spread",
    Desc     = "Perfect accuracy",
    Icon     = "crosshair",
    Value    = false,
    Callback = function(state) Flags.NoSpread = state end,
})

WeaponTab:Toggle({
    Title    = "No Scope Sway",
    Desc     = "Scope stays still",
    Icon     = "eye",
    Value    = false,
    Callback = function(state) Flags.NoSway = state end,
})

WeaponTab:Toggle({
    Title    = "Instant Reload",
    Desc     = "No reload time",
    Icon     = "clock",
    Value    = false,
    Callback = function(state) Flags.InstantReload = state end,
})

WeaponTab:Toggle({
    Title    = "Infinite Penetration",
    Desc     = "Shoot through walls",
    Icon     = "target",
    Value    = false,
    Callback = function(state) Flags.InfPenetration = state end,
})

WeaponTab:Dropdown({
    Title    = "Damage Preset",
    Desc     = "Change weapon damage",
    Icon     = "sword",
    Value    = "Normal",
    Options  = {"Normal", "Custom", "One-Shot"},
    Callback = function(choice) Flags.DamageMode = choice end,
})

WeaponTab:Slider({
    Title    = "Custom Damage Value",
    Desc     = "Damage when 'Custom' is selected",
    Icon     = "sword",
    Value    = { Min = 20, Max = 1000, Default = 1000 },
    Callback = function(val) Flags.CustomDamageVal = val end,
})

-- ==========================================
-- PERKS TAB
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
-- TELEPORTS TAB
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
-- VISUAL TAB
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
-- ESP TAB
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
-- MISC TAB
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

MiscTab:Paragraph({
    Title = "Keybinds (PC Only)",
    Desc  = "Press the assigned key to toggle features"
})

MiscTab:Keybind({
    Title    = "Toggle Noclip",
    Icon     = "ghost",
    Value    = "N",
    Callback = function(state) Flags.Noclip = state end,
})

MiscTab:Keybind({
    Title    = "Toggle Speed",
    Icon     = "wind",
    Value    = "X",
    Callback = function(state) Flags.Speed = state end,
})

MiscTab:Keybind({
    Title    = "Toggle Triggerbot",
    Icon     = "target",
    Value    = "G",
    Callback = function(state) Flags.Triggerbot = state end,
})

MiscTab:Divider()

MiscTab:Button({
    Title    = "Unload Script",
    Icon     = "power",
    Callback = function()
        Flags.InstantKill = false
        Flags.InfAmmo     = false
        Flags.NoRecoil    = false
        Flags.FOVEnabled  = false
        Flags.ZombieESP   = false
        Flags.BoxESP      = false
        Flags.PaPESP      = false
        Flags.PerkESP     = false
        Flags.Noclip      = false
        Flags.Speed       = false
        Flags.RainbowGun  = false
        Flags.QuickRevive = false
        Flags.DoubleTap   = false
        Flags.SpeedCola   = false
        Flags.Juggernog   = false
        Flags.MuleKick    = false
        Flags.DoublePoints = false
        Flags.Triggerbot  = false
        Flags.WeaponModsEnabled = false
        pcall(function() Window:Destroy() end)
    end,
})

-- ==========================================
-- CREDITS TAB
-- ==========================================
local CreditsTab = Window:Tab({ Title = "Credits", Icon = "users" })

CreditsTab:Paragraph({
    Title = "Grondex Hub",
    Desc  = "A Project Lazarus: ZOMBIES script built for mobile and PC.",
})

CreditsTab:Divider()

CreditsTab:Paragraph({
    Title = "Creator",
    Desc  = "Noxis-spec\nGitHub: github.com/Noxis-spec",
})

CreditsTab:Divider()

CreditsTab:Paragraph({
    Title = "Script Logic",
    Desc  = "Noxis-spec",
})

CreditsTab:Paragraph({
    Title = "UI Design",
    Desc  = "Noxis-spec\nPowered by WindUI (Footagesus)",
})

CreditsTab:Paragraph({
    Title = "Testing",
    Desc  = "Noxis-spec",
})

CreditsTab:Divider()

CreditsTab:Paragraph({
    Title = "Special Thanks",
    Desc  = "WindUI by Footagesus\nRoblox Lua community",
})

-- ==========================================
-- ABOUT TAB
-- ==========================================
local AboutTab = Window:Tab({ Title = "About", Icon = "info" })

AboutTab:Paragraph({
    Title = "About Grondex Hub",
    Desc  = "All-in-one script for Project Lazarus: ZOMBIES. Built to make the game more fun and less grindy. Works on mobile and PC.",
})

AboutTab:Divider()

AboutTab:Paragraph({
    Title = "Version",
    Desc  = "3.1.0",
})

AboutTab:Paragraph({
    Title = "Author",
    Desc  = "Noxis-spec",
})

AboutTab:Paragraph({
    Title = "Repository",
    Desc  = "github.com/Noxis-spec/project-lazarus-script",
})

AboutTab:Paragraph({
    Title = "Tested On",
    Desc  = "Arceus X Neo, Delta, Xeno",
})

AboutTab:Paragraph({
    Title = "Requirements",
    Desc  = "Executor with hookmetamethod, getrawmetatable, getreg support.",
})

AboutTab:Divider()

AboutTab:Paragraph({
    Title = "Features",
    Desc  = "Instant Kill, Triggerbot, Double Points, Infinite Ammo, No Recoil, Weapon Mods (Rapid Fire, No Spread, etc.), Visual Perks, Teleports, ESP, Keybinds",
})

AboutTab:Divider()

AboutTab:Paragraph({
    Title = "Warning",
    Desc  = "Using this script violates Roblox Terms of Service. Use on alternate accounts only. The author is not responsible for any bans.",
})

AboutTab:Divider()

AboutTab:Paragraph({
    Title = "License",
    Desc  = "Free to use, modify and redistribute. Attribution appreciated but not required.",
})

print("[Grondex Hub] UI loaded — v3.1.0")