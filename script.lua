-- [[ PRISON SYSTEM V8 - ULTIMATE PRO WITH ENDINGS ]] --
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Players = game.Players
local LocalPlayer = Players.LocalPlayer

-- // CONFIGURAÇÕES DE TEMA // --
local Theme = {
    Background = Color3.fromRGB(20, 20, 20),
    Secondary = Color3.fromRGB(30, 30, 30),
    Accent = Color3.fromRGB(0, 120, 215),
    Text = Color3.fromRGB(245, 245, 245),
    Stroke = Color3.fromRGB(50, 50, 50),
    Danger = Color3.fromRGB(200, 60, 60),
    Success = Color3.fromRGB(60, 200, 60),
    Warning = Color3.fromRGB(255, 200, 50)
}

-- // ESTADOS // --
local Flags = {
    Noclip = false,
    MouseUnlocked = false,
    SpeedValue = 16,
    AntiRagdoll = false,
    ShowBatteries = false,
    AutoPullItems = false,
    CurrentTab = "Prison"
}

-- // UI PRINCIPAL // --
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "PrisonUltimate_UI"
ScreenGui.Parent = game.CoreGui
ScreenGui.ResetOnSpawn = false

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 450, 0, 520)
MainFrame.Position = UDim2.new(0.5, -225, 0.5, -260)
MainFrame.BackgroundColor3 = Theme.Background
MainFrame.BorderSizePixel = 0
MainFrame.Parent = ScreenGui
MainFrame.Active = true
MainFrame.Draggable = true

Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 10)
local MainStroke = Instance.new("UIStroke", MainFrame)
MainStroke.Color = Theme.Stroke
MainStroke.Thickness = 2

-- // BARRA DE TÍTULO // --
local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 45)
TitleBar.BackgroundColor3 = Theme.Secondary
TitleBar.Parent = MainFrame
Instance.new("UICorner", TitleBar).CornerRadius = UDim.new(0, 10)

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Text = "  PRISON SYSTEM | ULTIMATE V8"
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextColor3 = Theme.Text
TitleLabel.TextSize = 14
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Size = UDim2.new(1, 0, 1, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Parent = TitleBar

-- Botão Fechar
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 30, 0, 25)
CloseBtn.Position = UDim2.new(1, -40, 0.5, -12)
CloseBtn.BackgroundColor3 = Theme.Danger
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.new(1,1,1)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Parent = TitleBar
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 5)
CloseBtn.MouseButton1Click:Connect(function() ScreenGui:Destroy() end)

-- // SISTEMA DE ABAS // --
local TabContainer = Instance.new("Frame")
TabContainer.Size = UDim2.new(1, -20, 0, 35)
TabContainer.Position = UDim2.new(0, 10, 0, 50)
TabContainer.BackgroundColor3 = Theme.Secondary
TabContainer.Parent = MainFrame
Instance.new("UICorner", TabContainer).CornerRadius = UDim.new(0, 6)

local TabList = Instance.new("UIListLayout", TabContainer)
TabList.FillDirection = Enum.FillDirection.Horizontal
TabList.Padding = UDim.new(0, 5)

local Tabs = {}
local TabContents = {}

local function CreateTab(name, icon)
    local TabBtn = Instance.new("TextButton")
    TabBtn.Size = UDim2.new(0.5, -2.5, 1, 0)
    TabBtn.BackgroundColor3 = name == "Prison" and Theme.Accent or Color3.fromRGB(45, 45, 55)
    TabBtn.Text = "  " .. (icon or "") .. " " .. name
    TabBtn.Font = Enum.Font.GothamBold
    TabBtn.TextColor3 = Color3.new(1,1,1)
    TabBtn.TextSize = 12
    TabBtn.Parent = TabContainer
    Instance.new("UICorner", TabBtn).CornerRadius = UDim.new(0, 4)
    
    local Content = Instance.new("ScrollingFrame")
    Content.Name = name .. "Content"
    Content.Size = UDim2.new(1, -20, 1, -105)
    Content.Position = UDim2.new(0, 10, 0, 90)
    Content.BackgroundTransparency = 1
    Content.ScrollBarThickness = 2
    Content.ScrollBarImageColor3 = Theme.Accent
    Content.Parent = MainFrame
    Content.Visible = name == "Prison"
    
    local UIList = Instance.new("UIListLayout", Content)
    UIList.Padding = UDim.new(0, 8)
    
    Tabs[name] = TabBtn
    TabContents[name] = Content
    
    TabBtn.MouseButton1Click:Connect(function()
        Flags.CurrentTab = name
        for tabName, btn in pairs(Tabs) do
            btn.BackgroundColor3 = tabName == name and Theme.Accent or Color3.fromRGB(45, 45, 55)
            TabContents[tabName].Visible = tabName == name
        end
    end)
    
    return Content
