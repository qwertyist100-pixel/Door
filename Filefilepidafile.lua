-- Вставь этот код вместо старого сканера
local CoreGui = game:GetService("CoreGui")
local Workspace = game:GetService("Workspace")

local ScreenGui = Instance.new("ScreenGui", CoreGui)
local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Size = UDim2.new(0.4, 0, 0.4, 0)
MainFrame.Position = UDim2.new(0.3, 0, 0.3, 0)
MainFrame.BackgroundColor3 = Color3.new(0.1, 0.1, 0.1)
MainFrame.Active = true
MainFrame.Draggable = true

local ListLabel = Instance.new("TextLabel", MainFrame)
ListLabel.Size = UDim2.new(1, 0, 1, 0)
ListLabel.TextScaled = true
ListLabel.Text = "Сканирую одежду..."
ListLabel.TextColor3 = Color3.new(1, 1, 1)

-- Функция глубокого сканирования
local function deepScan()
    local result = ""
    for _, child in pairs(Workspace:GetChildren()) do
        if child.Name == "Model" then
            -- Проверяем, есть ли внутри что-то похожее на одежду (Price или Rarity)
            for _, item in pairs(child:GetChildren()) do
                if item.Name == "Price" or item.Name == "Rarity" or item:IsA("MeshPart") then
                    result = "НАЙДЕНО! Путь: Workspace." .. child.Name
                    break
                end
            end
        end
    end
    ListLabel.Text = result ~= "" and result or "Ничего не найдено, попробуй подойти ближе к одежде."
end

wait(2)
deepScan()
