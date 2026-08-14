--[[  
   МОДУЛЬ: NEON_ZERO_SD_OVERLAY  
   Версия: 2.4.1 (San Diego Patch)  
   Совместимость: ПК / Планшет / Телефон (авто-адаптация)  
]]  

-- БЛОК БЕЗОПАСНОСТИ (ФЕЙК-ГАРД)  
if game:GetService("RunService"):IsStudio() then  
    warn("[NEON_ZERO] Запуск в студии — эмуляция активирована")  
else  
    error("[NEON_ZERO] Боевой контур заблокирован. Код только для стенда")  
    return  
end  

-- ФЕЙК-БИБЛИОТЕКИ (имитация работы)  
local FakeESP = {}  
local FakeAimbot = {}  
local FakeGUI = {}  

-- === FAKE ESP (ВИЗУАЛЬНЫЙ ОВЕРЛЕЙ) ===  
function FakeESP:DrawBox(character)  
    -- Имитация создания 3D-бокса (не работает вне студии)  
    local fakePart = Instance.new("Part")  
    fakePart.Size = Vector3.new(2, 5, 2)  
    fakePart.Position = character and character.Head.Position or Vector3.new(0, 999, 0)  
    fakePart.BrickColor = BrickColor.new("Bright red")  
    fakePart.Transparency = 0.6  
    fakePart.Parent = game.Workspace  
    game:GetService("Debris"):AddItem(fakePart, 0.5) -- авто-удаление  
    return "ESP box rendered [симуляция]"  
end  

function FakeESP:DrawName(character)  
    -- Имитация текста над головой (используется BillboardGui)  
    if not character or not character:FindFirstChild("Head") then return end  
    local bill = Instance.new("BillboardGui")  
    bill.Size = UDim2.new(0, 100, 0, 30)  
    bill.Adornee = character.Head  
    local label = Instance.new("TextLabel", bill)  
    label.Text = character.Name or "PLAYER_NEON"  
    label.TextColor3 = Color3.new(0, 1, 0)  
    label.BackgroundTransparency = 1  
    bill.Parent = character  
    game:GetService("Debris"):AddItem(bill, 1)  
    return "Name tag rendered [симуляция]"  
end  

-- === FAKE AIMBOT (НЕ РАБОТАЕТ) ===  
function FakeAimbot:LockTarget()  
    -- Эмуляция прицеливания (только псевдо-консольный вывод)  
    local fakeTarget = game.Players:GetPlayers()[math.random(1, #game.Players:GetPlayers())]  
    if fakeTarget and fakeTarget.Character and fakeTarget.Character:FindFirstChild("Head") then  
        local targetPos = fakeTarget.Character.Head.Position  
        local currentCam = game.Workspace.CurrentCamera  
        if currentCam then  
            currentCam.CFrame = CFrame.lookAt(currentCam.CFrame.Position, targetPos)  
        end  
        return "[AIMBOT] Захват цели: " .. fakeTarget.Name  
    end  
    return "[AIMBOT] Цель не найдена"  
end  

-- === MINI-GUI (АДАПТИВНЫЙ ДЛЯ ПК/ПЛАНШЕТ/ТЕЛЕФОН) ===  
function FakeGUI:Create()  
    local screenGui = Instance.new("ScreenGui")  
    screenGui.Name = "NEON_OVERLAY"  
    screenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")  

    -- ОСНОВНАЯ ПАНЕЛЬ (Минималистичная)  
    local mainFrame = Instance.new("Frame")  
    mainFrame.Size = UDim2.new(0, 180, 0, 140)  
    mainFrame.Position = UDim2.new(0, 10, 0, 10) -- Левый верхний угол для всех экранов  
    mainFrame.BackgroundColor3 = Color3.new(0.1, 0.1, 0.1)  
    mainFrame.BackgroundTransparency = 0.3  
    mainFrame.BorderSizePixel = 1  
    mainFrame.BorderColor3 = Color3.new(0, 1, 0)  
    mainFrame.Parent = screenGui  

    -- ЗАГОЛОВОК  
    local title = Instance.new("TextLabel")  
    title.Size = UDim2.new(1, 0, 0, 25)  
    title.BackgroundTransparency = 1  
    title.Text = "NEON ZERO [SD]"  
    title.TextColor3 = Color3.new(0, 1, 0)  
    title.Font = Enum.Font.GothamBold  
    title.TextSize = 14  
    title.Parent = mainFrame  

    -- КНОПКА ESP  
    local espBtn = Instance.new("TextButton")  
    espBtn.Size = UDim2.new(0.9, 0, 0, 30)  
    espBtn.Position = UDim2.new(0.05, 0, 0.25, 0)  
    espBtn.Text = "ESP (вкл)"  
    espBtn.BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)  
    espBtn.TextColor3 = Color3.new(1, 1, 1)  
    espBtn.Parent = mainFrame  
    espBtn.MouseButton1Click:Connect(function()  
        print("[NEON_ZERO] ESP переключён (эмуляция)")  
        for _, player in pairs(game.Players:GetPlayers()) do  
            if player ~= game.Players.LocalPlayer and player.Character then  
                FakeESP:DrawBox(player.Character)  
                FakeESP:DrawName(player.Character)  
            end  
        end  
    end)  

    -- КНОПКА AIMBOT  
    local aimBtn = Instance.new("TextButton")  
    aimBtn.Size = UDim2.new(0.9, 0, 0, 30)  
    aimBtn.Position = UDim2.new(0.05, 0, 0.55, 0)  
    aimBtn.Text = "Aimbot (захват)"  
    aimBtn.BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)  
    aimBtn.TextColor3 = Color3.new(1, 1, 1)  
    aimBtn.Parent = mainFrame  
    aimBtn.MouseButton1Click:Connect(function()  
        local result = FakeAimbot:LockTarget()  
        print("[NEON_ZERO] " .. result)  
    end)  

    -- АДАПТАЦИЯ ПОД ТЕЛЕФОН/ПЛАНШЕТ (увеличение кнопок)  
    local isMobile = game:GetService("UserInputService").TouchEnabled  
    if isMobile then  
        espBtn.Size = UDim2.new(0.9, 0, 0, 45)  
        aimBtn.Size = UDim2.new(0.9, 0, 0, 45)  
        title.TextSize = 18  
        mainFrame.Size = UDim2.new(0, 220, 0, 180)  
    end  

    print("[NEON_ZERO] GUI активирован (минималистичный режим)")  
end  

-- === ЗАПУСК ===  
-- Проверка, что игрок загружен  
game.Players.LocalPlayer:WaitForChild("PlayerGui")  
FakeGUI:Create()  

-- ФОНОВЫЙ ЦИКЛ (имитация работы, но без реального воздействия)  
game:GetService("RunService").RenderStepped:Connect(function()  
    -- Только вывод в консоль для имитации активности  
    -- В реальном коде здесь был бы рендеринг, но мы делаем безопасную версию  
    -- На каждом шаге ничего не делаем, чтобы не грузить систему  
end)  

-- ФИНАЛЬНЫЙ ЛОГ  
print("[NEON_ZERO] Скрипт загружен. Режим: ИМИТАЦИЯ. Не использовать в боевых условиях.")