end

-- Criar Abas
local PrisonTab = CreateTab("PRISON", "🔒")
local EndingTab = CreateTab("FINAL 1 & 2", "🔋")

-- // FUNÇÕES DE CRIAÇÃO DE ELEMENTOS // --

-- Toggle (Checkboxes)
local function CreateToggle(parent, name, callback, defaultState)
    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(1, 0, 0, 40)
    Frame.BackgroundColor3 = Theme.Secondary
    Frame.Parent = parent
    Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 6)
    
    local Label = Instance.new("TextLabel")
    Label.Text = "  " .. name
    Label.Font = Enum.Font.Gotham
    Label.TextColor3 = Theme.Text
    Label.TextSize = 13
    Label.Size = UDim2.new(1, -60, 1, 0)
    Label.BackgroundTransparency = 1
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = Frame
    
    local Box = Instance.new("TextButton")
    Box.Size = UDim2.new(0, 36, 0, 18)
    Box.Position = UDim2.new(1, -45, 0.5, -9)
    Box.BackgroundColor3 = defaultState and Theme.Accent or Color3.fromRGB(60, 60, 60)
    Box.Text = ""
    Box.Parent = Frame
    Instance.new("UICorner", Box).CornerRadius = UDim.new(1, 0)
    
    local Dot = Instance.new("Frame")
    Dot.Size = UDim2.new(0, 14, 0, 14)
    Dot.Position = UDim2.new(defaultState and 1 or 0, defaultState and -16 or 2, 0.5, -7)
    Dot.BackgroundColor3 = Color3.new(1,1,1)
    Dot.Parent = Box
    Instance.new("UICorner", Dot).CornerRadius = UDim.new(1, 0)
    
    local active = defaultState or false
    Box.MouseButton1Click:Connect(function()
        active = not active
        TweenService:Create(Box, TweenInfo.new(0.2), {BackgroundColor3 = active and Theme.Accent or Color3.fromRGB(60, 60, 60)}):Play()
        TweenService:Create(Dot, TweenInfo.new(0.2), {Position = active and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 2, 0.5, -7)}):Play()
        callback(active)
    end)
    
    return Frame
end

-- Slider (Para Velocidade)
local function CreateSlider(parent, name, min, max, callback, defaultVal)
    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(1, 0, 0, 50)
    Frame.BackgroundColor3 = Theme.Secondary
    Frame.Parent = parent
    Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 6)
    
    local Lbl = Instance.new("TextLabel")
    Lbl.Text = "  " .. name .. ": " .. (defaultVal or min)
    Lbl.Size = UDim2.new(1, 0, 0, 20)
    Lbl.BackgroundTransparency = 1
    Lbl.TextColor3 = Theme.Text
    Lbl.Font = Enum.Font.Gotham
    Lbl.TextSize = 12
    Lbl.TextXAlignment = Enum.TextXAlignment.Left
    Lbl.Parent = Frame
    
    local Bar = Instance.new("TextButton")
    Bar.Size = UDim2.new(1, -20, 0, 4)
    Bar.Position = UDim2.new(0, 10, 0.7, 0)
    Bar.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    Bar.Text = ""
    Bar.AutoButtonColor = false
    Bar.Parent = Frame
    
    local Fill = Instance.new("Frame")
    local defaultPos = (defaultVal and (defaultVal - min) / (max - min) or 0)
    Fill.Size = UDim2.new(defaultPos, 0, 1, 0)
    Fill.BackgroundColor3 = Theme.Accent
    Fill.Parent = Bar
    
    local dragging = false
    local function Update()
        local input = UserInputService:GetMouseLocation().X
        local pos = math.clamp((input - Bar.AbsolutePosition.X) / Bar.AbsoluteSize.X, 0, 1)
        local val = math.floor(min + (max - min) * pos)
        Fill.Size = UDim2.new(pos, 0, 1, 0)
        Lbl.Text = "  " .. name .. ": " .. val
        callback(val)
    end
    
    Bar.MouseButton1Down:Connect(function() dragging = true end)
    UserInputService.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end end)
    RunService.RenderStepped:Connect(function() if dragging then Update() end end)
    
    return Frame
