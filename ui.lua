local WindUI = loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"))()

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

_G.LazarusFlags = _G.LazarusFlags or {
    InstantKill = false, InfAmmo = false, NoRecoil = false, FOVEnabled = false,
    FOVValue = 70, ZombieESP = false, BoxESP = false, PaPESP = false, PerkESP = false,
    Noclip = false, Speed = false, RainbowGun = false, QuickRevive = false,
    DoubleTap = false, SpeedCola = false, Juggernog = false, MuleKick = false,
    DoublePoints = false, Triggerbot = false,
    WeaponModsEnabled = false, RapidFire = false, AlwaysAuto = false,
    NoSpread = false, NoSway = false, InstantReload = false, InfPenetration = false,
    DamageMode = "Normal", CustomDamageVal = 1000,
}
local Flags = _G.LazarusFlags

local MainTab = Window:Tab({ Title = "Main", Icon = "home" })
MainTab:Toggle({ Title = "Instant Kill", Icon = "sword", Callback = function(s) Flags.InstantKill = s end })
MainTab:Toggle({ Title = "Triggerbot", Icon = "target", Callback = function(s) Flags.Triggerbot = s end })
MainTab:Toggle({ Title = "Double Points", Icon = "star", Callback = function(s) Flags.DoublePoints = s end })
MainTab:Toggle({ Title = "Infinite Ammo", Icon = "package", Callback = function(s) Flags.InfAmmo = s end })
MainTab:Toggle({ Title = "No Recoil", Icon = "crosshair", Callback = function(s) Flags.NoRecoil = s end })

local WeaponTab = Window:Tab({ Title = "Weapons", Icon = "crosshair" })
WeaponTab:Toggle({ Title = "Enable Weapon Mods", Icon = "power", Callback = function(s) Flags.WeaponModsEnabled = s end })
WeaponTab:Divider()
WeaponTab:Toggle({ Title = "Rapid Fire", Icon = "zap", Callback = function(s) Flags.RapidFire = s end })
WeaponTab:Toggle({ Title = "Force Always Auto", Icon = "repeat", Callback = function(s) Flags.AlwaysAuto = s end })
WeaponTab:Toggle({ Title = "No Weapon Spread", Icon = "crosshair", Callback = function(s) Flags.NoSpread = s end })
WeaponTab:Toggle({ Title = "No Scope Sway", Icon = "eye", Callback = function(s) Flags.NoSway = s end })
WeaponTab:Toggle({ Title = "Instant Reload", Icon = "clock", Callback = function(s) Flags.InstantReload = s end })
WeaponTab:Toggle({ Title = "Infinite Penetration", Icon = "target", Callback = function(s) Flags.InfPenetration = s end })
WeaponTab:Dropdown({
    Title = "Damage Preset", Icon = "sword", Value = "Normal",
    Options = {"Normal", "Custom", "One-Shot"},
    Callback = function(c) Flags.DamageMode = c end
})
WeaponTab:Slider({
    Title = "Custom Damage", Icon = "sword",
    Value = { Min = 20, Max = 1000, Default = 1000 },
    Callback = function(v) Flags.CustomDamageVal = v end
})

local PerksTab = Window:Tab({ Title = "Perks", Icon = "beer" })
PerksTab:Toggle({ Title = "Quick Revive", Icon = "heart", Callback = function(s) Flags.QuickRevive = s end })
PerksTab:Toggle({ Title = "Double Tap", Icon = "zap", Callback = function(s) Flags.DoubleTap = s end })
PerksTab:Toggle({ Title = "Speed Cola", Icon = "wind", Callback = function(s) Flags.SpeedCola = s end })
PerksTab:Toggle({ Title = "Juggernog", Icon = "shield", Callback = function(s) Flags.Juggernog = s end })
PerksTab:Toggle({ Title = "Mule Kick", Icon = "box", Callback = function(s) Flags.MuleKick = s end })

