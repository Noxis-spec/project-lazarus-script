--[[
    ============================================================
    Grondex Hub — UI Menu
    ============================================================
    Author: Noxis-spec
    GitHub: https://github.com/Noxis-spec/project-lazarus-script
    Version: 2.5.3 (Weapons Placeholder)
    ============================================================
--]]

if not game:IsLoaded() then game.Loaded:Wait() end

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
    InstantKill = false, InfAmmo = false, NoRecoil = false,
    FOVEnabled = false, FOVValue = 70, ZombieESP = false, BoxESP = false,
    PaPESP = false, PerkESP = false, Noclip = false, Speed = false,
    RainbowGun = false, QuickRevive = false, DoubleTap = false,
    SpeedCola = false, Juggernog = false, MuleKick = false,
    DoublePoints = false, Triggerbot = false,
}
local Flags = _G.LazarusFlags

-- ==========================================
-- MAIN TAB
-- ==========================================
local MainTab = Window:Tab({ Title = "Main", Icon = "home" })

MainTab:Toggle({ Title = "Instant Kill", Desc = "Zombies die from one bullet", Icon = "sword", Value = false, Callback = function(s) Flags.InstantKill = s end })
MainTab:Toggle({ Title = "Triggerbot", Desc = "Automatically aims and shoots", Icon = "target", Value = false, Callback = function(s) Flags.Triggerbot = s end })
MainTab:Toggle({ Title = "Double Points", Desc = "Tries to multiply points", Icon = "star", Value = false, Callback = function(s) Flags.DoublePoints = s end })
MainTab:Toggle({ Title = "Infinite Ammo", Desc = "Magazine always full", Icon = "package", Value = false, Callback = function(s) Flags.InfAmmo = s end })
MainTab:Toggle({ Title = "No Recoil", Desc = "Camera stays stable", Icon = "crosshair", Value = false, Callback = function(s) Flags.NoRecoil = s end })

-- ==========================================
-- WEAPONS TAB (Заглушка)
-- ==========================================
local WeaponTab = Window:Tab({ Title = "Weapons", Icon = "crosshair" })

WeaponTab:Paragraph({
    Title = "Weapon Mods (Coming Soon)",
    Desc  = "Функции модификации оружия (Rapid Fire, No Spread, Instant Reload и т.д.) временно недоступны. Мы работаем над их стабильной интеграцией.\n\nА пока вы можете использовать проверенный опенсорс-хаб для модов оружия."
})

WeaponTab:Button({
    Title = "Open Weapon Mod Hub",
    Desc  = "Copy this link and paste it into your executor",
    Icon = "link",
    Callback = function()
        -- Просто копируем лоадер в буфер обмена (если экзекьютор поддерживает)
        local link = 'loadstring(game:HttpGet("https://scriptblox.com/raw/Project-Lazarus:-ZOMBIES-Project-lazarus-gun-mod-Opensource-240357"))()'
        if setclipboard then
            setclipboard(link)
            WindUI:Notify({ Title = "Copied!", Content = "Link copied to clipboard. Paste it in your executor.", Icon = "check" })
        else
            WindUI:Notify({ Title = "Link", Content = link, Icon = "info" })
        end
    end,
})

-- ==========================================
-- PERKS TAB
-- ==========================================
local PerksTab = Window:Tab({ Title = "Perks", Icon = "beer" })

PerksTab:Toggle({ Title = "Quick Revive", Desc = "Visual icon in HUD", Icon = "heart", Value = false, Callback = function(s) Flags.QuickRevive = s end })
PerksTab:Toggle({ Title = "Double Tap", Desc = "Visual icon in HUD", Icon = "zap", Value = false, Callback = function(s) Flags.DoubleTap = s end })
PerksTab:Toggle({ Title = "Speed Cola", Desc = "Visual icon in HUD", Icon = "wind", Value = false, Callback = function(s) Flags.SpeedCola = s end })
PerksTab:Toggle({ Title = "Juggernog", Desc = "Visual icon in HUD", Icon = "shield", Value = false, Callback = function(s) Flags.Juggernog = s end })
PerksTab:Toggle({ Title = "Mule Kick", Desc = "Visual icon in HUD", Icon = "box", Value = false, Callback = function(s) Flags.MuleKick = s end })