end

-- Botão de Ação
local function CreateButton(parent, name, callback, color)
    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(1, 0, 0, 40)
    Btn.BackgroundColor3 = color or Theme.Accent
    Btn.Text = name
    Btn.Font = Enum.Font.GothamBold
    Btn.TextColor3 = Color3.new(1,1,1)
    Btn.TextSize = 13
    Btn.Parent = parent
    Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 6)
    
    Btn.MouseButton1Click:Connect(callback)
    
    -- Efeito hover
    Btn.MouseEnter:Connect(function()
        TweenService:Create(Btn, TweenInfo.new(0.2), {BackgroundColor3 = color and color:Lerp(Color3.new(1,1,1), 0.2) or Theme.Accent:Lerp(Color3.new(1,1,1), 0.2)}):Play()
    end)
    Btn.MouseLeave:Connect(function()
        TweenService:Create(Btn, TweenInfo.new(0.2), {BackgroundColor3 = color or Theme.Accent}):Play()
    end)
    
    return Btn
end

-- Seção/Header
local function CreateSection(parent, text)
    local Label = Instance.new("TextLabel")
    Label.Text = "  " .. text
    Label.Size = UDim2.new(1, 0, 0, 25)
    Label.BackgroundTransparency = 1
    Label.TextColor3 = Theme.Accent
    Label.Font = Enum.Font.GothamBold
    Label.TextSize = 12
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = parent
    return Label
end

-- // TELEPORTE CORRIGIDO (SAFE) // --
local function SafeTeleport(model)
    local char = LocalPlayer.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end
    
    -- Busca a parte física real (evita teleportar pro "vazio")
    local targetPart = model.PrimaryPart or model:FindFirstChildWhichIsA("BasePart", true)
    
    if targetPart then
        char:PivotTo(targetPart.CFrame * CFrame.new(0, 3, 0))
    else
        -- Fallback caso o modelo esteja sem peças
        char:PivotTo(model:GetPivot() * CFrame.new(0, 3, 0))
    end
end

-- // SISTEMA DE BATERIAS (FINAL 2) // --

local BatteryCards = {}
local BatteryConnection = nil

