--[[
    Xe4a1 Roblox UI Library (v2.1 Expanded)
    Author: Xe4a1 Team / Assistant
    Description: Sleek, feature-packed Roblox UI Library matching exact design aesthetics with Mobile Support, Dropdowns, Inputs, Keybinds, Color Pickers, Stats, Notifications, and Popups.
]]

local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")

local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer and LocalPlayer:GetMouse()

local EmbeddedModules = {}
local LoadedModules = {}

local function require(name)
    if LoadedModules[name] ~= nil then
        return LoadedModules[name]
    end
    if EmbeddedModules[name] then
        local ok, result = pcall(EmbeddedModules[name])
        if not ok then
            error("Module '" .. tostring(name) .. "' failed to load: " .. tostring(result), 2)
        end
        LoadedModules[name] = result
        return result
    end
    error("Module not found: " .. tostring(name), 2)
end


EmbeddedModules["Theme"] = function()
local Themes = {
    Default = {
        WindowBackground = Color3.fromRGB(18, 18, 28),
        HeaderBackground = Color3.fromRGB(18, 18, 28),
        CardBackground   = Color3.fromRGB(26, 26, 38),
        CardHover        = Color3.fromRGB(34, 34, 48),
        SidebarBackground= Color3.fromRGB(14, 14, 22),
        InputBackground  = Color3.fromRGB(19, 19, 29),
        ActiveTabBg      = Color3.fromRGB(45, 43, 66),
        InactiveTabBg    = Color3.fromRGB(18, 18, 28),
        TextActive       = Color3.fromRGB(255, 255, 255),
        TextInactive     = Color3.fromRGB(154, 153, 168),
        TextSub          = Color3.fromRGB(142, 141, 159),
        SliderTrack      = Color3.fromRGB(19, 19, 29),
        SliderFill       = Color3.fromRGB(212, 196, 251),
        ToggleOn         = Color3.fromRGB(16, 185, 129),
        ToggleOff        = Color3.fromRGB(107, 114, 128),
        CloseButton      = Color3.fromRGB(234, 67, 53),
        MinimizeButton   = Color3.fromRGB(37, 38, 54),
        Accent           = Color3.fromRGB(147, 112, 219),
    },
    Midnight = {
        WindowBackground = Color3.fromRGB(12, 16, 26),
        HeaderBackground = Color3.fromRGB(12, 16, 26),
        CardBackground   = Color3.fromRGB(18, 24, 38),
        CardHover        = Color3.fromRGB(26, 34, 52),
        SidebarBackground= Color3.fromRGB(8, 11, 18),
        InputBackground  = Color3.fromRGB(14, 19, 30),
        ActiveTabBg      = Color3.fromRGB(30, 48, 80),
        InactiveTabBg    = Color3.fromRGB(12, 16, 26),
        TextActive       = Color3.fromRGB(255, 255, 255),
        TextInactive     = Color3.fromRGB(140, 165, 195),
        TextSub          = Color3.fromRGB(110, 135, 165),
        SliderTrack      = Color3.fromRGB(14, 19, 30),
        SliderFill       = Color3.fromRGB(56, 189, 248),
        ToggleOn         = Color3.fromRGB(14, 165, 233),
        ToggleOff        = Color3.fromRGB(71, 85, 105),
        CloseButton      = Color3.fromRGB(239, 68, 68),
        MinimizeButton   = Color3.fromRGB(30, 41, 59),
        Accent           = Color3.fromRGB(56, 189, 248),
    },
    Cyberpunk = {
        WindowBackground = Color3.fromRGB(20, 14, 28),
        HeaderBackground = Color3.fromRGB(20, 14, 28),
        CardBackground   = Color3.fromRGB(32, 20, 44),
        CardHover        = Color3.fromRGB(46, 28, 64),
        SidebarBackground= Color3.fromRGB(14, 9, 20),
        InputBackground  = Color3.fromRGB(24, 15, 34),
        ActiveTabBg      = Color3.fromRGB(80, 24, 72),
        InactiveTabBg    = Color3.fromRGB(20, 14, 28),
        TextActive       = Color3.fromRGB(255, 255, 255),
        TextInactive     = Color3.fromRGB(215, 140, 200),
        TextSub          = Color3.fromRGB(175, 110, 160),
        SliderTrack      = Color3.fromRGB(24, 15, 34),
        SliderFill       = Color3.fromRGB(244, 114, 182),
        ToggleOn         = Color3.fromRGB(236, 72, 153),
        ToggleOff        = Color3.fromRGB(100, 50, 90),
        CloseButton      = Color3.fromRGB(239, 68, 68),
        MinimizeButton   = Color3.fromRGB(50, 25, 60),
        Accent           = Color3.fromRGB(244, 114, 182),
    },
    Emerald = {
        WindowBackground = Color3.fromRGB(12, 22, 18),
        HeaderBackground = Color3.fromRGB(12, 22, 18),
        CardBackground   = Color3.fromRGB(18, 34, 28),
        CardHover        = Color3.fromRGB(26, 48, 38),
        SidebarBackground= Color3.fromRGB(8, 16, 13),
        InputBackground  = Color3.fromRGB(14, 26, 21),
        ActiveTabBg      = Color3.fromRGB(24, 64, 48),
        InactiveTabBg    = Color3.fromRGB(12, 22, 18),
        TextActive       = Color3.fromRGB(255, 255, 255),
        TextInactive     = Color3.fromRGB(140, 195, 170),
        TextSub          = Color3.fromRGB(110, 165, 140),
        SliderTrack      = Color3.fromRGB(14, 26, 21),
        SliderFill       = Color3.fromRGB(52, 211, 153),
        ToggleOn         = Color3.fromRGB(16, 185, 129),
        ToggleOff        = Color3.fromRGB(60, 90, 75),
        CloseButton      = Color3.fromRGB(239, 68, 68),
        MinimizeButton   = Color3.fromRGB(25, 50, 40),
        Accent           = Color3.fromRGB(52, 211, 153),
    },
    Crimson = {
        WindowBackground = Color3.fromRGB(24, 14, 14),
        HeaderBackground = Color3.fromRGB(24, 14, 14),
        CardBackground   = Color3.fromRGB(36, 20, 20),
        CardHover        = Color3.fromRGB(52, 28, 28),
        SidebarBackground= Color3.fromRGB(16, 9, 9),
        InputBackground  = Color3.fromRGB(28, 16, 16),
        ActiveTabBg      = Color3.fromRGB(72, 24, 24),
        InactiveTabBg    = Color3.fromRGB(24, 14, 14),
        TextActive       = Color3.fromRGB(255, 255, 255),
        TextInactive     = Color3.fromRGB(200, 140, 140),
        TextSub          = Color3.fromRGB(160, 110, 110),
        SliderTrack      = Color3.fromRGB(28, 16, 16),
        SliderFill       = Color3.fromRGB(248, 113, 113),
        ToggleOn         = Color3.fromRGB(239, 68, 68),
        ToggleOff        = Color3.fromRGB(100, 50, 50),
        CloseButton      = Color3.fromRGB(220, 38, 38),
        MinimizeButton   = Color3.fromRGB(50, 25, 25),
        Accent           = Color3.fromRGB(248, 113, 113),
    },
    Light = {
        WindowBackground = Color3.fromRGB(240, 242, 245),
        HeaderBackground = Color3.fromRGB(240, 242, 245),
        CardBackground   = Color3.fromRGB(255, 255, 255),
        CardHover        = Color3.fromRGB(230, 235, 242),
        SidebarBackground= Color3.fromRGB(225, 228, 235),
        InputBackground  = Color3.fromRGB(235, 238, 244),
        ActiveTabBg      = Color3.fromRGB(147, 112, 219),
        InactiveTabBg    = Color3.fromRGB(240, 242, 245),
        TextActive       = Color3.fromRGB(30, 30, 45),
        TextInactive     = Color3.fromRGB(100, 100, 120),
        TextSub          = Color3.fromRGB(120, 120, 140),
        SliderTrack      = Color3.fromRGB(220, 225, 235),
        SliderFill       = Color3.fromRGB(147, 112, 219),
        ToggleOn         = Color3.fromRGB(16, 185, 129),
        ToggleOff        = Color3.fromRGB(180, 185, 195),
        CloseButton      = Color3.fromRGB(239, 68, 68),
        MinimizeButton   = Color3.fromRGB(200, 205, 215),
        Accent           = Color3.fromRGB(147, 112, 219),
    }
}

local CurrentThemeName = "Crimson"
local CurrentTheme = {}
for k, v in pairs(Themes.Crimson) do
    CurrentTheme[k] = v
end

local listeners = {}

local ThemeModule = {
    Theme = CurrentTheme,
    FontPrimary = Enum.Font.GothamBold,
    FontSecondary = Enum.Font.Gotham,
    Themes = Themes
}

function ThemeModule:GetThemes()
    local names = {}
    for name in pairs(Themes) do
        table.insert(names, name)
    end
    table.sort(names)
    return names
end

function ThemeModule:SetTheme(themeName)
    local target = Themes[themeName]
    if not target then return end
    CurrentThemeName = themeName
    
    for k, v in pairs(target) do
        CurrentTheme[k] = v
    end
    
    for _, callback in ipairs(listeners) do
        pcall(callback, CurrentTheme, themeName)
    end
end

function ThemeModule:OnThemeChanged(callback)
    table.insert(listeners, callback)
end

return ThemeModule

end

EmbeddedModules["Utils"] = function()
local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local Utils = {}

function Utils.QuickTween(instance, duration, properties)
    local tweenInfo = TweenInfo.new(duration or 0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
    local tween = TweenService:Create(instance, tweenInfo, properties)
    tween:Play()
    return tween
end

function Utils.ColorToHex(color)
    return string.format("#%02X%02X%02X", math.floor(color.R * 255), math.floor(color.G * 255), math.floor(color.B * 255))
end

local CachedScreenGui = nil

function Utils.GetScreenGui()
    if CachedScreenGui and CachedScreenGui.Parent then
        return CachedScreenGui
    end
    
    local parentContainer = game:GetService("CoreGui")
    if not pcall(function() local _ = parentContainer.Name end) then
        parentContainer = LocalPlayer and LocalPlayer:WaitForChild("PlayerGui") or game:GetService("StarterGui")
    end
    
    if parentContainer:FindFirstChild("Xe4a1UI") then
        parentContainer.Xe4a1UI:Destroy()
    end
    
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "Xe4a1UI"
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.ResetOnSpawn = false
    ScreenGui.DisplayOrder = 999999
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global
    ScreenGui.Parent = parentContainer
    
    CachedScreenGui = ScreenGui
    return ScreenGui
end

return Utils

end

EmbeddedModules["Components"] = function()
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")

local ThemeModule = require("Theme")
local Theme = ThemeModule.Theme
local FontSecondary = ThemeModule.FontSecondary
local FontPrimary = ThemeModule.FontPrimary

local Utils = require("Utils")
local QuickTween = Utils.QuickTween
local ColorToHex = Utils.ColorToHex

local ConfigManager = require("Config")
local Icons = require("Icons")

local Components = {}

-- 1. Info Card
function Components.CreateInfoCard(TabPage, infoConfig)
    infoConfig = infoConfig or {}
    local cardTitle = infoConfig.Title or "Welcome back"
    local cardSubtitle = infoConfig.Subtitle or "Press [H] or [F] to quickly minimize this interface frame."
    
    local InfoFrame = Instance.new("Frame")
    InfoFrame.Name = "InfoCard"
    InfoFrame.Size = UDim2.new(1, 0, 0, 72)
    InfoFrame.BackgroundColor3 = Theme.CardBackground
    InfoFrame.BorderSizePixel = 0
    InfoFrame.Parent = TabPage
    
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 8)
    Corner.Parent = InfoFrame
    
    local Padding = Instance.new("UIPadding")
    Padding.PaddingTop = UDim.new(0, 12)
    Padding.PaddingBottom = UDim.new(0, 12)
    Padding.PaddingLeft = UDim.new(0, 14)
    Padding.PaddingRight = UDim.new(0, 14)
    Padding.Parent = InfoFrame
    
    local TitleText = Instance.new("TextLabel")
    TitleText.Name = "TitleText"
    TitleText.Size = UDim2.new(1, 0, 0, 20)
    TitleText.BackgroundTransparency = 1
    TitleText.Text = cardTitle
    TitleText.TextColor3 = Theme.TextActive
    TitleText.Font = FontPrimary
    TitleText.TextSize = 15
    TitleText.TextXAlignment = Enum.TextXAlignment.Left
    TitleText.TextTruncate = Enum.TextTruncate.AtEnd
    TitleText.Parent = InfoFrame
    
    local SubText = Instance.new("TextLabel")
    SubText.Name = "SubText"
    SubText.Size = UDim2.new(1, 0, 0, 24)
    SubText.Position = UDim2.new(0, 0, 0, 24)
    SubText.BackgroundTransparency = 1
    SubText.Text = cardSubtitle
    SubText.TextColor3 = Theme.TextSub
    SubText.Font = FontSecondary
    SubText.TextSize = 12
    SubText.TextXAlignment = Enum.TextXAlignment.Left
    SubText.TextWrapped = true
    SubText.TextTruncate = Enum.TextTruncate.AtEnd
    SubText.Parent = InfoFrame
    
    ThemeModule:OnThemeChanged(function(newTheme)
        QuickTween(InfoFrame, 0.25, {BackgroundColor3 = newTheme.CardBackground})
        QuickTween(TitleText, 0.25, {TextColor3 = newTheme.TextActive})
        QuickTween(SubText, 0.25, {TextColor3 = newTheme.TextSub})
    end)
    
    return InfoFrame
end

-- 2. Button Card
function Components.CreateButton(TabPage, btnConfig)
    btnConfig = btnConfig or {}
    local btnName = btnConfig.Name or "Button"
    local iconName = btnConfig.Icon or "square"
    local callback = btnConfig.Callback or function() end
    
    local BtnFrame = Instance.new("TextButton")
    BtnFrame.Name = btnName .. "Button"
    BtnFrame.Size = UDim2.new(1, 0, 0, 46)
    BtnFrame.BackgroundColor3 = Theme.CardBackground
    BtnFrame.BorderSizePixel = 0
    BtnFrame.Text = ""
    BtnFrame.Parent = TabPage
    
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 8)
    Corner.Parent = BtnFrame
    
    local Padding = Instance.new("UIPadding")
    Padding.PaddingLeft = UDim.new(0, 14)
    Padding.PaddingRight = UDim.new(0, 14)
    Padding.Parent = BtnFrame
    
    Icons.CreateIcon(BtnFrame, iconName,
        UDim2.new(0, 18, 0, 18),
        "TextActive",
        UDim2.new(0, 0, 0.5, -9))
    
    local Label = Instance.new("TextLabel")
    Label.Name = "Label"
    Label.Size = UDim2.new(1, -30, 1, 0)
    Label.Position = UDim2.new(0, 28, 0, 0)
    Label.BackgroundTransparency = 1
    Label.Text = btnName
    Label.TextColor3 = Theme.TextActive
    Label.Font = FontPrimary
    Label.TextSize = 13
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.TextTruncate = Enum.TextTruncate.AtEnd
    Label.Parent = BtnFrame
    
    BtnFrame.MouseEnter:Connect(function()
        QuickTween(BtnFrame, 0.15, {BackgroundColor3 = Theme.CardHover})
    end)
    BtnFrame.MouseLeave:Connect(function()
        QuickTween(BtnFrame, 0.15, {BackgroundColor3 = Theme.CardBackground})
    end)
    
    BtnFrame.MouseButton1Click:Connect(function()
        pcall(callback)
    end)
    
    ThemeModule:OnThemeChanged(function(newTheme)
        QuickTween(BtnFrame, 0.25, {BackgroundColor3 = newTheme.CardBackground})
        QuickTween(Label, 0.25, {TextColor3 = newTheme.TextActive})
    end)
    
    return BtnFrame
end

-- 3. Toggle Card
function Components.CreateToggle(TabPage, toggleConfig)
    toggleConfig = toggleConfig or {}
    local toggleName = toggleConfig.Name or "Toggle"
    local iconName = toggleConfig.Icon or ""
    local state = toggleConfig.Default or false
    local flag = toggleConfig.Flag
    local callback = toggleConfig.Callback or function() end
    
    local ToggleFrame = Instance.new("TextButton")
    ToggleFrame.Name = toggleName .. "Toggle"
    ToggleFrame.Size = UDim2.new(1, 0, 0, 46)
    ToggleFrame.BackgroundColor3 = Theme.CardBackground
    ToggleFrame.BorderSizePixel = 0
    ToggleFrame.Text = ""
    ToggleFrame.Parent = TabPage
    
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 8)
    Corner.Parent = ToggleFrame
    
    local Padding = Instance.new("UIPadding")
    Padding.PaddingLeft = UDim.new(0, 14)
    Padding.PaddingRight = UDim.new(0, 14)
    Padding.Parent = ToggleFrame
    
    local iconOffset = 0
    if iconName ~= "" then
        iconOffset = 28
        Icons.CreateIcon(ToggleFrame, iconName,
            UDim2.new(0, 18, 0, 18),
            "TextActive",
            UDim2.new(0, 0, 0.5, -9))
    end
    
    local Label = Instance.new("TextLabel")
    Label.Name = "Label"
    Label.Size = UDim2.new(1, -50 - iconOffset, 1, 0)
    Label.Position = UDim2.new(0, iconOffset, 0, 0)
    Label.BackgroundTransparency = 1
    Label.Text = toggleName
    Label.TextColor3 = Theme.TextActive
    Label.Font = FontPrimary
    Label.TextSize = 13
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.TextTruncate = Enum.TextTruncate.AtEnd
    Label.Parent = ToggleFrame
    
    local StatusDot = Instance.new("Frame")
    StatusDot.Name = "StatusDot"
    StatusDot.Size = UDim2.new(0, 12, 0, 12)
    StatusDot.Position = UDim2.new(1, -12, 0.5, -6)
    StatusDot.BackgroundColor3 = state and Theme.ToggleOn or Theme.ToggleOff
    StatusDot.BorderSizePixel = 0
    StatusDot.Parent = ToggleFrame
    
    local DotCorner = Instance.new("UICorner")
    DotCorner.CornerRadius = UDim.new(1, 0)
    DotCorner.Parent = StatusDot
    
    local function UpdateToggle()
        QuickTween(StatusDot, 0.2, {BackgroundColor3 = state and Theme.ToggleOn or Theme.ToggleOff})
        if flag then ConfigManager.SetFlag(flag, state) end
        pcall(callback, state)
    end
    
    ToggleFrame.MouseEnter:Connect(function()
        QuickTween(ToggleFrame, 0.15, {BackgroundColor3 = Theme.CardHover})
    end)
    ToggleFrame.MouseLeave:Connect(function()
        QuickTween(ToggleFrame, 0.15, {BackgroundColor3 = Theme.CardBackground})
    end)
    
    ToggleFrame.MouseButton1Click:Connect(function()
        state = not state
        UpdateToggle()
    end)
    
    ThemeModule:OnThemeChanged(function(newTheme)
        QuickTween(ToggleFrame, 0.25, {BackgroundColor3 = newTheme.CardBackground})
        QuickTween(Label, 0.25, {TextColor3 = newTheme.TextActive})
        QuickTween(StatusDot, 0.25, {BackgroundColor3 = state and newTheme.ToggleOn or newTheme.ToggleOff})
    end)
    
    local obj = {
        Frame = ToggleFrame,
        SetState = function(self, val)
            state = val
            UpdateToggle()
        end
    }
    
    if flag then
        ConfigManager.SetFlag(flag, state)
        ConfigManager.RegisterFlag(flag, obj)
    end
    
    return obj
end

-- 4. Slider Card
function Components.CreateSlider(TabPage, sliderConfig)
    sliderConfig = sliderConfig or {}
    local sliderName = sliderConfig.Name or "Slider"
    local minVal = sliderConfig.Min or 0
    local maxVal = sliderConfig.Max or 100
    local currentVal = sliderConfig.Default or minVal
    local flag = sliderConfig.Flag
    local callback = sliderConfig.Callback or function() end
    
    local SliderFrame = Instance.new("Frame")
    SliderFrame.Name = sliderName .. "Slider"
    SliderFrame.Size = UDim2.new(1, 0, 0, 58)
    SliderFrame.BackgroundColor3 = Theme.CardBackground
    SliderFrame.BorderSizePixel = 0
    SliderFrame.Parent = TabPage
    
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 8)
    Corner.Parent = SliderFrame
    
    local Padding = Instance.new("UIPadding")
    Padding.PaddingTop = UDim.new(0, 10)
    Padding.PaddingBottom = UDim.new(0, 10)
    Padding.PaddingLeft = UDim.new(0, 14)
    Padding.PaddingRight = UDim.new(0, 14)
    Padding.Parent = SliderFrame
    
    local NameLabel = Instance.new("TextLabel")
    NameLabel.Name = "NameLabel"
    NameLabel.Size = UDim2.new(0.6, 0, 0, 18)
    NameLabel.BackgroundTransparency = 1
    NameLabel.Text = sliderName
    NameLabel.TextColor3 = Theme.TextActive
    NameLabel.Font = FontPrimary
    NameLabel.TextSize = 13
    NameLabel.TextXAlignment = Enum.TextXAlignment.Left
    NameLabel.TextTruncate = Enum.TextTruncate.AtEnd
    NameLabel.Parent = SliderFrame
    
    local ValueLabel = Instance.new("TextLabel")
    ValueLabel.Name = "ValueLabel"
    ValueLabel.Size = UDim2.new(0.4, 0, 0, 18)
    ValueLabel.Position = UDim2.new(0.6, 0, 0, 0)
    ValueLabel.BackgroundTransparency = 1
    ValueLabel.Text = tostring(currentVal)
    ValueLabel.TextColor3 = Theme.TextActive
    ValueLabel.Font = FontPrimary
    ValueLabel.TextSize = 13
    ValueLabel.TextXAlignment = Enum.TextXAlignment.Right
    ValueLabel.TextTruncate = Enum.TextTruncate.AtEnd
    ValueLabel.Parent = SliderFrame
    
    local Track = Instance.new("TextButton")
    Track.Name = "Track"
    Track.Size = UDim2.new(1, 0, 0, 8)
    Track.Position = UDim2.new(0, 0, 0, 26)
    Track.BackgroundColor3 = Theme.SliderTrack
    Track.BorderSizePixel = 0
    Track.Text = ""
    Track.Parent = SliderFrame
    
    local TrackCorner = Instance.new("UICorner")
    TrackCorner.CornerRadius = UDim.new(0, 4)
    TrackCorner.Parent = Track
    
    local Fill = Instance.new("Frame")
    Fill.Name = "Fill"
    local initialPercent = math.clamp((currentVal - minVal) / (maxVal - minVal), 0, 1)
    Fill.Size = UDim2.new(initialPercent, 0, 1, 0)
    Fill.BackgroundColor3 = Theme.SliderFill
    Fill.BorderSizePixel = 0
    Fill.Parent = Track
    
    local FillCorner = Instance.new("UICorner")
    FillCorner.CornerRadius = UDim.new(0, 4)
    FillCorner.Parent = Fill
    
    local isSliding = false
    local function UpdateSlider(input)
        local absPos = Track.AbsolutePosition.X
        local absSize = Track.AbsoluteSize.X
        local mouseX = input.Position.X
        local percent = math.clamp((mouseX - absPos) / absSize, 0, 1)
        
        local val = math.floor(minVal + (maxVal - minVal) * percent)
        currentVal = val
        ValueLabel.Text = tostring(val)
        QuickTween(Fill, 0.05, {Size = UDim2.new(percent, 0, 1, 0)})
        if flag then ConfigManager.SetFlag(flag, val) end
        pcall(callback, val)
    end
    
    Track.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            isSliding = true
            UpdateSlider(input)
        end
    end)
    
    Track.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            isSliding = false
        end
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if isSliding and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            UpdateSlider(input)
        end
    end)
    
    ThemeModule:OnThemeChanged(function(newTheme)
        QuickTween(SliderFrame, 0.25, {BackgroundColor3 = newTheme.CardBackground})
        QuickTween(NameLabel, 0.25, {TextColor3 = newTheme.TextActive})
        QuickTween(ValueLabel, 0.25, {TextColor3 = newTheme.TextActive})
        QuickTween(Track, 0.25, {BackgroundColor3 = newTheme.SliderTrack})
        QuickTween(Fill, 0.25, {BackgroundColor3 = newTheme.SliderFill})
    end)
    
    local obj = {
        Frame = SliderFrame,
        SetValue = function(self, val)
            currentVal = math.clamp(val, minVal, maxVal)
            local pct = (currentVal - minVal) / (maxVal - minVal)
            ValueLabel.Text = tostring(currentVal)
            Fill.Size = UDim2.new(pct, 0, 1, 0)
            if flag then ConfigManager.SetFlag(flag, currentVal) end
            pcall(callback, currentVal)
        end
    }
    
    if flag then
        ConfigManager.SetFlag(flag, currentVal)
        ConfigManager.RegisterFlag(flag, obj)
    end
    
    return obj
