local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoidRootPart = character:WaitForChild("HumanoidRootPart")

-- Variables
local savedPosition = nil  -- To store the saved Vector3 position

-- Create ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "CoordinatesUI"
screenGui.Parent = player:WaitForChild("PlayerGui")
screenGui.ResetOnSpawn = false

-- Create main Frame (window)
local frame = Instance.new("Frame")
frame.Name = "UIWindow"
frame.Size = UDim2.new(0, 300, 0, 200)
frame.Position = UDim2.new(0.5, -150, 0.5, -100)
frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
frame.BorderSizePixel = 1
frame.BorderColor3 = Color3.fromRGB(200, 200, 200)
frame.Active = true  -- For dragging
frame.Parent = screenGui

-- Create header Frame for title and close button
local header = Instance.new("Frame")
header.Name = "Header"
header.Size = UDim2.new(1, 0, 0, 30)
header.BackgroundColor3 = Color3.fromRGB(220, 220, 220)
header.BorderSizePixel = 0
header.Parent = frame

-- Title Label
local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, -30, 1, 0)
titleLabel.Position = UDim2.new(0, 0, 0, 0)
titleLabel.Text = "Coordenadas"
titleLabel.Font = Enum.Font.SourceSansBold
titleLabel.TextSize = 18
titleLabel.BackgroundTransparency = 1
titleLabel.Parent = header

-- Close Button
local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.new(0, 30, 1, 0)
closeButton.Position = UDim2.new(1, -30, 0, 0)
closeButton.Text = "X"
closeButton.Font = Enum.Font.SourceSansBold
closeButton.TextSize = 18
closeButton.BackgroundColor3 = Color3.fromRGB(255, 100, 100)
closeButton.BorderSizePixel = 0
closeButton.Parent = header

closeButton.MouseButton1Click:Connect(function()
    screenGui:Destroy()
end)

-- Make the frame draggable
local dragging
local dragInput
local dragStart
local startPos

local function update(input)
    local delta = input.Position - dragStart
    frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = frame.Position
        
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

header.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement then
        dragInput = input
    end
end)

game:GetService("UserInputService").InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        update(input)
    end
end)

-- Content Frame
local content = Instance.new("Frame")
content.Size = UDim2.new(1, 0, 1, -30)
content.Position = UDim2.new(0, 0, 0, 30)
content.BackgroundTransparency = 1
content.Parent = frame

-- Saved Coordinates Label
local coordsLabel = Instance.new("TextLabel")
coordsLabel.Size = UDim2.new(1, 0, 0, 30)
coordsLabel.Position = UDim2.new(0, 0, 0, 10)
coordsLabel.Text = "Coordenadas guardadas: Ninguna"
coordsLabel.Font = Enum.Font.SourceSans
coordsLabel.TextSize = 16
coordsLabel.BackgroundTransparency = 1
coordsLabel.Parent = content

-- Save Button
local saveButton = Instance.new("TextButton")
saveButton.Size = UDim2.new(0.8, 0, 0, 40)
saveButton.Position = UDim2.new(0.1, 0, 0.2, 0)
saveButton.Text = "Guardar Coordenadas"
saveButton.Font = Enum.Font.SourceSansBold
saveButton.TextSize = 18
saveButton.BackgroundColor3 = Color3.fromRGB(100, 200, 100)
saveButton.BorderSizePixel = 0
saveButton.Parent = content

saveButton.MouseButton1Click:Connect(function()
    if humanoidRootPart then
        savedPosition = humanoidRootPart.Position
        coordsLabel.Text = "Coordenadas guardadas: " .. tostring(savedPosition)
    end
end)

-- Teleport Button
local teleportButton = Instance.new("TextButton")
teleportButton.Size = UDim2.new(0.8, 0, 0, 40)
teleportButton.Position = UDim2.new(0.1, 0, 0.45, 0)
teleportButton.Text = "Teletransportarse"
teleportButton.Font = Enum.Font.SourceSansBold
teleportButton.TextSize = 18
teleportButton.BackgroundColor3 = Color3.fromRGB(100, 100, 200)
teleportButton.BorderSizePixel = 0
teleportButton.Parent = content

teleportButton.MouseButton1Click:Connect(function()
    if savedPosition and humanoidRootPart then
        humanoidRootPart.CFrame = CFrame.new(savedPosition)
    end
end)

-- Delete Button
local deleteButton = Instance.new("TextButton")
deleteButton.Size = UDim2.new(0.8, 0, 0, 40)
deleteButton.Position = UDim2.new(0.1, 0, 0.7, 0)
deleteButton.Text = "Eliminar Coordenada"
deleteButton.Font = Enum.Font.SourceSansBold
deleteButton.TextSize = 18
deleteButton.BackgroundColor3 = Color3.fromRGB(200, 100, 100)
deleteButton.BorderSizePixel = 0
deleteButton.Parent = content

deleteButton.MouseButton1Click:Connect(function()
    savedPosition = nil
    coordsLabel.Text = "Coordenadas guardadas: Ninguna"
end)