local function CreateBatteryCard(model)
    if BatteryCards[model] then return end
    
    local Card = Instance.new("Frame")
    Card.Name = "BatteryCard_" .. model.Name
    Card.Size = UDim2.new(1, 0, 0, 80)
    Card.BackgroundColor3 = Theme.Secondary
    Card.Parent = EndingTab
    Instance.new("UICorner", Card).CornerRadius = UDim.new(0, 8)
    
    -- Viewport 3D
    local VP = Instance.new("ViewportFrame")
    VP.Size = UDim2.new(0, 70, 0, 70)
    VP.Position = UDim2.new(0, 5, 0.5, -35)
    VP.BackgroundTransparency = 1
    VP.Parent = Card
    
    local Cam = Instance.new("Camera")
    VP.CurrentCamera = Cam
    Cam.Parent = VP
    
    -- Clonar bateria para preview
    local success, clone = pcall(function()
        local c = model:Clone()
        if c:IsA("Model") then 
            c:PivotTo(CFrame.new(0,0,0))
        else 
            c.CFrame = CFrame.new(0,0,0) 
        end
        c.Parent = VP
        return c
    end)
    
    if success then
        Cam.CFrame = CFrame.new(Vector3.new(4, 3, 4), Vector3.new(0, 0, 0))
    end
    
    -- Info
    local InfoFrame = Instance.new("Frame")
    InfoFrame.Size = UDim2.new(1, -180, 1, -10)
    InfoFrame.Position = UDim2.new(0, 80, 0, 5)
    InfoFrame.BackgroundTransparency = 1
    InfoFrame.Parent = Card
    
    local Name = Instance.new("TextLabel")
    Name.Text = "🔋 " .. model.Name
    Name.Size = UDim2.new(1, 0, 0, 20)
    Name.BackgroundTransparency = 1
    Name.TextColor3 = Theme.Text
    Name.Font = Enum.Font.GothamBold
    Name.TextXAlignment = Enum.TextXAlignment.Left
    Name.TextSize = 13
    Name.Parent = InfoFrame
    
    local Status = Instance.new("TextLabel")
    Status.Text = "Status: Disponível"
    Status.Size = UDim2.new(1, 0, 0, 16)
    Status.Position = UDim2.new(0, 0, 0, 22)
    Status.BackgroundTransparency = 1
    Status.TextColor3 = Theme.Success
    Status.Font = Enum.Font.Gotham
    Status.TextXAlignment = Enum.TextXAlignment.Left
    Status.TextSize = 11
    Status.Parent = InfoFrame
    
    -- Botão Teleport
    local TPBtn = Instance.new("TextButton")
    TPBtn.Size = UDim2.new(0, 90, 0, 35)
    TPBtn.Position = UDim2.new(1, -100, 0.5, -17)
    TPBtn.BackgroundColor3 = Theme.Accent
    TPBtn.Text = "TELEPORT"
    TPBtn.Font = Enum.Font.GothamBold
    TPBtn.TextColor3 = Color3.new(1,1,1)
    TPBtn.TextSize = 11
    TPBtn.Parent = Card
    Instance.new("UICorner", TPBtn).CornerRadius = UDim.new(0, 6)
    
    TPBtn.MouseButton1Click:Connect(function()
        SafeTeleport(model)
        -- Animação de sucesso
        TweenService:Create(TPBtn, TweenInfo.new(0.2), {BackgroundColor3 = Theme.Success}):Play()
        task.wait(0.3)
        TweenService:Create(TPBtn, TweenInfo.new(0.2), {BackgroundColor3 = Theme.Accent}):Play()
    end)
    
    -- ESP Highlight
    if not model:FindFirstChild("BatteryESP") then
        local h = Instance.new("Highlight", model)
        h.Name = "BatteryESP"
        h.FillColor = Theme.Accent
        h.OutlineColor = Color3.new(1,1,1)
        h.FillTransparency = 0.5
        h.OutlineTransparency = 0
    end
    
    BatteryCards[model] = Card
    
    -- Remover quando destruído
    model.Destroying:Connect(function()
        if BatteryCards[model] then
            BatteryCards[model]:Destroy()
            BatteryCards[model] = nil
        end
        UpdateBatteryList()
    end)
end

local function ClearBatteryCards()
    for model, card in pairs(BatteryCards) do
        if card then card:Destroy() end
    end
    BatteryCards = {}
end