end

-- 5. Standard Dropdown Card
function Components.CreateDropdown(TabPage, config)
    config = config or {}
    local name = config.Name or "Dropdown"
    local options = config.Options or {"Option 1", "Option 2"}
    local selected = config.Default or options[1]
    local flag = config.Flag
    local callback = config.Callback or function() end
    
    local DropFrame = Instance.new("Frame")
    DropFrame.Name = name .. "Dropdown"
    DropFrame.Size = UDim2.new(1, 0, 0, 46)
    DropFrame.BackgroundColor3 = Theme.CardBackground
    DropFrame.BorderSizePixel = 0
    DropFrame.ClipsDescendants = true
    DropFrame.Parent = TabPage
    
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 8)
    Corner.Parent = DropFrame
    
    local Header = Instance.new("TextButton")
    Header.Name = "Header"
    Header.Size = UDim2.new(1, 0, 0, 46)
    Header.BackgroundTransparency = 1
    Header.Text = ""
    Header.Parent = DropFrame
    
    local Padding = Instance.new("UIPadding")
    Padding.PaddingLeft = UDim.new(0, 14)
    Padding.PaddingRight = UDim.new(0, 14)
    Padding.Parent = Header
    
    local TitleLabel = Instance.new("TextLabel")
    TitleLabel.Name = "TitleLabel"
    TitleLabel.Size = UDim2.new(0.5, 0, 1, 0)
    TitleLabel.BackgroundTransparency = 1
    TitleLabel.Text = name
    TitleLabel.TextColor3 = Theme.TextActive
    TitleLabel.Font = FontPrimary
    TitleLabel.TextSize = 13
    TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
    TitleLabel.TextTruncate = Enum.TextTruncate.AtEnd
    TitleLabel.Parent = Header
    
    local SelectedLabel = Instance.new("TextLabel")
    SelectedLabel.Name = "SelectedLabel"
    SelectedLabel.Size = UDim2.new(0.5, -20, 1, 0)
    SelectedLabel.Position = UDim2.new(0.5, -15, 0, 0)
    SelectedLabel.BackgroundTransparency = 1
    SelectedLabel.Text = selected
    SelectedLabel.TextColor3 = Theme.SliderFill
    SelectedLabel.Font = FontPrimary
    SelectedLabel.TextSize = 12
    SelectedLabel.TextXAlignment = Enum.TextXAlignment.Right
    SelectedLabel.TextTruncate = Enum.TextTruncate.AtEnd
    SelectedLabel.Parent = Header
    
    local Chevron = Icons.CreateIcon(Header, "chevron-down",
        UDim2.new(0, 16, 0, 16),
        "TextSub",
        UDim2.new(1, -16, 0.5, -8))
    Chevron.Name = "Chevron"
    
    local OptionsFrame = Instance.new("Frame")
    OptionsFrame.Name = "OptionsFrame"
    OptionsFrame.Size = UDim2.new(1, -28, 0, #options * 32)
    OptionsFrame.Position = UDim2.new(0, 14, 0, 46)
    OptionsFrame.BackgroundTransparency = 1
    OptionsFrame.Parent = DropFrame
    
    local OptionsLayout = Instance.new("UIListLayout")
    OptionsLayout.SortOrder = Enum.SortOrder.LayoutOrder
    OptionsLayout.Padding = UDim.new(0, 4)
    OptionsLayout.Parent = OptionsFrame
    
    local expanded = false
    local function ToggleDropdown()
        expanded = not expanded
        local targetHeight = expanded and (46 + #options * 32 + 10) or 46
        QuickTween(DropFrame, 0.25, {Size = UDim2.new(1, 0, 0, targetHeight)})
        QuickTween(Chevron, 0.25, {Rotation = expanded and 180 or 0})
    end
    
    Header.MouseButton1Click:Connect(ToggleDropdown)
    
    local optionBtns = {}
    local function RebuildOptions()
        for _, btn in ipairs(optionBtns) do btn:Destroy() end
        optionBtns = {}
        OptionsFrame.Size = UDim2.new(1, -28, 0, #options * 32)
        
        for i, optionText in ipairs(options) do
            local OptionBtn = Instance.new("TextButton")
            OptionBtn.Name = "Option_" .. optionText
            OptionBtn.Size = UDim2.new(1, 0, 0, 28)
            OptionBtn.BackgroundColor3 = (optionText == selected) and Theme.ActiveTabBg or Theme.InputBackground
            OptionBtn.BorderSizePixel = 0
            OptionBtn.Text = optionText
            OptionBtn.TextColor3 = (optionText == selected) and Theme.TextActive or Theme.TextInactive
            OptionBtn.Font = FontPrimary
            OptionBtn.TextSize = 12
            OptionBtn.Parent = OptionsFrame
            
            local OptCorner = Instance.new("UICorner")
            OptCorner.CornerRadius = UDim.new(0, 6)
            OptCorner.Parent = OptionBtn
            
            OptionBtn.MouseButton1Click:Connect(function()
                selected = optionText
                SelectedLabel.Text = selected
                for _, child in pairs(OptionsFrame:GetChildren()) do
                    if child:IsA("TextButton") then
                        child.BackgroundColor3 = (child.Text == selected) and Theme.ActiveTabBg or Theme.InputBackground
                        child.TextColor3 = (child.Text == selected) and Theme.TextActive or Theme.TextInactive
                    end
                end
                ToggleDropdown()
                if flag then ConfigManager.SetFlag(flag, selected) end
                pcall(callback, selected)
            end)
            table.insert(optionBtns, OptionBtn)
        end
    end
    
    RebuildOptions()
    
    ThemeModule:OnThemeChanged(function(newTheme)
        QuickTween(DropFrame, 0.25, {BackgroundColor3 = newTheme.CardBackground})
        QuickTween(TitleLabel, 0.25, {TextColor3 = newTheme.TextActive})
        QuickTween(SelectedLabel, 0.25, {TextColor3 = newTheme.SliderFill})
        for _, btn in ipairs(optionBtns) do
            local optText = btn.Text
            QuickTween(btn, 0.25, {
                BackgroundColor3 = (optText == selected) and newTheme.ActiveTabBg or newTheme.InputBackground,
                TextColor3 = (optText == selected) and newTheme.TextActive or newTheme.TextInactive
            })
        end
    end)
    
    local obj = {
        Frame = DropFrame,
        SetSelected = function(self, val)
            selected = val
            SelectedLabel.Text = selected
            if flag then ConfigManager.SetFlag(flag, selected) end
            pcall(callback, selected)
        end,
        RefreshOptions = function(self, newOpts, newSel)
            options = newOpts or options
            selected = newSel or options[1] or ""
            SelectedLabel.Text = selected
            RebuildOptions()
        end
    }
    
    if flag then
        ConfigManager.SetFlag(flag, selected)
        ConfigManager.RegisterFlag(flag, obj)
    end
    
    return obj
end

-- 6. Multi Dropdown Card
function Components.CreateMultiDropdown(TabPage, config)
    config = config or {}
    local name = config.Name or "Multi Dropdown"
    local options = config.Options or {"Option 1", "Option 2", "Option 3"}
    local defaultSelected = config.Default or {}
    local flag = config.Flag
    local callback = config.Callback or function() end
    
    local selectedMap = {}
    for _, item in ipairs(defaultSelected) do
        selectedMap[item] = true
    end
    
    local function GetSelectedArray()
        local arr = {}
        for _, opt in ipairs(options) do
            if selectedMap[opt] then
                table.insert(arr, opt)
            end
        end
        return arr
    end
    
    local function GetDisplayText()
        local arr = GetSelectedArray()
        if #arr == 0 then return "None" end
        return table.concat(arr, ", ")
    end
    
    local DropFrame = Instance.new("Frame")
    DropFrame.Name = name .. "MultiDropdown"
    DropFrame.Size = UDim2.new(1, 0, 0, 46)
    DropFrame.BackgroundColor3 = Theme.CardBackground
    DropFrame.BorderSizePixel = 0
    DropFrame.ClipsDescendants = true
    DropFrame.Parent = TabPage
    
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 8)
    Corner.Parent = DropFrame
    
    local Header = Instance.new("TextButton")
    Header.Name = "Header"
    Header.Size = UDim2.new(1, 0, 0, 46)
    Header.BackgroundTransparency = 1
    Header.Text = ""
    Header.Parent = DropFrame
    
    local Padding = Instance.new("UIPadding")
    Padding.PaddingLeft = UDim.new(0, 14)
    Padding.PaddingRight = UDim.new(0, 14)
    Padding.Parent = Header
    
    local TitleLabel = Instance.new("TextLabel")
    TitleLabel.Name = "TitleLabel"
    TitleLabel.Size = UDim2.new(0.4, 0, 1, 0)
    TitleLabel.BackgroundTransparency = 1
    TitleLabel.Text = name
    TitleLabel.TextColor3 = Theme.TextActive
    TitleLabel.Font = FontPrimary
    TitleLabel.TextSize = 13
    TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
    TitleLabel.TextTruncate = Enum.TextTruncate.AtEnd
    TitleLabel.Parent = Header
    
    local SelectedLabel = Instance.new("TextLabel")
    SelectedLabel.Name = "SelectedLabel"
    SelectedLabel.Size = UDim2.new(0.6, -20, 1, 0)
    SelectedLabel.Position = UDim2.new(0.4, 0, 0, 0)
    SelectedLabel.BackgroundTransparency = 1
    SelectedLabel.Text = GetDisplayText()
    SelectedLabel.TextColor3 = Theme.SliderFill
    SelectedLabel.Font = FontPrimary
    SelectedLabel.TextSize = 11
    SelectedLabel.TextXAlignment = Enum.TextXAlignment.Right
    SelectedLabel.TextTruncate = Enum.TextTruncate.AtEnd
    SelectedLabel.Parent = Header
    
    local Chevron = Icons.CreateIcon(Header, "chevron-down",
        UDim2.new(0, 16, 0, 16),
        "TextSub",
        UDim2.new(1, -16, 0.5, -8))
    Chevron.Name = "Chevron"
    
    local OptionsFrame = Instance.new("Frame")
    OptionsFrame.Name = "OptionsFrame"
    OptionsFrame.Size = UDim2.new(1, -28, 0, #options * 32)
    OptionsFrame.Position = UDim2.new(0, 14, 0, 46)
    OptionsFrame.BackgroundTransparency = 1
    OptionsFrame.Parent = DropFrame
    
    local OptionsLayout = Instance.new("UIListLayout")
    OptionsLayout.SortOrder = Enum.SortOrder.LayoutOrder
    OptionsLayout.Padding = UDim.new(0, 4)
    OptionsLayout.Parent = OptionsFrame
    
    local expanded = false
    local function ToggleDropdown()
        expanded = not expanded
        local targetHeight = expanded and (46 + #options * 32 + 10) or 46
        QuickTween(DropFrame, 0.25, {Size = UDim2.new(1, 0, 0, targetHeight)})
        QuickTween(Chevron, 0.25, {Rotation = expanded and 180 or 0})
    end
    
    Header.MouseButton1Click:Connect(ToggleDropdown)
    
    local optionBtns = {}
    for i, optionText in ipairs(options) do
        local OptionBtn = Instance.new("TextButton")
        OptionBtn.Name = "Option_" .. optionText
        OptionBtn.Size = UDim2.new(1, 0, 0, 28)
        OptionBtn.BackgroundColor3 = selectedMap[optionText] and Theme.ActiveTabBg or Theme.InputBackground
        OptionBtn.BorderSizePixel = 0
        OptionBtn.Text = (selectedMap[optionText] and "[✓] " or "[   ] ") .. optionText
        OptionBtn.TextColor3 = selectedMap[optionText] and Theme.TextActive or Theme.TextInactive
        OptionBtn.Font = FontPrimary
        OptionBtn.TextSize = 12
        OptionBtn.TextXAlignment = Enum.TextXAlignment.Left
        OptionBtn.Parent = OptionsFrame
        
        local OptPadding = Instance.new("UIPadding")
        OptPadding.PaddingLeft = UDim.new(0, 10)
        OptPadding.Parent = OptionBtn
        
        local OptCorner = Instance.new("UICorner")
        OptCorner.CornerRadius = UDim.new(0, 6)
        OptCorner.Parent = OptionBtn
        
        OptionBtn.MouseButton1Click:Connect(function()
            selectedMap[optionText] = not selectedMap[optionText]
            OptionBtn.BackgroundColor3 = selectedMap[optionText] and Theme.ActiveTabBg or Theme.InputBackground
            OptionBtn.Text = (selectedMap[optionText] and "[✓] " or "[   ] ") .. optionText
            OptionBtn.TextColor3 = selectedMap[optionText] and Theme.TextActive or Theme.TextInactive
            
            SelectedLabel.Text = GetDisplayText()
            local currentArr = GetSelectedArray()
            if flag then ConfigManager.SetFlag(flag, currentArr) end
            pcall(callback, currentArr)
        end)
        table.insert(optionBtns, OptionBtn)
    end
    
    ThemeModule:OnThemeChanged(function(newTheme)
        QuickTween(DropFrame, 0.25, {BackgroundColor3 = newTheme.CardBackground})
        QuickTween(TitleLabel, 0.25, {TextColor3 = newTheme.TextActive})
        QuickTween(SelectedLabel, 0.25, {TextColor3 = newTheme.SliderFill})
        for _, btn in ipairs(optionBtns) do
            local rawOpt = btn.Name:gsub("^Option_", "")
            QuickTween(btn, 0.25, {
                BackgroundColor3 = selectedMap[rawOpt] and newTheme.ActiveTabBg or newTheme.InputBackground,
                TextColor3 = selectedMap[rawOpt] and newTheme.TextActive or newTheme.TextInactive
            })
        end
    end)
    
    local obj = {
        Frame = DropFrame,
        SetSelected = function(self, arr)
            selectedMap = {}
            for _, item in ipairs(arr or {}) do selectedMap[item] = true end
            SelectedLabel.Text = GetDisplayText()
            for _, child in pairs(OptionsFrame:GetChildren()) do
                if child:IsA("TextButton") then
                    local rawOpt = child.Name:gsub("^Option_", "")
                    child.BackgroundColor3 = selectedMap[rawOpt] and Theme.ActiveTabBg or Theme.InputBackground
                    child.Text = (selectedMap[rawOpt] and "[✓] " or "[   ] ") .. rawOpt
                    child.TextColor3 = selectedMap[rawOpt] and Theme.TextActive or Theme.TextInactive
                end
            end
            local currentArr = GetSelectedArray()
            if flag then ConfigManager.SetFlag(flag, currentArr) end
            pcall(callback, currentArr)
        end
    }
    
    if flag then
        ConfigManager.SetFlag(flag, GetSelectedArray())
        ConfigManager.RegisterFlag(flag, obj)
    end
    
    return obj
end

-- 7. Search Dropdown Card
function Components.CreateSearchDropdown(TabPage, config)
    config = config or {}
    local name = config.Name or "Search Dropdown"
    local options = config.Options or {"Apple", "Banana", "Cherry", "Date"}
    local selected = config.Default or options[1]
    local flag = config.Flag
    local callback = config.Callback or function() end
    
    local DropFrame = Instance.new("Frame")
    DropFrame.Name = name .. "SearchDropdown"
    DropFrame.Size = UDim2.new(1, 0, 0, 46)
    DropFrame.BackgroundColor3 = Theme.CardBackground
    DropFrame.BorderSizePixel = 0
    DropFrame.ClipsDescendants = true
    DropFrame.Parent = TabPage
    
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 8)
    Corner.Parent = DropFrame
    
    local Header = Instance.new("TextButton")
    Header.Name = "Header"
    Header.Size = UDim2.new(1, 0, 0, 46)
    Header.BackgroundTransparency = 1
    Header.Text = ""
    Header.Parent = DropFrame
    
    local Padding = Instance.new("UIPadding")
    Padding.PaddingLeft = UDim.new(0, 14)
    Padding.PaddingRight = UDim.new(0, 14)
    Padding.Parent = Header
    
    local TitleLabel = Instance.new("TextLabel")
    TitleLabel.Name = "TitleLabel"
    TitleLabel.Size = UDim2.new(0.5, 0, 1, 0)
    TitleLabel.BackgroundTransparency = 1
    TitleLabel.Text = name
    TitleLabel.TextColor3 = Theme.TextActive
    TitleLabel.Font = FontPrimary
    TitleLabel.TextSize = 13
    TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
    TitleLabel.TextTruncate = Enum.TextTruncate.AtEnd
    TitleLabel.Parent = Header
    
    local SelectedLabel = Instance.new("TextLabel")
    SelectedLabel.Name = "SelectedLabel"
    SelectedLabel.Size = UDim2.new(0.5, -20, 1, 0)
    SelectedLabel.Position = UDim2.new(0.5, -15, 0, 0)
    SelectedLabel.BackgroundTransparency = 1
    SelectedLabel.Text = selected
    SelectedLabel.TextColor3 = Theme.SliderFill
    SelectedLabel.Font = FontPrimary
    SelectedLabel.TextSize = 12
    SelectedLabel.TextXAlignment = Enum.TextXAlignment.Right
    SelectedLabel.TextTruncate = Enum.TextTruncate.AtEnd
    SelectedLabel.Parent = Header
    
    local Chevron = Icons.CreateIcon(Header, "chevron-down",
        UDim2.new(0, 16, 0, 16),
        "TextSub",
        UDim2.new(1, -16, 0.5, -8))
    Chevron.Name = "Chevron"
    
    local ContentFrame = Instance.new("Frame")
    ContentFrame.Name = "ContentFrame"
    ContentFrame.Size = UDim2.new(1, -28, 0, 36 + #options * 32)
    ContentFrame.Position = UDim2.new(0, 14, 0, 46)
    ContentFrame.BackgroundTransparency = 1
    ContentFrame.Parent = DropFrame
    
    local SearchBoxContainer = Instance.new("Frame")
    SearchBoxContainer.Name = "SearchBoxContainer"
    SearchBoxContainer.Size = UDim2.new(1, 0, 0, 30)
    SearchBoxContainer.BackgroundColor3 = Theme.InputBackground
    SearchBoxContainer.BorderSizePixel = 0
    SearchBoxContainer.Parent = ContentFrame
    
    local SearchCorner = Instance.new("UICorner")
    SearchCorner.CornerRadius = UDim.new(0, 6)
    SearchCorner.Parent = SearchBoxContainer
    
    local SearchTextBox = Instance.new("TextBox")
    SearchTextBox.Name = "SearchTextBox"
    SearchTextBox.Size = UDim2.new(1, -16, 1, 0)
    SearchTextBox.Position = UDim2.new(0, 8, 0, 0)
    SearchTextBox.BackgroundTransparency = 1
    SearchTextBox.Text = ""
    SearchTextBox.PlaceholderText = "Search..."
    SearchTextBox.TextColor3 = Theme.TextActive
    SearchTextBox.PlaceholderColor3 = Theme.TextSub
    SearchTextBox.Font = FontSecondary
    SearchTextBox.TextSize = 12
    SearchTextBox.ClearTextOnFocus = false
    SearchTextBox.Parent = SearchBoxContainer
    
    local OptionsFrame = Instance.new("Frame")
    OptionsFrame.Name = "OptionsFrame"
    OptionsFrame.Size = UDim2.new(1, 0, 0, #options * 32)
    OptionsFrame.Position = UDim2.new(0, 0, 0, 36)
    OptionsFrame.BackgroundTransparency = 1
    OptionsFrame.Parent = ContentFrame
    
    local OptionsLayout = Instance.new("UIListLayout")
    OptionsLayout.SortOrder = Enum.SortOrder.LayoutOrder
    OptionsLayout.Padding = UDim.new(0, 4)
    OptionsLayout.Parent = OptionsFrame
    
    local optionBtns = {}
    for i, optionText in ipairs(options) do
        local OptionBtn = Instance.new("TextButton")
        OptionBtn.Name = "Option_" .. optionText
        OptionBtn.Size = UDim2.new(1, 0, 0, 28)
        OptionBtn.BackgroundColor3 = (optionText == selected) and Theme.ActiveTabBg or Theme.InputBackground
        OptionBtn.BorderSizePixel = 0
        OptionBtn.Text = optionText
        OptionBtn.TextColor3 = (optionText == selected) and Theme.TextActive or Theme.TextInactive
        OptionBtn.Font = FontPrimary
        OptionBtn.TextSize = 12
        OptionBtn.Parent = OptionsFrame
        
        local OptCorner = Instance.new("UICorner")
        OptCorner.CornerRadius = UDim.new(0, 6)
        OptCorner.Parent = OptionBtn
        
        OptionBtn.MouseButton1Click:Connect(function()
            selected = optionText
            SelectedLabel.Text = selected
            for _, child in pairs(OptionsFrame:GetChildren()) do
                if child:IsA("TextButton") then
                    child.BackgroundColor3 = (child.Text == selected) and Theme.ActiveTabBg or Theme.InputBackground
                    child.TextColor3 = (child.Text == selected) and Theme.TextActive or Theme.TextInactive
                end
            end
            if flag then ConfigManager.SetFlag(flag, selected) end
            pcall(callback, selected)
        end)
        table.insert(optionBtns, OptionBtn)
    end
    
    local expanded = false
    local function UpdateHeight()
        local visibleCount = 0
        for _, btn in ipairs(optionBtns) do
            if btn.Visible then visibleCount = visibleCount + 1 end
        end
        local targetHeight = expanded and (46 + 36 + visibleCount * 32 + 10) or 46
        QuickTween(DropFrame, 0.25, {Size = UDim2.new(1, 0, 0, targetHeight)})
    end
    
    Header.MouseButton1Click:Connect(function()
        expanded = not expanded
        QuickTween(Chevron, 0.25, {Rotation = expanded and 180 or 0})
        UpdateHeight()
    end)
    
    SearchTextBox:GetPropertyChangedSignal("Text"):Connect(function()
        local filter = SearchTextBox.Text:lower()
        for _, btn in ipairs(optionBtns) do
            local btnText = btn.Text:lower()
            btn.Visible = (filter == "" or btnText:find(filter, 1, true) ~= nil)
        end
        if expanded then UpdateHeight() end
    end)
    
    ThemeModule:OnThemeChanged(function(newTheme)
        QuickTween(DropFrame, 0.25, {BackgroundColor3 = newTheme.CardBackground})
        QuickTween(TitleLabel, 0.25, {TextColor3 = newTheme.TextActive})
        QuickTween(SelectedLabel, 0.25, {TextColor3 = newTheme.SliderFill})
        QuickTween(SearchBoxContainer, 0.25, {BackgroundColor3 = newTheme.InputBackground})
        QuickTween(SearchTextBox, 0.25, {TextColor3 = newTheme.TextActive, PlaceholderColor3 = newTheme.TextSub})
        for _, btn in ipairs(optionBtns) do
            local optText = btn.Text
            QuickTween(btn, 0.25, {
                BackgroundColor3 = (optText == selected) and newTheme.ActiveTabBg or newTheme.InputBackground,
                TextColor3 = (optText == selected) and newTheme.TextActive or newTheme.TextInactive
            })
        end
    end)
    
    local obj = {
        Frame = DropFrame,
        SetSelected = function(self, val)
            selected = val
            SelectedLabel.Text = selected
            if flag then ConfigManager.SetFlag(flag, selected) end
            pcall(callback, selected)
        end
    }
    
    if flag then
        ConfigManager.SetFlag(flag, selected)
        ConfigManager.RegisterFlag(flag, obj)
    end
    
    return obj
end

-- 8. Theme Picker Component
function Components.CreateThemePicker(TabPage, config)
    config = config or {}
    local name = config.Name or "Theme Selector"
    local themesList = ThemeModule:GetThemes()
    local defaultTheme = config.Default or "Default"
    
    return Components.CreateDropdown(TabPage, {
        Name = name,
        Options = themesList,
        Default = defaultTheme,
        Callback = function(selectedTheme)
            ThemeModule:SetTheme(selectedTheme)
            if config.Callback then
                pcall(config.Callback, selectedTheme)
            end
        end
    })
end

-- 9. Configuration Manager Card System (Vertically Arranged Layout)
function Components.CreateConfigSystem(TabPage, config)
    config = config or {}
    local title = config.Title or "Configuration Manager"
    
    local ConfigCard = Instance.new("Frame")
    ConfigCard.Name = "ConfigManagerCard"
    ConfigCard.Size = UDim2.new(1, 0, 0, 275)
    ConfigCard.BackgroundColor3 = Theme.CardBackground
    ConfigCard.BorderSizePixel = 0
    ConfigCard.Parent = TabPage
    
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 8)
    Corner.Parent = ConfigCard
    
    local Padding = Instance.new("UIPadding")
    Padding.PaddingTop = UDim.new(0, 12)
    Padding.PaddingBottom = UDim.new(0, 12)
    Padding.PaddingLeft = UDim.new(0, 14)
    Padding.PaddingRight = UDim.new(0, 14)
    Padding.Parent = ConfigCard
    
    local CardTitle = Instance.new("TextLabel")
    CardTitle.Name = "CardTitle"
    CardTitle.Size = UDim2.new(1, 0, 0, 20)
    CardTitle.BackgroundTransparency = 1
    CardTitle.Text = title
    CardTitle.TextColor3 = Theme.TextActive
    CardTitle.Font = FontPrimary
    CardTitle.TextSize = 14
    CardTitle.TextXAlignment = Enum.TextXAlignment.Left
    CardTitle.Parent = ConfigCard
    
    -- Vertical Container for All Controls
    local VerticalContainer = Instance.new("Frame")
    VerticalContainer.Name = "VerticalContainer"
    VerticalContainer.Size = UDim2.new(1, 0, 0, 225)
    VerticalContainer.Position = UDim2.new(0, 0, 0, 26)
    VerticalContainer.BackgroundTransparency = 1
    VerticalContainer.Parent = ConfigCard
    
    local VLayout = Instance.new("UIListLayout")
    VLayout.SortOrder = Enum.SortOrder.LayoutOrder
    VLayout.Padding = UDim.new(0, 8)
    VLayout.Parent = VerticalContainer
    
    -- Row 1: Config Name Input (Vertical Row 1)
    local NameFrame = Instance.new("Frame")
    NameFrame.Name = "NameFrame"
    NameFrame.LayoutOrder = 1
    NameFrame.Size = UDim2.new(1, 0, 0, 32)
    NameFrame.BackgroundTransparency = 1
    NameFrame.Parent = VerticalContainer
    
    local NameLabel = Instance.new("TextLabel")
    NameLabel.Name = "NameLabel"
    NameLabel.Size = UDim2.new(0.35, 0, 1, 0)
    NameLabel.BackgroundTransparency = 1
    NameLabel.Text = "Config Name:"
    NameLabel.TextColor3 = Theme.TextActive
    NameLabel.Font = FontPrimary
    NameLabel.TextSize = 12
    NameLabel.TextXAlignment = Enum.TextXAlignment.Left
    NameLabel.Parent = NameFrame
    
    local NameBoxBg = Instance.new("Frame")
    NameBoxBg.Name = "NameBoxBg"
    NameBoxBg.Size = UDim2.new(0.65, 0, 0, 28)
    NameBoxBg.Position = UDim2.new(0.35, 0, 0.5, -14)
    NameBoxBg.BackgroundColor3 = Theme.InputBackground
    NameBoxBg.BorderSizePixel = 0
    NameBoxBg.Parent = NameFrame
    
    local NameBoxCorner = Instance.new("UICorner")
    NameBoxCorner.CornerRadius = UDim.new(0, 6)
    NameBoxCorner.Parent = NameBoxBg
    
    local NameInput = Instance.new("TextBox")
    NameInput.Name = "NameInput"
    NameInput.Size = UDim2.new(1, -12, 1, 0)
    NameInput.Position = UDim2.new(0, 6, 0, 0)
    NameInput.BackgroundTransparency = 1
    NameInput.Text = "default"
    NameInput.PlaceholderText = "Enter name..."
    NameInput.TextColor3 = Theme.TextActive
    NameInput.PlaceholderColor3 = Theme.TextSub
    NameInput.Font = FontSecondary
    NameInput.TextSize = 12
    NameInput.ClearTextOnFocus = false
    NameInput.Parent = NameBoxBg
    
    -- Row 2: Config List Dropdown (Vertical Row 2)
    local ListFrame = Instance.new("Frame")
    ListFrame.Name = "ListFrame"
    ListFrame.LayoutOrder = 2
    ListFrame.Size = UDim2.new(1, 0, 0, 32)
    ListFrame.BackgroundTransparency = 1
    ListFrame.Parent = VerticalContainer
    
    local ListLabel = Instance.new("TextLabel")
    ListLabel.Name = "ListLabel"
    ListLabel.Size = UDim2.new(0.35, 0, 1, 0)
    ListLabel.BackgroundTransparency = 1
    ListLabel.Text = "Config List:"
    ListLabel.TextColor3 = Theme.TextActive
    ListLabel.Font = FontPrimary
    ListLabel.TextSize = 12
    ListLabel.TextXAlignment = Enum.TextXAlignment.Left
    ListLabel.Parent = ListFrame
    
    local selectedConfig = "default"
    local configsList = ConfigManager.GetConfigs()
    if #configsList > 0 then selectedConfig = configsList[1] end
    
    local ListBtn = Instance.new("TextButton")
    ListBtn.Name = "ListBtn"
    ListBtn.Size = UDim2.new(0.65, 0, 0, 28)
    ListBtn.Position = UDim2.new(0.35, 0, 0.5, -14)
    ListBtn.BackgroundColor3 = Theme.InputBackground
    ListBtn.BorderSizePixel = 0
    ListBtn.Text = selectedConfig .. "  ▼"
    ListBtn.TextColor3 = Theme.SliderFill
    ListBtn.Font = FontPrimary
    ListBtn.TextSize = 12
    ListBtn.Parent = ListFrame
    
    local ListBtnCorner = Instance.new("UICorner")
    ListBtnCorner.CornerRadius = UDim.new(0, 6)
    ListBtnCorner.Parent = ListBtn
    
    local function RefreshConfigList()
        configsList = ConfigManager.GetConfigs()
        if not table.find(configsList, selectedConfig) and #configsList > 0 then
            selectedConfig = configsList[1]
        end
        ListBtn.Text = selectedConfig .. "  ▼"
    end
    
    ListBtn.MouseButton1Click:Connect(function()
        RefreshConfigList()
        if #configsList > 0 then
            local currentIndex = table.find(configsList, selectedConfig) or 1
            local nextIndex = (currentIndex % #configsList) + 1
            selectedConfig = configsList[nextIndex]
            ListBtn.Text = selectedConfig .. "  ▼"
        end
    end)
    
    -- Vertical Action Buttons (Rows 3, 4, 5, 6)
    local function CreateVertActionBtn(btnName, text, layoutOrder, bgColor)
        local Btn = Instance.new("TextButton")
        Btn.Name = btnName
        Btn.LayoutOrder = layoutOrder
        Btn.Size = UDim2.new(1, 0, 0, 30)
        Btn.BackgroundColor3 = bgColor
        Btn.BorderSizePixel = 0
        Btn.Text = text
        Btn.TextColor3 = Theme.TextActive
        Btn.Font = FontPrimary
        Btn.TextSize = 12
        Btn.Parent = VerticalContainer
        
        local BtnCorner = Instance.new("UICorner")
        BtnCorner.CornerRadius = UDim.new(0, 6)
        BtnCorner.Parent = Btn
        
        return Btn
    end
    
    local CreateBtn = CreateVertActionBtn("CreateConfigBtn", "Create Config", 3, Theme.ActiveTabBg)
    local RefreshBtn = CreateVertActionBtn("RefreshListBtn", "Refresh List", 4, Theme.InputBackground)
    local LoadBtn = CreateVertActionBtn("LoadConfigBtn", "Load Config", 5, Theme.ToggleOn)
    local DeleteBtn = CreateVertActionBtn("DeleteConfigBtn", "Delete Config", 6, Theme.CloseButton)
    
    CreateBtn.MouseButton1Click:Connect(function()
        local cName = NameInput.Text
        if cName ~= "" then
            ConfigManager.SaveConfig(cName)
            selectedConfig = cName
            RefreshConfigList()
        end
    end)
    
    RefreshBtn.MouseButton1Click:Connect(function()
        RefreshConfigList()
    end)
    
    LoadBtn.MouseButton1Click:Connect(function()
        if selectedConfig and selectedConfig ~= "" then
            ConfigManager.LoadConfig(selectedConfig)
        end
    end)
    
    DeleteBtn.MouseButton1Click:Connect(function()
        if selectedConfig and selectedConfig ~= "" then
            ConfigManager.DeleteConfig(selectedConfig)
            RefreshConfigList()
        end
    end)
    
    ThemeModule:OnThemeChanged(function(newTheme)
        QuickTween(ConfigCard, 0.25, {BackgroundColor3 = newTheme.CardBackground})
        QuickTween(CardTitle, 0.25, {TextColor3 = newTheme.TextActive})
        QuickTween(NameLabel, 0.25, {TextColor3 = newTheme.TextActive})
        QuickTween(NameBoxBg, 0.25, {BackgroundColor3 = newTheme.InputBackground})
        QuickTween(NameInput, 0.25, {TextColor3 = newTheme.TextActive, PlaceholderColor3 = newTheme.TextSub})
        QuickTween(ListLabel, 0.25, {TextColor3 = newTheme.TextActive})
        QuickTween(ListBtn, 0.25, {BackgroundColor3 = newTheme.InputBackground, TextColor3 = newTheme.SliderFill})
        QuickTween(CreateBtn, 0.25, {BackgroundColor3 = newTheme.ActiveTabBg, TextColor3 = newTheme.TextActive})
        QuickTween(RefreshBtn, 0.25, {BackgroundColor3 = newTheme.InputBackground, TextColor3 = newTheme.TextActive})
        QuickTween(LoadBtn, 0.25, {BackgroundColor3 = newTheme.ToggleOn, TextColor3 = newTheme.TextActive})
        QuickTween(DeleteBtn, 0.25, {BackgroundColor3 = newTheme.CloseButton, TextColor3 = newTheme.TextActive})
    end)
    
    return ConfigCard
end

-- 10. Input Card
function Components.CreateInput(TabPage, config)
    config = config or {}
    local name = config.Name or "Input"
    local placeholder = config.Placeholder or "Type here..."
    local default = config.Default or ""
    local flag = config.Flag
    local callback = config.Callback or function() end
    
    local InputFrame = Instance.new("Frame")
    InputFrame.Name = name .. "Input"
    InputFrame.Size = UDim2.new(1, 0, 0, 46)
    InputFrame.BackgroundColor3 = Theme.CardBackground
    InputFrame.BorderSizePixel = 0
    InputFrame.Parent = TabPage
    
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 8)
    Corner.Parent = InputFrame
    
    local Padding = Instance.new("UIPadding")
    Padding.PaddingLeft = UDim.new(0, 14)
    Padding.PaddingRight = UDim.new(0, 14)
    Padding.Parent = InputFrame
    
    local TitleLabel = Instance.new("TextLabel")
    TitleLabel.Name = "TitleLabel"
    TitleLabel.Size = UDim2.new(0.5, 0, 1, 0)
    TitleLabel.BackgroundTransparency = 1
    TitleLabel.Text = name
    TitleLabel.TextColor3 = Theme.TextActive
    TitleLabel.Font = FontPrimary
    TitleLabel.TextSize = 13
    TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
    TitleLabel.TextTruncate = Enum.TextTruncate.AtEnd
    TitleLabel.Parent = InputFrame
    
    local BoxContainer = Instance.new("Frame")
    BoxContainer.Name = "BoxContainer"
    BoxContainer.Size = UDim2.new(0.48, 0, 0, 28)
    BoxContainer.Position = UDim2.new(0.52, 0, 0.5, -14)
    BoxContainer.BackgroundColor3 = Theme.InputBackground
    BoxContainer.BorderSizePixel = 0
    BoxContainer.Parent = InputFrame
    
    local BoxCorner = Instance.new("UICorner")
    BoxCorner.CornerRadius = UDim.new(0, 6)
    BoxCorner.Parent = BoxContainer
    
    local TextBox = Instance.new("TextBox")
    TextBox.Name = "TextBox"
    TextBox.Size = UDim2.new(1, -16, 1, 0)
    TextBox.Position = UDim2.new(0, 8, 0, 0)
    TextBox.BackgroundTransparency = 1
    TextBox.Text = default
    TextBox.PlaceholderText = placeholder
    TextBox.TextColor3 = Theme.TextActive
    TextBox.PlaceholderColor3 = Theme.TextSub
    TextBox.Font = FontSecondary
    TextBox.TextSize = 12
    TextBox.ClearTextOnFocus = false
    TextBox.TextTruncate = Enum.TextTruncate.AtEnd
    TextBox.Parent = BoxContainer
    
    TextBox.Focused:Connect(function()
        QuickTween(BoxContainer, 0.15, {BackgroundColor3 = Theme.ActiveTabBg})
    end)
    
    TextBox.FocusLost:Connect(function(enterPressed)
        QuickTween(BoxContainer, 0.15, {BackgroundColor3 = Theme.InputBackground})
        if flag then ConfigManager.SetFlag(flag, TextBox.Text) end
        pcall(callback, TextBox.Text, enterPressed)
    end)
    
    ThemeModule:OnThemeChanged(function(newTheme)
        QuickTween(InputFrame, 0.25, {BackgroundColor3 = newTheme.CardBackground})
        QuickTween(TitleLabel, 0.25, {TextColor3 = newTheme.TextActive})
        QuickTween(BoxContainer, 0.25, {BackgroundColor3 = newTheme.InputBackground})
        QuickTween(TextBox, 0.25, {TextColor3 = newTheme.TextActive, PlaceholderColor3 = newTheme.TextSub})
    end)
    
    local obj = {
        Frame = InputFrame,
        GetText = function() return TextBox.Text end,
        SetText = function(self, val)
            TextBox.Text = val
            if flag then ConfigManager.SetFlag(flag, val) end
            pcall(callback, val, false)
        end
    }
    
    if flag then
        ConfigManager.SetFlag(flag, default)
        ConfigManager.RegisterFlag(flag, obj)
    end
    
    return obj
end

-- 11. Keybind Card
function Components.CreateKeybind(TabPage, config)
    config = config or {}
    local name = config.Name or "Keybind"
    local currentBind = config.Default or Enum.KeyCode.E
    local flag = config.Flag
    local callback = config.Callback or function() end
    
    local KeyFrame = Instance.new("Frame")
    KeyFrame.Name = name .. "Keybind"
    KeyFrame.Size = UDim2.new(1, 0, 0, 46)
    KeyFrame.BackgroundColor3 = Theme.CardBackground
    KeyFrame.BorderSizePixel = 0
    KeyFrame.Parent = TabPage
    
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 8)
    Corner.Parent = KeyFrame
    
    local Padding = Instance.new("UIPadding")
    Padding.PaddingLeft = UDim.new(0, 14)
    Padding.PaddingRight = UDim.new(0, 14)
    Padding.Parent = KeyFrame
    
    local TitleLabel = Instance.new("TextLabel")
    TitleLabel.Name = "TitleLabel"
    TitleLabel.Size = UDim2.new(0.6, 0, 1, 0)
    TitleLabel.BackgroundTransparency = 1
    TitleLabel.Text = name
    TitleLabel.TextColor3 = Theme.TextActive
    TitleLabel.Font = FontPrimary
    TitleLabel.TextSize = 13
    TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
    TitleLabel.TextTruncate = Enum.TextTruncate.AtEnd
    TitleLabel.Parent = KeyFrame
    
    local function FormatBind(bind)
        if typeof(bind) == "EnumItem" then
            return "[ " .. bind.Name .. " ]"
        end
        return "[ None ]"
    end
    
    local KeyBtn = Instance.new("TextButton")
    KeyBtn.Name = "KeyBtn"
    KeyBtn.Size = UDim2.new(0.35, 0, 0, 28)
    KeyBtn.Position = UDim2.new(0.65, 0, 0.5, -14)
    KeyBtn.BackgroundColor3 = Theme.InputBackground
    KeyBtn.BorderSizePixel = 0
    KeyBtn.Text = FormatBind(currentBind)
    KeyBtn.TextColor3 = Theme.SliderFill
    KeyBtn.Font = FontPrimary
    KeyBtn.TextSize = 12
    KeyBtn.TextTruncate = Enum.TextTruncate.AtEnd
    KeyBtn.Parent = KeyFrame
    
    local KeyCorner = Instance.new("UICorner")
    KeyCorner.CornerRadius = UDim.new(0, 6)
    KeyCorner.Parent = KeyBtn
    
    local listening = false
    KeyBtn.MouseButton1Click:Connect(function()
        listening = true
        KeyBtn.Text = "[ ... ]"
        QuickTween(KeyBtn, 0.15, {BackgroundColor3 = Theme.ActiveTabBg})
    end)
    
    UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if listening and not gameProcessed then
            local newKey = nil
            if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode ~= Enum.KeyCode.Unknown then
                newKey = input.KeyCode
            elseif input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.MouseButton2 then
                newKey = input.UserInputType
            end
            
            if newKey then
                currentBind = newKey
                listening = false
                KeyBtn.Text = FormatBind(currentBind)
                QuickTween(KeyBtn, 0.15, {BackgroundColor3 = Theme.InputBackground})
                if flag then ConfigManager.SetFlag(flag, currentBind) end
                pcall(callback, currentBind)
            end
        end
    end)
    
    ThemeModule:OnThemeChanged(function(newTheme)
        QuickTween(KeyFrame, 0.25, {BackgroundColor3 = newTheme.CardBackground})
        QuickTween(TitleLabel, 0.25, {TextColor3 = newTheme.TextActive})
        QuickTween(KeyBtn, 0.25, {BackgroundColor3 = newTheme.InputBackground, TextColor3 = newTheme.SliderFill})
    end)
    
    local obj = {
        Frame = KeyFrame,
        GetBind = function() return currentBind end,
        SetBind = function(self, val)
            currentBind = val
            KeyBtn.Text = FormatBind(currentBind)
            if flag then ConfigManager.SetFlag(flag, currentBind) end
            pcall(callback, currentBind)
        end
    }
    
    if flag then
        ConfigManager.SetFlag(flag, currentBind)
        ConfigManager.RegisterFlag(flag, obj)
    end
    
    return obj
end

-- 12. Color Picker Card
function Components.CreateColorPicker(TabPage, config)
    config = config or {}
    local name = config.Name or "Color Picker"
    local color = config.Default or Color3.fromRGB(212, 196, 251)
    local committedColor = color
    local flag = config.Flag
    local callback = config.Callback or function() end
    local hue, saturation, value = Color3.toHSV(color)
    local rVal, gVal, bVal = math.floor(color.R * 255), math.floor(color.G * 255), math.floor(color.B * 255)

    local function GetAngle(y, x)
        if math.atan2 then
            return math.atan2(y, x)
        end
        if x > 0 then
            return math.atan(y / x)
        elseif x < 0 and y >= 0 then
            return math.atan(y / x) + math.pi
        elseif x < 0 and y < 0 then
            return math.atan(y / x) - math.pi
        elseif y > 0 then
            return math.pi / 2
        elseif y < 0 then
            return -math.pi / 2
        end
        return 0
    end
    
    local PickerFrame = Instance.new("Frame")
    PickerFrame.Name = name .. "ColorPicker"
    PickerFrame.Size = UDim2.new(1, 0, 0, 46)
    PickerFrame.BackgroundColor3 = Theme.CardBackground
    PickerFrame.BorderSizePixel = 0
    PickerFrame.ClipsDescendants = true
    PickerFrame.Parent = TabPage
    
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 8)
    Corner.Parent = PickerFrame
    
    local Header = Instance.new("TextButton")
    Header.Name = "Header"
    Header.Size = UDim2.new(1, 0, 0, 46)
    Header.BackgroundTransparency = 1
    Header.Text = ""
    Header.Parent = PickerFrame
    
    local Padding = Instance.new("UIPadding")
    Padding.PaddingLeft = UDim.new(0, 14)
    Padding.PaddingRight = UDim.new(0, 14)
    Padding.Parent = Header
    
    local TitleLabel = Instance.new("TextLabel")
    TitleLabel.Name = "TitleLabel"
    TitleLabel.Size = UDim2.new(0.55, -8, 1, 0)
    TitleLabel.BackgroundTransparency = 1
    TitleLabel.Text = name
    TitleLabel.TextColor3 = Theme.TextActive
    TitleLabel.Font = FontPrimary
    TitleLabel.TextSize = 13
    TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
    TitleLabel.TextTruncate = Enum.TextTruncate.AtEnd
    TitleLabel.Parent = Header

    local HexBadge = Instance.new("Frame")
    HexBadge.Name = "HexBadge"
    HexBadge.Size = UDim2.new(0.45, 0, 0, 26)
    HexBadge.Position = UDim2.new(0.55, 0, 0.5, -13)
    HexBadge.BackgroundColor3 = Theme.InputBackground
    HexBadge.BorderSizePixel = 0
    HexBadge.Parent = Header

    local HexCorner = Instance.new("UICorner")
    HexCorner.CornerRadius = UDim.new(0, 6)
    HexCorner.Parent = HexBadge

    local HexLabel = Instance.new("TextLabel")
    HexLabel.Name = "HexLabel"
    HexLabel.Size = UDim2.new(1, -12, 1, 0)
    HexLabel.Position = UDim2.new(0, 6, 0, 0)
    HexLabel.BackgroundTransparency = 1
    HexLabel.Text = ColorToHex(color)
    HexLabel.TextColor3 = color
    HexLabel.Font = FontPrimary
    HexLabel.TextSize = 12
    HexLabel.TextXAlignment = Enum.TextXAlignment.Center
    HexLabel.TextTruncate = Enum.TextTruncate.AtEnd
    HexLabel.Parent = HexBadge

    local PickerBody = Instance.new("Frame")
    PickerBody.Name = "PickerBody"
    PickerBody.Size = UDim2.new(1, -22, 0, 246)
    PickerBody.Position = UDim2.new(0, 11, 0, 46)
    PickerBody.BackgroundColor3 = Theme.CardBackground
    PickerBody.BorderSizePixel = 0
    PickerBody.Parent = PickerFrame

    local BodyCorner = Instance.new("UICorner")
    BodyCorner.CornerRadius = UDim.new(0, 8)
    BodyCorner.Parent = PickerBody

    local BodyStroke = Instance.new("UIStroke")
    BodyStroke.Color = Theme.ActiveTabBg
    BodyStroke.Thickness = 1
    BodyStroke.Transparency = 0.65
    BodyStroke.Parent = PickerBody

    local Wheel = Instance.new("Frame")
    Wheel.Name = "ColorWheel"
    Wheel.Size = UDim2.new(0, 180, 0, 180)
    Wheel.Position = UDim2.new(0, 16, 0, 16)
    Wheel.BackgroundTransparency = 1
    Wheel.ClipsDescendants = true
    Wheel.Parent = PickerBody

    local WheelCorner = Instance.new("UICorner")
    WheelCorner.CornerRadius = UDim.new(1, 0)
    WheelCorner.Parent = Wheel

    local WheelStroke = Instance.new("UIStroke")
    WheelStroke.Color = Theme.ActiveTabBg
    WheelStroke.Thickness = 1
    WheelStroke.Transparency = 0.45
    WheelStroke.Parent = Wheel

    local WheelImage = Instance.new("ImageLabel")
    WheelImage.Name = "ColorWheelImage"
    WheelImage.Size = UDim2.new(1, 0, 1, 0)
    WheelImage.BackgroundTransparency = 1
    WheelImage.BorderSizePixel = 0
    WheelImage.Image = "rbxassetid://501436779"
    WheelImage.ScaleType = Enum.ScaleType.Stretch
    WheelImage.Parent = Wheel

    local radius = 90
    local center = 90
    local PushColor

    local WheelHitbox = Instance.new("TextButton")
    WheelHitbox.Name = "WheelHitbox"
    WheelHitbox.Size = UDim2.new(1, 0, 1, 0)
    WheelHitbox.BackgroundTransparency = 1
    WheelHitbox.Text = ""
    WheelHitbox.Parent = Wheel

    local WheelCursor = Instance.new("Frame")
    WheelCursor.Name = "WheelCursor"
    WheelCursor.Size = UDim2.new(0, 16, 0, 16)
    WheelCursor.BackgroundTransparency = 1
    WheelCursor.Parent = Wheel

    local CursorStroke = Instance.new("UIStroke")
    CursorStroke.Color = Theme.TextActive
    CursorStroke.Thickness = 2
    CursorStroke.Parent = WheelCursor

    local CursorCorner = Instance.new("UICorner")
    CursorCorner.CornerRadius = UDim.new(1, 0)
    CursorCorner.Parent = WheelCursor

    local ValueTrack = Instance.new("TextButton")
    ValueTrack.Name = "ValueTrack"
    ValueTrack.Size = UDim2.new(0, 28, 0, 180)
    ValueTrack.Position = UDim2.new(1, -54, 0, 16)
    ValueTrack.BackgroundColor3 = Color3.fromHSV(hue, saturation, 1)
    ValueTrack.BorderSizePixel = 0
    ValueTrack.Text = ""
    ValueTrack.Parent = PickerBody

    local ValueGradient = Instance.new("UIGradient")
    ValueGradient.Rotation = 90
    ValueGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromHSV(hue, saturation, 1)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0)),
    })
    ValueGradient.Parent = ValueTrack

    local ValueCorner = Instance.new("UICorner")
    ValueCorner.CornerRadius = UDim.new(0, 4)
    ValueCorner.Parent = ValueTrack

    local ValueCursor = Instance.new("Frame")
    ValueCursor.Name = "ValueCursor"
    ValueCursor.Size = UDim2.new(1, 8, 0, 8)
    ValueCursor.Position = UDim2.new(0, -4, 0, 0)
    ValueCursor.BackgroundTransparency = 1
    ValueCursor.Parent = ValueTrack

    local ValueCursorStroke = Instance.new("UIStroke")
    ValueCursorStroke.Color = Theme.TextActive
    ValueCursorStroke.Thickness = 2
    ValueCursorStroke.Parent = ValueCursor

    local ValueCursorCorner = Instance.new("UICorner")
    ValueCursorCorner.CornerRadius = UDim.new(0, 4)
    ValueCursorCorner.Parent = ValueCursor

    local Swatch = Instance.new("Frame")
    Swatch.Name = "SelectedSwatch"
    Swatch.Size = UDim2.new(0, 42, 0, 34)
    Swatch.Position = UDim2.new(0, 16, 1, -42)
    Swatch.BackgroundColor3 = color
    Swatch.BorderSizePixel = 0
    Swatch.Parent = PickerBody

    local SwatchCorner = Instance.new("UICorner")
    SwatchCorner.CornerRadius = UDim.new(0, 8)
    SwatchCorner.Parent = Swatch

    local ConfirmButton = Instance.new("TextButton")
    ConfirmButton.Name = "ConfirmButton"
    ConfirmButton.Size = UDim2.new(0, 58, 0, 34)
    ConfirmButton.Position = UDim2.new(0, 74, 1, -42)
    ConfirmButton.BackgroundTransparency = 1
    ConfirmButton.Text = "✓"
    ConfirmButton.TextColor3 = Theme.TextActive
    ConfirmButton.Font = FontPrimary
    ConfirmButton.TextSize = 30
    ConfirmButton.Parent = PickerBody

    local CancelButton = Instance.new("TextButton")
    CancelButton.Name = "CancelButton"
    CancelButton.Size = UDim2.new(0, 58, 0, 34)
    CancelButton.Position = UDim2.new(0, 136, 1, -42)
    CancelButton.BackgroundTransparency = 1
    CancelButton.Text = "×"
    CancelButton.TextColor3 = Theme.TextActive
    CancelButton.Font = FontPrimary
    CancelButton.TextSize = 34
    CancelButton.Parent = PickerBody

    local LargeHexBadge = Instance.new("Frame")
    LargeHexBadge.Name = "LargeHexBadge"
    LargeHexBadge.Size = UDim2.new(0, 120, 0, 34)
    LargeHexBadge.Position = UDim2.new(1, -136, 1, -42)
    LargeHexBadge.BackgroundColor3 = Theme.InputBackground
    LargeHexBadge.BorderSizePixel = 0
    LargeHexBadge.Parent = PickerBody

    local LargeHexCorner = Instance.new("UICorner")
    LargeHexCorner.CornerRadius = UDim.new(0, 7)
    LargeHexCorner.Parent = LargeHexBadge

    local LargeHexLabel = Instance.new("TextLabel")
    LargeHexLabel.Name = "LargeHexLabel"
    LargeHexLabel.Size = UDim2.new(1, -12, 1, 0)
    LargeHexLabel.Position = UDim2.new(0, 6, 0, 0)
    LargeHexLabel.BackgroundTransparency = 1
    LargeHexLabel.Text = ColorToHex(color)
    LargeHexLabel.TextColor3 = Theme.TextActive
    LargeHexLabel.Font = FontPrimary
    LargeHexLabel.TextSize = 13
    LargeHexLabel.TextXAlignment = Enum.TextXAlignment.Center
    LargeHexLabel.TextTruncate = Enum.TextTruncate.AtEnd
    LargeHexLabel.Parent = LargeHexBadge

    local ValuesPanel = Instance.new("Frame")
    ValuesPanel.Name = "ValuesPanel"
    ValuesPanel.Size = UDim2.new(1, -22, 0, 78)
    ValuesPanel.Position = UDim2.new(0, 11, 0, 298)
    ValuesPanel.BackgroundColor3 = Theme.CardBackground
    ValuesPanel.BorderSizePixel = 0
    ValuesPanel.Parent = PickerFrame

    local ValuesCorner = Instance.new("UICorner")
    ValuesCorner.CornerRadius = UDim.new(0, 8)
    ValuesCorner.Parent = ValuesPanel

    local ValuesStroke = Instance.new("UIStroke")
    ValuesStroke.Color = Theme.ActiveTabBg
    ValuesStroke.Thickness = 1
    ValuesStroke.Transparency = 0.65
    ValuesStroke.Parent = ValuesPanel

    local Divider = Instance.new("Frame")
    Divider.Name = "Divider"
    Divider.Size = UDim2.new(1, -20, 0, 1)
    Divider.Position = UDim2.new(0, 10, 0, 38)
    Divider.BackgroundColor3 = Theme.ActiveTabBg
    Divider.BackgroundTransparency = 0.35
    Divider.BorderSizePixel = 0
    Divider.Parent = ValuesPanel

    local valueLabels = {}

    local function CreateValuePill(labelText, xScale, yPos)
        local Label = Instance.new("TextLabel")
        Label.Name = labelText .. "Label"
        Label.Size = UDim2.new(0, 26, 0, 24)
        Label.Position = UDim2.new(xScale, 0, 0, yPos)
        Label.BackgroundTransparency = 1
        Label.Text = labelText
        Label.TextColor3 = Theme.TextActive
        Label.Font = FontPrimary
        Label.TextSize = 13
        Label.TextXAlignment = Enum.TextXAlignment.Center
        Label.Parent = ValuesPanel

        local Pill = Instance.new("Frame")
        Pill.Name = labelText .. "Value"
        Pill.Size = UDim2.new(0.22, -12, 0, 26)
        Pill.Position = UDim2.new(xScale, 34, 0, yPos - 1)
        Pill.BackgroundColor3 = Theme.InputBackground
        Pill.BorderSizePixel = 0
        Pill.Parent = ValuesPanel

        local PillCorner = Instance.new("UICorner")
        PillCorner.CornerRadius = UDim.new(0, 7)
        PillCorner.Parent = Pill

        local Text = Instance.new("TextBox")
        Text.Name = "Text"
        Text.Size = UDim2.new(1, -10, 1, 0)
        Text.Position = UDim2.new(0, 5, 0, 0)
        Text.BackgroundTransparency = 1
        Text.Text = "0"
        Text.TextColor3 = Theme.TextActive
        Text.Font = FontPrimary
        Text.TextSize = 13
        Text.TextXAlignment = Enum.TextXAlignment.Center
        Text.TextTruncate = Enum.TextTruncate.AtEnd
        Text.ClearTextOnFocus = false
        Text.Parent = Pill

        valueLabels[labelText] = {
            Label = Label,
            Pill = Pill,
            Text = Text,
        }
    end

    CreateValuePill("R", 0, 8)
    CreateValuePill("G", 0.335, 8)
    CreateValuePill("B", 0.67, 8)
    CreateValuePill("H", 0, 48)
    CreateValuePill("S", 0.335, 48)
    CreateValuePill("V", 0.67, 48)

    local function CommitTextValue(channel, input)
        local number = tonumber(input)
        if not number then
            PushColor(false)
            return
        end

        if channel == "R" then
            rVal = math.floor(math.clamp(number, 0, 255) + 0.5)
            color = Color3.fromRGB(rVal, gVal, bVal)
            hue, saturation, value = Color3.toHSV(color)
        elseif channel == "G" then
            gVal = math.floor(math.clamp(number, 0, 255) + 0.5)
            color = Color3.fromRGB(rVal, gVal, bVal)
            hue, saturation, value = Color3.toHSV(color)
        elseif channel == "B" then
            bVal = math.floor(math.clamp(number, 0, 255) + 0.5)
            color = Color3.fromRGB(rVal, gVal, bVal)
            hue, saturation, value = Color3.toHSV(color)
        elseif channel == "H" then
            hue = (number % 360) / 360
        elseif channel == "S" then
            saturation = math.clamp(number, 0, 1)
        elseif channel == "V" then
            value = math.clamp(number, 0, 1)
        end

        PushColor()
    end

    for channel, data in pairs(valueLabels) do
        local inputChannel = channel
        local Input = data.Text
        Input.FocusLost:Connect(function()
            CommitTextValue(inputChannel, Input.Text)
        end)
    end

    function PushColor(shouldCallback)
        color = Color3.fromHSV(hue, saturation, value)
        rVal = math.floor(color.R * 255)
        gVal = math.floor(color.G * 255)
        bVal = math.floor(color.B * 255)
        Swatch.BackgroundColor3 = color
        HexLabel.Text = ColorToHex(color)
        HexLabel.TextColor3 = color
        LargeHexLabel.Text = ColorToHex(color)
        ValueGradient.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromHSV(hue, saturation, 1)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0)),
        })
        ValueCursor.Position = UDim2.new(0, -4, 1 - value, -4)
        WheelCursor.Position = UDim2.new(0, center + math.cos(hue * math.pi * 2) * saturation * radius - 8, 0, center + math.sin(hue * math.pi * 2) * saturation * radius - 8)

        if not valueLabels.R.Text:IsFocused() then valueLabels.R.Text.Text = tostring(rVal) end
        if not valueLabels.G.Text:IsFocused() then valueLabels.G.Text.Text = tostring(gVal) end
        if not valueLabels.B.Text:IsFocused() then valueLabels.B.Text.Text = tostring(bVal) end
        if not valueLabels.H.Text:IsFocused() then valueLabels.H.Text.Text = tostring(math.floor(hue * 360)) end
        if not valueLabels.S.Text:IsFocused() then valueLabels.S.Text.Text = string.format("%.2f", saturation) end
        if not valueLabels.V.Text:IsFocused() then valueLabels.V.Text.Text = string.format("%.2f", value) end

        if flag then ConfigManager.SetFlag(flag, color) end
        if shouldCallback ~= false then
            pcall(callback, color)
        end
    end

    local function ApplyColor(newColor)
        color = newColor
        hue, saturation, value = Color3.toHSV(color)
        rVal = math.floor(color.R * 255)
        gVal = math.floor(color.G * 255)
        bVal = math.floor(color.B * 255)
        PushColor()
    end

    local function UpdateWheel(input)
        local localX = input.Position.X - Wheel.AbsolutePosition.X
        local localY = input.Position.Y - Wheel.AbsolutePosition.Y
        local dx = localX - center
        local dy = localY - center
        local dist = math.sqrt(dx * dx + dy * dy)
        if dist > radius and dist > 0 then
            dx = dx / dist * radius
            dy = dy / dist * radius
            dist = radius
        end

        hue = (GetAngle(dy, dx) / (math.pi * 2) + 1) % 1
        saturation = math.clamp(dist / radius, 0, 1)
        PushColor()
    end

    local function UpdateValue(input)
        local pct = math.clamp((input.Position.Y - ValueTrack.AbsolutePosition.Y) / ValueTrack.AbsoluteSize.Y, 0, 1)
        value = 1 - pct
        PushColor()
    end

    local wheelSliding = false
    WheelHitbox.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            wheelSliding = true
            UpdateWheel(input)
        end
    end)

    WheelHitbox.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            wheelSliding = false
        end
    end)

    local valueSliding = false
    ValueTrack.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            valueSliding = true
            UpdateValue(input)
        end
    end)

    ValueTrack.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            valueSliding = false
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if wheelSliding and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            UpdateWheel(input)
        end

        if valueSliding and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            UpdateValue(input)
        end
    end)

    local expanded = false

    ConfirmButton.MouseButton1Click:Connect(function()
        committedColor = color
        expanded = false
        QuickTween(PickerFrame, 0.25, {Size = UDim2.new(1, 0, 0, 46)})
    end)

    CancelButton.MouseButton1Click:Connect(function()
        ApplyColor(committedColor)
        expanded = false
        QuickTween(PickerFrame, 0.25, {Size = UDim2.new(1, 0, 0, 46)})
    end)

    PushColor(false)

    Header.MouseButton1Click:Connect(function()
        expanded = not expanded
        if expanded then
            committedColor = color
        end
        QuickTween(PickerFrame, 0.25, {Size = UDim2.new(1, 0, 0, expanded and 388 or 46)})
    end)
    
    ThemeModule:OnThemeChanged(function(newTheme)
        QuickTween(PickerFrame, 0.25, {BackgroundColor3 = newTheme.CardBackground})
        QuickTween(PickerBody, 0.25, {BackgroundColor3 = newTheme.CardBackground})
        QuickTween(ValuesPanel, 0.25, {BackgroundColor3 = newTheme.CardBackground})
        QuickTween(TitleLabel, 0.25, {TextColor3 = newTheme.TextActive})
        QuickTween(HexBadge, 0.25, {BackgroundColor3 = newTheme.InputBackground})
        QuickTween(LargeHexBadge, 0.25, {BackgroundColor3 = newTheme.InputBackground})
        QuickTween(BodyStroke, 0.25, {Color = newTheme.ActiveTabBg})
        QuickTween(ValuesStroke, 0.25, {Color = newTheme.ActiveTabBg})
        QuickTween(WheelStroke, 0.25, {Color = newTheme.ActiveTabBg})
        QuickTween(Divider, 0.25, {BackgroundColor3 = newTheme.ActiveTabBg})
        QuickTween(CursorStroke, 0.25, {Color = newTheme.TextActive})
        QuickTween(ValueCursorStroke, 0.25, {Color = newTheme.TextActive})
        QuickTween(ConfirmButton, 0.25, {TextColor3 = newTheme.TextActive})
        QuickTween(CancelButton, 0.25, {TextColor3 = newTheme.TextActive})
        QuickTween(LargeHexLabel, 0.25, {TextColor3 = newTheme.TextActive})
        for _, data in pairs(valueLabels) do
            QuickTween(data.Label, 0.25, {TextColor3 = newTheme.TextActive})
            QuickTween(data.Pill, 0.25, {BackgroundColor3 = newTheme.InputBackground})
            QuickTween(data.Text, 0.25, {TextColor3 = newTheme.TextActive})
        end
    end)
    
    local obj = {
        Frame = PickerFrame,
        GetColor = function() return color end,
        SetColor = function(self, newColor)
            committedColor = newColor
            ApplyColor(newColor)
        end
    }
    
    if flag then
        ConfigManager.SetFlag(flag, color)
        ConfigManager.RegisterFlag(flag, obj)
    end
    
    return obj
