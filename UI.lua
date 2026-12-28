
-- VORNEX HUB UI
-- Version 1.0

local UI = {}

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local Player = Players.LocalPlayer

function UI.Create(Config)
    local Gui = Instance.new("ScreenGui")
    Gui.Name = "VornexHub"
    Gui.ResetOnSpawn = false

    local Main = Instance.new("Frame")
    Main.Name = "Main"
    Main.Size = UDim2.fromOffset(550, 370)
    Main.Position = UDim2.new(0.5, -275, 0.5, -185)
    Main.BackgroundColor3 = Config.Theme.Background
    Main.BorderSizePixel = 0
    Main.Parent = Gui

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 12)
    Corner.Parent = Main

    local Top = Instance.new("Frame")
    Top.Size = UDim2.new(1, 0, 0, 50)
    Top.BackgroundColor3 = Config.Theme.Secondary
    Top.BorderSizePixel = 0
    Top.Parent = Main

    local Title = Instance.new("TextLabel")
    Title.Size = UDim2.new(1, -60, 1, 0)
    Title.Position = UDim2.fromOffset(15, 0)
    Title.BackgroundTransparency = 1
    Title.Text = Config.Name
    Title.TextColor3 = Config.Theme.Accent
    Title.TextSize = 23
    Title.Font = Enum.Font.GothamBold
    Title.TextXAlignment = Enum.TextXAlignment.Left
    Title.Parent = Top

    local Close = Instance.new("TextButton")
    Close.Size = UDim2.fromOffset(35, 35)
    Close.Position = UDim2.new(1, -43, 0, 7)
    Close.Text = "X"
    Close.TextColor3 = Color3.new(1, 1, 1)
    Close.BackgroundColor3 = Color3.fromRGB(150, 55, 85)
    Close.Parent = Top

    Instance.new("UICorner", Close).CornerRadius = UDim.new(0, 7)

    Close.MouseButton1Click:Connect(function()
        Gui:Destroy()
    end)

    -- Dragging

    local dragging = false
    local dragStart
    local startPosition

    Top.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            startPosition = Main.Position
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local delta = input.Position - dragStart

            Main.Position = UDim2.new(
                startPosition.X.Scale,
                startPosition.X.Offset + delta.X,
                startPosition.Y.Scale,
                startPosition.Y.Offset + delta.Y
            )
        end
    end)

    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)

    local Sidebar = Instance.new("Frame")
    Sidebar.Position = UDim2.fromOffset(10, 60)
    Sidebar.Size = UDim2.fromOffset(125, 300)
    Sidebar.BackgroundColor3 = Config.Theme.Secondary
    Sidebar.Parent = Main

    Instance.new("UICorner", Sidebar).CornerRadius = UDim.new(0, 8)

    local Content = Instance.new("Frame")
    Content.Position = UDim2.fromOffset(145, 60)
    Content.Size = UDim2.fromOffset(395, 300)
    Content.BackgroundColor3 = Config.Theme.Secondary
    Content.Parent = Main

    Instance.new("UICorner", Content).CornerRadius = UDim.new(0, 8)

    local Pages = {}

    local function CreatePage(name)
        local page = Instance.new("Frame")
        page.Size = UDim2.fromScale(1, 1)
        page.BackgroundTransparency = 1
        page.Visible = false
        page.Parent = Content

        Pages[name] = page
        return page
    end

    local function ShowPage(name)
        for pageName, page in pairs(Pages) do
            page.Visible = pageName == name
        end
    end

    local function CreateTab(name, y)
        local button = Instance.new("TextButton")
        button.Size = UDim2.new(1, -16, 0, 38)
        button.Position = UDim2.fromOffset(8, y)
        button.BackgroundColor3 = Config.Theme.Background
        button.Text = name
        button.TextColor3 = Color3.new(1, 1, 1)
        button.Font = Enum.Font.GothamBold
        button.TextSize = 14
        button.Parent = Sidebar

        Instance.new("UICorner", button).CornerRadius = UDim.new(0, 7)

        button.MouseButton1Click:Connect(function()
            ShowPage(name)
        end)
    end

    local MainPage = CreatePage("Main")
    local FarmPage = CreatePage("Farm")
    local SettingsPage = CreatePage("Settings")
    local AboutPage = CreatePage("About")

    CreateTab("Main", 10)
    CreateTab("Farm", 55)
    CreateTab("Settings", 100)
    CreateTab("About", 145)

    local function AddLabel(page, text, y)
        local label = Instance.new("TextLabel")
        label.Size = UDim2.new(1, -20, 0, 35)
        label.Position = UDim2.fromOffset(10, y)
        label.BackgroundTransparency = 1
        label.Text = text
        label.TextColor3 = Color3.new(1, 1, 1)
        label.TextSize = 15
        label.Font = Enum.Font.GothamBold
        label.TextXAlignment = Enum.TextXAlignment.Left
        label.Parent = page
    end

    AddLabel(MainPage, "Welcome to Vornex Hub!", 15)
    AddLabel(MainPage, "Version: " .. Config.Version, 55)

    AddLabel(FarmPage, "Game mechanics for your own game", 15)
    AddLabel(FarmPage, "Configure your own gameplay systems here.", 55)

    AddLabel(SettingsPage, "Interface Settings", 15)
    AddLabel(SettingsPage, "Purple Theme: Enabled", 55)

    AddLabel(AboutPage, "Vornex Hub", 15)
    AddLabel(AboutPage, "Created by: " .. Config.Author, 55)

    ShowPage("Main")

    Gui.Parent = Player:WaitForChild("PlayerGui")

    return Gui
end

return UI
