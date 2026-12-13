
--[[
    ✦ CHRISTALL HUB ✦
    BY CHRISTALL
    ETERNAL CELESTIAL
    VERSION 1.0
    DELTA MOBILE
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")

local Player = Players.LocalPlayer

-- GUI PARENT
local Parent = game:GetService("CoreGui")

pcall(function()
    if gethui then
        Parent = gethui()
    end
end)

pcall(function()
    local old = Parent:FindFirstChild("CHRISTALL_HUB")
    if old then old:Destroy() end
end)

-- COLORS
local C = {
    BG = Color3.fromRGB(13, 10, 25),
    Panel = Color3.fromRGB(25, 19, 43),
    Card = Color3.fromRGB(39, 29, 65),
    Purple = Color3.fromRGB(155, 85, 255),
    Light = Color3.fromRGB(210, 170, 255),
    White = Color3.fromRGB(245, 235, 255),
    Muted = Color3.fromRGB(160, 140, 185),
    Green = Color3.fromRGB(75, 230, 155)
}

local function New(class, props, parent)
    local obj = Instance.new(class)
    for k, v in pairs(props or {}) do
        obj[k] = v
    end
    obj.Parent = parent
    return obj
end

local function Round(obj, radius)
    New("UICorner", {
        CornerRadius = UDim.new(0, radius)
    }, obj)
end

local function Border(obj, color, thickness)
    New("UIStroke", {
        Color = color,
        Thickness = thickness or 1.3,
        Transparency = 0.15
    }, obj)
end

local function Label(parent, text, size, color, font)
    return New("TextLabel", {
        BackgroundTransparency = 1,
        Text = text,
        TextColor3 = color or C.White,
        TextSize = size or 13,
        Font = font or Enum.Font.Gotham,
        TextWrapped = true
    }, parent)
end

local function Animate(obj, props)
    TweenService:Create(
        obj,
        TweenInfo.new(0.2, Enum.EasingStyle.Quad),
        props
    ):Play()
end

-- SCREEN
local GUI = New("ScreenGui", {
    Name = "CHRISTALL_HUB",
    ResetOnSpawn = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling
}, Parent)

-- MAIN
local Main = New("Frame", {
    Size = UDim2.fromOffset(620, 410),
    Position = UDim2.new(0.5, -310, 0.5, -205),
    BackgroundColor3 = C.BG,
    BorderSizePixel = 0
}, GUI)

Round(Main, 17)
Border(Main, C.Purple, 2)

local Scale = New("UIScale", {
    Scale = 1
}, Main)

local function UpdateScale()
    local camera = workspace.CurrentCamera
    if not camera then return end

    local size = camera.ViewportSize
    Scale.Scale = math.min(
        1,
        size.X / 640,
        size.Y / 440
    )
end

UpdateScale()

-- HEADER
local Header = New("Frame", {
    Size = UDim2.new(1, 0, 0, 82),
    BackgroundColor3 = C.Panel,
    BorderSizePixel = 0
}, Main)

Round(Header, 17)

New("Frame", {
    Size = UDim2.new(1, 0, 0, 18),
    Position = UDim2.new(0, 0, 1, -18),
    BackgroundColor3 = C.Panel,
    BorderSizePixel = 0
}, Header)

local Logo = Label(
    Header,
    "✧  CHRISTALL  ✧",
    27,
    C.Light,
    Enum.Font.GothamBold
)
Logo.Position = UDim2.fromOffset(20, 9)
Logo.Size = UDim2.new(1, -150, 0, 35)
Logo.TextXAlignment = Enum.TextXAlignment.Left

local Subtitle = Label(
    Header,
    "BY CHRISTALL  •  ETERNAL CELESTIAL",
    10,
    C.Muted,
    Enum.Font.GothamMedium
)
Subtitle.Position = UDim2.fromOffset(22, 47)
Subtitle.Size = UDim2.new(1, -150, 0, 18)
Subtitle.TextXAlignment = Enum.TextXAlignment.Left

local function MakeButton(parent, text, size, pos, color)
    local b = New("TextButton", {
        Size = size,
        Position = pos,
        BackgroundColor3 = color,
        Text = text,
        TextColor3 = C.White,
        TextSize = 15,
        Font = Enum.Font.GothamBold,
        AutoButtonColor = false
    }, parent)
    Round(b, 9)
    return b
end

local Minimize = MakeButton(
    Header, "—",
    UDim2.fromOffset(34, 31),
    UDim2.new(1, -80, 0, 24),
    C.Card
)

local Close = MakeButton(
    Header, "×",
    UDim2.fromOffset(34, 31),
    UDim2.new(1, -40, 0, 24),
    Color3.fromRGB(120, 45, 100)
)

-- DRAG
local dragging = false
local dragStart
local startPos

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = Main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseMovement
    ) then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- SIDEBAR
local Sidebar = New("Frame", {
    Size = UDim2.new(0, 155, 1, -95),
    Position = UDim2.fromOffset(10, 88),
    BackgroundColor3 = C.Panel,
    BorderSizePixel = 0
}, Main)

Round(Sidebar, 13)

local SideTitle = Label(
    Sidebar,
    "CELESTIAL MENU",
    11,
    C.Light,
    Enum.Font.GothamBold
)
SideTitle.Position = UDim2.fromOffset(12, 15)
SideTitle.Size = UDim2.new(1, -20, 0, 25)
SideTitle.TextXAlignment = Enum.TextXAlignment.Left

local Content = New("Frame", {
    Size = UDim2.new(1, -177, 1, -95),
    Position = UDim2.fromOffset(167, 88),
    BackgroundColor3 = C.Panel,
    BorderSizePixel = 0
}, Main)

Round(Content, 13)

local Pages = {}
local Tabs = {}

local function CreatePage(name)
    local page = New("ScrollingFrame", {
        Name = name,
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        ScrollBarImageColor3 = C.Purple,
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        Visible = false
    }, Content)

    New("UIPadding", {
        PaddingTop = UDim.new(0, 16),
        PaddingLeft = UDim.new(0, 16),
        PaddingRight = UDim.new(0, 16),
        PaddingBottom = UDim.new(0, 16)
    }, page)

    New("UIListLayout", {
        Padding = UDim.new(0, 10),
        SortOrder = Enum.SortOrder.LayoutOrder
    }, page)

    Pages[name] = page
    return page
end

local function AddLabel(page, text, height, size, color)
    local label = Label(page, text, size, color, Enum.Font.GothamBold)
    label.Size = UDim2.new(1, 0, 0, height)
    label.TextXAlignment = Enum.TextXAlignment.Left
    return label
end

local function AddCard(page, height)
    local card = New("Frame", {
        Size = UDim2.new(1, 0, 0, height),
        BackgroundColor3 = C.Card,
        BorderSizePixel = 0
    }, page)
    Round(card, 12)
    Border(card, Color3.fromRGB(95, 65, 140))
    return card
end

-- PAGES
local Home = CreatePage("Home")
local Features = CreatePage("Features")
local Settings = CreatePage("Settings")
local About = CreatePage("About")

-- HOME
AddLabel(Home, "WELCOME TO CHRISTALL", 32, 19, C.Light)

AddLabel(
    Home,
    "Your Eternal Celestial Experience.",
    24,
    12,
    C.Muted
)

-- WELCOME BANNER
local Banner = AddCard(Home, 150)

local BannerTitle = Label(
    Banner,
    "✦ ETERNAL CELESTIAL ✦",
    20,
    C.Light,
    Enum.Font.GothamBold
)
BannerTitle.Position = UDim2.fromOffset(15, 25)
BannerTitle.Size = UDim2.new(1, -30, 0, 30)

local Welcome = Label(
    Banner,
    "Welcome, " .. Player.DisplayName .. " ♡",
    16,
    C.White,
    Enum.Font.GothamBold
)
Welcome.Position = UDim2.fromOffset(15, 62)
Welcome.Size = UDim2.new(1, -30, 0, 28)

local BannerDesc = Label(
    Banner,
    "The celestial journey begins here.",
    11,
    C.Muted
)
BannerDesc.Position = UDim2.fromOffset(15, 96)
BannerDesc.Size = UDim2.new(1, -30, 0, 25)

local Decoration = Label(
    Banner,
    "☾     ✧     ♡     ✧     ☽",
    16,
    C.Purple
)
Decoration.Position = UDim2.new(0, 0, 1, -25)
Decoration.Size = UDim2.new(1, 0, 0, 20)

-- STATUS
local StatusCard = AddCard(Home, 55)

local StatusText = Label(
    StatusCard,
    "●  CHRISTALL STATUS: READY",
    13,
    C.Green,
    Enum.Font.GothamBold
)
StatusText.Position = UDim2.fromOffset(15, 0)
StatusText.Size = UDim2.new(1, -25, 1, 0)

-- FEATURES
AddLabel(Features, "FEATURE CENTER", 32, 19, C.Light)
AddLabel(
    Features,
    "Your feature collection will appear here.",
    25,
    11,
    C.Muted
)

local function AddToggle(page, title, description)
    local card = AddCard(page, 65)

    local name = Label(
        card, title, 16, C.White,
        Enum.Font.GothamBold
    )
    name.Position = UDim2.fromOffset(12, 7)
    name.Size = UDim2.new(1, -90, 0, 23)
    name.TextXAlignment = Enum.TextXAlignment.Left

    local desc = Label(
        card, description, 10, C.Muted
    )
    desc.Position = UDim2.fromOffset(12, 34)
    desc.Size = UDim2.new(1, -90, 0, 20)
    desc.TextXAlignment = Enum.TextXAlignment.Left

    local toggle = MakeButton(
        card,
        "OFF",
        UDim2.fromOffset(48, 27),
        UDim2.new(1, -60, 0.5, -13),
        C.Panel
    )

    local enabled = false

    toggle.MouseButton1Click:Connect(function()
        enabled = not enabled
        toggle.Text = enabled and "ON" or "OFF"

        Animate(toggle, {
            BackgroundColor3 = enabled and C.Purple or C.Panel
        })
    end)
end

AddToggle(Features, "Feature Slot 01", "Coming soon.")
AddToggle(Features, "Feature Slot 02", "Coming soon.")
AddToggle(Features, "Feature Slot 03", "Coming soon.")

-- SETTINGS
AddLabel(Settings, "INTERFACE SETTINGS", 32, 18, C.Light)
AddToggle(Settings, "Visual Effects", "Interface option.")
AddToggle(Settings, "Animation", "Interface option.")

-- ABOUT
AddLabel(About, "ABOUT CHRISTALL", 32, 19, C.Light)

local AboutCard = AddCard(About, 115)

local AboutText = Label(
    AboutCard,
    "✦ CHRISTALL HUB ✦\n\nBY CHRISTALL\nETERNAL CELESTIAL\n\nVersion 1.0",
    105,
    13,
    Enum.Font.GothamBold
)
AboutText.Position = UDim2.fromOffset(12, 5)
AboutText.Size = UDim2.new(1, -24, 1, -10)

-- TABS
local names = {"Home", "Features", "Settings", "About"}

local function ShowPage(name)
    for pageName, page in pairs(Pages) do
        page.Visible = pageName == name
    end

    for tabName, tab in pairs(Tabs) do
        Animate(tab, {
            BackgroundColor3 =
                tabName == name and C.Purple or C.Card
        })
    end
end

for index, name in ipairs(names) do
    local tab = MakeButton(
        Sidebar,
        name,
        UDim2.new(1, -16, 0, 42),
        UDim2.fromOffset(8, 48 + (index - 1) * 51),
        C.Card
    )

    Tabs[name] = tab

    tab.MouseButton1Click:Connect(function()
        ShowPage(name)
    end)
end

ShowPage("Home")

-- MINIMIZE
local minimized = false

Minimize.MouseButton1Click:Connect(function()
    minimized = not minimized

    Sidebar.Visible = not minimized
    Content.Visible = not minimized

    Main.Size = minimized
        and UDim2.fromOffset(620, 82)
        or UDim2.fromOffset(620, 410)

    Minimize.Text = minimized and "+" or "—"
end)

-- CLOSE
Close.MouseButton1Click:Connect(function()
    GUI:Destroy()
end)

print("✦ CHRISTALL HUB loaded successfully!")