end

-- 13. Stat Card
function Components.CreateStat(TabPage, config)
    config = config or {}
    local name = config.Name or "Statistic"
    local valText = tostring(config.Value or "0")
    
    local StatFrame = Instance.new("Frame")
    StatFrame.Name = name .. "Stat"
    StatFrame.Size = UDim2.new(1, 0, 0, 46)
    StatFrame.BackgroundColor3 = Theme.CardBackground
    StatFrame.BorderSizePixel = 0
    StatFrame.Parent = TabPage
    
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 8)
    Corner.Parent = StatFrame
    
    local Padding = Instance.new("UIPadding")
    Padding.PaddingLeft = UDim.new(0, 14)
    Padding.PaddingRight = UDim.new(0, 14)
    Padding.Parent = StatFrame
    
    local TitleLabel = Instance.new("TextLabel")
    TitleLabel.Name = "TitleLabel"
    TitleLabel.Size = UDim2.new(0.5, 0, 1, 0)
    TitleLabel.BackgroundTransparency = 1
    TitleLabel.Text = name
    TitleLabel.TextColor3 = Theme.TextActive
    TitleLabel.Font = FontPrimary
    TitleLabel.TextSize = 13
    TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
    TitleLabel.TextTruncate = Enum.TextTruncate.AtEnd
    TitleLabel.Parent = StatFrame
    
    local Badge = Instance.new("Frame")
    Badge.Name = "Badge"
    Badge.Size = UDim2.new(0.45, 0, 0, 26)
    Badge.Position = UDim2.new(0.55, 0, 0.5, -13)
    Badge.BackgroundColor3 = Theme.InputBackground
    Badge.BorderSizePixel = 0
    Badge.Parent = StatFrame
    
    local BadgeCorner = Instance.new("UICorner")
    BadgeCorner.CornerRadius = UDim.new(0, 6)
    BadgeCorner.Parent = Badge
    
    local ValueLabel = Instance.new("TextLabel")
    ValueLabel.Name = "ValueLabel"
    ValueLabel.Size = UDim2.new(1, -12, 1, 0)
    ValueLabel.Position = UDim2.new(0, 6, 0, 0)
    ValueLabel.BackgroundTransparency = 1
    ValueLabel.Text = valText
    ValueLabel.TextColor3 = Theme.SliderFill
    ValueLabel.Font = FontPrimary
    ValueLabel.TextSize = 12
    ValueLabel.TextXAlignment = Enum.TextXAlignment.Center
    ValueLabel.TextTruncate = Enum.TextTruncate.AtEnd
    ValueLabel.Parent = Badge
    
    ThemeModule:OnThemeChanged(function(newTheme)
        QuickTween(StatFrame, 0.25, {BackgroundColor3 = newTheme.CardBackground})
        QuickTween(TitleLabel, 0.25, {TextColor3 = newTheme.TextActive})
        QuickTween(Badge, 0.25, {BackgroundColor3 = newTheme.InputBackground})
        QuickTween(ValueLabel, 0.25, {TextColor3 = newTheme.SliderFill})
    end)
    
    return {
        Frame = StatFrame,
        SetValue = function(self, newVal)
            valText = tostring(newVal)
            ValueLabel.Text = valText
        end
    }
