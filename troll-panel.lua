-- Troll Panel - Delta Executor
-- Discord: https://discord.gg/wGhjesgn
-- Script completo de trollagem com GUI customizável

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Remover GUI anterior se existir
if playerGui:FindFirstChild("TrollPanel") then
    playerGui.TrollPanel:Destroy()
end

-- Variáveis de estado
local noclipEnabled = false
local speedMultiplier = 1
local jumpMultiplier = 1
local originalSpeed = 16
local originalJump = 50
local noclipConnection = nil
local selectedLanguage = "Português"
local currentColor = Color3.fromRGB(138, 43, 226)
local buttonShape = "Circle" -- Circle, Square, Hexagon

-- Traduções
local translations = {
    ["Português"] = {
        menu = "Menu",
        powers = "Poderes",
        language = "Idioma",
        settings = "Config",
        discord = "📱 Discord dos Criadores",
        copyManually = "📋 Copie o link manualmente e cole no seu navegador!",
        discordLink = "discord.gg/wGhjesgn",
        copyLink = "Copiar Link",
        speed = "⚡ Velocidade",
        jumpPower = "🦘 Força do Pulo",
        noclip = "🚪 Noclip",
        enabled = "✅ ATIVADO",
        disabled = "❌ DESATIVADO",
        selectLanguage = "Selecione o Idioma",
        selectColor = "Escolha a Cor do Tema",
        selectShape = "Forma do Botão Flutuante",
        circle = "Círculo",
        square = "Quadrado",
        hexagon = "Hexágono",
        apply = "Aplicar",
        pink = "Rosa",
        purple = "Roxo",
        blue = "Azul",
        green = "Verde",
        orange = "Laranja",
        red = "Vermelho"
    },
    ["English"] = {
        menu = "Menu",
        powers = "Powers",
        language = "Language",
        settings = "Settings",
        discord = "📱 Creators Discord",
        copyManually = "📋 Copy the link manually and paste it in your browser!",
        discordLink = "discord.gg/wGhjesgn",
        copyLink = "Copy Link",
        speed = "⚡ Speed",
        jumpPower = "🦘 Jump Power",
        noclip = "🚪 Noclip",
        enabled = "✅ ENABLED",
        disabled = "❌ DISABLED",
        selectLanguage = "Select Language",
        selectColor = "Choose Theme Color",
        selectShape = "Floating Button Shape",
        circle = "Circle",
        square = "Square",
        hexagon = "Hexagon",
        apply = "Apply",
        pink = "Pink",
        purple = "Purple",
        blue = "Blue",
        green = "Green",
        orange = "Orange",
        red = "Red"
    },
    ["Español"] = {
        menu = "Menú",
        powers = "Poderes",
        language = "Idioma",
        settings = "Config",
        discord = "📱 Discord de Creadores",
        copyManually = "📋 ¡Copia el enlace manualmente y pégalo en tu navegador!",
        discordLink = "discord.gg/wGhjesgn",
        copyLink = "Copiar Link",
        speed = "⚡ Velocidad",
        jumpPower = "🦘 Fuerza de Salto",
        noclip = "🚪 Noclip",
        enabled = "✅ ACTIVADO",
        disabled = "❌ DESACTIVADO",
        selectLanguage = "Seleccionar Idioma",
        selectColor = "Elegir Color del Tema",
        selectShape = "Forma del Botón Flotante",
        circle = "Círculo",
        square = "Cuadrado",
        hexagon = "Hexágono",
        apply = "Aplicar",
        pink = "Rosa",
        purple = "Morado",
        blue = "Azul",
        green = "Verde",
        orange = "Naranja",
        red = "Rojo"
    }
}

-- Paleta de cores
local colorPalette = {
    {name = "pink", color = Color3.fromRGB(236, 72, 153)},
    {name = "purple", color = Color3.fromRGB(138, 43, 226)},
    {name = "blue", color = Color3.fromRGB(59, 130, 246)},
    {name = "green", color = Color3.fromRGB(34, 197, 94)},
    {name = "orange", color = Color3.fromRGB(249, 115, 22)},
    {name = "red", color = Color3.fromRGB(239, 68, 68)}
}

-- Criar ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "TrollPanel"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.IgnoreGuiInset = true
screenGui.Parent = playerGui