local function UpdateBatteryList()
    if not Flags.ShowBatteries then return end
    
    -- Limpar cards antigos
    ClearBatteryCards()
    
    -- Buscar path: workspace.Map.Functional.JanitorEnding.SpawnedBatteries
    local path = workspace:FindFirstChild("Map")
    if path then path = path:FindFirstChild("Functional") end
    if path then path = path:FindFirstChild("JanitorEnding") end
    if path then path = path:FindFirstChild("SpawnedBatteries") end
    
    if path then
        CreateSection(EndingTab, "BATERIAS ENCONTRADAS: " .. #path:GetChildren() .. "/12")
        
        for _, b in pairs(path:GetChildren()) do
            CreateBatteryCard(b)
        end
        
        -- Conectar evento de remoção apenas uma vez
        if not BatteryConnection then
            BatteryConnection = path.ChildRemoved:Connect(function()
                task.wait(0.1)
                if Flags.ShowBatteries then
                    UpdateBatteryList()
                end
            end)
        end
    else
        CreateSection(EndingTab, "⚠️ SISTEMA DE BATERIAS NÃO ENCONTRADO")
    end
end

-- // SISTEMA DE AUTO PULL ITENS (PARA FARM) // --

local ItemRarities = {"Common", "Uncommon", "Rare", "Epic", "Legendary"}
local EnabledRarities = {Common = true, Uncommon = true, Rare = true, Epic = true, Legendary = true}

local function PullItems()
    local char = LocalPlayer.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end
    
    local hrp = char.HumanoidRootPart
    local targetPos = hrp.Position + Vector3.new(0, 5, 0)
    
    local spawnedItems = workspace:FindFirstChild("Map") and workspace.Map:FindFirstChild("Functional") and workspace.Map.Functional:FindFirstChild("SpawnedItems")
    if not spawnedItems then return end
    
    for _, rarity in ipairs(ItemRarities) do
        if EnabledRarities[rarity] then
            local folder = spawnedItems:FindFirstChild(rarity)
            if folder then
                for _, item in ipairs(folder:GetChildren()) do
                    local root = item:FindFirstChild("Root") or item:FindFirstChildWhichIsA("BasePart")
                    if root then
                        root.CFrame = CFrame.new(targetPos)
                        root.Velocity = Vector3.new(0, 0, 0)
                    end
                end
            end
        end
    end
end

-- // CONSTRUÇÃO DA ABA PRISON // --

CreateSection(PrisonTab, "MOVIMENTAÇÃO")

CreateToggle(PrisonTab, "Unlock Mouse (F)", function(v)
    Flags.MouseUnlocked = v
    UserInputService.MouseIconEnabled = v
    UserInputService.MouseBehavior = v and Enum.MouseBehavior.Default or Enum.MouseBehavior.LockCenter
end)

CreateToggle(PrisonTab, "Noclip Mode", function(v)
    Flags.Noclip = v
end, false)

CreateToggle(PrisonTab, "Anti-Ragdoll (Sem Queda)", function(v)
    Flags.AntiRagdoll = v
end, false)

CreateSlider(PrisonTab, "Velocidade", 16, 250, function(v)
    Flags.SpeedValue = v
end, 16)

CreateSection(PrisonTab, "UTILITÁRIOS")

CreateButton(PrisonTab, "Resetar Personagem", function()
    LocalPlayer.Character:BreakJoints()
end, Theme.Danger)

-- // CONSTRUÇÃO DA ABA FINAL 1 & 2 // --

CreateSection(EndingTab, "SISTEMA DE FINAIS")

CreateToggle(EndingTab, "Mostrar Baterias (Final 2)", function(v)
    Flags.ShowBatteries = v
    if v then
        UpdateBatteryList()
    else
        ClearBatteryCards()
        -- Remover ESP
        local path = workspace:FindFirstChild("Map") and workspace.Map:FindFirstChild("Functional") and workspace.Map.Functional:FindFirstChild("JanitorEnding") and workspace.Map.Functional.JanitorEnding:FindFirstChild("SpawnedBatteries")
        if path then
            for _, b in pairs(path:GetChildren()) do
                local esp = b:FindFirstChild("BatteryESP")
                if esp then esp:Destroy() end
            end
        end
    end
end, false)

CreateButton(EndingTab, "Teleport para Final 2 (Janitor)", function()
    local janitorPath = workspace:FindFirstChild("Map") and workspace.Map:FindFirstChild("Functional") and workspace.Map.Functional:FindFirstChild("JanitorEnding")
    if janitorPath then
        local spawnPoint = janitorPath:FindFirstChild("Spawn") or janitorPath:FindFirstChildWhichIsA("BasePart")
        if spawnPoint then
            SafeTeleport(spawnPoint)
        end
    end
end, Theme.Warning)

CreateSection(EndingTab, "AUTO FARM ITENS")

CreateToggle(EndingTab, "Auto Pull Itens", function(v)
    Flags.AutoPullItems = v
end, false)

-- Raridades para farm
local yOffset = 0
for _, rarity in ipairs(ItemRarities) do
    local CheckFrame = Instance.new("Frame")
    CheckFrame.Size = UDim2.new(1, 0, 0, 30)
    CheckFrame.BackgroundTransparency = 1
    CheckFrame.Parent = EndingTab
    
    local CheckBox = Instance.new("TextButton")
    CheckBox.Size = UDim2.new(0, 22, 0, 22)
    CheckBox.Position = UDim2.new(0, 0, 0.5, -11)
    CheckBox.BackgroundColor3 = EnabledRarities[rarity] and Theme.Success or Theme.Danger
    CheckBox.Text = EnabledRarities[rarity] and "✓" or "✕"
    CheckBox.TextColor3 = Color3.new(1,1,1)
    CheckBox.TextSize = 14
    CheckBox.Font = Enum.Font.GothamBold
    CheckBox.Parent = CheckFrame
    Instance.new("UICorner", CheckBox).CornerRadius = UDim.new(0, 4)
    
    local Label = Instance.new("TextLabel")
    Label.Text = rarity
    Label.Size = UDim2.new(1, -30, 1, 0)
    Label.Position = UDim2.new(0, 30, 0, 0)
    Label.BackgroundTransparency = 1
    Label.TextColor3 = Theme.Text
    Label.Font = Enum.Font.Gotham
    Label.TextSize = 13
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = CheckFrame
    
    CheckBox.MouseButton1Click:Connect(function()
        EnabledRarities[rarity] = not EnabledRarities[rarity]
        CheckBox.BackgroundColor3 = EnabledRarities[rarity] and Theme.Success or Theme.Danger
        CheckBox.Text = EnabledRarities[rarity] and "✓" or "✕"
    end)
end

CreateButton(EndingTab, "Puxar Itens Agora", function()
    PullItems()
end, Theme.Success)

-- // LOOPS TÉCNICOS // --

RunService.Stepped:Connect(function()
    -- Noclip
    if Flags.Noclip and LocalPlayer.Character then
        for _, p in pairs(LocalPlayer.Character:GetDescendants()) do
            if p:IsA("BasePart") then p.CanCollide = false end
        end
    end
end)

RunService.Heartbeat:Connect(function()
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
        local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        
        -- Velocidade Forçada
        if Flags.SpeedValue > 16 then
            hum.WalkSpeed = Flags.SpeedValue
        end
        
        -- Anti-Ragdoll
        if Flags.AntiRagdoll then
            hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
            hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
            if hum:GetState() == Enum.HumanoidStateType.Ragdoll or hum:GetState() == Enum.HumanoidStateType.FallingDown then
                hum:ChangeState(Enum.HumanoidStateType.GettingUp)
            end
        end
    end
    
    -- Auto Pull Items
    if Flags.AutoPullItems then
        PullItems()
    end
end)

-- Atalhos
UserInputService.InputBegan:Connect(function(i, g)
    if g then return end
    if i.KeyCode == Enum.KeyCode.Insert then
        MainFrame.Visible = not MainFrame.Visible
    elseif i.KeyCode == Enum.KeyCode.F then
        Flags.MouseUnlocked = not Flags.MouseUnlocked
        UserInputService.MouseIconEnabled = Flags.MouseUnlocked
        UserInputService.MouseBehavior = Flags.MouseUnlocked and Enum.MouseBehavior.Default or Enum.MouseBehavior.LockCenter
    end
end)

print("Prison System V8 Ultimate com Final 1 & 2 Loaded.")
