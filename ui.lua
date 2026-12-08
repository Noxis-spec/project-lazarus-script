--[[
    ============================================================
    Grondex Hub — UI Menu
    ============================================================
    Author: Noxis-spec
    GitHub: https://github.com/Noxis-spec/project-lazarus-script
    Version: 1.9.0 (Full Uncompressed)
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
    Noclip      = false,
    Speed       = false,
    RainbowGun  = false,
    QuickRevive = false,
    DoubleTap   = false,
    SpeedCola   = false,
    Juggernog   = false,
    MuleKick    = false,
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

local MainTab = Window:Tab({ Title = "Main", Icon = "home" })

MainTab:Toggle({
    Title    = "Instant Kill",
    Desc     = "Zombies die from one bullet",
    Icon     = "sword",
    Value    = false,
    Callback = function(state) Flags.InstantKill = state end,
})

MainTab:Toggle({
    Title    = "Infinite Ammo",
    Desc     = "Magazine always full, no reload",
    Icon     = "package",
    Value    = false,
    Callback = function(state) Flags.InfAmmo = state end,
})

MainTab:Toggle({
    Title    = "No Recoil",
    Desc     = "Camera stays stable while shooting",
    Icon     = "crosshair",
    Value    = false,
    Callback = function(state) Flags.NoRecoil = state end,
})

local PerksTab = Window:Tab({ Title = "Perks", Icon = "beer" })

PerksTab:Toggle({
    Title    = "Quick Revive",
    Desc     = "Visual icon in HUD",
    Icon     = "heart",
    Value    = false,
    Callback = function(state) Flags.QuickRevive = state end,
})

PerksTab:Toggle({
    Title    = "Double Tap Root Beer",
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

local TeleportTab = Window:Tab({ Title = "Teleports", Icon = "map-pin" })

TeleportTab:Paragraph({
    Title = "Graduation (School)",
    Desc  = "Coordinates"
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

TeleportTab:Divider()

TeleportTab:Paragraph({
    Title = "Research (Lab)",
    Desc  = "Smart Search"
})

TeleportTab:Button({
    Title    = "Power Switch",
    Icon     = "power",
    Callback = function() TPG_Lab_Power() end,
})

TeleportTab:Button({
    Title    = "Pack-a-Punch",
    Icon     = "zap",
    Callback = function() TPG_Lab_PaP() end,
})

TeleportTab:Button({
    Title    = "Mystery Box",
    Icon     = "box",
    Callback = function() TeleportToMysteryBox() end,
})

TeleportTab:Button({
    Title    = "Quick Revive",
    Icon     = "heart",
    Callback = function() TPG_Lab_QuickRevive() end,
})

TeleportTab:Button({
    Title    = "Juggernog",
    Icon     = "shield",
    Callback = function() TPG_Lab_Juggernog() end,
})

TeleportTab:Button({
    Title    = "Double Tap",
    Icon     = "zap",
    Callback = function() TPG_Lab_DoubleTap() end,
})

TeleportTab:Button({
    Title    = "Speed Cola",
    Icon     = "wind",
    Callback = function() TPG_Lab_SpeedCola() end,
})

TeleportTab:Button({
    Title    = "Mule Kick",
    Icon     = "box",
    Callback = function() TPG_Lab_MuleKick() end,
})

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
        Flags.NoRecoil    = false
        Flags.FOVEnabled  = false
        Flags.ZombieESP   = false
        Flags.BoxESP      = false
        Flags.PaPESP      = false
        Flags.Noclip      = false
        Flags.Speed       = false
        Flags.RainbowGun  = false
        Flags.QuickRevive = false
        Flags.DoubleTap   = false
        Flags.SpeedCola   = false
        Flags.Juggernog   = false
        Flags.MuleKick    = false
        pcall(function() Window:Destroy() end)
    end,
})

local CreditsTab = Window:Tab({ Title = "Credits", Icon = "users" })

CreditsTab:Paragraph({
    Title = "Grondex Hub",
    Desc  = "A Project Lazarus: ZOMBIES script.",
})

CreditsTab:Divider()

CreditsTab:Paragraph({
    Title = "Creator",
    Desc  = "Noxis-spec\nGitHub: github.com/Noxis-spec",
})

CreditsTab:Paragraph({
    Title = "UI Design",
    Desc  = "Powered by WindUI (Footagesus)",
})

local AboutTab = Window:Tab({ Title = "About", Icon = "info" })

AboutTab:Paragraph({
    Title = "Version",
    Desc  = "1.9.0",
})

AboutTab:Paragraph({
    Title = "Features",
    Desc  = "Instant Kill, Inf Ammo, No Recoil, FOV, Rainbow Gun, ESP, Speed, Noclip, Visual Perks, Teleports.",
})

AboutTab:Paragraph({
    Title = "Warning",
    Desc  = "Use on alternate accounts only.",
})

print("[Grondex Hub] UI loaded — v1.9.0")