-- Função para mostrar notificação
local function showNotification(message)
    local notif = Instance.new("Frame")
    notif.Size = UDim2.new(0, 400, 0, 80)
    notif.Position = UDim2.new(0.5, -200, 0, -100)
    notif.AnchorPoint = Vector2.new(0.5, 0)
    notif.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
    notif.BorderSizePixel = 0
    notif.Parent = screenGui
    notif.ZIndex = 100
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 12)
    corner.Parent = notif
    
    local stroke = Instance.new("UIStroke")
    stroke.Color = currentColor
    stroke.Thickness = 2
    stroke.Parent = notif
    
    local icon = Instance.new("TextLabel")
    icon.Size = UDim2.new(0, 50, 0, 50)
    icon.Position = UDim2.new(0, 15, 0.5, -25)
    icon.BackgroundTransparency = 1
    icon.Text = "📋"
    icon.TextSize = 32
    icon.Parent = notif
    
    local text = Instance.new("TextLabel")
    text.Size = UDim2.new(1, -80, 1, -20)
    text.Position = UDim2.new(0, 70, 0, 10)
    text.BackgroundTransparency = 1
    text.Text = message
    text.TextColor3 = Color3.fromRGB(255, 255, 255)
    text.TextSize = 14
    text.Font = Enum.Font.GothamBold
    text.TextWrapped = true
    text.TextXAlignment = Enum.TextXAlignment.Left
    text.Parent = notif
    
    notif:TweenPosition(UDim2.new(0.5, -200, 0, 20), Enum.EasingDirection.Out, Enum.EasingStyle.Back, 0.5, true)
    
    task.wait(4)
    notif:TweenPosition(UDim2.new(0.5, -200, 0, -100), Enum.EasingDirection.In, Enum.EasingStyle.Back, 0.3, true)
    task.wait(0.3)
    notif:Destroy()
end

-- Criar botão flutuante
local floatingBtn = Instance.new("ImageButton")
floatingBtn.Name = "FloatingButton"
floatingBtn.Size = UDim2.new(0, 70, 0, 70)
floatingBtn.Position = UDim2.new(0, 20, 0.5, -35)
floatingBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
floatingBtn.BorderSizePixel = 0
floatingBtn.Image = "https://www.roblox.com/headshot-thumbnail/image?userId=" .. player.UserId .. "&width=420&height=420&format=png"
floatingBtn.Parent = screenGui
floatingBtn.ZIndex = 10
floatingBtn.AutoButtonColor = false

local floatingCorner = Instance.new("UICorner")
floatingCorner.CornerRadius = UDim.new(1, 0)
floatingCorner.Name = "Corner"
floatingCorner.Parent = floatingBtn

local floatingStroke = Instance.new("UIStroke")
floatingStroke.Color = currentColor
floatingStroke.Thickness = 3
floatingStroke.Name = "Stroke"
floatingStroke.Parent = floatingBtn

-- Função para atualizar forma do botão
local function updateButtonShape()
    if buttonShape == "Circle" then
        floatingCorner.CornerRadius = UDim.new(1, 0)
    elseif buttonShape == "Square" then
        floatingCorner.CornerRadius = UDim.new(0, 12)
    elseif buttonShape == "Hexagon" then
        floatingCorner.CornerRadius = UDim.new(0, 18)
    end
end

-- Criar painel principal
local mainPanel = Instance.new("Frame")
mainPanel.Name = "MainPanel"
mainPanel.Size = UDim2.new(0, 450, 0, 550)
mainPanel.Position = UDim2.new(0.5, -225, 0.5, -275)
mainPanel.AnchorPoint = Vector2.new(0.5, 0.5)
mainPanel.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
mainPanel.BorderSizePixel = 0
mainPanel.Visible = false
mainPanel.Parent = screenGui
mainPanel.ZIndex = 5

local panelCorner = Instance.new("UICorner")
panelCorner.CornerRadius = UDim.new(0, 16)
panelCorner.Parent = mainPanel

local panelStroke = Instance.new("UIStroke")
panelStroke.Color = currentColor
panelStroke.Thickness = 2
panelStroke.Name = "PanelStroke"
panelStroke.Parent = mainPanel

-- Header
local header = Instance.new("Frame")
header.Name = "Header"
header.Size = UDim2.new(1, 0, 0, 60)
header.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
header.BorderSizePixel = 0
header.Parent = mainPanel

local headerCorner = Instance.new("UICorner")
headerCorner.CornerRadius = UDim.new(0, 16)
headerCorner.Parent = header

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -70, 1, 0)
title.Position = UDim2.new(0, 20, 0, 0)
title.BackgroundTransparency = 1
title.Text = "🎮 TROLL PANEL"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 22
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 45, 0, 45)
closeBtn.Position = UDim2.new(1, -52, 0, 7)
closeBtn.BackgroundColor3 = Color3.fromRGB(220, 53, 69)
closeBtn.Text = "×"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.TextSize = 28
closeBtn.Font = Enum.Font.GothamBold
closeBtn.BorderSizePixel = 0
closeBtn.AutoButtonColor = false
closeBtn.Parent = header