end

-- 14. Diagnostics Card
function Components.CreateDiagnosticsCard(TabPage)
    local DiagFrame = Instance.new("Frame")
    DiagFrame.Name = "DiagnosticsCard"
    DiagFrame.Size = UDim2.new(1, 0, 0, 78)
    DiagFrame.BackgroundColor3 = Theme.CardBackground
    DiagFrame.BorderSizePixel = 0
    DiagFrame.Parent = TabPage
    
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 8)
    Corner.Parent = DiagFrame
    
    local Padding = Instance.new("UIPadding")
    Padding.PaddingTop = UDim.new(0, 10)
    Padding.PaddingBottom = UDim.new(0, 10)
    Padding.PaddingLeft = UDim.new(0, 14)
    Padding.PaddingRight = UDim.new(0, 14)
    Padding.Parent = DiagFrame
    
    local Title = Instance.new("TextLabel")
    Title.Name = "Title"
    Title.Size = UDim2.new(1, 0, 0, 18)
    Title.BackgroundTransparency = 1
    Title.Text = "Environment Diagnostics"
    Title.TextColor3 = Theme.TextActive
    Title.Font = FontPrimary
    Title.TextSize = 13
    Title.TextXAlignment = Enum.TextXAlignment.Left
    Title.TextTruncate = Enum.TextTruncate.AtEnd
    Title.Parent = DiagFrame
    
    local DetailsGrid = Instance.new("Frame")
    DetailsGrid.Name = "DetailsGrid"
    DetailsGrid.Size = UDim2.new(1, 0, 0, 36)
    DetailsGrid.Position = UDim2.new(0, 0, 0, 22)
    DetailsGrid.BackgroundTransparency = 1
    DetailsGrid.Parent = DiagFrame
    
    local PingLabel = Instance.new("TextLabel")
    PingLabel.Name = "PingLabel"
    PingLabel.Size = UDim2.new(0.5, 0, 0, 18)
    PingLabel.BackgroundTransparency = 1
    PingLabel.Text = "Network Delay: 159 ms"
    PingLabel.TextColor3 = Theme.TextSub
    PingLabel.Font = FontSecondary
    PingLabel.TextSize = 11
    PingLabel.TextXAlignment = Enum.TextXAlignment.Left
    PingLabel.TextTruncate = Enum.TextTruncate.AtEnd
    PingLabel.Parent = DetailsGrid
    
    local PlayersLabel = Instance.new("TextLabel")
    PlayersLabel.Name = "PlayersLabel"
    PlayersLabel.Size = UDim2.new(0.5, 0, 0, 18)
    PlayersLabel.Position = UDim2.new(0.5, 0, 0, 0)
    PlayersLabel.BackgroundTransparency = 1
    PlayersLabel.Text = "Active Players: " .. #Players:GetPlayers()
    PlayersLabel.TextColor3 = Theme.TextSub
    PlayersLabel.Font = FontSecondary
    PlayersLabel.TextSize = 11
    PlayersLabel.TextXAlignment = Enum.TextXAlignment.Left
    PlayersLabel.TextTruncate = Enum.TextTruncate.AtEnd
    PlayersLabel.Parent = DetailsGrid
    
    local FpsLabel = Instance.new("TextLabel")
    FpsLabel.Name = "FpsLabel"
    FpsLabel.Size = UDim2.new(0.5, 0, 0, 18)
    FpsLabel.Position = UDim2.new(0, 0, 0, 18)
    FpsLabel.BackgroundTransparency = 1
    FpsLabel.Text = "Frame Rate: 240 FPS"
    FpsLabel.TextColor3 = Theme.TextSub
    FpsLabel.Font = FontSecondary
    FpsLabel.TextSize = 11
    FpsLabel.TextXAlignment = Enum.TextXAlignment.Left
    FpsLabel.TextTruncate = Enum.TextTruncate.AtEnd
    FpsLabel.Parent = DetailsGrid
    
    local frameCount = 0
    local lastCheck = tick()
    local currentFps = 60
    
    local connection
    connection = RunService.RenderStepped:Connect(function()
        if not DiagFrame or not DiagFrame.Parent then
            if connection then connection:Disconnect() end
            return
        end
        frameCount = frameCount + 1
        local now = tick()
        if now - lastCheck >= 1 then
            currentFps = math.floor(frameCount / (now - lastCheck))
            frameCount = 0
            lastCheck = now
            
            local pingMs = 159
            pcall(function()
                pingMs = math.floor(game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue())
            end)
            
            PingLabel.Text = "Network Delay: " .. tostring(pingMs) .. " ms"
            PlayersLabel.Text = "Active Players: " .. tostring(#Players:GetPlayers())
            FpsLabel.Text = "Frame Rate: " .. tostring(currentFps) .. " FPS"
        end
    end)
    
    ThemeModule:OnThemeChanged(function(newTheme)
        QuickTween(DiagFrame, 0.25, {BackgroundColor3 = newTheme.CardBackground})
        QuickTween(Title, 0.25, {TextColor3 = newTheme.TextActive})
        QuickTween(PingLabel, 0.25, {TextColor3 = newTheme.TextSub})
        QuickTween(PlayersLabel, 0.25, {TextColor3 = newTheme.TextSub})
        QuickTween(FpsLabel, 0.25, {TextColor3 = newTheme.TextSub})
    end)
    
    return DiagFrame
end

-- Attach helper methods to TabObj
function Components.AttachToTab(TabObj)
    function TabObj:CreateInfoCard(infoConfig)
        return Components.CreateInfoCard(TabObj.Page, infoConfig)
    end
    
    function TabObj:CreateButton(btnConfig)
        return Components.CreateButton(TabObj.Page, btnConfig)
    end
    
    function TabObj:CreateToggle(toggleConfig)
        return Components.CreateToggle(TabObj.Page, toggleConfig)
    end
    
    function TabObj:CreateSlider(sliderConfig)
        return Components.CreateSlider(TabObj.Page, sliderConfig)
    end
    
    function TabObj:CreateDropdown(config)
        return Components.CreateDropdown(TabObj.Page, config)
    end
    
    function TabObj:CreateMultiDropdown(config)
        return Components.CreateMultiDropdown(TabObj.Page, config)
    end
    
    function TabObj:CreateSearchDropdown(config)
        return Components.CreateSearchDropdown(TabObj.Page, config)
    end
    
    function TabObj:CreateThemePicker(config)
        return Components.CreateThemePicker(TabObj.Page, config)
    end
    
    function TabObj:CreateConfigSystem(config)
        return Components.CreateConfigSystem(TabObj.Page, config)
    end
    
    function TabObj:CreateInput(config)
        return Components.CreateInput(TabObj.Page, config)
    end
    
    function TabObj:CreateKeybind(config)
        return Components.CreateKeybind(TabObj.Page, config)
    end
    
    function TabObj:CreateColorPicker(config)
        return Components.CreateColorPicker(TabObj.Page, config)
    end
    
    function TabObj:CreateStat(config)
        return Components.CreateStat(TabObj.Page, config)
    end
    
    function TabObj:CreateDiagnosticsCard()
        return Components.CreateDiagnosticsCard(TabObj.Page)
    end
end

return Components

end

EmbeddedModules["Config"] = function()
local HttpService = game:GetService("HttpService")

local ConfigManager = {
    Folder = "Xe4a1UI/Configs",
    Flags = {},
    Elements = {},
    InMemoryConfigs = {}
}

local isFsSupported = readfile and writefile and listfiles and isfolder and makefolder and delfile

local function EnsureFolder()
    if isFsSupported then
        if not isfolder("Xe4a1UI") then
            makefolder("Xe4a1UI")
        end
        if not isfolder(ConfigManager.Folder) then
            makefolder(ConfigManager.Folder)
        end
    end
end

function ConfigManager.RegisterFlag(flagName, elementObj)
    if not flagName then return end
    ConfigManager.Elements[flagName] = elementObj
end

function ConfigManager.SetFlag(flagName, value)
    if not flagName then return end
    ConfigManager.Flags[flagName] = value
end

function ConfigManager.GetConfigs()
    EnsureFolder()
    local configs = {}
    if isFsSupported then
        local files = listfiles(ConfigManager.Folder)
        for _, filePath in ipairs(files) do
            local name = filePath:match("([^/\\]+)%.json$") or filePath:match("([^/\\]+)$")
            if name then
                table.insert(configs, name)
            end
        end
    else
        for name in pairs(ConfigManager.InMemoryConfigs) do
            table.insert(configs, name)
        end
    end
    if #configs == 0 then
        table.insert(configs, "default")
    end
    table.sort(configs)
    return configs
end

function ConfigManager.SaveConfig(configName)
    if not configName or configName == "" then configName = "default" end
    EnsureFolder()
    
    local saveData = {}
    for flag, val in pairs(ConfigManager.Flags) do
        if typeof(val) == "Color3" then
            saveData[flag] = {__type = "Color3", r = val.R, g = val.G, b = val.B}
        elseif typeof(val) == "EnumItem" then
            saveData[flag] = {__type = "EnumItem", enum = tostring(val.EnumType), name = val.Name}
        else
            saveData[flag] = val
        end
    end
    
    local jsonStr = HttpService:JSONEncode(saveData)
    if isFsSupported then
        local path = ConfigManager.Folder .. "/" .. configName .. ".json"
        writefile(path, jsonStr)
    else
        ConfigManager.InMemoryConfigs[configName] = jsonStr
    end
    return true
end

function ConfigManager.LoadConfig(configName)
    if not configName or configName == "" then configName = "default" end
    EnsureFolder()
    
    local jsonStr = nil
    if isFsSupported then
        local path = ConfigManager.Folder .. "/" .. configName .. ".json"
        if isfile(path) then
            jsonStr = readfile(path)
        end
    else
        jsonStr = ConfigManager.InMemoryConfigs[configName]
    end
    
    if not jsonStr then return false end
    
    local success, saveData = pcall(function()
        return HttpService:JSONDecode(jsonStr)
    end)
    
    if not success or type(saveData) ~= "table" then return false end
    
    for flag, val in pairs(saveData) do
        local decodedVal = val
        if type(val) == "table" and val.__type == "Color3" then
            decodedVal = Color3.new(val.r, val.g, val.b)
        elseif type(val) == "table" and val.__type == "EnumItem" then
            local enumObj = Enum[val.enum]
            if enumObj and enumObj[val.name] then
                decodedVal = enumObj[val.name]
            end
        end
        
        ConfigManager.Flags[flag] = decodedVal
        local elem = ConfigManager.Elements[flag]
        if elem then
            if elem.SetState then elem:SetState(decodedVal)
            elseif elem.SetValue then elem:SetValue(decodedVal)
            elseif elem.SetSelected then elem:SetSelected(decodedVal)
            elseif elem.SetText then elem:SetText(decodedVal)
            elseif elem.SetBind then elem:SetBind(decodedVal)
            elseif elem.SetColor then elem:SetColor(decodedVal)
            end
        end
    end
    return true
end

function ConfigManager.DeleteConfig(configName)
    if not configName or configName == "" then return false end
    EnsureFolder()
    
    if isFsSupported then
        local path = ConfigManager.Folder .. "/" .. configName .. ".json"
        if isfile(path) then
            delfile(path)
            return true
        end
    else
        if ConfigManager.InMemoryConfigs[configName] then
            ConfigManager.InMemoryConfigs[configName] = nil
            return true
        end
    end
    return false
end

return ConfigManager

end

EmbeddedModules["Icons"] = function()
--[[
    Xe4a1Lib · Icons
    ─────────────────────────────────────────────────────────────────────────
    An integrated icon system for the library. It understands the native
    Footagesus/Icons "integrated" data formats directly, so the upstream
    Main-v2.lua loader is not needed:

        Format A (single asset)
            return { ["house"] = "rbxassetid://123" }

        Format B (spritesheet, optional multi-colour layers)
            return { Spritesheets = { ["1"] = "rbxassetid://123" },
                     Icons = { ["home-stroke"] = {
                         Image = 1,
                         ImageRectSize = Vector2.new(96, 96),
                         ImageRectPosition = Vector2.new(0, 0),
                         Parts = { "home-stroke-part" },
                     } } }

    Supported packs (loaded lazily, exactly one download per pack):
        lucide, sfsymbols, craft, solar, geist

    Highlights
      • One shared module for the whole library (no duplicate loaders).
      • Lazy per-pack loading + in-memory cache + optional disk cache.
      • Semantic aliases: "settings" / "close" / "home" work in every pack.
      • Tiny built-in core set renders the library's own icons instantly,
        even before the network request finishes (or when it fails).
      • Spritesheet, multi-part and multi-colour icon support.
      • Theme-aware tinting (bind an icon to a Theme key once).
      • Custom packs via Icons.AddPack(name, data).
      • Icon-browser helpers: GetIconNames / Search / GetSemanticNames.
      • Exposed through the library: Xe4a1Lib.Icons, :SetIconsType(), etc.

    Quick start
        local Icons = require("Icons")

        Icons.SetType("geist")                 -- default pack
        Icons.Prefetch({"lucide", "geist"})    -- optional warm-up

        Icons.CreateIcon(parent, "bell", UDim2.fromOffset(18, 18),
            Color3.new(1, 1, 1), UDim2.new(0, 0, 0.5, -9))

        Icons.SetImage(label, "sfsymbols:HouseFill")
        Icons.SetImage(label, "close")         -- semantic, any pack

        Icons.GetIconNames("lucide", "arrow")  -- browser / picker helper

        Icons.LoadImage({                      -- multi-colour / layered
            Icon = "geist:accessibility-unread",
            Colors = { "TextActive", "Accent" },
            Size = UDim2.fromOffset(28, 28),
            Parent = parent,
        })

    Credits: https://github.com/Footagesus/Icons (MIT) and the original icon
    authors — Lucide, SF Symbols, Craft, Solar, Geist.
]]

local TweenService = game:GetService("TweenService")

local ThemeModule = require("Theme")
local Theme = ThemeModule.Theme

local Icons = {}

-- ── Constants ────────────────────────────────────────────────────────────────

local REPO_BASE = "https://raw.githubusercontent.com/Footagesus/Icons/refs/heads/main/"

local CACHE_PREFIX = "-- xe4a1-icons:v1:"
local CACHE_TTL = 7 * 24 * 60 * 60 -- 7 days
local RETRY_COOLDOWN = 5

local FALLBACK_ASSET = "rbxassetid://86304921356806" -- lucide "square"

local PACK_DEFS = {
    lucide = {
        Order = 1,
        Label = "Lucide",
        URL = REPO_BASE .. "lucide/dist/Icons.lua",
    },
    sfsymbols = {
        Order = 2,
        Label = "SF Symbols",
        URL = REPO_BASE .. "sfsymbols/dist/Icons.lua",
    },
    craft = {
        Order = 3,
        Label = "Craft",
        URL = REPO_BASE .. "craft/dist/Icons.lua",
    },
    solar = {
        Order = 4,
        Label = "Solar",
        URL = REPO_BASE .. "solar/dist/Icons.lua",
    },
    geist = {
        Order = 5,
        Label = "Geist",
        URL = REPO_BASE .. "geist/dist/Icons.lua",
    },
}

-- Common UI meanings → native name in each pack.  Missing entries fall back
-- to another pack (lucide by default) instead of showing a broken icon.
local SEMANTIC = {
    settings = { lucide = "settings", sfsymbols = "gearshape", craft = "cog-settings-01-stroke", solar = "settings-linear", geist = "settings-gear" },
    search = { lucide = "search", sfsymbols = "magnifyingglass", craft = "search-stroke", solar = "magnifer-linear", geist = "magnifying-glass" },
    bell = { lucide = "bell", sfsymbols = "bell", craft = "notification-stroke", solar = "bell-linear", geist = "bell" },
    close = { lucide = "x", sfsymbols = "xmark", craft = "cross-multiply-stroke", solar = "close-circle-linear", geist = "cross" },
    check = { lucide = "check", sfsymbols = "checkmark", craft = "check-stroke", solar = "check-circle-linear", geist = "check" },
    ["chevron-down"] = { lucide = "chevron-down", sfsymbols = "chevronDown", craft = "chevron-down-circle-stroke", solar = "alt-arrow-down-linear", geist = "chevron-down" },
    ["chevron-up"] = { lucide = "chevron-up", sfsymbols = "chevronUp", craft = "chevron-up-circle-stroke", solar = "alt-arrow-up-linear", geist = "chevron-up" },
    ["chevron-left"] = { lucide = "chevron-left", sfsymbols = "chevronLeft", craft = "chevron-left-circle-stroke", solar = "alt-arrow-left-linear", geist = "chevron-left" },
    ["chevron-right"] = { lucide = "chevron-right", sfsymbols = "chevronRight", craft = "chevron-right-circle-stroke", solar = "alt-arrow-right-linear", geist = "chevron-right" },
    user = { lucide = "user", sfsymbols = "person", craft = "profile-01-stroke", solar = "user-linear", geist = "user" },
    home = { lucide = "house", sfsymbols = "house", craft = "home-01-stroke", solar = "home-linear", geist = "home" },
    warning = { lucide = "triangle-alert", sfsymbols = "exclamationmarkTriangle", craft = "alert-triangle-stroke", solar = "danger-triangle-linear", geist = "warning" },
    info = { lucide = "info", sfsymbols = "infoCircle", craft = "info-circle-stroke", solar = "info-circle-linear", geist = "information" },
    sparkles = { lucide = "sparkles", sfsymbols = "sparkles", craft = "sparkle-01-stroke", solar = "magic-stick-2-linear", geist = "sparkles" },
    trash = { lucide = "trash-2", sfsymbols = "trash", craft = "delete-bin-01-stroke", solar = "trash-bin-2-linear", geist = "trash" },
    plus = { lucide = "plus", sfsymbols = "plus", craft = "add-plus-stroke", solar = "add-circle-linear", geist = "plus" },
    minus = { lucide = "minus", sfsymbols = "minus", craft = "subtract-minus-stroke", solar = "minus-circle-linear", geist = "minus" },
    edit = { lucide = "pencil", sfsymbols = "pencil", craft = "edit-pencil-01-stroke", solar = "pen-linear", geist = "pencil" },
    refresh = { lucide = "refresh-cw", sfsymbols = "arrowClockwise", craft = "rotate-cw-01-stroke", solar = "refresh-linear", geist = "refresh-clockwise" },
    gamepad = { lucide = "gamepad-2", sfsymbols = "gamecontroller", solar = "gamepad-linear" },
    sword = { lucide = "sword" },
    plane = { lucide = "plane", sfsymbols = "airplane", craft = "plane-stroke", geist = "paper-airplane" },
    ghost = { lucide = "ghost", solar = "ghost-linear" },
    rocket = { lucide = "rocket", craft = "rocket-stroke", solar = "rocket-2-linear" },
    box = { lucide = "box", craft = "box-stroke", geist = "box" },
    shield = { lucide = "shield", sfsymbols = "shield", craft = "shield-01-stroke", solar = "shield-linear", geist = "shield" },
    eye = { lucide = "eye", sfsymbols = "eye", craft = "eye-view-stroke", solar = "eye-linear", geist = "eye" },
    lock = { lucide = "lock", sfsymbols = "lock", craft = "lock-01-stroke", solar = "lock-linear", geist = "lock-closed" },
    unlock = { lucide = "lock-open", sfsymbols = "lockOpen", craft = "lock-02-stroke", geist = "lock-open" },
    download = { lucide = "download", sfsymbols = "arrowDownToLine", craft = "download-01-stroke", solar = "download-linear", geist = "download" },
    upload = { lucide = "upload", sfsymbols = "arrowUpToLine", craft = "upload-01-stroke", solar = "upload-linear", geist = "cloud-upload" },
    folder = { lucide = "folder", sfsymbols = "folder", craft = "folder-stroke", solar = "folder-linear", geist = "folder-closed" },
    star = { lucide = "star", sfsymbols = "star", craft = "star-rate-stroke", solar = "star-linear", geist = "star" },
    heart = { lucide = "heart", sfsymbols = "heart", craft = "heart-react-stroke", solar = "heart-linear", geist = "heart" },
    sun = { lucide = "sun", sfsymbols = "sunMax", solar = "sun-linear", geist = "sun" },
    moon = { lucide = "moon", sfsymbols = "moon", solar = "moon-linear", geist = "moon" },
    clock = { lucide = "clock", sfsymbols = "clock", craft = "time-clock-01-stroke", solar = "clock-circle-linear", geist = "clock" },
    calendar = { lucide = "calendar", sfsymbols = "calendar", craft = "calendar-01-stroke", solar = "calendar-linear", geist = "calendar" },
    menu = { lucide = "menu", craft = "hamburger-menu-stroke", solar = "hamburger-menu-linear", geist = "menu" },
    volume = { lucide = "volume-2", craft = "volume-high-stroke", solar = "volume-linear", geist = "speaker-volume-loud" },
    power = { lucide = "power", sfsymbols = "power", solar = "power-linear", geist = "power" },
    code = { lucide = "code", craft = "code-01-stroke", solar = "code-linear", geist = "code" },
    globe = { lucide = "globe", sfsymbols = "globe", craft = "globe-web-01-stroke", geist = "globe" },
    link = { lucide = "link", sfsymbols = "link", craft = "link-01-stroke", solar = "link-linear", geist = "link" },
    copy = { lucide = "copy", sfsymbols = "squareOnSquare", craft = "copy-01-stroke", solar = "copy-linear", geist = "copy" },
    save = { lucide = "save", craft = "save-stroke", geist = "floppy-disk" },
    mail = { lucide = "mail", sfsymbols = "envelope", craft = "message-email-01-stroke", solar = "letter-linear", geist = "email" },
    message = { lucide = "message-circle", sfsymbols = "message", craft = "message-stroke", solar = "chat-round-linear", geist = "message" },
    key = { lucide = "key", sfsymbols = "key", craft = "key-stroke", solar = "key-linear", geist = "key" },
    filter = { lucide = "sliders-horizontal", craft = "filter-sort-stroke", solar = "filter-linear", geist = "filter" },
    more = { lucide = "ellipsis", sfsymbols = "ellipsis", solar = "menu-dots-linear", geist = "more-horizontal" },
    external = { lucide = "external-link", sfsymbols = "arrowUpRightSquare", geist = "arrow-up-right" },
    play = { lucide = "play", sfsymbols = "play", craft = "play-stroke", solar = "play-linear", geist = "play" },
    pause = { lucide = "pause", sfsymbols = "pause", craft = "pause-01-stroke", solar = "pause-linear", geist = "pause" },
    send = { lucide = "send", sfsymbols = "paperplane", craft = "send-01-stroke", solar = "plain-2-linear" },
    image = { lucide = "image", sfsymbols = "photo", craft = "image-01-stroke", geist = "image" },
    camera = { lucide = "camera", sfsymbols = "camera", craft = "camera-lens-snap-01-stroke", geist = "camera" },
    terminal = { lucide = "terminal", sfsymbols = "appleTerminal", geist = "terminal" },
    logout = { lucide = "log-out", sfsymbols = "rectanglePortraitAndArrowRight", geist = "logout" },
    file = { lucide = "file" },
    ["eye-off"] = { lucide = "eye-off" },
}

-- A small, embedded subset used as an instant/offline fallback.  These are
-- Lucide asset IDs, so the library's own UI never flashes an empty square.
local CORE = {
    ["settings"] = "rbxassetid://80758916183665",
    ["search"] = "rbxassetid://121018724060431",
    ["bell"] = "rbxassetid://97392696311902",
    ["x"] = "rbxassetid://110786993356448",
    ["check"] = "rbxassetid://93898873302694",
    ["chevron-down"] = "rbxassetid://134243273101015",
    ["chevron-up"] = "rbxassetid://122444883127455",
    ["chevron-left"] = "rbxassetid://73780377692148",
    ["chevron-right"] = "rbxassetid://92473583511724",
    ["user"] = "rbxassetid://81589895647169",
    ["house"] = "rbxassetid://98755624629571",
    ["triangle-alert"] = "rbxassetid://125920361880643",
    ["info"] = "rbxassetid://124560466474914",
    ["sparkles"] = "rbxassetid://138635884129147",
    ["trash-2"] = "rbxassetid://109843431391323",
    ["plus"] = "rbxassetid://111774323017047",
    ["minus"] = "rbxassetid://118026365011536",
    ["pencil"] = "rbxassetid://137986121120732",
    ["refresh-cw"] = "rbxassetid://138133190015277",
    ["gamepad-2"] = "rbxassetid://92483947987410",
    ["sword"] = "rbxassetid://124448418211665",
    ["plane"] = "rbxassetid://126985561580989",
    ["ghost"] = "rbxassetid://113822048130017",
    ["rocket"] = "rbxassetid://87412317685854",
    ["box"] = "rbxassetid://101768155599700",
    ["shield"] = "rbxassetid://110987169760162",
    ["eye"] = "rbxassetid://100033680381365",
    ["lock"] = "rbxassetid://134724289526879",
    ["download"] = "rbxassetid://134814648082393",
    ["upload"] = "rbxassetid://138212042425501",
    ["folder"] = "rbxassetid://80846616596607",
    ["star"] = "rbxassetid://136141469398409",
    ["heart"] = "rbxassetid://116559368303288",
    ["sun"] = "rbxassetid://110150589884127",
    ["moon"] = "rbxassetid://83380517901735",
    ["clock"] = "rbxassetid://121808839832144",
    ["calendar"] = "rbxassetid://114792700814035",
    ["menu"] = "rbxassetid://77021539815611",
    ["volume-2"] = "rbxassetid://89344380902620",
    ["power"] = "rbxassetid://96479131758775",
    ["code"] = "rbxassetid://107380207681249",
    ["globe"] = "rbxassetid://114238209622913",
    ["link"] = "rbxassetid://131607023382430",
    ["copy"] = "rbxassetid://78979572434545",
    ["save"] = "rbxassetid://126116963775616",
    ["mail"] = "rbxassetid://103945161245599",
    ["message-circle"] = "rbxassetid://127255077587058",
    ["key"] = "rbxassetid://96510194465420",
    ["sliders-horizontal"] = "rbxassetid://85538382643347",
    ["ellipsis"] = "rbxassetid://140019550645825",
    ["external-link"] = "rbxassetid://129331830773832",
    ["play"] = "rbxassetid://135609604299893",
    ["pause"] = "rbxassetid://74873705394436",
    ["send"] = "rbxassetid://127751956873796",
    ["image"] = "rbxassetid://112751259236831",
    ["camera"] = "rbxassetid://79950339943067",
    ["terminal"] = "rbxassetid://106783148545356",
    ["log-out"] = "rbxassetid://84895399304975",
    ["file"] = "rbxassetid://74748492079329",
    ["eye-off"] = "rbxassetid://135928786788378",
    ["lock-open"] = "rbxassetid://93597915325122",
    ["square"] = "rbxassetid://86304921356806",
    ["layout-grid"] = "rbxassetid://81344910161871",
    ["mouse-pointer"] = "rbxassetid://72322454962935",
    ["crosshair"] = "rbxassetid://134242818164054",
}

-- ── Shared state ─────────────────────────────────────────────────────────────

local packs = {} -- canonical pack name → record
local pending = {} -- target (ImageLabel or icon handle) → entry
local packReadyCallbacks = {} -- [pack] = { callback, ... }

local _type = "lucide"
local _fallbackType = "lucide"
local _prefetched = false

-- ── Small helpers ────────────────────────────────────────────────────────────

local function Trim(value)
    return (value:gsub("^%s+", ""):gsub("%s+$", ""))
end

local function KebabCase(name)
    local value = name:gsub("(%l)(%u)", "%1-%2")
    value = value:gsub("(%u)(%u%l)", "%1-%2")
    value = value:gsub("[%s_]+", "-")
    value = value:gsub("%-+", "-")
    return value:lower()
end

local function CamelCase(name)
    local value = name:gsub("[%s_]+", "-")
    value = value:gsub("%-(%w)", function(c) return c:upper() end)
    value = value:gsub("%-+", "")
    if value == "" then return value end
    return value:sub(1, 1):lower() .. value:sub(2)
end

local function PascalCase(name)
    local value = CamelCase(name)
    if value == "" then return value end
    return value:sub(1, 1):upper() .. value:sub(2)
end

local function CompactKey(name)
    return (name:lower():gsub("[%s%-_%.]+", ""))
end

local function BuildCandidates(name)
    local list, seen = {}, {}

    local function add(value)
        if type(value) ~= "string" or value == "" or seen[value] then return end
        seen[value] = true
        list[#list + 1] = value
    end

    add(name)
    add(name:lower())
    add(KebabCase(name))
    add(CamelCase(name))
    add(PascalCase(name))
    add(KebabCase(PascalCase(name)))
    add(CompactKey(name))

    return list
end

-- "houseFill", "house-fill", "HouseFill" and "home-01-stroke" all produce
-- useful fallback variants for the embedded core set.
local CORE_SUFFIXES = {
    "line-duotone", "bold-duotone",
    "minimalistic", "duotone", "outline", "broken", "linear",
    "stroke", "round", "small", "fill", "bold",
}

local function AddCoreVariants(list, seen, value)
    local function add(v)
        if type(v) ~= "string" then return end
        v = Trim(v):gsub("^[-_%s]+", ""):gsub("[-_%s]+$", "")
        if v == "" or seen[v] then return end
        seen[v] = true
        list[#list + 1] = v
    end

    add(value)

    local lower = value:lower()
    for _, suffix in ipairs(CORE_SUFFIXES) do
        if #lower > #suffix and lower:sub(- #suffix) == suffix then
            add(value:sub(1, #value - #suffix))
        end
    end

    add(value:gsub("[-_%s]+%d+$", ""))
end

local function BuildCoreVariants(name)
    local list, seen = {}, {}
    AddCoreVariants(list, seen, name)

    local firstPass = {}
    for _, value in ipairs(list) do
        firstPass[#firstPass + 1] = value
    end
    for _, value in ipairs(firstPass) do
        AddCoreVariants(list, seen, value)
    end

    return list
end

local function ToAsset(value)
    if type(value) == "number" then
        return "rbxassetid://" .. tostring(value)
    end
    if type(value) == "string" and value ~= "" then
        if value:match("^rbxassetid://%d+$") then
            return value
        end
        if value:match("^%d+$") then
            return "rbxassetid://" .. value
        end
        return value
    end
    return nil
end

local function NormalizeType(name)
    if type(name) ~= "string" or name == "" then return nil end
    local key = Trim(name):lower()
    local aliases = {
        sf = "sfsymbols",
        sfsymbol = "sfsymbols",
        ["sf-symbols"] = "sfsymbols",
        ["sf symbols"] = "sfsymbols",
        ["sf-symbol"] = "sfsymbols",
    }
    key = aliases[key] or key
    if PACK_DEFS[key] or packs[key] then
        return key
    end
    for packName in pairs(packs) do
        if packName:lower() == key then
            return packName
        end
    end
    return nil
end

local function SplitType(name)
    if type(name) ~= "string" then return nil, name end
    local iconType, iconName = name:match("^([%w_%-]+):(.+)$")
    if iconType then
        return iconType, iconName
    end
    return nil, name
end

local function MakeDescriptor(image, rectSize, rectOffset, parts, packName, iconName)
    return {
        Image = image,
        RectSize = rectSize or Vector2.zero,
        RectOffset = rectOffset or Vector2.zero,
        Parts = parts,
        Pack = packName,
        Name = iconName,
    }
end

local function FallbackDescriptor()
    return MakeDescriptor(FALLBACK_ASSET, nil, nil, nil, "core", "square")
end

local function ResolveColor(value, fallback)
    if typeof(value) == "Color3" then
        return value
    elseif type(value) == "string" and Theme[value] then
        return Theme[value]
    end
    return fallback or Color3.new(1, 1, 1)
end

local function NormalizeColors(value)
    if type(value) == "table" then
        return value
    end
    if value ~= nil then
        return { value }
    end
    return { Color3.new(1, 1, 1) }
end

local function ResolveAlias(packName, name)
    local key = name:lower()

    -- Per-pack aliases win, including user aliases that are not part of the
    -- built-in semantic table.
    local record = packs[packName]
    if record and record.aliases and record.aliases[key] then
        return record.aliases[key]
    end

    local semantic = SEMANTIC[key]
    return semantic and semantic[packName] or nil
end

-- ── Pack records ─────────────────────────────────────────────────────────────

local function NormalizePackData(raw)
    if type(raw) ~= "table" then return nil, "pack did not return a table" end

    local kind = "direct"
    local icons = raw

    if type(raw.Icons) == "table" then
        kind = "spritesheet"
        icons = raw.Icons
    end

    local count = 0
    for _ in pairs(icons) do
        count = count + 1
    end
    if count == 0 then
        return nil, "pack has no icons"
    end

    local sprites = {}
    if kind == "spritesheet" and type(raw.Spritesheets) == "table" then
        for key, value in pairs(raw.Spritesheets) do
            local asset = ToAsset(value)
            if asset then
                sprites[key] = asset
                sprites[tostring(key)] = asset
            end
        end
    end

    return {
        kind = kind,
        icons = icons,
        sprites = sprites,
        count = count,
    }
end

local function GetRecord(packName)
    local record = packs[packName]
    if record then return record end

    record = {
        name = packName,
        status = "idle",
        count = 0,
        aliases = {},
        attempts = 0,
        lastAttempt = 0,
    }
    packs[packName] = record
    return record
end

-- ── Reading an icon from a pack ──────────────────────────────────────────────

local function ReadIcon(record, key)
    local entry = record.icons[key]
    if entry == nil then return nil end

    if type(entry) == "table" then
        local image = entry.Image
        local asset

        -- Spritesheet packs store a sheet *index* in Image (1, 2, ...).
        -- Resolve that before treating the value as a standalone asset id.
        if type(image) == "string" and image:match("^rbxassetid://%d+$") then
            asset = image
        end

        if not asset and record.sprites then
            asset = record.sprites[image] or record.sprites[tostring(image)]
        end

        if not asset and record.kind ~= "spritesheet" then
            asset = ToAsset(image)
        end
        if not asset then return nil end

        local rectSize = entry.ImageRectSize or entry.RectSize
        local rectOffset = entry.ImageRectPosition or entry.RectOffset or entry.ImageRectOffset

        return MakeDescriptor(asset, rectSize, rectOffset, entry.Parts, record.name, key)
    end

    local asset = ToAsset(entry)
    if asset then
        return MakeDescriptor(asset, nil, nil, nil, record.name, key)
    end
    return nil
end

local function GetLooseIndex(record)
    if record.looseIndex then return record.looseIndex end

    local index = {}
    for key in pairs(record.icons) do
        if type(key) == "string" then
            local compact = CompactKey(key)
            if compact ~= "" and index[compact] == nil then
                index[compact] = key
            end
        end
    end

    record.looseIndex = index
    return index
end

local function ResolveInPack(packName, name)
    local record = packs[packName]
    if not record or record.status ~= "ready" then
        return nil, record
    end

    for _, candidate in ipairs(BuildCandidates(name)) do
        local descriptor = ReadIcon(record, candidate)
        if descriptor then
            return descriptor, record
        end
    end

    local looseKey = GetLooseIndex(record)[CompactKey(name)]
    if looseKey then
        local descriptor = ReadIcon(record, looseKey)
        if descriptor then
            return descriptor, record
        end
    end

    local alias = ResolveAlias(packName, name)
    if alias and alias ~= name then
        for _, candidate in ipairs(BuildCandidates(alias)) do
            local descriptor = ReadIcon(record, candidate)
            if descriptor then
                return descriptor, record
            end
        end
    end

    return nil, record
end

local function ResolveCore(name)
    for _, variant in ipairs(BuildCoreVariants(name)) do
        local semantic = SEMANTIC[variant:lower()]
        local key = (semantic and semantic.lucide) or variant

        for _, candidate in ipairs(BuildCandidates(key)) do
            local asset = CORE[candidate]
            if asset then
                return MakeDescriptor(asset, nil, nil, nil, "core", candidate)
            end
        end
    end
    return nil
end

local function Resolve(name, iconType)
    local prefix, bareName = SplitType(name)
    if type(bareName) ~= "string" or bareName == "" then return nil end

    local prefixPack = prefix and NormalizeType(prefix) or nil
    if prefix and not prefixPack then
        return nil, nil, false
    end

    local targetPack = prefixPack or NormalizeType(iconType) or _type

    local descriptor = ResolveInPack(targetPack, bareName)
    if descriptor then
        return descriptor, targetPack, false
    end

    -- An explicit pack prefix is a promise: never silently switch packs.
    if prefix then
        return nil, targetPack, false
    end

    if _fallbackType and _fallbackType ~= targetPack then
        local fallback = ResolveInPack(_fallbackType, bareName)
        if fallback then
            return fallback, _fallbackType, false
        end
    end

    local core = ResolveCore(bareName)
    if core then
        return core, "core", false
    end

    return nil, targetPack, false
end

-- Same lookup as Resolve, but never returns the embedded placeholder.  This
-- is what blocking callers use so GetAsync waits for the requested pack
-- instead of instantly returning a core Lucide asset.
local function ResolveStrict(name, iconType)
    local prefix, bareName = SplitType(name)
    if type(bareName) ~= "string" or bareName == "" then
        return nil, nil
    end

    local prefixPack = prefix and NormalizeType(prefix) or nil
    if prefix and not prefixPack then
        return nil, nil
    end

    local targetPack = prefixPack or NormalizeType(iconType) or _type

    local descriptor = ResolveInPack(targetPack, bareName)
    if descriptor then
        return descriptor, targetPack
    end

    if prefix then
        return nil, targetPack
    end

    if _fallbackType and _fallbackType ~= targetPack then
        local fallback = ResolveInPack(_fallbackType, bareName)
        if fallback then
            return fallback, _fallbackType
        end
    end

    return nil, targetPack
end

-- ── Applying an icon to an ImageLabel ────────────────────────────────────────

local partLinks = setmetatable({}, { __mode = "k" })
local themeBindings = setmetatable({}, { __mode = "k" })

local function GetPartsFolder(label)
    return label:FindFirstChild("__Xe4a1IconParts")
end

local function ClearPartLinks(label)
    local links = partLinks[label]
    if not links then return end
    for _, connection in ipairs(links) do
        if connection.Disconnect then
            connection:Disconnect()
        end
    end
    partLinks[label] = nil
end

local function CreatePartLabels(label, descriptor)
    local oldFolder = GetPartsFolder(label)
    if oldFolder then
        for _, oldPart in ipairs(oldFolder:GetChildren()) do
            themeBindings[oldPart] = nil
        end
        oldFolder:Destroy()
    end
    ClearPartLinks(label)

    if type(descriptor.Parts) ~= "table" or #descriptor.Parts == 0 then
        return
    end

    local record = packs[descriptor.Pack]
    if not record or record.status ~= "ready" then return end

    local themeKey = themeBindings[label]
    local folder = Instance.new("Folder")
    folder.Name = "__Xe4a1IconParts"

    for index, partName in ipairs(descriptor.Parts) do
        if type(partName) == "string" then
            local partDescriptor = nil
            for _, candidate in ipairs(BuildCandidates(partName)) do
                partDescriptor = ReadIcon(record, candidate)
                if partDescriptor then break end
            end

            if partDescriptor then
                local part = Instance.new("ImageLabel")
                part.Name = "Part" .. tostring(index)
                part.Size = UDim2.new(1, 0, 1, 0)
                part.Position = UDim2.new(0, 0, 0, 0)
                part.BackgroundTransparency = 1
                part.BorderSizePixel = 0
                part.Image = partDescriptor.Image
                part.ImageRectSize = partDescriptor.RectSize
                part.ImageRectOffset = partDescriptor.RectOffset
                part.ScaleType = Enum.ScaleType.Fit
                part.ImageColor3 = themeKey and Theme[themeKey] or label.ImageColor3
                part.ImageTransparency = label.ImageTransparency
                part.ZIndex = label.ZIndex + index
                if themeKey then
                    themeBindings[part] = themeKey
                end
                part.Parent = folder
            end
        end
    end

    if #folder:GetChildren() == 0 then
        folder:Destroy()
        return
    end

    folder.Parent = label

    local colorConnection = label:GetPropertyChangedSignal("ImageColor3"):Connect(function()
        if not folder.Parent then return end
        for _, part in ipairs(folder:GetChildren()) do
            if part:IsA("ImageLabel") then
                part.ImageColor3 = label.ImageColor3
            end
        end
    end)

    local transparencyConnection = label:GetPropertyChangedSignal("ImageTransparency"):Connect(function()
        if not folder.Parent then return end
        for _, part in ipairs(folder:GetChildren()) do
            if part:IsA("ImageLabel") then
                part.ImageTransparency = label.ImageTransparency
            end
        end
    end)

    partLinks[label] = { colorConnection, transparencyConnection }
end

local function ApplyDescriptor(label, descriptor)
    if not descriptor then return false end

    label.Image = descriptor.Image
    label.ImageRectSize = descriptor.RectSize or Vector2.zero
    label.ImageRectOffset = descriptor.RectOffset or Vector2.zero
    label.ScaleType = Enum.ScaleType.Fit

    CreatePartLabels(label, descriptor)

    return true
end

-- ── Deferred resolution ──────────────────────────────────────────────────────

local LoadPack

local function IsTargetAlive(entry)
    if entry.kind == "label" then
        local label = entry.target
        if not label or (entry.hadParent and not label.Parent) then
            return false
        end
        return true
    end

    local target = entry.target
    local frame = target and target.IconFrame
    if not frame or target.Destroyed or (entry.hadParent and not frame.Parent) then
        return false
    end
    return true
end

local function ShouldRetryPack(record)
    return record ~= nil
        and record.status == "error"
        and os.clock() - (record.lastAttempt or 0) >= RETRY_COOLDOWN
end

local function ResolveEntry(entry)
    local bareName = entry.name
    local prefixPack = entry.prefix and NormalizeType(entry.prefix) or nil

    -- An unrecognised prefix is an error, not an invitation to silently use
    -- the active pack. QueueLabel/QueueHandle keep the raw prefix for this.
    if entry.prefix and not prefixPack then
        return nil, false
    end

    local targetPack = prefixPack or NormalizeType(entry.typeOverride) or _type

    local descriptor = ResolveInPack(targetPack, bareName)
    if descriptor then
        return descriptor, false
    end

    local record = packs[targetPack]
    if not record or record.status == "idle" or record.status == "loading" then
        LoadPack(targetPack)
        return nil, true
    end

    if record.status == "error" then
        if ShouldRetryPack(record) then
            LoadPack(targetPack)
            return nil, true
        end
        if prefixPack then
            return nil, false
        end
    end

    -- An explicit pack prefix is a promise: never quietly resolve the icon
    -- from a different pack.
    if prefixPack then
        return nil, false
    end

    if _fallbackType and _fallbackType ~= targetPack then
        local fallback = ResolveInPack(_fallbackType, bareName)
        if fallback then
            return fallback, false
        end

        local fallbackRecord = packs[_fallbackType]
        if not fallbackRecord or fallbackRecord.status == "idle" or fallbackRecord.status == "loading" then
            LoadPack(_fallbackType)
            return nil, true
        end
        if ShouldRetryPack(fallbackRecord) then
            LoadPack(_fallbackType)
            return nil, true
        end
    end

    return nil, false
end

local function ApplyFinalFallback(entry)
    -- An explicit prefix is a strict request. If that pack cannot provide the
    -- icon, show the neutral placeholder instead of borrowing a same-named
    -- icon from the embedded Lucide core set.
    if entry.prefix then
        entry.apply(FallbackDescriptor())
        return
    end

    local core = ResolveCore(entry.name)
    entry.apply(core or FallbackDescriptor())
end

local function TryEntry(entry)
    if not IsTargetAlive(entry) then
        pending[entry.target] = nil
        return
    end

    local descriptor, waiting = ResolveEntry(entry)

    if descriptor then
        entry.apply(descriptor)
        pending[entry.target] = nil
        return
    end

    if not waiting then
        ApplyFinalFallback(entry)
        pending[entry.target] = nil
        return
    end

    if not entry.placeholderApplied then
        -- Keep prefixed requests visually honest while their pack is loading.
        -- Unprefixed requests may use the embedded core icon as an instant
        -- semantic placeholder.
        local placeholder = entry.prefix and FallbackDescriptor() or ResolveCore(entry.name)
        if placeholder then
            entry.apply(placeholder)
        end
        entry.placeholderApplied = true
    end
end

local function FlushPending()
    for target, entry in pairs(pending) do
        if pending[target] == entry then
            TryEntry(entry)
        end
    end
end

local function QueueEntry(entry)
    pending[entry.target] = entry
    TryEntry(entry)
end

-- ── Loading packs ────────────────────────────────────────────────────────────

local function HttpGet(url)
    if type(game.HttpGetAsync) == "function" then
        local ok, result = pcall(game.HttpGetAsync, game, url)
        if ok and type(result) == "string" and result ~= "" then
            return result
        end
    end
    if type(game.HttpGet) == "function" then
        local ok, result = pcall(game.HttpGet, game, url)
        if ok and type(result) == "string" and result ~= "" then
            return result
        end
    end
    return nil
end

local function CachePath(packName)
    -- Custom pack names may contain characters that are invalid in file names.
    local safeName = tostring(packName):gsub("[^%w%-_]", "_")
    return "Xe4a1Icons_" .. safeName .. "_v1.lua"
end

local function ReadCache(packName)
    if type(isfile) ~= "function" or type(readfile) ~= "function" then return nil end

    local path = CachePath(packName)
    local ok, exists = pcall(isfile, path)
    if not ok or not exists then return nil end

    local readOk, source = pcall(readfile, path)
    if not readOk or type(source) ~= "string" or source == "" then return nil end

    local stamp = source:match("^%-%- xe4a1%-icons:v1:(%d+)\r?\n")
    if stamp and os.time() - tonumber(stamp) > CACHE_TTL then
        return nil
    end

    return source
end

local function WriteCache(packName, source)
    if type(writefile) ~= "function" then return end
    local payload = CACHE_PREFIX .. tostring(os.time()) .. "\n" .. source
    pcall(writefile, CachePath(packName), payload)
end

local function ParsePackSource(packName, source)
    local loader = loadstring
    if type(loader) ~= "function" then
        return nil, "loadstring is unavailable"
    end

    local ok, chunk, compileError = pcall(loader, source, "@Xe4a1Icons_" .. packName)
    if not ok or not chunk then
        return nil, "compile failed: " .. tostring(compileError)
    end

    local runOk, data = pcall(chunk)
    if not runOk then
        return nil, "execution failed: " .. tostring(data)
    end

    local normalized, normalizeError = NormalizePackData(data)
    if not normalized then
        return nil, normalizeError
    end

    return normalized
end

local function SpawnCallback(callback, ok)
    task.spawn(function()
        local success, err = pcall(callback, ok, Icons)
        if not success then
            warn("[Xe4a1Lib/Icons] Callback error: " .. tostring(err))
        end
    end)
end

local function FirePackReady(packName, ok)
    local callbacks = packReadyCallbacks[packName]
    packReadyCallbacks[packName] = nil
    if not callbacks then return end

    for _, callback in ipairs(callbacks) do
        SpawnCallback(callback, ok)
    end
end

local function CommitPack(packName, normalized, sourceLabel)
    local record = GetRecord(packName)
    record.kind = normalized.kind
    record.icons = normalized.icons
    record.sprites = normalized.sprites
    record.count = normalized.count
    record.status = "ready"
    record.error = nil
    record.source = sourceLabel
    record.looseIndex = nil

    FlushPending()
    FirePackReady(packName, true)
end

LoadPack = function(packName, callback)
    packName = NormalizeType(packName)
    if not packName then
        if type(callback) == "function" then
            SpawnCallback(callback, false)
        end
        return
    end

    local record = GetRecord(packName)

    if record.status == "ready" then
        if type(callback) == "function" then
            SpawnCallback(callback, true)
        end
        return
    end

    if record.status == "loading" then
        if type(callback) == "function" then
            packReadyCallbacks[packName] = packReadyCallbacks[packName] or {}
            table.insert(packReadyCallbacks[packName], callback)
        end
        return
    end

    if record.status == "error" and not ShouldRetryPack(record) then
        if type(callback) == "function" then
            SpawnCallback(callback, false)
        end
        return
    end

    local definition = PACK_DEFS[packName]
    if not definition or not definition.URL then
        record.status = "error"
        record.error = definition and "pack has no download URL" or "unknown pack"
        record.lastAttempt = os.clock()
        if type(callback) == "function" then
            SpawnCallback(callback, false)
        end
        FlushPending()
        FirePackReady(packName, false)
        return
    end

    if type(callback) == "function" then
        packReadyCallbacks[packName] = packReadyCallbacks[packName] or {}
        table.insert(packReadyCallbacks[packName], callback)
    end

    record.status = "loading"
    record.lastAttempt = os.clock()
    record.attempts = (record.attempts or 0) + 1
    record.generation = (record.generation or 0) + 1
    local generation = record.generation

    local function FinishFailure(message)
        -- AddPack / Reload may have replaced this attempt in the meantime.
        if record.generation ~= generation then return end

        record.status = "error"
        record.error = message
        record.lastAttempt = os.clock()
        warn("[Xe4a1Lib/Icons] Pack '" .. packName .. "' failed: " .. tostring(message))
        FlushPending()
        FirePackReady(packName, false)
    end

    task.spawn(function()
        local cached = ReadCache(packName)
        if cached then
            local normalized = ParsePackSource(packName, cached)
            if normalized then
                if record.generation == generation then
                    CommitPack(packName, normalized, "cache")
                end
                return
            end
        end

        local source = HttpGet(definition.URL)
        if not source then
            FinishFailure("download failed")
            return
        end

        local normalized, parseError = ParsePackSource(packName, source)
        if not normalized then
            FinishFailure(parseError or "invalid pack")
            return
        end

        if record.generation ~= generation then return end

        WriteCache(packName, source)
        CommitPack(packName, normalized, "network")
    end)
end

-- ── Theme binding ────────────────────────────────────────────────────────────

local function GetLabelLayers(label)
    local layers = { label }
    local folder = GetPartsFolder(label)
    if folder then
        for _, part in ipairs(folder:GetChildren()) do
            if part:IsA("ImageLabel") then
                layers[#layers + 1] = part
            end
        end
    end
    return layers
end

local function GetTargetLayers(target)
    if typeof(target) == "Instance" then
        if target:IsA("ImageLabel") or target:IsA("ImageButton") then
            return GetLabelLayers(target)
        end
        return {}
    end

    if type(target) == "table" then
        if target.Layers then
            local layers = {}
            for _, layer in ipairs(target.Layers) do
                layers[#layers + 1] = layer
            end
            if #layers > 0 then return layers end
        end
        if target.IconFrame then
            local layers = {}
            for _, child in ipairs(target.IconFrame:GetChildren()) do
                if child:IsA("ImageLabel") then
                    layers[#layers + 1] = child
                end
            end
            return layers
        end
    end

    return {}
end

local function ApplyColor(layer, color, duration)
    if not color then return end
    if duration and duration > 0 then
        TweenService:Create(layer, TweenInfo.new(duration, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
            ImageColor3 = color,
        }):Play()
    else
        layer.ImageColor3 = color
    end
end

local function BindLayers(target, themeKey, duration)
    for _, layer in ipairs(GetTargetLayers(target)) do
        themeBindings[layer] = themeKey
        ApplyColor(layer, Theme[themeKey], duration)
    end
end

ThemeModule:OnThemeChanged(function(newTheme)
    for layer, themeKey in pairs(themeBindings) do
        if not layer.Parent then
            themeBindings[layer] = nil
        else
            local color = newTheme[themeKey] or Theme[themeKey]
            if color then
                ApplyColor(layer, color, 0.25)
            end
        end
    end
end)

-- ── ImageLabel API ───────────────────────────────────────────────────────────

local function CreateIconLabel(parent, name, size, color, position)
    local label = Instance.new("ImageLabel")
    label.Name = tostring(name or "Icon") .. "Icon"
    label.Size = size or UDim2.new(0, 20, 0, 20)
    label.Position = position or UDim2.new(0, 0, 0, 0)
    label.BackgroundTransparency = 1
    label.BorderSizePixel = 0
    label.ScaleType = Enum.ScaleType.Fit
    label.Image = ""
    if typeof(color) == "Color3" then
        label.ImageColor3 = color
    end
    label.Parent = parent
    return label
end

local function QueueLabel(label, name, color, iconType)
    local prefix, bareName = SplitType(name)
    local entry = {
        kind = "label",
        target = label,
        name = bareName or tostring(name),
        prefix = prefix,
        typeOverride = iconType,
        hadParent = label.Parent ~= nil,
        apply = function(descriptor)
            ApplyDescriptor(label, descriptor)
            if typeof(color) == "Color3" then
                label.ImageColor3 = color
            end
        end,
    }

    QueueEntry(entry)
    return label
end

-- ── Rich icon object (multi-colour / layered) ────────────────────────────────

local function RenderHandle(handle, descriptor)
    for _, layer in ipairs(handle.Layers) do
        themeBindings[layer] = nil
        layer:Destroy()
    end
    handle.Layers = {}

    local frame = handle.IconFrame
    if not frame then return end

    local record = packs[descriptor.Pack]
    local layers = {
        { Image = descriptor.Image, RectSize = descriptor.RectSize, RectOffset = descriptor.RectOffset },
    }

    if descriptor.Parts and record and record.status == "ready" then
        for _, partName in ipairs(descriptor.Parts) do
            if type(partName) == "string" then
                for _, candidate in ipairs(BuildCandidates(partName)) do
                    local part = ReadIcon(record, candidate)
                    if part then
                        layers[#layers + 1] = {
                            Image = part.Image,
                            RectSize = part.RectSize,
                            RectOffset = part.RectOffset,
                        }
                        break
                    end
                end
            end
        end
    end

    local colors = NormalizeColors(handle.Colors)

    for index, data in ipairs(layers) do
        local layer = Instance.new("ImageLabel")
        layer.Name = "Layer" .. tostring(index)
        layer.Size = UDim2.new(1, 0, 1, 0)
        layer.Position = UDim2.new(0, 0, 0, 0)
        layer.BackgroundTransparency = 1
        layer.BorderSizePixel = 0
        layer.Image = data.Image
        layer.ImageRectSize = data.RectSize or Vector2.zero
        layer.ImageRectOffset = data.RectOffset or Vector2.zero
        layer.ScaleType = Enum.ScaleType.Fit
        layer.ZIndex = frame.ZIndex + index

        local color = colors[index] or colors[1] or Color3.new(1, 1, 1)
        if type(color) == "string" and Theme[color] then
            layer.ImageColor3 = Theme[color]
            BindLayers(layer, color, 0)
        else
            layer.ImageColor3 = ResolveColor(color, Color3.new(1, 1, 1))
        end

        layer.Parent = frame
        handle.Layers[#handle.Layers + 1] = layer
    end
end

local function QueueHandle(handle, name, iconType)
    local prefix, bareName = SplitType(name)
    local entry = {
        kind = "handle",
        target = handle,
        name = bareName or tostring(name),
        prefix = prefix,
        typeOverride = iconType,
        hadParent = handle.IconFrame.Parent ~= nil,
        apply = function(descriptor)
            RenderHandle(handle, descriptor)
        end,
    }

    QueueEntry(entry)
    return handle
end

-- ── Public API ───────────────────────────────────────────────────────────────

--- Switch the default icon pack.
-- Accepts: "lucide", "sfsymbols" (or "sf"), "craft", "solar", "geist".
function Icons.SetType(packName)
    local normalized = NormalizeType(packName)
    if not normalized then return false end

    _type = normalized
    LoadPack(normalized)
    FlushPending()
    return true
end

Icons.SetIconsType = Icons.SetType

--- Current default pack name.
function Icons.GetType()
    return _type
end

--- Current fallback pack name, or nil when cross-pack fallback is disabled.
function Icons.GetFallbackType()
    return _fallbackType
end

--- Choose which pack is used when an icon is missing from the active pack.
-- Pass nil to disable cross-pack fallback. The embedded core set still applies.
function Icons.SetFallbackType(packName)
    if packName == nil or packName == false or packName == "" then
        _fallbackType = nil
        return true
    end

    local normalized = NormalizeType(packName)
    if not normalized then return false end

    _fallbackType = normalized
    return true
end

--- Explicitly preload one or more packs.
function Icons.Prefetch(packNames, callback)
    if type(packNames) == "string" then
        packNames = { packNames }
    end
    if type(packNames) ~= "table" then return end

    local remaining = #packNames
    if remaining == 0 then
        if type(callback) == "function" then
            task.spawn(callback, true)
        end
        return
    end

    for _, packName in ipairs(packNames) do
        LoadPack(packName, function(ok)
            remaining = remaining - 1
            if remaining <= 0 and type(callback) == "function" then
                callback(ok)
            end
        end)
    end
end

Icons.Load = Icons.Prefetch

--- Runs callback(icons, ok) as soon as the active pack is ready (or fails).
-- On failure the callback still runs with ok = false, so callers never hang.
function Icons.OnReady(callback)
    if type(callback) ~= "function" then return end

    LoadPack(_type, function(ok)
        callback(Icons, ok)
    end)
end

--- Runs callback(ok, icons) when a specific pack is ready (or fails).
function Icons.OnPackReady(packName, callback)
    if type(callback) ~= "function" then return end

    LoadPack(packName, function(ok)
        callback(ok, Icons)
    end)
end

--- True once the given pack (or the active pack) has loaded successfully.
-- An explicitly supplied but unknown pack name returns false.
function Icons.IsReady(packName)
    local target
    if packName == nil then
        target = _type
    else
        target = NormalizeType(packName)
        if not target then return false end
    end

    local record = packs[target]
    return record ~= nil and record.status == "ready"
end

--- Returns the image asset string for an icon (or the fallback asset).
-- Prefer Icons.GetData() when you need the spritesheet rectangle or parts.
function Icons.Get(name, iconType)
    local descriptor = Resolve(name, iconType)
    if descriptor then
        return descriptor.Image
    end

    local prefix = SplitType(name)
    if prefix then
        local packName = NormalizeType(prefix)
        if packName then
            LoadPack(packName)
        end
    else
        local normalizedType = NormalizeType(iconType)
        if iconType == nil or normalizedType then
            local target = normalizedType or _type
            LoadPack(target)
            if _fallbackType and _fallbackType ~= target then
                LoadPack(_fallbackType)
            end
        end
    end

    return FALLBACK_ASSET
end

Icons.GetIcon = Icons.Get
Icons.GetImage = Icons.Get

--- Full descriptor: { Image, RectSize, RectOffset, Parts, Pack, Name } or nil.
function Icons.GetData(name, iconType)
    local descriptor = Resolve(name, iconType)
    return descriptor
end

Icons.Resolve = Icons.GetData

--- Yields until the icon resolves (or the timeout expires) and returns the
-- image asset string. Use sparingly; UI creation should stay non-blocking.
function Icons.GetAsync(name, iconType, timeout)
    local deadline = os.clock() + (timeout or 10)
    local prefix, bareName = SplitType(name)
    local prefixPack = prefix and NormalizeType(prefix) or nil

    if prefix and not prefixPack then
        return FALLBACK_ASSET, nil
    end

    local targetPack = prefixPack or NormalizeType(iconType) or _type

    while true do
        local descriptor = ResolveStrict(name, iconType)
        if descriptor then
            return descriptor.Image, descriptor
        end

        if os.clock() >= deadline then
            -- Explicit prefixes never fall through to the embedded Lucide
            -- semantic set, even after a timeout.
            if not prefix then
                local core = ResolveCore(type(bareName) == "string" and bareName or tostring(name))
                if core then
                    return core.Image, core
                end
            end
            return FALLBACK_ASSET, nil
        end

        LoadPack(targetPack)
        if not prefix and _fallbackType and _fallbackType ~= targetPack then
            LoadPack(_fallbackType)
        end

        task.wait(0.05)
    end
end

--- True when the icon exists in a currently loaded pack.
function Icons.Has(name, iconType)
    return Resolve(name, iconType) ~= nil
end

--- Create an ImageLabel and resolve its icon asynchronously.
-- Signature kept compatible with the previous module:
--   CreateIcon(parent, name, size, color, position, iconType)
-- color may be a Color3 or a Theme key; pack names may be prefixed.
function Icons.CreateIcon(parent, name, size, color, position, iconType)
    local label = CreateIconLabel(parent, name, size, color, position)
    if type(color) == "string" then
        BindLayers(label, color)
    end
    return QueueLabel(label, name, color, iconType)
end

--- Apply an icon to an ImageLabel (or an Icons.LoadImage handle).
function Icons.SetImage(target, name, color, iconType)
    if not target or type(name) ~= "string" or name == "" then
        return target
    end

    if typeof(target) == "Instance" then
        if not (target:IsA("ImageLabel") or target:IsA("ImageButton")) then
            return target
        end

        if typeof(color) == "Color3" then
            for _, layer in ipairs(GetTargetLayers(target)) do
                themeBindings[layer] = nil
            end
            target.ImageColor3 = color
        elseif type(color) == "string" and Theme[color] then
            BindLayers(target, color)
        end

        return QueueLabel(target, name, color, iconType)
    end

    if type(target) == "table" and target.IconFrame then
        target.Icon = name
        target.Type = iconType

        if typeof(color) == "Color3" or type(color) == "string" then
            target.Colors = { color }
        elseif type(color) == "table" then
            target.Colors = color
        end

        return QueueHandle(target, name, iconType)
    end

    return target
end

--- Create a rich icon object that can display layered / multi-colour icons.
-- Returns { IconFrame, Layers, SetIcon(...), SetColor(...), Destroy() }.
function Icons.LoadImage(config)
    config = config or {}

    local frame = Instance.new("Frame")
    frame.Name = tostring(config.Name or "Icon") .. "Icon"
    frame.Size = config.Size or UDim2.new(0, 24, 0, 24)
    frame.Position = config.Position or UDim2.new(0, 0, 0, 0)
    frame.BackgroundTransparency = 1
    frame.BorderSizePixel = 0
    frame.ClipsDescendants = false
    frame.ZIndex = config.ZIndex or 1
    frame.Parent = config.Parent

    local handle = {
        IconFrame = frame,
        Layers = {},
        Icon = config.Icon,
        Type = config.Type,
        Colors = NormalizeColors(config.Colors or config.Color),
        Destroyed = false,
    }

    function handle:SetIcon(name, iconType)
        return Icons.SetImage(self, name, nil, iconType)
    end

    function handle:SetColor(color)
        if typeof(color) == "Color3" or type(color) == "string" then
            self.Colors = { color }
        elseif type(color) == "table" then
            self.Colors = color
        else
            return self
        end

        Icons.SetColor(self, color)
        return self
    end

    function handle:Destroy()
        self.Destroyed = true
        pending[self] = nil
        for _, layer in ipairs(self.Layers) do
            themeBindings[layer] = nil
        end
        self.Layers = {}
        frame:Destroy()
    end

    if config.Icon then
        QueueHandle(handle, config.Icon, config.Type)
    end

    return handle
end

Icons.Create = Icons.LoadImage
Icons.Image = Icons.LoadImage

--- Set a colour on an ImageLabel / image handle (all layers included).
-- Accepts a Color3, a Theme key ("TextActive"), or a per-layer colour table.
function Icons.SetColor(target, color)
    if not color then return target end

    if type(target) == "table" and target.IconFrame then
        if typeof(color) == "Color3" or type(color) == "string" then
            target.Colors = { color }
        elseif type(color) == "table" then
            target.Colors = color
        end
    end

    local layers = GetTargetLayers(target)

    if typeof(color) == "Color3" then
        for _, layer in ipairs(layers) do
            themeBindings[layer] = nil
            layer.ImageColor3 = color
        end
        return target
    end

    if type(color) == "string" then
        if Theme[color] then
            BindLayers(target, color)
        end
        return target
    end

    if type(color) == "table" then
        for index, layer in ipairs(layers) do
            local value = color[index] or color[1]
            if typeof(value) == "Color3" then
                themeBindings[layer] = nil
                layer.ImageColor3 = value
            elseif type(value) == "string" and Theme[value] then
                themeBindings[layer] = value
                ApplyColor(layer, Theme[value], 0)
            end
        end
    end

    return target
end

--- Set transparency on an ImageLabel / image handle (all layers included).
function Icons.SetTransparency(target, value)
    for _, layer in ipairs(GetTargetLayers(target)) do
        layer.ImageTransparency = value
    end
    return target
end

--- Bind an icon to a Theme key (e.g. "TextActive", "Accent").
-- The binding survives theme changes and cleans itself up automatically.
function Icons.BindTheme(target, themeKey, duration)
    if type(themeKey) ~= "string" then return end
    BindLayers(target, themeKey, duration)
end

--- Remove a previous Icons.BindTheme binding.
function Icons.UnbindTheme(target)
    for _, layer in ipairs(GetTargetLayers(target)) do
        themeBindings[layer] = nil
    end
end

--- Register an extra integrated pack.
-- data follows the Footagesus format: either a name → asset table, or
-- { Spritesheets = {...}, Icons = {...} }.
-- options = { Label = "My Icons", Aliases = { settings = "gear" } }
function Icons.AddPack(packName, data, options)
    if type(packName) ~= "string" or packName == "" then
        return false, "invalid pack name"
    end

    local normalized, normalizeError = NormalizePackData(data)
    if not normalized then
        return false, normalizeError
    end

    packName = Trim(packName):lower()
    options = options or {}

    local definition = PACK_DEFS[packName]
    if not definition then
        definition = {
            Order = 100,
            Label = options.Label or packName,
            URL = nil,
        }
        PACK_DEFS[packName] = definition
    elseif options.Label then
        definition.Label = options.Label
    end

    local record = GetRecord(packName)
    -- Invalidate any download that is still in flight for this name.
    record.generation = (record.generation or 0) + 1
    record.kind = normalized.kind
    record.icons = normalized.icons
    record.sprites = normalized.sprites
    record.count = normalized.count
    record.status = "ready"
    record.error = nil
    record.source = "custom"
    record.looseIndex = nil
    record.aliases = record.aliases or {}

    if type(options.Aliases) == "table" then
        for semantic, iconName in pairs(options.Aliases) do
            if type(semantic) == "string" and type(iconName) == "string" then
                record.aliases[semantic:lower()] = iconName
            end
        end
    end

    FlushPending()
    FirePackReady(packName, true)
    return true
end

--- Add or override a semantic alias for one pack.
function Icons.AddAlias(semantic, packName, iconName)
    if type(semantic) ~= "string" or type(iconName) ~= "string" then
        return false
    end

    packName = NormalizeType(packName)
    if not packName then return false end

    local record = GetRecord(packName)
    record.aliases[semantic:lower()] = iconName
    return true
end

--- Pack metadata for pickers / diagnostics.
function Icons.GetPackInfo(packName)
    packName = NormalizeType(packName)
    if not packName then return nil end

    local definition = PACK_DEFS[packName] or {}
    local record = packs[packName] or {}

    return {
        Name = packName,
        Label = definition.Label or packName,
        Status = record.status or "idle",
        Count = record.count or 0,
        Source = record.source,
        Error = record.error,
        Attempts = record.attempts or 0,
    }
end

--- All registered packs (array of pack info tables, stable order).
function Icons.GetPacks()
    local list = {}
    for packName, definition in pairs(PACK_DEFS) do
        local record = packs[packName] or {}
        list[#list + 1] = {
            Name = packName,
            Label = definition.Label or packName,
            Status = record.status or "idle",
            Count = record.count or 0,
            Source = record.source,
            Error = record.error,
            Attempts = record.attempts or 0,
            Order = definition.Order or 100,
        }
    end

    table.sort(list, function(a, b)
        if a.Order == b.Order then
            return a.Name < b.Name
        end
        return a.Order < b.Order
    end)

    return list
end

local function GetReadyPackRecord(packName)
    local normalized = NormalizeType(packName)
    if not normalized then return nil end

    local record = packs[normalized]
    if not record or record.status ~= "ready" then
        LoadPack(normalized)
        return nil
    end

    return record
end

--- Native icon names for a pack (sorted). Empty while the pack is loading.
function Icons.GetIconNames(packName, filter)
    local record = GetReadyPackRecord(packName or _type)
    if not record then return {} end

    local needle = type(filter) == "string" and filter:lower() or nil
    local names = {}
    for key in pairs(record.icons) do
        if type(key) == "string" and (not needle or key:lower():find(needle, 1, true)) then
            names[#names + 1] = key
        end
    end

    table.sort(names)
    return names
end

--- Search native icon names in a pack. `limit` is optional.
function Icons.Search(query, packName, limit)
    local names = Icons.GetIconNames(packName, query)
    if type(limit) == "number" and limit > 0 and #names > limit then
        local trimmed = {}
        for index = 1, limit do
            trimmed[index] = names[index]
        end
        return trimmed
    end
    return names
end

--- Semantic names understood by every pack (settings, close, home, ...).
function Icons.GetSemanticNames()
    local names = {}
    for key in pairs(SEMANTIC) do
        names[#names + 1] = key
    end
    table.sort(names)
    return names
end

--- Delete cached pack files (next request downloads fresh data).
function Icons.ClearCache()
    if type(delfile) ~= "function" or type(isfile) ~= "function" then
        return false
    end

    for packName in pairs(PACK_DEFS) do
        local path = CachePath(packName)
        local ok, exists = pcall(isfile, path)
        if ok and exists then
            pcall(delfile, path)
        end
    end
    return true
end

--- Force a pack to download again on its next use.
function Icons.Reload(packName)
    packName = NormalizeType(packName)
    if not packName then return false end

    local definition = PACK_DEFS[packName]
    local record = packs[packName]

    if not definition or not definition.URL then
        -- Custom packs have no remote source; just re-announce their data.
        if record and record.icons then
            record.status = "ready"
            record.error = nil
            record.looseIndex = nil
            FlushPending()
            FirePackReady(packName, true)
            return true
        end
        return false
    end

    if record then
        record.generation = (record.generation or 0) + 1
        record.status = "idle"
        record.error = nil
        record.looseIndex = nil
    end
    LoadPack(packName)
    return true
end

-- ── Warm-up ──────────────────────────────────────────────────────────────────

task.defer(function()
    if _prefetched then return end
    _prefetched = true
    LoadPack(_type)
end)

return Icons

end

EmbeddedModules["Notification"] = function()
local ThemeModule = require("Theme")
local Theme = ThemeModule.Theme
local FontSecondary = ThemeModule.FontSecondary
local FontPrimary = ThemeModule.FontPrimary

local Utils = require("Utils")
local QuickTween = Utils.QuickTween
local GetScreenGui = Utils.GetScreenGui

local Icons = require("Icons")

local Notification = {}

function Notification.Notify(config)
    config = config or {}
    local title = config.Title or "Notification"
    local content = config.Content or ""
    local duration = config.Duration or 3.5
    local iconName = config.Icon or "bell"
    local iconType = config.IconType
    
    local gui = GetScreenGui()
    
    local notifContainer = gui:FindFirstChild("NotificationContainer")
    if not notifContainer then
        notifContainer = Instance.new("Frame")
        notifContainer.Name = "NotificationContainer"
        notifContainer.Size = UDim2.new(0, 280, 1, -40)
        notifContainer.Position = UDim2.new(1, -290, 0, 20)
        notifContainer.BackgroundTransparency = 1
        notifContainer.ZIndex = 100
        notifContainer.Parent = gui
        
        local layout = Instance.new("UIListLayout")
        layout.SortOrder = Enum.SortOrder.LayoutOrder
        layout.VerticalAlignment = Enum.VerticalAlignment.Bottom
        layout.Padding = UDim.new(0, 8)
        layout.Parent = notifContainer
    end
    
    local Toast = Instance.new("Frame")
    Toast.Name = "Toast"
    Toast.Size = UDim2.new(1, 0, 0, 68)
    Toast.BackgroundColor3 = Theme.CardBackground  -- synced with theme
    Toast.BackgroundTransparency = 1
    Toast.Parent = notifContainer
    
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 8)
    Corner.Parent = Toast
    
    -- Accent Line Left
    local Accent = Instance.new("Frame")
    Accent.Name = "Accent"
    Accent.Size = UDim2.new(0, 4, 1, 0)
    Accent.BackgroundColor3 = Theme.SliderFill
    Accent.BackgroundTransparency = 1
    Accent.BorderSizePixel = 0
    Accent.Parent = Toast
    
    local AccentCorner = Instance.new("UICorner")
    AccentCorner.CornerRadius = UDim.new(0, 4)
    AccentCorner.Parent = Accent

    local IconLabel = Icons.CreateIcon(Toast, iconName,
        UDim2.new(0, 20, 0, 20),
        "TextActive",
        UDim2.new(0, 10, 0, 10),
        iconType)
    IconLabel.Name = "IconLabel"
    IconLabel.ImageTransparency = 1
    
    local TitleLabel = Instance.new("TextLabel")
    TitleLabel.Name = "TitleLabel"
    TitleLabel.Size = UDim2.new(1, -50, 0, 18)
    TitleLabel.Position = UDim2.new(0, 40, 0, 12)
    TitleLabel.BackgroundTransparency = 1
    TitleLabel.Text = title
    TitleLabel.TextColor3 = Theme.TextActive
    TitleLabel.TextTransparency = 1
    TitleLabel.Font = FontPrimary
    TitleLabel.TextSize = 13
    TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
    TitleLabel.Parent = Toast
    
    local ContentLabel = Instance.new("TextLabel")
    ContentLabel.Name = "ContentLabel"
    ContentLabel.Size = UDim2.new(1, -50, 0, 24)
    ContentLabel.Position = UDim2.new(0, 40, 0, 30)
    ContentLabel.BackgroundTransparency = 1
    ContentLabel.Text = content
    ContentLabel.TextColor3 = Theme.TextSub
    ContentLabel.TextTransparency = 1
    ContentLabel.Font = FontSecondary
    ContentLabel.TextSize = 11
    ContentLabel.TextXAlignment = Enum.TextXAlignment.Left
    ContentLabel.TextWrapped = true
    ContentLabel.Parent = Toast
    
    -- Progress Bar Timer at Bottom
    local TimerBar = Instance.new("Frame")
    TimerBar.Name = "TimerBar"
    TimerBar.Size = UDim2.new(1, 0, 0, 3)
    TimerBar.Position = UDim2.new(0, 0, 1, -3)
    TimerBar.BackgroundColor3 = Theme.SliderFill
    TimerBar.BackgroundTransparency = 1
    TimerBar.BorderSizePixel = 0
    TimerBar.Parent = Toast

    local TimerCorner = Instance.new("UICorner")
    TimerCorner.CornerRadius = UDim.new(0, 2)
    TimerCorner.Parent = TimerBar
    
    -- Live theme sync: update colors while toast is alive
    ThemeModule:OnThemeChanged(function(newTheme)
        if Toast and Toast.Parent then
            Toast.BackgroundColor3 = newTheme.CardBackground
            Accent.BackgroundColor3 = newTheme.SliderFill
            TimerBar.BackgroundColor3 = newTheme.SliderFill
            TitleLabel.TextColor3 = newTheme.TextActive
            ContentLabel.TextColor3 = newTheme.TextSub
        end
    end)
    
    -- Entrance Animation
    QuickTween(Toast, 0.25, {BackgroundTransparency = 0})
    QuickTween(TitleLabel, 0.25, {TextTransparency = 0})
    QuickTween(ContentLabel, 0.25, {TextTransparency = 0})
    QuickTween(IconLabel, 0.25, {ImageTransparency = 0})
    QuickTween(Accent, 0.25, {BackgroundTransparency = 0})
    QuickTween(TimerBar, 0.25, {BackgroundTransparency = 0})
    
    -- Animate Timer Bar & Dismiss
    QuickTween(TimerBar, duration, {Size = UDim2.new(0, 0, 0, 3)})
    
    task.delay(duration, function()
        if Toast and Toast.Parent then
            QuickTween(Toast, 0.25, {BackgroundTransparency = 1})
            QuickTween(TitleLabel, 0.25, {TextTransparency = 1})
            QuickTween(ContentLabel, 0.25, {TextTransparency = 1})
            QuickTween(IconLabel, 0.25, {ImageTransparency = 1})
            QuickTween(Accent, 0.25, {BackgroundTransparency = 1})
            QuickTween(TimerBar, 0.25, {BackgroundTransparency = 1})
            task.wait(0.25)
            if Toast and Toast.Parent then Toast:Destroy() end
        end
    end)
    
    return Toast
end

return Notification

end

EmbeddedModules["Popup"] = function()
local ThemeModule = require("Theme")
local Theme = ThemeModule.Theme
local FontSecondary = ThemeModule.FontSecondary
local FontPrimary = ThemeModule.FontPrimary

local Utils = require("Utils")
local QuickTween = Utils.QuickTween
local GetScreenGui = Utils.GetScreenGui

local Popup = {}

function Popup.Create(config)
    config = config or {}
    local title = config.Title or "Popup Modal"
    local text = config.Text or "Are you sure you want to proceed?"
    local confirmText = config.ConfirmText or "Confirm"
    local cancelText = config.CancelText or "Cancel"
    local onConfirm = config.OnConfirm or function() end
    local onCancel = config.OnCancel or function() end
    
    local gui = GetScreenGui()
    
    local Backdrop = Instance.new("TextButton")
    Backdrop.Name = "PopupBackdrop"
    Backdrop.Size = UDim2.new(1, 0, 1, 0)
    Backdrop.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    Backdrop.BackgroundTransparency = 1
    Backdrop.BorderSizePixel = 0
    Backdrop.Text = ""
    Backdrop.ZIndex = 200
    Backdrop.Parent = gui
    
    local Dialog = Instance.new("Frame")
    Dialog.Name = "Dialog"
    Dialog.Size = UDim2.new(0, 340, 0, 170)
    Dialog.Position = UDim2.new(0.5, -170, 0.5, -70)
    Dialog.BackgroundColor3 = Theme.WindowBackground
    Dialog.BackgroundTransparency = 1
    Dialog.BorderSizePixel = 0
    Dialog.ZIndex = 201
    Dialog.Parent = Backdrop
    
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 10)
    Corner.Parent = Dialog
    
    local TitleLabel = Instance.new("TextLabel")
    TitleLabel.Name = "TitleLabel"
    TitleLabel.Size = UDim2.new(1, -24, 0, 30)
    TitleLabel.Position = UDim2.new(0, 16, 0, 14)
    TitleLabel.BackgroundTransparency = 1
    TitleLabel.Text = title
    TitleLabel.TextColor3 = Theme.TextActive
    TitleLabel.TextTransparency = 1
    TitleLabel.Font = FontPrimary
    TitleLabel.TextSize = 15
    TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
    TitleLabel.Parent = Dialog
    
    local MessageLabel = Instance.new("TextLabel")
    MessageLabel.Name = "MessageLabel"
    MessageLabel.Size = UDim2.new(1, -32, 0, 50)
    MessageLabel.Position = UDim2.new(0, 16, 0, 46)
    MessageLabel.BackgroundTransparency = 1
    MessageLabel.Text = text
    MessageLabel.TextColor3 = Theme.TextSub
    MessageLabel.TextTransparency = 1
    MessageLabel.Font = FontSecondary
    MessageLabel.TextSize = 12
    MessageLabel.TextXAlignment = Enum.TextXAlignment.Left
    MessageLabel.TextYAlignment = Enum.TextYAlignment.Top
    MessageLabel.TextWrapped = true
    MessageLabel.Parent = Dialog
    
    -- Action Buttons (Cancel / Confirm)
    local ButtonContainer = Instance.new("Frame")
    ButtonContainer.Name = "ButtonContainer"
    ButtonContainer.Size = UDim2.new(1, -32, 0, 36)
    ButtonContainer.Position = UDim2.new(0, 16, 1, -48)
    ButtonContainer.BackgroundTransparency = 1
    ButtonContainer.Parent = Dialog
    
    local CancelBtn = Instance.new("TextButton")
    CancelBtn.Name = "CancelBtn"
    CancelBtn.Size = UDim2.new(0.48, 0, 1, 0)
    CancelBtn.BackgroundColor3 = Theme.CardBackground
    CancelBtn.BackgroundTransparency = 1
    CancelBtn.BorderSizePixel = 0
    CancelBtn.Text = cancelText
    CancelBtn.TextColor3 = Theme.TextInactive
    CancelBtn.TextTransparency = 1
    CancelBtn.Font = FontPrimary
    CancelBtn.TextSize = 13
    CancelBtn.Parent = ButtonContainer
    
    local CancelCorner = Instance.new("UICorner")
    CancelCorner.CornerRadius = UDim.new(0, 6)
    CancelCorner.Parent = CancelBtn
    
    local ConfirmBtn = Instance.new("TextButton")
    ConfirmBtn.Name = "ConfirmBtn"
    ConfirmBtn.Size = UDim2.new(0.48, 0, 1, 0)
    ConfirmBtn.Position = UDim2.new(0.52, 0, 0, 0)
    ConfirmBtn.BackgroundColor3 = Theme.ActiveTabBg
    ConfirmBtn.BackgroundTransparency = 1
    ConfirmBtn.BorderSizePixel = 0
    ConfirmBtn.Text = confirmText
    ConfirmBtn.TextColor3 = Theme.TextActive
    ConfirmBtn.TextTransparency = 1
    ConfirmBtn.Font = FontPrimary
    ConfirmBtn.TextSize = 13
    ConfirmBtn.Parent = ButtonContainer
    
    local ConfirmCorner = Instance.new("UICorner")
    ConfirmCorner.CornerRadius = UDim.new(0, 6)
    ConfirmCorner.Parent = ConfirmBtn
    
    -- Entrance Animations
    QuickTween(Backdrop, 0.25, {BackgroundTransparency = 0.5})
    QuickTween(Dialog, 0.25, {Position = UDim2.new(0.5, -170, 0.5, -85), BackgroundTransparency = 0})
    QuickTween(TitleLabel, 0.25, {TextTransparency = 0})
    QuickTween(MessageLabel, 0.25, {TextTransparency = 0})
    QuickTween(CancelBtn, 0.25, {BackgroundTransparency = 0, TextTransparency = 0})
    QuickTween(ConfirmBtn, 0.25, {BackgroundTransparency = 0, TextTransparency = 0})
    
    -- Dismiss Helper with Exit Animation
    local isDismissing = false
    local function Dismiss(callback)
        if isDismissing then return end
        isDismissing = true
        QuickTween(Backdrop, 0.2, {BackgroundTransparency = 1})
        QuickTween(Dialog, 0.2, {Position = UDim2.new(0.5, -170, 0.5, -70), BackgroundTransparency = 1})
        QuickTween(TitleLabel, 0.2, {TextTransparency = 1})
        QuickTween(MessageLabel, 0.2, {TextTransparency = 1})
        QuickTween(CancelBtn, 0.2, {BackgroundTransparency = 1, TextTransparency = 1})
        QuickTween(ConfirmBtn, 0.2, {BackgroundTransparency = 1, TextTransparency = 1})
        task.wait(0.2)
        Backdrop:Destroy()
        if callback then pcall(callback) end
    end
    
    CancelBtn.MouseButton1Click:Connect(function()
        Dismiss(onCancel)
    end)
    
    ConfirmBtn.MouseButton1Click:Connect(function()
        Dismiss(onConfirm)
    end)
    
    return Dialog
end

return Popup

end

EmbeddedModules["Window"] = function()
local UserInputService = game:GetService("UserInputService")

local ThemeModule = require("Theme")
local Theme = ThemeModule.Theme
local FontSecondary = ThemeModule.FontSecondary
local FontPrimary = ThemeModule.FontPrimary

local Utils = require("Utils")
local QuickTween = Utils.QuickTween
local GetScreenGui = Utils.GetScreenGui

local Components = require("Components")
local ConfigManager = require("Config")

local WindowModule = {}

function WindowModule.CreateWindow(config)
    config = config or {}
    local windowTitle = config.Name or "Aimbot Ui (Made by Xe4a1)"
    local toggleKey = config.ToggleKey or Enum.KeyCode.F
    local enableMobileToggle = config.MobileToggle ~= false
    
    local ScreenGui = GetScreenGui()
    
    -- Check for saved window size & position
    local savedPos = ConfigManager.Flags["__WindowPosition"]
    local savedSize = ConfigManager.Flags["__WindowSize"]
    
    local initialPos = UDim2.new(0.5, -265, 0.5, -215)
    if savedPos and type(savedPos) == "table" and savedPos.xScale then
        initialPos = UDim2.new(savedPos.xScale, savedPos.xOffset, savedPos.yScale, savedPos.yOffset)
    end
    
    local initialSize = UDim2.new(0, 530, 0, 430)
    if savedSize and type(savedSize) == "table" and savedSize.xOffset then
        initialSize = UDim2.new(0, savedSize.xOffset, 0, savedSize.yOffset)
    end
    
    -- Main Window Frame
    local MainFrame = Instance.new("Frame")
    MainFrame.Name = "MainFrame"
    MainFrame.Size = initialSize
    MainFrame.Position = initialPos
    MainFrame.BackgroundColor3 = Theme.WindowBackground
    MainFrame.BorderSizePixel = 0
    MainFrame.ClipsDescendants = true
    MainFrame.Parent = ScreenGui
    
    local MainCorner = Instance.new("UICorner")
    MainCorner.CornerRadius = UDim.new(0, 10)
    MainCorner.Parent = MainFrame
    
    -- Function to persist Position and Size
    local function SavePositionAndSize()
        ConfigManager.SetFlag("__WindowPosition", {
            xScale = MainFrame.Position.X.Scale,
            xOffset = MainFrame.Position.X.Offset,
            yScale = MainFrame.Position.Y.Scale,
            yOffset = MainFrame.Position.Y.Offset
        })
        ConfigManager.SetFlag("__WindowSize", {
            xOffset = MainFrame.Size.X.Offset,
            yOffset = MainFrame.Size.Y.Offset
        })
    end
    
    -- Title Bar
    local TitleBar = Instance.new("Frame")
    TitleBar.Name = "TitleBar"
    TitleBar.Size = UDim2.new(1, 0, 0, 45)
    TitleBar.BackgroundTransparency = 1
    TitleBar.Parent = MainFrame
    
    local TitleLabel = Instance.new("TextLabel")
    TitleLabel.Name = "TitleLabel"
    TitleLabel.Size = UDim2.new(1, -90, 1, 0)
    TitleLabel.Position = UDim2.new(0, 16, 0, 0)
    TitleLabel.BackgroundTransparency = 1
    TitleLabel.Text = windowTitle
    TitleLabel.TextColor3 = Theme.TextActive
    TitleLabel.Font = FontPrimary
    TitleLabel.TextSize = 14
    TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
    TitleLabel.TextTruncate = Enum.TextTruncate.AtEnd
    TitleLabel.Parent = TitleBar
    
    -- Controls Frame (Top Right: Minimize then Close)
    local ControlsFrame = Instance.new("Frame")
    ControlsFrame.Name = "ControlsFrame"
    ControlsFrame.Size = UDim2.new(0, 70, 1, 0)
    ControlsFrame.Position = UDim2.new(1, -75, 0, 0)
    ControlsFrame.BackgroundTransparency = 1
    ControlsFrame.Parent = TitleBar
    
    local ControlsLayout = Instance.new("UIListLayout")
    ControlsLayout.FillDirection = Enum.FillDirection.Horizontal
    ControlsLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
    ControlsLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    ControlsLayout.Padding = UDim.new(0, 6)
    ControlsLayout.SortOrder = Enum.SortOrder.LayoutOrder
    ControlsLayout.Parent = ControlsFrame
    
    local MinimizeBtn = Instance.new("TextButton")
    MinimizeBtn.Name = "MinimizeBtn"
    MinimizeBtn.LayoutOrder = 1
    MinimizeBtn.Size = UDim2.new(0, 26, 0, 24)
    MinimizeBtn.BackgroundColor3 = Theme.MinimizeButton
    MinimizeBtn.BorderSizePixel = 0
    MinimizeBtn.Text = "-"
    MinimizeBtn.TextColor3 = Theme.TextActive
    MinimizeBtn.Font = FontPrimary
    MinimizeBtn.TextSize = 14
    MinimizeBtn.Parent = ControlsFrame
    
    local MinCorner = Instance.new("UICorner")
    MinCorner.CornerRadius = UDim.new(0, 6)
    MinCorner.Parent = MinimizeBtn
    
    local CloseBtn = Instance.new("TextButton")
    CloseBtn.Name = "CloseBtn"
    CloseBtn.LayoutOrder = 2
    CloseBtn.Size = UDim2.new(0, 26, 0, 24)
    CloseBtn.BackgroundColor3 = Theme.CloseButton
    CloseBtn.BorderSizePixel = 0
    CloseBtn.Text = "x"
    CloseBtn.TextColor3 = Theme.TextActive
    CloseBtn.Font = FontPrimary
    CloseBtn.TextSize = 13
    CloseBtn.Parent = ControlsFrame
    
    local CloseCorner = Instance.new("UICorner")
    CloseCorner.CornerRadius = UDim.new(0, 6)
    CloseCorner.Parent = CloseBtn
    
    -- Universal Window Dragging Logic (Touch & Mouse)
    local dragging = false
    local dragInput, dragStart, startPos
    
    TitleBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = MainFrame.Position
            
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    if dragging then
                        dragging = false
                        SavePositionAndSize()
                    end
                end
            end)
        end
    end)
    
    TitleBar.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
    
    -- Body Layout (Sidebar + Content Container)
    local BodyFrame = Instance.new("Frame")
    BodyFrame.Name = "BodyFrame"
    BodyFrame.Size = UDim2.new(1, -20, 1, -55)
    BodyFrame.Position = UDim2.new(0, 10, 0, 45)
    BodyFrame.BackgroundTransparency = 1
    BodyFrame.Parent = MainFrame
    
    -- Left Sidebar Container (Holds Indicator & Scrollable Tab List)
    local SidebarContainer = Instance.new("Frame")
    SidebarContainer.Name = "SidebarContainer"
    SidebarContainer.Size = UDim2.new(0, 130, 1, 0)
    SidebarContainer.BackgroundTransparency = 1
    SidebarContainer.ClipsDescendants = true
    SidebarContainer.Parent = BodyFrame
    
    -- Smooth Animated Tab Indicator Bar (Positioned outside UIListLayout)
    local TabIndicator = Instance.new("Frame")
    TabIndicator.Name = "TabIndicator"
    TabIndicator.Size = UDim2.new(0, 4, 0, 24)
    TabIndicator.Position = UDim2.new(0, 0, 0, 11)
    TabIndicator.BackgroundColor3 = Theme.Accent
    TabIndicator.BorderSizePixel = 0
    TabIndicator.ZIndex = 10
    TabIndicator.Parent = SidebarContainer
    
    local IndCorner = Instance.new("UICorner")
    IndCorner.CornerRadius = UDim.new(0, 2)
    IndCorner.Parent = TabIndicator
    
    -- Inner Scrollable Tab List (ScrollingFrame with UIListLayout)
    local Sidebar = Instance.new("ScrollingFrame")
    Sidebar.Name = "Sidebar"
    Sidebar.Size = UDim2.new(1, 0, 1, 0)
    Sidebar.BackgroundTransparency = 1
    Sidebar.BorderSizePixel = 0
    Sidebar.ScrollBarThickness = 2
    Sidebar.ScrollBarImageColor3 = Theme.Accent
    Sidebar.AutomaticCanvasSize = Enum.AutomaticSize.Y
    Sidebar.CanvasSize = UDim2.new(0, 0, 0, 0)
    Sidebar.ClipsDescendants = true
    Sidebar.Parent = SidebarContainer
    
    local SidebarLayout = Instance.new("UIListLayout")
    SidebarLayout.SortOrder = Enum.SortOrder.LayoutOrder
    SidebarLayout.Padding = UDim.new(0, 8)
    SidebarLayout.Parent = Sidebar
    
    local SidebarPadding = Instance.new("UIPadding")
    SidebarPadding.PaddingTop = UDim.new(0, 4)
    SidebarPadding.PaddingLeft = UDim.new(0, 8)
    SidebarPadding.PaddingRight = UDim.new(0, 4)
    SidebarPadding.Parent = Sidebar
    
    -- Right Content Panel Container
    local ContentContainer = Instance.new("Frame")
    ContentContainer.Name = "ContentContainer"
    ContentContainer.Size = UDim2.new(1, -140, 1, 0)
    ContentContainer.Position = UDim2.new(0, 140, 0, 0)
    ContentContainer.BackgroundTransparency = 1
    ContentContainer.Parent = BodyFrame
    
    -- Bottom Right Resize Grip Handle
    local ResizeGrip = Instance.new("TextButton")
    ResizeGrip.Name = "ResizeGrip"
    ResizeGrip.Size = UDim2.new(0, 16, 0, 16)
    ResizeGrip.Position = UDim2.new(1, -16, 1, -16)
    ResizeGrip.BackgroundTransparency = 1
    ResizeGrip.Text = "◢"
    ResizeGrip.TextColor3 = Theme.TextSub
    ResizeGrip.Font = FontSecondary
    ResizeGrip.TextSize = 12
    ResizeGrip.ZIndex = 50
    ResizeGrip.Parent = MainFrame
    
    local resizing = false
    local resizeStart, startSize
    
    ResizeGrip.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            resizing = true
            resizeStart = input.Position
            startSize = MainFrame.Size
        end
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if resizing and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - resizeStart
            local newX = math.clamp(startSize.X.Offset + delta.X, 380, 1200)
            local newY = math.clamp(startSize.Y.Offset + delta.Y, 260, 900)
            MainFrame.Size = UDim2.new(0, newX, 0, newY)
            if WindowObj and WindowObj.ActiveTab then
                task.defer(function()
                    if WindowObj.UpdateIndicator then
                        WindowObj.UpdateIndicator(true)
                    end
                end)
            end
        end
    end)
    
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            if resizing then
                resizing = false
                SavePositionAndSize()
            end
        end
    end)
    
    -- Forward declaration of WindowObj for helpers
    local WindowObj = {
        ScreenGui = ScreenGui,
        MainFrame = MainFrame,
        SidebarContainer = SidebarContainer,
        Sidebar = Sidebar,
        ContentContainer = ContentContainer,
        TabIndicator = TabIndicator,
        Tabs = {},
        ActiveTab = nil
    }
    
    -- Helper to update Tab Indicator position dynamically
    local currentAbsPosConn = nil
    local function UpdateIndicatorPosition(instant)
        if not WindowObj.ActiveTab or not WindowObj.ActiveTab.Button then return end
        local tabObj = WindowObj.ActiveTab
        local tabBtn = tabObj.Button
        
        if currentAbsPosConn then
            currentAbsPosConn:Disconnect()
            currentAbsPosConn = nil
        end
        currentAbsPosConn = tabBtn:GetPropertyChangedSignal("AbsolutePosition"):Connect(function()
            UpdateIndicatorPosition(true)
        end)
        
        local function applyPosition()
            if not tabBtn or not tabBtn.Parent then return end
            
            local targetY
            local btnAbsY = tabBtn.AbsolutePosition.Y
            local containerAbsY = SidebarContainer.AbsolutePosition.Y
            
            if btnAbsY > 0 and containerAbsY > 0 then
                targetY = btnAbsY - containerAbsY + (tabBtn.AbsoluteSize.Y - 24) / 2
            else
                local tabIndex = tabObj.Index or 1
                targetY = 11 + (tabIndex - 1) * 46 - Sidebar.CanvasPosition.Y
            end
            
            if instant then
                TabIndicator.Position = UDim2.new(0, 0, 0, targetY)
                TabIndicator.BackgroundColor3 = Theme.Accent
            else
                QuickTween(TabIndicator, 0.25, {
                    Position = UDim2.new(0, 0, 0, targetY),
                    BackgroundColor3 = Theme.Accent
                })
            end
        end

        applyPosition()
        task.defer(applyPosition)
    end
    
    WindowObj.UpdateIndicator = UpdateIndicatorPosition

    -- Window Minimizing & Visibility Toggle
    local isMinimized = false
    local savedUnminimizedSize = MainFrame.Size
    local function ToggleMinimize()
        isMinimized = not isMinimized
        if isMinimized then
            savedUnminimizedSize = MainFrame.Size
            ResizeGrip.Visible = false
            local shrinkTween = QuickTween(MainFrame, 0.25, {Size = UDim2.new(0, MainFrame.Size.X.Offset, 0, 45)})
            shrinkTween.Completed:Connect(function()
                if isMinimized then
                    BodyFrame.Visible = false
                end
            end)
        else
            BodyFrame.Visible = true
            ResizeGrip.Visible = true
            local expandTween = QuickTween(MainFrame, 0.25, {Size = savedUnminimizedSize})
            expandTween.Completed:Connect(function()
                if not isMinimized then
                    UpdateIndicatorPosition(true)
                end
            end)
        end
    end
    
    MinimizeBtn.MouseButton1Click:Connect(ToggleMinimize)
    CloseBtn.MouseButton1Click:Connect(function()
        ScreenGui:Destroy()
    end)
    
    -- Keybind hotkeys [H] and [F] and Tab key navigation
    UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if not gameProcessed then
            if input.KeyCode == toggleKey or input.KeyCode == Enum.KeyCode.H or input.KeyCode == Enum.KeyCode.F then
                MainFrame.Visible = not MainFrame.Visible
                if MainFrame.Visible then
                    UpdateIndicatorPosition(true)
                end
            elseif input.KeyCode == Enum.KeyCode.Tab then
                if MainFrame.Visible and #WindowObj.Tabs > 0 then
                    local currentIdx = 1
                    if WindowObj.ActiveTab then
                        for i, tab in ipairs(WindowObj.Tabs) do
                            if tab == WindowObj.ActiveTab then
                                currentIdx = i
                                break
                            end
                        end
                    end
                    local nextIdx = (currentIdx % #WindowObj.Tabs) + 1
                    WindowObj.Tabs[nextIdx]:Select()
                end
            end
        end
    end)
    
    -- Mobile Floating Toggle Button
    local MobileBtn = nil
    if enableMobileToggle or UserInputService.TouchEnabled then
        MobileBtn = Instance.new("TextButton")
        MobileBtn.Name = "MobileToggleBtn"
        MobileBtn.Size = UDim2.new(0, 44, 0, 44)
        MobileBtn.Position = UDim2.new(0, 15, 0.5, -22)
        MobileBtn.BackgroundColor3 = Theme.ActiveTabBg
        MobileBtn.BorderSizePixel = 0
        MobileBtn.Text = "N"
        MobileBtn.TextColor3 = Theme.TextActive
        MobileBtn.Font = FontPrimary
        MobileBtn.TextSize = 18
        MobileBtn.ZIndex = 150
        MobileBtn.Parent = ScreenGui
        
        local MobileCorner = Instance.new("UICorner")
        MobileCorner.CornerRadius = UDim.new(1, 0)
        MobileCorner.Parent = MobileBtn
        
        -- Mobile Button Dragging
        local mobDragging = false
        local mobDragStart, mobStartPos
        
        MobileBtn.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                mobDragging = true
                mobDragStart = input.Position
                mobStartPos = MobileBtn.Position
            end
        end)
        
        UserInputService.InputChanged:Connect(function(input)
            if mobDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                local delta = input.Position - mobDragStart
                MobileBtn.Position = UDim2.new(mobStartPos.X.Scale, mobStartPos.X.Offset + delta.X, mobStartPos.Y.Scale, mobStartPos.Y.Offset + delta.Y)
            end
        end)
        
        UserInputService.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                mobDragging = false
            end
        end)
        
        MobileBtn.MouseButton1Click:Connect(function()
            MainFrame.Visible = not MainFrame.Visible
            if MainFrame.Visible then
                UpdateIndicatorPosition(true)
            end
        end)
    end
    
    -- Sync indicator when scrolling sidebar
    Sidebar:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
        UpdateIndicatorPosition(true)
    end)
    
    -- Dynamic Theme Update Listener
    ThemeModule:OnThemeChanged(function(newTheme)
        QuickTween(MainFrame, 0.25, {BackgroundColor3 = newTheme.WindowBackground})
        QuickTween(TitleLabel, 0.25, {TextColor3 = newTheme.TextActive})
        QuickTween(MinimizeBtn, 0.25, {BackgroundColor3 = newTheme.MinimizeButton, TextColor3 = newTheme.TextActive})
        QuickTween(CloseBtn, 0.25, {BackgroundColor3 = newTheme.CloseButton, TextColor3 = newTheme.TextActive})
        QuickTween(TabIndicator, 0.25, {BackgroundColor3 = newTheme.Accent})
        QuickTween(Sidebar, 0.25, {ScrollBarImageColor3 = newTheme.Accent})
        QuickTween(ResizeGrip, 0.25, {TextColor3 = newTheme.TextSub})
        if MobileBtn then
            QuickTween(MobileBtn, 0.25, {BackgroundColor3 = newTheme.ActiveTabBg, TextColor3 = newTheme.TextActive})
        end
        for _, tab in ipairs(WindowObj.Tabs) do
            if tab == WindowObj.ActiveTab then
                QuickTween(tab.Button, 0.25, {BackgroundColor3 = newTheme.ActiveTabBg, TextColor3 = newTheme.TextActive})
            else
                QuickTween(tab.Button, 0.25, {BackgroundColor3 = newTheme.InactiveTabBg, TextColor3 = newTheme.TextInactive})
            end
        end
    end)
    
    function WindowObj:CreateTab(tabName)
        local tabIndex = #WindowObj.Tabs + 1
        
        local TabBtn = Instance.new("TextButton")
        TabBtn.Name = tabName .. "Tab"
        TabBtn.Size = UDim2.new(1, -12, 0, 38)
        TabBtn.BackgroundColor3 = Theme.InactiveTabBg
        TabBtn.BorderSizePixel = 0
        TabBtn.Text = tabName
        TabBtn.TextColor3 = Theme.TextInactive
        TabBtn.Font = FontPrimary
        TabBtn.TextSize = 13
        TabBtn.TextTruncate = Enum.TextTruncate.AtEnd
        TabBtn.Parent = Sidebar
        
        local TabCorner = Instance.new("UICorner")
        TabCorner.CornerRadius = UDim.new(0, 8)
        TabCorner.Parent = TabBtn
        
        -- ScrollingFrame Page for Tab Content
        local TabPage = Instance.new("ScrollingFrame")
        TabPage.Name = tabName .. "Page"
        TabPage.Size = UDim2.new(1, 0, 1, 0)
        TabPage.BackgroundTransparency = 1
        TabPage.BorderSizePixel = 0
        TabPage.ScrollBarThickness = 3
        TabPage.ScrollBarImageColor3 = Color3.fromRGB(60, 60, 80)
        TabPage.CanvasSize = UDim2.new(0, 0, 0, 0)
        TabPage.AutomaticCanvasSize = Enum.AutomaticSize.Y
        TabPage.Visible = false
        TabPage.Parent = ContentContainer
        
        local PageLayout = Instance.new("UIListLayout")
        PageLayout.SortOrder = Enum.SortOrder.LayoutOrder
        PageLayout.Padding = UDim.new(0, 10)
        PageLayout.Parent = TabPage
        
        local PagePadding = Instance.new("UIPadding")
        PagePadding.PaddingTop = UDim.new(0, 2)
        PagePadding.PaddingBottom = UDim.new(0, 10)
        PagePadding.PaddingRight = UDim.new(0, 6)
        PagePadding.Parent = TabPage
        
        local TabObj = {
            Button = TabBtn,
            Page = TabPage,
            Window = WindowObj,
            Index = tabIndex
        }
        
        function TabObj:Select()
            for _, otherTab in pairs(WindowObj.Tabs) do
                otherTab.Page.Visible = false
                QuickTween(otherTab.Button, 0.2, {
                    BackgroundColor3 = Theme.InactiveTabBg,
                    TextColor3 = Theme.TextInactive
                })
            end
            TabPage.Visible = true
            WindowObj.ActiveTab = TabObj
            QuickTween(TabBtn, 0.2, {
                BackgroundColor3 = Theme.ActiveTabBg,
                TextColor3 = Theme.TextActive
            })
            
            -- Smooth Animated Tab Indicator Transition
            UpdateIndicatorPosition(false)
        end
        
        TabBtn.MouseButton1Click:Connect(function()
            TabObj:Select()
        end)
        
        table.insert(WindowObj.Tabs, TabObj)
        if #WindowObj.Tabs == 1 then
            TabObj:Select()
        end
        
        -- Attach components to Tab
        Components.AttachToTab(TabObj)
        
        return TabObj
    end
    
    return WindowObj
end

return WindowModule

end

local ThemeModule = require("Theme")
local Notification = require("Notification")
local Popup = require("Popup")
local WindowModule = require("Window")
local ConfigManager = require("Config")
local Icons = require("Icons")

local Xe4a1Lib = {
    ScreenGui = nil,
    NotificationContainer = nil,
    Flags = ConfigManager.Flags,
    Elements = ConfigManager.Elements,
    Icons = Icons,
}
Xe4a1Lib.__index = Xe4a1Lib

function Xe4a1Lib:Notify(config)
    return Notification.Notify(config)
end

function Xe4a1Lib:Popup(config)
    return Popup.Create(config)
end

function Xe4a1Lib:CreateWindow(config)
    return WindowModule.CreateWindow(config)
end

function Xe4a1Lib:SetTheme(themeName)
    return ThemeModule:SetTheme(themeName)
end

function Xe4a1Lib:GetThemes()
    return ThemeModule:GetThemes()
end

function Xe4a1Lib:SetIconsType(packName)
    return Icons.SetType(packName)
end

Xe4a1Lib.SetIcons = Xe4a1Lib.SetIconsType

function Xe4a1Lib:GetIconsType()
    return Icons.GetType()
end

function Xe4a1Lib:GetIcon(name, iconType)
    return Icons.Get(name, iconType)
end

function Xe4a1Lib:CreateIcon(parent, name, size, color, position, iconType)
    return Icons.CreateIcon(parent, name, size, color, position, iconType)
end

function Xe4a1Lib:GetIconPacks()
    return Icons.GetPacks()
end

function Xe4a1Lib:PrefetchIcons(packNames, callback)
    return Icons.Prefetch(packNames, callback)
end

function Xe4a1Lib:SaveConfig(configName)
    return ConfigManager.SaveConfig(configName)
end

function Xe4a1Lib:LoadConfig(configName)
    return ConfigManager.LoadConfig(configName)
end

function Xe4a1Lib:GetConfigs()
    return ConfigManager.GetConfigs()
end

function Xe4a1Lib:DeleteConfig(configName)
    return ConfigManager.DeleteConfig(configName)
end

return Xe4a1Lib
