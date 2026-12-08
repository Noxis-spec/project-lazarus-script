-- ==========================================
-- WEAPONS TAB
-- ==========================================
local WeaponTab = Window:Tab({ Title = "Weapons", Icon = "crosshair" })

-- ГЛАВНЫЙ ТУМБЛЕР
WeaponTab:Toggle({
    Title    = "Enable Weapon Mods",
    Desc     = "Master switch for all weapon mods",
    Icon     = "power",
    Value    = false,
    Callback = function(state) Flags.WeaponModsEnabled = state end,
})

WeaponTab:Divider()

-- ОТДЕЛЬНЫЕ ТУМБЛЕРЫ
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