local closeBtnCorner = Instance.new("UICorner")
closeBtnCorner.CornerRadius = UDim.new(0, 10)
closeBtnCorner.Parent = closeBtn

-- Container de abas
local tabContainer = Instance.new("Frame")
tabContainer.Name = "TabContainer"
tabContainer.Size = UDim2.new(1, -20, 0, 50)
tabContainer.Position = UDim2.new(0, 10, 0, 70)
tabContainer.BackgroundTransparency = 1
tabContainer.Parent = mainPanel

-- Criar abas
local function createTab(name, position)
    local tab = Instance.new("TextButton")
    tab.Name = name .. "Tab"
    tab.Size = UDim2.new(0.24, -4, 1, 0)
    tab.Position = position
    tab.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
    tab.Text = name
    tab.TextColor3 = Color3.fromRGB(200, 200, 200)
    tab.TextSize = 15
    tab.Font = Enum.Font.GothamBold
    tab.BorderSizePixel = 0
    tab.AutoButtonColor = false
    tab.Parent = tabContainer
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 10)
    corner.Parent = tab
    
    return tab
end

local menuTab = createTab("Menu", UDim2.new(0, 0, 0, 0))
local powersTab = createTab("Poderes", UDim2.new(0.25, 2, 0, 0))
local langTab = createTab("Idioma", UDim2.new(0.50, 4, 0, 0))
local settingsTab = createTab("Config", UDim2.new(0.75, 6, 0, 0))

-- Container de conteúdo
local contentFrame = Instance.new("Frame")
contentFrame.Name = "ContentFrame"
contentFrame.Size = UDim2.new(1, -20, 1, -140)
contentFrame.Position = UDim2.new(0, 10, 0, 130)
contentFrame.BackgroundTransparency = 1
contentFrame.Parent = mainPanel

-- === ABA MENU ===
local menuContent = Instance.new("Frame")
menuContent.Name = "MenuContent"
menuContent.Size = UDim2.new(1, 0, 1, 0)
menuContent.BackgroundTransparency = 1
menuContent.Visible = true
menuContent.Parent = contentFrame

local avatar = Instance.new("ImageLabel")
avatar.Size = UDim2.new(0, 100, 0, 100)
avatar.Position = UDim2.new(0.5, -50, 0, 10)
avatar.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
avatar.Image = "https://www.roblox.com/headshot-thumbnail/image?userId=" .. player.UserId .. "&width=420&height=420&format=png"
avatar.BorderSizePixel = 0
avatar.Parent = menuContent

local avatarCorner = Instance.new("UICorner")
avatarCorner.CornerRadius = UDim.new(1, 0)
avatarCorner.Parent = avatar

local avatarStroke = Instance.new("UIStroke")
avatarStroke.Color = currentColor
avatarStroke.Thickness = 3
avatarStroke.Name = "AvatarStroke"
avatarStroke.Parent = avatar

local playerName = Instance.new("TextLabel")
playerName.Size = UDim2.new(1, -20, 0, 35)
playerName.Position = UDim2.new(0, 10, 0, 125)
playerName.BackgroundTransparency = 1
playerName.Text = player.Name
playerName.TextColor3 = Color3.fromRGB(255, 255, 255)
playerName.TextSize = 20
playerName.Font = Enum.Font.GothamBold
playerName.Parent = menuContent

local discordFrame = Instance.new("Frame")
discordFrame.Name = "DiscordFrame"
discordFrame.Size = UDim2.new(1, -30, 0, 140)
discordFrame.Position = UDim2.new(0, 15, 0, 180)
discordFrame.BackgroundColor3 = Color3.fromRGB(88, 101, 242)
discordFrame.BorderSizePixel = 0
discordFrame.Parent = menuContent

local discordCorner = Instance.new("UICorner")
discordCorner.CornerRadius = UDim.new(0, 14)
discordCorner.Parent = discordFrame

local discordIcon = Instance.new("TextLabel")
discordIcon.Size = UDim2.new(1, 0, 0, 40)
discordIcon.Position = UDim2.new(0, 0, 0, 10)
discordIcon.BackgroundTransparency = 1
discordIcon.Text = "📱"
discordIcon.TextSize = 32
discordIcon.Parent = discordFrame

local discordTitle = Instance.new("TextLabel")
discordTitle.Name = "DiscordTitle"
discordTitle.Size = UDim2.new(1, -20, 0, 25)
discordTitle.Position = UDim2.new(0, 10, 0, 50)
discordTitle.BackgroundTransparency = 1
discordTitle.Text = "Discord dos Criadores"
discordTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
discordTitle.TextSize = 16
discordTitle.Font = Enum.Font.GothamBold
discordTitle.Parent = discordFrame

