-- C00LKIDD TEAM HUB | Key System + Intro + Main Menu

local correctKey = "vomagla"
local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
ScreenGui.ResetOnSpawn = false

-- MATRIX BACKGROUND
local MatrixBG = Instance.new("Frame", ScreenGui)
MatrixBG.Size = UDim2.new(1,0,1,0)
MatrixBG.BackgroundColor3 = Color3.fromRGB(0,0,0)
MatrixBG.ZIndex = 1

local MatrixText = Instance.new("TextLabel", MatrixBG)
MatrixText.Size = UDim2.new(1,0,1,0)
MatrixText.BackgroundTransparency = 1
MatrixText.TextColor3 = Color3.fromRGB(0,255,0)
MatrixText.Font = Enum.Font.Code
MatrixText.TextSize = 18
MatrixText.TextWrapped = true
MatrixText.TextYAlignment = Enum.TextYAlignment.Top
MatrixText.ZIndex = 1

local RunService = game:GetService("RunService")

local function randomMatrixLines(lines, charsPerLine)
    local chars = "1010101100101010111010010101110100101010111010001010101010111001010010"
    local output = ""
    for i = 1, lines do
        for j = 1, charsPerLine do
            output = output .. chars:sub(math.random(1,#chars), math.random(1,#chars))
        end
        output = output .. "\n"
    end
    return output
end

RunService.RenderStepped:Connect(function()
    MatrixText.Text = randomMatrixLines(30,80)
end)

-- MUTED OVERLAY
local Overlay = Instance.new("Frame", ScreenGui)
Overlay.Size = UDim2.new(1,0,1,0)
Overlay.BackgroundColor3 = Color3.fromRGB(0,0,0)
Overlay.BackgroundTransparency = 0.35
Overlay.ZIndex = 2

-- KEY SYSTEM FRAME
local KeyMain = Instance.new("Frame", ScreenGui)
KeyMain.Size = UDim2.new(0,420,0,150)
KeyMain.Position = UDim2.new(0.5,-210,0.5,-75)
KeyMain.BackgroundColor3 = Color3.fromRGB(20,0,0)
KeyMain.BorderSizePixel = 0
KeyMain.ZIndex = 3
KeyMain.Active = true
KeyMain.Draggable = true
Instance.new("UICorner", KeyMain).CornerRadius = UDim.new(0,12)

-- TEXTBOX КЛЮЧА
local KeyBox = Instance.new("TextBox", KeyMain)
KeyBox.Size = UDim2.new(0.7,-10,0,40)
KeyBox.Position = UDim2.new(0,5,0,50)
KeyBox.PlaceholderText = "Enter Admin Key"
KeyBox.ClearTextOnFocus = false
KeyBox.TextColor3 = Color3.fromRGB(255,0,0)
KeyBox.BackgroundTransparency = 0.5
KeyBox.Font = Enum.Font.Arcade
KeyBox.TextSize = 22
KeyBox.ZIndex = 4

-- BUTTON SUBMIT
local KeyBtn = Instance.new("TextButton", KeyMain)
KeyBtn.Size = UDim2.new(0.3,-10,0,40)
KeyBtn.Position = UDim2.new(0.7,5,0,50)
KeyBtn.Text = "Submit"
KeyBtn.Font = Enum.Font.Arcade
KeyBtn.TextSize = 22
KeyBtn.TextColor3 = Color3.fromRGB(255,0,0)
KeyBtn.BackgroundColor3 = Color3.fromRGB(60,0,0)
Instance.new("UICorner", KeyBtn).CornerRadius = UDim.new(0,8)
KeyBtn.ZIndex = 4

-- CONFIRM LABEL
local ConfirmLabel = Instance.new("TextLabel", KeyMain)
ConfirmLabel.Size = UDim2.new(1,0,0,30)
ConfirmLabel.Position = UDim2.new(0,0,0,100)
ConfirmLabel.BackgroundTransparency = 1
ConfirmLabel.Text = ""
ConfirmLabel.Font = Enum.Font.Arcade
ConfirmLabel.TextSize = 24
ConfirmLabel.TextColor3 = Color3.fromRGB(255,0,0)
ConfirmLabel.ZIndex = 4

-- FUNCTION: SHOW MAIN MENU
local function ShowMenu()
    local Main = Instance.new("Frame", ScreenGui)
    Main.Size = UDim2.new(0,420,0,280)
    Main.Position = UDim2.new(0.5,-210,0.5,-140)
    Main.BackgroundColor3 = Color3.fromRGB(20,0,0)
    Main.BorderSizePixel = 0
    Main.Active = true
    Main.Draggable = true
    Instance.new("UICorner", Main).CornerRadius = UDim.new(0,12)

    local Title = Instance.new("TextLabel", Main)
    Title.Size = UDim2.new(1,0,0,40)
    Title.Position = UDim2.new(0,0,0,0)
    Title.BackgroundTransparency = 1
    Title.Text = "C00LKIDD TEAM HUB"
    Title.Font = Enum.Font.Arcade
    Title.TextSize = 26
    Title.TextColor3 = Color3.fromRGB(255,0,0)

    -- Tabs & Pages
    local Tabs = Instance.new("Frame", Main)
    Tabs.Size = UDim2.new(0,120,1, -40)
    Tabs.Position = UDim2.new(0,0,0,40)
    Tabs.BackgroundTransparency = 1

    local Pages = Instance.new("Frame", Main)
    Pages.Size = UDim2.new(1,-120,1,-40)
    Pages.Position = UDim2.new(0,120,0,40)
    Pages.BackgroundTransparency = 1

    local function createButton(parent,text,y)
        local b = Instance.new("TextButton")
        b.Size = UDim2.new(1,-10,0,40)
        b.Position = UDim2.new(0,5,0,y)
        b.BackgroundColor3 = Color3.fromRGB(60,0,0)
        b.TextColor3 = Color3.fromRGB(255,0,0)
        b.Font = Enum.Font.Arcade
        b.TextSize = 22
        b.Text = text
        b.Parent = parent
        Instance.new("UICorner", b).CornerRadius = UDim.new(0,8)
        return b
    end

    -- Pages
    local pagePlayer = Instance.new("Frame", Pages)
    pagePlayer.Size = UDim2.new(1,0,1,0)
    pagePlayer.BackgroundTransparency = 1
    pagePlayer.Visible = true

    local pageGame = Instance.new("Frame", Pages)
    pageGame.Size = UDim2.new(1,0,1,0)
    pageGame.BackgroundTransparency = 1
    pageGame.Visible = false

    local tabPlayer = createButton(Tabs,"PLAYER",0)
    local tabGame = createButton(Tabs,"GAME",50)

    tabPlayer.MouseButton1Click:Connect(function()
        pagePlayer.Visible = true
        pageGame.Visible = false
    end)

    tabGame.MouseButton1Click:Connect(function()
        pagePlayer.Visible = false
        pageGame.Visible = true
    end)

    -- GAME BUTTONS
    local autoPianoBtn = createButton(pageGame,"Auto Piano",0)
    autoPianoBtn.MouseButton1Click:Connect(function()
        pcall(function()
            loadstring(game:HttpGet("https://raw.githubusercontent.com/hellohellohell012321/TALENTLESS/main/TALENTLESS"))()
        end)
    end)

    local nftBattleBtn = createButton(pageGame,"NFT Battle",50)
    nftBattleBtn.MouseButton1Click:Connect(function()
        pcall(function()
            loadstring(game:HttpGet("https://rawscripts.net/raw/NFT-Battle-Revenge-Hub-60500"))()
        end)
    end)

    -- PLAYER placeholder
    local playerLabel = Instance.new("TextLabel", pagePlayer)
    playerLabel.Size = UDim2.new(1,0,0,40)
    playerLabel.Position = UDim2.new(0,0,0,0)
    playerLabel.BackgroundTransparency = 1
    playerLabel.Text = "PLAYER FUNCTIONS HERE"
    playerLabel.TextColor3 = Color3.fromRGB(255,0,0)
    playerLabel.Font = Enum.Font.Arcade
    playerLabel.TextSize = 22
end

-- KEY BUTTON CLICK
KeyBtn.MouseButton1Click:Connect(function()
    if KeyBox.Text == correctKey then
        -- Убираем ключ-систему и фон
        Overlay:Destroy()
        MatrixBG:Destroy()
        KeyMain:Destroy()

        -- SHOW INTRO
        local IntroLabel = Instance.new("TextLabel", ScreenGui)
        IntroLabel.Size = UDim2.new(1,0,0,50)
        IntroLabel.Position = UDim2.new(0,0,0.5,-25)
        IntroLabel.BackgroundTransparency = 1
        IntroLabel.Text = "c00lkidd is here"
        IntroLabel.Font = Enum.Font.Arcade
        IntroLabel.TextSize = 36
        IntroLabel.TextColor3 = Color3.fromRGB(255,0,0)
        IntroLabel.ZIndex = 5

        wait(3)
        IntroLabel:Destroy()

        -- SHOW MAIN MENU
        ShowMenu()
    else
        ConfirmLabel.Text = "Invalid Key!"
    end
end)