-- ==========================================
-- TELEPORTS TAB
-- ==========================================
local TeleportTab = Window:Tab({ Title = "Teleports", Icon = "map-pin" })

TeleportTab:Paragraph({ Title = "Graduation (School)", Desc = "Teleports for the School map" })
TeleportTab:Button({ Title = "Power Switch", Icon = "power", Callback = function() TeleportToCoords("School_Power") end })
TeleportTab:Button({ Title = "Pack-a-Punch", Icon = "zap", Callback = function() TeleportToCoords("School_PaP") end })
TeleportTab:Button({ Title = "Pack-a-Punch Key", Icon = "key", Callback = function() TeleportToCoords("School_PaPKey") end })
TeleportTab:Button({ Title = "Mystery Box", Icon = "box", Callback = function() TeleportToCoords("School_MysteryBox") end })
TeleportTab:Button({ Title = "Quick Revive", Icon = "heart", Callback = function() TeleportToCoords("School_QuickRevive") end })
TeleportTab:Button({ Title = "Juggernog", Icon = "shield", Callback = function() TeleportToCoords("School_Juggernog") end })
TeleportTab:Button({ Title = "Double Tap", Icon = "zap", Callback = function() TeleportToCoords("School_DoubleTap") end })
TeleportTab:Button({ Title = "Speed Cola", Icon = "wind", Callback = function() TeleportToCoords("School_SpeedCola") end })
TeleportTab:Button({ Title = "Mule Kick", Icon = "box", Callback = function() TeleportToCoords("School_MuleKick") end })

-- ==========================================
-- VISUAL TAB
-- ==========================================
local VisualTab = Window:Tab({ Title = "Visual", Icon = "eye" })

VisualTab:Toggle({ Title = "FOV Changer", Desc = "Change your field of view", Icon = "maximize", Value = false, Callback = function(s) Flags.FOVEnabled = s end })
VisualTab:Slider({ Title = "FOV Value", Desc = "Field of view (60 - 120)", Icon = "move", Value = { Min = 60, Max = 120, Default = 70 }, Callback = function(v) Flags.FOVValue = v end })
VisualTab:Divider()
VisualTab:Toggle({ Title = "Rainbow Gun", Desc = "Weapon changes colors", Icon = "sparkles", Value = false, Callback = function(s) Flags.RainbowGun = s end })

-- ==========================================
-- ESP TAB
-- ==========================================
local EspTab = Window:Tab({ Title = "ESP", Icon = "scan" })

EspTab:Toggle({ Title = "Zombie ESP", Desc = "Red outline around zombies", Icon = "skull", Value = false, Callback = function(s) Flags.ZombieESP = s end })
EspTab:Toggle({ Title = "Mystery Box ESP", Desc = "White outline around the Mystery Box", Icon = "box", Value = false, Callback = function(s) Flags.BoxESP = s end })
EspTab:Toggle({ Title = "Pack-a-Punch ESP", Desc = "Blue outline around Pack-a-Punch", Icon = "zap", Value = false, Callback = function(s) Flags.PaPESP = s end })
EspTab:Toggle({ Title = "Perk Machines ESP", Desc = "Colored outline around perk machines", Icon = "beer", Value = false, Callback = function(s) Flags.PerkESP = s end })

-- ==========================================
-- MISC TAB
-- ==========================================
local MiscTab = Window:Tab({ Title = "Misc", Icon = "settings-2" })