local discordLink = Instance.new("TextLabel")
discordLink.Name = "DiscordLink"
discordLink.Size = UDim2.new(1, -20, 0, 20)
discordLink.Position = UDim2.new(0, 10, 0, 75)
discordLink.BackgroundTransparency = 1
discordLink.Text = "discord.gg/wGhjesgn"
discordLink.TextColor3 = Color3.fromRGB(220, 220, 220)
discordLink.TextSize = 14
discordLink.Font = Enum.Font.Gotham
discordLink.Parent = discordFrame

local copyBtn = Instance.new("TextButton")
copyBtn.Name = "CopyBtn"
copyBtn.Size = UDim2.new(1, -20, 0, 35)
copyBtn.Position = UDim2.new(0, 10, 1, -45)
copyBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
copyBtn.TextColor3 = Color3.fromRGB(88, 101, 242)
copyBtn.TextSize = 14
copyBtn.Font = Enum.Font.GothamBold
copyBtn.BorderSizePixel = 0
copyBtn.AutoButtonColor = false
copyBtn.Parent = discordFrame

local copyCorner = Instance.new("UICorner")
copyCorner.CornerRadius = UDim.new(0, 8)
copyCorner.Parent = copyBtn

-- === ABA PODERES ===
local powersContent = Instance.new("Frame")
powersContent.Name = "PowersContent"
powersContent.Size = UDim2.new(1, 0, 1, 0)
powersContent.BackgroundTransparency = 1
powersContent.Visible = false
powersContent.Parent = contentFrame

-- Speed
local speedLabel = Instance.new("TextLabel")
speedLabel.Name = "SpeedLabel"
speedLabel.Size = UDim2.new(1, 0, 0, 30)
speedLabel.Position = UDim2.new(0, 0, 0, 10)
speedLabel.BackgroundTransparency = 1
speedLabel.Text = "⚡ Velocidade"
speedLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
speedLabel.TextSize = 18
speedLabel.Font = Enum.Font.GothamBold
speedLabel.TextXAlignment = Enum.TextXAlignment.Left
speedLabel.Parent = powersContent

local speedValue = Instance.new("TextLabel")
speedValue.Name = "SpeedValue"
speedValue.Size = UDim2.new(1, 0, 0, 25)
speedValue.Position = UDim2.new(0, 0, 0, 40)
speedValue.BackgroundTransparency = 1
speedValue.Text = "1x"
speedValue.TextColor3 = currentColor
speedValue.TextSize = 20
speedValue.Font = Enum.Font.GothamBold
speedValue.TextXAlignment = Enum.TextXAlignment.Left
speedValue.Parent = powersContent

local speedButtons = Instance.new("Frame")
speedButtons.Size = UDim2.new(1, 0, 0, 40)
speedButtons.Position = UDim2.new(0, 0, 0, 70)
speedButtons.BackgroundTransparency = 1
speedButtons.Parent = powersContent

for i = 1, 5 do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.18, -4, 1, 0)
    btn.Position = UDim2.new((i-1) * 0.2, 2, 0, 0)
    btn.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
    btn.Text = i .. "x"
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextSize = 16
    btn.Font = Enum.Font.GothamBold
    btn.BorderSizePixel = 0
    btn.AutoButtonColor = false
    btn.Parent = speedButtons
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = btn
    
    btn.MouseButton1Click:Connect(function()
        speedMultiplier = i
        speedValue.Text = i .. "x"
        local char = player.Character
        if char and char:FindFirstChild("Humanoid") then
            char.Humanoid.WalkSpeed = originalSpeed * speedMultiplier
        end
    end)
end

-- JumpPower
local jumpLabel = Instance.new("TextLabel")
jumpLabel.Name = "JumpLabel"
jumpLabel.Size = UDim2.new(1, 0, 0, 30)
jumpLabel.Position = UDim2.new(0, 0, 0, 125)
jumpLabel.BackgroundTransparency = 1
jumpLabel.Text = "🦘 Força do Pulo"
jumpLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
jumpLabel.TextSize = 18
jumpLabel.Font = Enum.Font.GothamBold
jumpLabel.TextXAlignment = Enum.TextXAlignment.Left
jumpLabel.Parent = powersContent

