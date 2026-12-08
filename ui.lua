--[[
    ============================================================
    Grondex Hub — Loader
    ============================================================
    Author: Noxis-spec
    GitHub: https://github.com/Noxis-spec/project-lazarus-script
    Version: 1.6.0 (Final Layout)
    ============================================================
--]]

if not game:IsLoaded() then game.Loaded:Wait() end

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local player  = Players.LocalPlayer

local VERSION = "2.4.1"
local BASE = "https://raw.githubusercontent.com/Noxis-spec/project-lazarus-script/main/"

-- ============================================================
-- LOADING SCREEN
-- ============================================================
local gui = Instance.new("ScreenGui")
gui.Name = "GrondexLoader"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 999
gui.Parent = player:WaitForChild("PlayerGui")

-- Background
local bg = Instance.new("Frame")
bg.Size = UDim2.new(1, 0, 1, 0)
bg.BackgroundColor3 = Color3.fromRGB(10, 8, 12)
bg.BackgroundTransparency = 1
bg.BorderSizePixel = 0
bg.Parent = gui

-- Container
local container = Instance.new("Frame")
container.Size = UDim2.new(0, 300, 0, 200)
container.Position = UDim2.new(0.5, -150, 0.5, -100)
container.BackgroundTransparency = 1
container.Parent = bg

-- Status Text (Над полоской)
local statusText = Instance.new("TextLabel")
statusText.Size = UDim2.new(1, 0, 0, 20)
statusText.Position = UDim2.new(0, 0, 0, -25)
statusText.BackgroundTransparency = 1
statusText.Text = "Initializing..."
statusText.TextColor3 = Color3.fromRGB(200, 200, 200)
statusText.TextSize = 12
statusText.Font = Enum.Font.Gotham
statusText.Parent = container

-- Progress Bar Background
local barBg = Instance.new("Frame")
barBg.Size = UDim2.new(1, 0, 0, 4)
barBg.Position = UDim2.new(0, 0, 0, 0)
barBg.BackgroundColor3 = Color3.fromRGB(40, 35, 40)
barBg.BorderSizePixel = 0
barBg.Parent = container

local barCorner = Instance.new("UICorner")
barCorner.CornerRadius = UDim.new(1, 0)
barCorner.Parent = barBg

-- Progress Bar Fill
local barFill = Instance.new("Frame")
barFill.Size = UDim2.new(0, 0, 1, 0)
barFill.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
barFill.BorderSizePixel = 0
barFill.Parent = barBg

local fillCorner = Instance.new("UICorner")
fillCorner.CornerRadius = UDim.new(1, 0)
fillCorner.Parent = barFill

-- Big G Letter
local bigG = Instance.new("TextLabel")
bigG.Size = UDim2.new(1, 0, 0, 120)
bigG.Position = UDim2.new(0, 0, 0, 40)
bigG.BackgroundTransparency = 1
bigG.Text = "G"
bigG.TextColor3 = Color3.fromRGB(255, 255, 255)
bigG.TextSize = 110
bigG.Font = Enum.Font.GothamBlack
bigG.Parent = container

-- Version Label (В правом нижнем углу экрана)
local versionLabel = Instance.new("TextLabel")
versionLabel.Size = UDim2.new(0, 200, 0, 20)
versionLabel.Position = UDim2.new(1, -210, 1, -30)
versionLabel.BackgroundTransparency = 1
versionLabel.Text = "v" .. VERSION
versionLabel.TextColor3 = Color3.fromRGB(100, 100, 100)
versionLabel.TextSize = 12
versionLabel.Font = Enum.Font.Gotham
versionLabel.TextXAlignment = Enum.TextXAlignment.Right
versionLabel.Parent = bg

-- ============================================================
-- ANIMATIONS & LOGIC
-- ============================================================
TweenService:Create(bg, TweenInfo.new(0.4), {
    BackgroundTransparency = 0
}):Play()

local function setProgress(t, text)
    statusText.Text = text or "Loading..."
    TweenService:Create(barFill, TweenInfo.new(0.3), {
        Size = UDim2.new(t, 0, 1, 0)
    }):Play()
end

-- ============================================================
-- FETCHER
-- ============================================================
local function fetch(name)
    local url = BASE .. name
    local ok, result = pcall(function()
        return game:HttpGet(url)
    end)
    if not ok or not result or #result < 10 then
        warn("[Grondex Loader] Failed to fetch:", name)
        return nil
    end
    return result
end

-- ============================================================
-- LOAD SEQUENCE
-- ============================================================
task.wait(0.4)

setProgress(0.1, "Checking connection...")
task.wait(0.2)

local success, _ = pcall(function() return game:HttpGet(BASE .. "README.md") end)
if not success then
    statusText.Text = "Error: No internet connection!"
    statusText.TextColor3 = Color3.fromRGB(255, 50, 50)
    return
end

setProgress(0.33, "Fetching main.lua...")
task.wait(0.3)
local mainCode = fetch("main.lua")

setProgress(0.66, "Fetching ui.lua...")
task.wait(0.3)
local uiCode = fetch("ui.lua")

setProgress(1, "Launching...")
task.wait(0.6)

-- Fade out
local fadeOut = TweenService:Create(bg, TweenInfo.new(0.4), {
    BackgroundTransparency = 1
})
fadeOut:Play()
fadeOut.Completed:Wait()

gui:Destroy()

if mainCode then
    local ok, err = pcall(function()
        loadstring(mainCode)()
    end)
    if not ok then warn("[Grondex Loader] main.lua error:", err) end
end

if uiCode then
    local ok, err = pcall(function()
        loadstring(uiCode)()
    end)
    if not ok then warn("[Grondex Loader] ui.lua error:", err) end
end

print("[Grondex Loader] done — v" .. VERSION)