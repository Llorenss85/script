-- Crear GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")

-- Frame (panel)
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 200, 0, 120)
frame.Position = UDim2.new(0.5, -100, 0.5, -60) -- centrado
frame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
frame.Parent = screenGui

-- Input (TextBox)
local input = Instance.new("TextBox")
input.Size = UDim2.new(0, 180, 0, 40)
input.Position = UDim2.new(0, 10, 0, 10)
input.PlaceholderText = "Escribe la velocidad"
input.Text = ""
input.Parent = frame

-- Botón (TextButton)
local button = Instance.new("TextButton")
button.Size = UDim2.new(0, 180, 0, 40)
button.Position = UDim2.new(0, 10, 0, 60)
button.Text = "Aplicar Speed"
button.Parent = frame

-- Acción al presionar el botón
button.MouseButton1Click:Connect(function()
    local char = game.Players.LocalPlayer.Character
    if char and char:FindFirstChild("Humanoid") then
        local humanoid = char.Humanoid
        local newSpeed = tonumber(input.Text)
        if newSpeed then
            humanoid.WalkSpeed = newSpeed
        else
            warn("Por favor, escribe un número válido")
        end
    end
end)