local jumpValue = Instance.new("TextLabel")
jumpValue.Name = "JumpValue"
jumpValue.Size = UDim2.new(1, 0, 0, 25)
jumpValue.Position = UDim2.new(0, 0, 0, 155)
jumpValue.BackgroundTransparency = 1
jumpValue.Text = "1x"
jumpValue.TextColor3 = currentColor
jumpValue.TextSize = 20
jumpValue.Font = Enum.Font.GothamBold
jumpValue.TextXAlignment = Enum.TextXAlignment.Left
jumpValue.Parent = powersContent

local jumpButtons = Instance.new("Frame")
jumpButtons.Size = UDim2.new(1, 0, 0, 40)
jumpButtons.Position = UDim2.new(0, 0, 0, 185)
jumpButtons.BackgroundTransparency = 1
jumpButtons.Parent = powersContent

for i = 1, 5 do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.18, -4, 1, 0)
    btn.Position = UDim2.new((i-1) * 0.2, 2, 0, 0)
    btn.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
    btn.Text = i .. "x"
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextSize = 16
    btn.Font = Enum.Font.GothamBold
    btn.BorderSizePixel = 0
    btn.AutoButtonColor = false
    btn.Parent = jumpButtons
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = btn
    
    btn.MouseButton1Click:Connect(function()
        jumpMultiplier = i
        jumpValue.Text = i .. "x"
        local char = player.Character
        if char and char:FindFirstChild("Humanoid") then
            char.Humanoid.JumpPower = originalJump * jumpMultiplier
        end
    end)
end

-- Noclip
local noclipLabel = Instance.new("TextLabel")
noclipLabel.Name = "NoclipLabel"
noclipLabel.Size = UDim2.new(1, 0, 0, 30)
noclipLabel.Position = UDim2.new(0, 0, 0, 240)
noclipLabel.BackgroundTransparency = 1
noclipLabel.Text = "🚪 Noclip"
noclipLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
noclipLabel.TextSize = 18
noclipLabel.Font = Enum.Font.GothamBold
noclipLabel.TextXAlignment = Enum.TextXAlignment.Left
noclipLabel.Parent = powersContent

local noclipToggle = Instance.new("TextButton")
noclipToggle.Name = "NoclipToggle"
noclipToggle.Size = UDim2.new(1, 0, 0, 55)
noclipToggle.Position = UDim2.new(0, 0, 0, 275)
noclipToggle.BackgroundColor3 = Color3.fromRGB(220, 53, 69)
noclipToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
noclipToggle.TextSize = 16
noclipToggle.Font = Enum.Font.GothamBold
noclipToggle.BorderSizePixel = 0
noclipToggle.AutoButtonColor = false
noclipToggle.Parent = powersContent

local noclipCorner = Instance.new("UICorner")
noclipCorner.CornerRadius = UDim.new(0, 12)
noclipCorner.Parent = noclipToggle

-- === ABA IDIOMA ===
local langContent = Instance.new("Frame")
langContent.Name = "LangContent"
langContent.Size = UDim2.new(1, 0, 1, 0)
langContent.BackgroundTransparency = 1
langContent.Visible = false
langContent.Parent = contentFrame

local langTitle = Instance.new("TextLabel")
langTitle.Name = "LangTitle"
langTitle.Size = UDim2.new(1, 0, 0, 40)
langTitle.Position = UDim2.new(0, 0, 0, 10)
langTitle.BackgroundTransparency = 1
langTitle.Text = "Selecione o Idioma"
langTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
langTitle.TextSize = 20
langTitle.Font = Enum.Font.GothamBold
langTitle.Parent = langContent

local languages = {
    {name = "Português", flag = "🇧🇷"},
    {name = "English", flag = "🇺🇸"},
    {name = "Español", flag = "🇪🇸"}
}

for i, lang in ipairs(languages) do
    local langBtn = Instance.new("TextButton")
    langBtn.Size = UDim2.new(1, 0, 0, 70)
    langBtn.Position = UDim2.new(0, 0, 0, 50 + (i-1) * 80)
    langBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
    langBtn.Text = ""
    langBtn.BorderSizePixel = 0
    langBtn.AutoButtonColor = false
    langBtn.Parent = langContent
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 12)
    corner.Parent = langBtn
    
    local flag = Instance.new("TextLabel")
    flag.Size = UDim2.new(0, 50, 0, 50)
    flag.Position = UDim2.new(0, 15, 0.5, -25)
    flag.BackgroundTransparency = 1
    flag.Text = lang.flag
    flag.TextSize = 32
    flag.Parent = langBtn
    
    local name = Instance.new("TextLabel")
    name.Size = UDim2.new(1, -80, 1, 0)
    name.Position = UDim2.new(0, 75, 0, 0)
    name.BackgroundTransparency = 1
    name.Text = lang.name
    name.TextColor3 = Color3.fromRGB(255, 255, 255)
    name.TextSize = 18
    name.Font = Enum.Font.GothamBold
    name.TextXAlignment = Enum.TextXAlignment.Left
    name.Parent = langBtn
    
    langBtn.MouseButton1Click:Connect(function()
        selectedLanguage = lang.name
        updateLanguage()
    end)