MiscTab:Toggle({ Title = "Speed", Desc = "Move faster than normal", Icon = "wind", Value = false, Callback = function(s) Flags.Speed = s end })
MiscTab:Toggle({ Title = "Noclip", Desc = "Walk through walls", Icon = "ghost", Value = false, Callback = function(s) Flags.Noclip = s end })
MiscTab:Divider()
MiscTab:Paragraph({ Title = "Keybinds (PC Only)", Desc = "Press the assigned key to toggle features" })
MiscTab:Keybind({ Title = "Toggle Noclip", Desc = "Press to walk through walls", Icon = "ghost", Value = "N", Callback = function(s) Flags.Noclip = s end })
MiscTab:Keybind({ Title = "Toggle Speed", Desc = "Press to move fast", Icon = "wind", Value = "X", Callback = function(s) Flags.Speed = s end })
MiscTab:Keybind({ Title = "Toggle Triggerbot", Desc = "Press to enable auto-shoot", Icon = "target", Value = "G", Callback = function(s) Flags.Triggerbot = s end })
MiscTab:Divider()
MiscTab:Button({ Title = "Unload Script", Desc = "Turns off everything and closes the menu", Icon = "power", Callback = function()
    Flags.InstantKill = false; Flags.InfAmmo = false; Flags.Triggerbot = false
    pcall(function() Window:Destroy() end)
end })

-- ==========================================
-- CREDITS TAB
-- ==========================================
local CreditsTab = Window:Tab({ Title = "Credits", Icon = "users" })

CreditsTab:Paragraph({ Title = "Grondex Hub", Desc = "A Project Lazarus: ZOMBIES script built for mobile and PC." })
CreditsTab:Divider()
CreditsTab:Paragraph({ Title = "Creator", Desc = "Noxis-spec\nGitHub: github.com/Noxis-spec" })
CreditsTab:Divider()
CreditsTab:Paragraph({ Title = "Script Logic", Desc = "Noxis-spec" })
CreditsTab:Paragraph({ Title = "UI Design", Desc = "Noxis-spec\nPowered by WindUI (Footagesus)" })
CreditsTab:Paragraph({ Title = "Testing", Desc = "Noxis-spec" })
CreditsTab:Divider()
CreditsTab:Paragraph({ Title = "Special Thanks", Desc = "WindUI by Footagesus\nRoblox Lua community" })

-- ==========================================
-- ABOUT TAB
-- ==========================================
local AboutTab = Window:Tab({ Title = "About", Icon = "info" })

AboutTab:Paragraph({ Title = "About Grondex Hub", Desc = "All-in-one script for Project Lazarus: ZOMBIES. Built to make the game more fun and less grindy. Works on mobile and PC." })
AboutTab:Divider()
AboutTab:Paragraph({ Title = "Version", Desc = "2.5.3" })
AboutTab:Paragraph({ Title = "Author", Desc = "Noxis-spec" })
AboutTab:Paragraph({ Title = "Repository", Desc = "github.com/Noxis-spec/project-lazarus-script" })
AboutTab:Paragraph({ Title = "Tested On", Desc = "Arceus X Neo, Delta, Xeno" })
AboutTab:Paragraph({ Title = "Requirements", Desc = "Executor with hookmetamethod, getrawmetatable, getreg support." })
AboutTab:Divider()
AboutTab:Paragraph({ Title = "Features", Desc = "Instant Kill, Triggerbot, Double Points, Infinite Ammo, No Recoil, FOV Changer, Rainbow Gun, Zombie ESP, Mystery Box ESP, Pack-a-Punch ESP, Perk ESP, Speed, Noclip, Visual Perks, Teleports, Keybinds" })
AboutTab:Divider()
AboutTab:Paragraph({ Title = "Warning", Desc = "Using this script violates Roblox Terms of Service. Use on alternate accounts only. The author is not responsible for any bans." })
AboutTab:Divider()
AboutTab:Paragraph({ Title = "License", Desc = "Free to use, modify and redistribute. Attribution appreciated but not required." })

print("[Grondex Hub] UI loaded — v2.5.3")