local TeleportTab = Window:Tab({ Title = "Teleports", Icon = "map-pin" })
TeleportTab:Paragraph({ Title = "Graduation (School)" })
TeleportTab:Button({ Title = "Power Switch", Icon = "power", Callback = function() TeleportToCoords("School_Power") end })
TeleportTab:Button({ Title = "Pack-a-Punch", Icon = "zap", Callback = function() TeleportToCoords("School_PaP") end })
TeleportTab:Button({ Title = "Pack-a-Punch Key", Icon = "key", Callback = function() TeleportToCoords("School_PaPKey") end })
TeleportTab:Button({ Title = "Mystery Box", Icon = "box", Callback = function() TeleportToCoords("School_MysteryBox") end })
TeleportTab:Button({ Title = "Quick Revive", Icon = "heart", Callback = function() TeleportToCoords("School_QuickRevive") end })
TeleportTab:Button({ Title = "Juggernog", Icon = "shield", Callback = function() TeleportToCoords("School_Juggernog") end })
TeleportTab:Button({ Title = "Double Tap", Icon = "zap", Callback = function() TeleportToCoords("School_DoubleTap") end })
TeleportTab:Button({ Title = "Speed Cola", Icon = "wind", Callback = function() TeleportToCoords("School_SpeedCola") end })
TeleportTab:Button({ Title = "Mule Kick", Icon = "box", Callback = function() TeleportToCoords("School_MuleKick") end })

local VisualTab = Window:Tab({ Title = "Visual", Icon = "eye" })
VisualTab:Toggle({ Title = "FOV Changer", Icon = "maximize", Callback = function(s) Flags.FOVEnabled = s end })
VisualTab:Slider({ Title = "FOV Value", Icon = "move", Value = { Min = 60, Max = 120, Default = 70 }, Callback = function(v) Flags.FOVValue = v end })
VisualTab:Divider()
VisualTab:Toggle({ Title = "Rainbow Gun", Icon = "sparkles", Callback = function(s) Flags.RainbowGun = s end })

local EspTab = Window:Tab({ Title = "ESP", Icon = "scan" })
EspTab:Toggle({ Title = "Zombie ESP", Icon = "skull", Callback = function(s) Flags.ZombieESP = s end })
EspTab:Toggle({ Title = "Mystery Box ESP", Icon = "box", Callback = function(s) Flags.BoxESP = s end })
EspTab:Toggle({ Title = "Pack-a-Punch ESP", Icon = "zap", Callback = function(s) Flags.PaPESP = s end })
EspTab:Toggle({ Title = "Perk Machines ESP", Icon = "beer", Callback = function(s) Flags.PerkESP = s end })

local MiscTab = Window:Tab({ Title = "Misc", Icon = "settings-2" })
MiscTab:Toggle({ Title = "Speed", Icon = "wind", Callback = function(s) Flags.Speed = s end })
MiscTab:Toggle({ Title = "Noclip", Icon = "ghost", Callback = function(s) Flags.Noclip = s end })
MiscTab:Divider()
MiscTab:Paragraph({ Title = "Keybinds (PC Only)" })
MiscTab:Keybind({ Title = "Toggle Noclip", Icon = "ghost", Value = "N", Callback = function(s) Flags.Noclip = s end })
MiscTab:Keybind({ Title = "Toggle Speed", Icon = "wind", Value = "X", Callback = function(s) Flags.Speed = s end })
MiscTab:Keybind({ Title = "Toggle Triggerbot", Icon = "target", Value = "G", Callback = function(s) Flags.Triggerbot = s end })
MiscTab:Divider()
MiscTab:Button({ Title = "Unload Script", Icon = "power", Callback = function() 
    Flags.InstantKill = false; Flags.InfAmmo = false; Flags.WeaponModsEnabled = false; Flags.Triggerbot = false
    pcall(function() Window:Destroy() end) 
end })

local CreditsTab = Window:Tab({ Title = "Credits", Icon = "users" })
CreditsTab:Paragraph({ Title = "Creator", Desc = "Noxis-spec" })
CreditsTab:Paragraph({ Title = "UI Design", Desc = "WindUI by Footagesus" })

local AboutTab = Window:Tab({ Title = "About", Icon = "info" })
AboutTab:Paragraph({ Title = "Version", Desc = "3.1.0" })
AboutTab:Paragraph({ Title = "Features", Desc = "Instant Kill, Triggerbot, Double Points, Infinite Ammo, No Recoil, Weapon Mods, Perks, Teleports, ESP, Keybinds" })
AboutTab:Paragraph({ Title = "Warning", Desc = "Use on alternate accounts only." })

print("[Grondex Hub] UI loaded — v3.1.0")