end

-- === ABA CONFIGURAÇÕES ===
local settingsContent = Instance.new("Frame")
settingsContent.Name = "SettingsContent"
settingsContent.Size = UDim2.new(1, 0, 1, 0)
settingsContent.BackgroundTransparency = 1
settingsContent.Visible = false
settingsContent.Parent = contentFrame

local colorTitle = Instance.new("TextLabel")
colorTitle.Name = "ColorTitle"
colorTitle.Size = UDim2.new(1, 0, 0, 35)
colorTitle.Position = UDim2.new(0, 0, 0, 10)
colorTitle.BackgroundTransparency = 1
colorTitle.Text = "Escolha a Cor do Tema"
colorTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
colorTitle.TextSize = 18
colorTitle.Font = Enum.Font.GothamBold
colorTitle.TextXAlignment = Enum.TextXAlignment.Left
colorTitle.Parent = settingsContent

local colorContainer = Instance.new("Frame")
colorContainer.Size = UDim2.new(1, 0, 0, 100)
colorContainer.Position = UDim2.new(0, 0, 0, 50)
colorContainer.BackgroundTransparency = 1
colorContainer.Parent = settingsContent

for i, colorData in ipairs(colorPalette) do
    local row = math.floor((i-1) / 3)
    local col = (i-1) % 3
    
    local colorBtn = Instance.new("TextButton")
    colorBtn.Size = UDim2.new(0.31, -4, 0, 45)
    colorBtn.Position = UDim2.new(col * 0.33, 2, row * 0.52, 0)
    colorBtn.BackgroundColor3 = colorData.color
    colorBtn.Text = ""
    colorBtn.BorderSizePixel = 0
    colorBtn.AutoButtonColor = false
    colorBtn.Parent = colorContainer
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 10)
    corner.Parent = colorBtn
    
    local colorName = Instance.new("TextLabel")
    colorName.Size = UDim2.new(1, 0, 1, 0)
    colorName.BackgroundTransparency = 1
    colorName.TextColor3 = Color3.fromRGB(255, 255, 255)
    colorName.TextSize = 14
    colorName.Font = Enum.Font.GothamBold
    colorName.Parent = colorBtn
    
    colorBtn.MouseButton1Click:Connect(function()
        currentColor = colorData.color
        floatingStroke.Color = currentColor
        panelStroke.Color = currentColor
        avatarStroke.Color = currentColor
        speedValue.TextColor3 = currentColor
        jumpValue.TextColor3 = currentColor
        updateLanguage()
    end)
end

local shapeTitle = Instance.new("TextLabel")
shapeTitle.Name = "ShapeTitle"
shapeTitle.Size = UDim2.new(1, 0, 0, 35)
shapeTitle.Position = UDim2.new(0, 0, 0, 160)
shapeTitle.BackgroundTransparency = 1
shapeTitle.Text = "Forma do Botão Flutuante"
shapeTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
shapeTitle.TextSize = 18
shapeTitle.Font = Enum.Font.GothamBold
shapeTitle.TextXAlignment = Enum.TextXAlignment.Left
shapeTitle.Parent = settingsContent

local shapes = {
    {name = "Circle", icon = "⭕", shape = "Circle"},
    {name = "Square", icon = "⬜", shape = "Square"},
    {name = "Hexagon", icon = "⬡", shape = "Hexagon"}
}

for i, shapeData in ipairs(shapes) do
    local shapeBtn = Instance.new("TextButton")
    shapeBtn.Size = UDim2.new(0.31, -4, 0, 65)
    shapeBtn.Position = UDim2.new((i-1) * 0.33, 2, 0, 200)
    shapeBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
    shapeBtn.Text = ""
    shapeBtn.BorderSizePixel = 0
    shapeBtn.AutoButtonColor = false
    shapeBtn.Parent = settingsContent
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 12)
    corner.Parent = shapeBtn
    
    local icon = Instance.new("TextLabel")
    icon.Size = UDim2.new(1, 0, 0, 35)
    icon.Position = UDim2.new(0, 0, 0, 5)
    icon.BackgroundTransparency = 1
    icon.Text = shapeData.icon
    icon.TextSize = 24
    icon.Parent = shapeBtn
    
    local name = Instance.new("TextLabel")
    name.Size = UDim2.new(1, 0, 0, 20)
    name.Position = UDim2.new(0, 0, 1, -25)
    name.BackgroundTransparency = 1
    name.TextColor3 = Color3.fromRGB(200, 200, 200)
    name.TextSize = 12
    name.Font = Enum.Font.GothamBold
    name.Parent = shapeBtn
    
    shapeBtn.MouseButton1Click:Connect(function()
        buttonShape = shapeData.shape
        updateButtonShape()
    end)
