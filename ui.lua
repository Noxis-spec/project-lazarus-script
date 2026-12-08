-- ========== СЕКЦИЯ 2: ЛАБА (RESEARCH) ==========
TeleportTab:Paragraph({
    Title = "Research (Lab)",
    Desc  = "Coordinates"
})

TeleportTab:Button({
    Title    = "Power Switch",
    Icon     = "power",
    Callback = function() TeleportToCoords("Lab_Power") end,
})

TeleportTab:Button({
    Title    = "Pack-a-Punch",
    Icon     = "zap",
    Callback = function() TeleportToCoords("Lab_PaP") end,
})

TeleportTab:Button({
    Title    = "Mystery Box",
    Icon     = "box",
    Callback = function() TeleportToCoords("Lab_MysteryBox") end, -- Вызовет умный поиск ящика
})

TeleportTab:Button({
    Title    = "Quick Revive",
    Icon     = "heart",
    Callback = function() TeleportToCoords("Lab_QuickRevive") end,
})

TeleportTab:Button({
    Title    = "Juggernog",
    Icon     = "shield",
    Callback = function() TeleportToCoords("Lab_Juggernog") end,
})

TeleportTab:Button({
    Title    = "Double Tap",
    Icon     = "zap",
    Callback = function() TeleportToCoords("Lab_DoubleTap") end,
})

TeleportTab:Button({
    Title    = "Speed Cola",
    Icon     = "wind",
    Callback = function() TeleportToCoords("Lab_SpeedCola") end,
})

TeleportTab:Button({
    Title    = "Mule Kick",
    Icon     = "box",
    Callback = function() TeleportToCoords("Lab_MuleKick") end,
})