end

local applyBtn = Instance.new("TextButton")
applyBtn.Name = "ApplyBtn"
applyBtn.Size = UDim2.new(1, 0, 0, 50)
applyBtn.Position = UDim2.new(0, 0, 1, -60)
applyBtn.BackgroundColor3 = currentColor
applyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
applyBtn.TextSize = 16
applyBtn.Font = Enum.Font.GothamBold
applyBtn.BorderSizePixel = 0
applyBtn.AutoButtonColor = false
applyBtn.Parent = settingsContent

local applyCorner = Instance.new("UICorner")
applyCorner.CornerRadius = UDim.new(0, 12)
applyCorner.Parent = applyBtn

-- Função para atualizar idioma
function updateLanguage()
    local texts = translations[selectedLanguage]
    
    menuTab.Text = texts.menu
    powersTab.Text = texts.powers
    langTab.Text = texts.language
    settingsTab.Text = texts.settings
    
    discordTitle.Text = texts.discord
    discordLink.Text = texts.discordLink
    copyBtn.Text = texts.copyLink
    
    speedLabel.Text = texts.speed
    jumpLabel.Text = texts.jumpPower
    noclipLabel.Text = texts.noclip
    
    if noclipEnabled then
        noclipToggle.Text = texts.enabled
    else
        noclipToggle.Text = texts.disabled
    end
    
    langTitle.Text = texts.selectLanguage
    colorTitle.Text = texts.selectColor
    shapeTitle.Text = texts.selectShape
    applyBtn.Text = texts.apply
    
    -- Atualizar nomes das cores
    local colorNames = {texts.pink, texts.purple, texts.blue, texts.green, texts.orange, texts.red}
    for i, child in ipairs(colorContainer:GetChildren()) do
        if child:IsA("TextButton") and child:FindFirstChild("TextLabel") then
            child.TextLabel.Text = colorNames[i]
        end
    end
    
    -- Atualizar nomes das formas
    local shapeNames = {texts.circle, texts.square, texts.hexagon}
    local shapeIndex = 1
    for _, child in ipairs(settingsContent:GetChildren()) do
        if child:IsA("TextButton") and child.Position.Y.Offset == 200 then
            local nameLabel = child:FindFirstChild("TextLabel")
            if nameLabel and nameLabel.Position.Y.Scale == 1 then
                nameLabel.Text = shapeNames[shapeIndex]
                shapeIndex = shapeIndex + 1
            end
        end
    end
end

-- Função para alternar abas
local function switchTab(tabName)
    menuContent.Visible = (tabName == "Menu")
    powersContent.Visible = (tabName == "Powers")
    langContent.Visible = (tabName == "Language")
    settingsContent.Visible = (tabName == "Settings")
    
    menuTab.BackgroundColor3 = (tabName == "Menu") and currentColor or Color3.fromRGB(35, 35, 40)
    powersTab.BackgroundColor3 = (tabName == "Powers") and currentColor or Color3.fromRGB(35, 35, 40)
    langTab.BackgroundColor3 = (tabName == "Language") and currentColor or Color3.fromRGB(35, 35, 40)
    settingsTab.BackgroundColor3 = (tabName == "Settings") and currentColor or Color3.fromRGB(35, 35, 40)
    
    menuTab.TextColor3 = (tabName == "Menu") and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(200, 200, 200)
    powersTab.TextColor3 = (tabName == "Powers") and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(200, 200, 200)
    langTab.TextColor3 = (tabName == "Language") and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(200, 200, 200)
    settingsTab.TextColor3 = (tabName == "Settings") and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(200, 200, 200)
end

-- Eventos das abas
menuTab.MouseButton1Click:Connect(function() switchTab("Menu") end)
powersTab.MouseButton1Click:Connect(function() switchTab("Powers") end)
langTab.MouseButton1Click:Connect(function() switchTab("Language") end)
settingsTab.MouseButton1Click:Connect(function() switchTab("Settings") end)

-- Evento do botão flutuante
floatingBtn.MouseButton1Click:Connect(function()
    mainPanel.Visible = not mainPanel.Visible
    if mainPanel.Visible then
        mainPanel:TweenSize(UDim2.new(0, 450, 0, 550), Enum.EasingDirection.Out, Enum.EasingStyle.Back, 0.3, true)
    end
end)

-- Evento do botão fechar
closeBtn.MouseButton1Click:Connect(function()
    mainPanel:TweenSize(UDim2.new(0, 0, 0, 0), Enum.EasingDirection.In, Enum.EasingStyle.Back, 0.3, true)
    task.wait(0.3)
    mainPanel.Visible = false
    mainPanel.Size = UDim2.new(0, 450, 0, 550)
end)

-- Evento do botão copiar Discord
copyBtn.MouseButton1Click:Connect(function()
    local texts = translations[selectedLanguage]
    showNotification(texts.copyManually)
end)

-- Função Noclip
local function toggleNoclip()
    noclipEnabled = not noclipEnabled
    local texts = translations[selectedLanguage]
    
    if noclipEnabled then
        noclipToggle.BackgroundColor3 = Color3.fromRGB(34, 197, 94)
        noclipToggle.Text = texts.enabled
        
        noclipConnection = RunService.Stepped:Connect(function()
            local char = player.Character
            if char then
                for _, part in pairs(char:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                    end
                end
            end
        end)
    else
        noclipToggle.BackgroundColor3 = Color3.fromRGB(220, 53, 69)
        noclipToggle.Text = texts.disabled
        
        if noclipConnection then
            noclipConnection:Disconnect()
            noclipConnection = nil
        end
        
        local char = player.Character
        if char then
            for _, part in pairs(char:GetDescendants()) do
                if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                    part.CanCollide = true
                end
            end
        end
    end
end

noclipToggle.MouseButton1Click:Connect(toggleNoclip)

-- Evento do botão aplicar (settings)
applyBtn.MouseButton1Click:Connect(function()
    applyBtn.BackgroundColor3 = currentColor
    local texts = translations[selectedLanguage]
    showNotification("✅ " .. (selectedLanguage == "Português" and "Configurações aplicadas!" or selectedLanguage == "English" and "Settings applied!" or "¡Configuración aplicada!"))
end)

-- Atualizar velocidade ao spawnar
player.CharacterAdded:Connect(function(char)
    local humanoid = char:WaitForChild("Humanoid")
    if humanoid then
        originalSpeed = humanoid.WalkSpeed
        originalJump = humanoid.JumpPower
        humanoid.WalkSpeed = originalSpeed * speedMultiplier
        humanoid.JumpPower = originalJump * jumpMultiplier
    end
end)

-- Inicializar com o personagem atual
if player.Character and player.Character:FindFirstChild("Humanoid") then
    local humanoid = player.Character.Humanoid
    originalSpeed = humanoid.WalkSpeed
    originalJump = humanoid.JumpPower
end

-- Atualizar idioma inicial
updateLanguage()

-- Animação de entrada do botão flutuante
floatingBtn.Size = UDim2.new(0, 0, 0, 0)
floatingBtn:TweenSize(UDim2.new(0, 70, 0, 70), Enum.EasingDirection.Out, Enum.EasingStyle.Back, 0.5, true)

-- Efeito hover nos botões
local function addHoverEffect(button)
    button.MouseEnter:Connect(function()
        TweenService:Create(button, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(
            math.min(button.BackgroundColor3.R * 255 + 20, 255) / 255,
            math.min(button.BackgroundColor3.G * 255 + 20, 255) / 255,
            math.min(button.BackgroundColor3.B * 255 + 20, 255) / 255
        )}):Play()
    end)
    
    button.MouseLeave:Connect(function()
        TweenService:Create(button, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(
            math.max(button.BackgroundColor3.R * 255 - 20, 0) / 255,
            math.max(button.BackgroundColor3.G * 255 - 20, 0) / 255,
            math.max(button.BackgroundColor3.B * 255 - 20, 0) / 255
        )}):Play()
    end)
end

-- Aplicar efeito hover
addHoverEffect(closeBtn)
addHoverEffect(copyBtn)
addHoverEffect(noclipToggle)
addHoverEffect(applyBtn)

for _, child in pairs(speedButtons:GetChildren()) do
    if child:IsA("TextButton") then
        addHoverEffect(child)
    end
end

for _, child in pairs(jumpButtons:GetChildren()) do
    if child:IsA("TextButton") then
        addHoverEffect(child)
    end
end

-- Mensagem de carregamento
print("✅ Troll Panel carregado com sucesso!")
print("📱 Discord: discord.gg/wGhjesgn")
print("🎮 Clique no botão flutuante para abrir o painel!")

-- Notificação de boas-vindas
task.wait(1)
showNotification("🎮 Troll Panel carregado! Clique no botão flutuante para começar.")
