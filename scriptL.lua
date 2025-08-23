-- Crear GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")

-- Frame (panel)
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 200, 0, 340) -- más alto para que entren todos
frame.Position = UDim2.new(0.5, -100, 0.5, -160) -- centrado
frame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
frame.Parent = screenGui

-- Input Speed (TextBox)
local input = Instance.new("TextBox")
input.Size = UDim2.new(0, 180, 0, 40)
input.Position = UDim2.new(0, 10, 0, 10)
input.PlaceholderText = "Escribe la velocidad"
input.Text = ""
input.Parent = frame

-- Botón Toggle Menu
local toggleButton = Instance.new("TextButton")
toggleButton.Size = UDim2.new(0, 100, 0, 30)
toggleButton.Position = UDim2.new(0, 10, 0, 300) -- arriba del menú
toggleButton.Text = "Ocultar Menu"
toggleButton.Parent = frame

-- Estado del menú
local menuVisible = true

toggleButton.MouseButton1Click:Connect(function()
    if menuVisible then
        frame.Size = UDim2.new(0, 200, 0, 40) -- frame achicado
        for _, child in ipairs(frame:GetChildren()) do
            if child ~= toggleButton then
                child.Visible = false
            end
        end
        toggleButton.Text = "Mostrar Menu"
        menuVisible = false
    else
        frame.Size = UDim2.new(0, 200, 0, 340) -- tamaño original
        for _, child in ipairs(frame:GetChildren()) do
            child.Visible = true
        end
        toggleButton.Text = "Ocultar Menu"
        menuVisible = true
    end
end)

-- Botón Speed
local button = Instance.new("TextButton")
button.Size = UDim2.new(0, 180, 0, 40)
button.Position = UDim2.new(0, 10, 0, 60)
button.Text = "Aplicar Speed"
button.Parent = frame

-- Input Jump (TextBox)
local inputJump = Instance.new("TextBox")
inputJump.Size = UDim2.new(0, 180, 0, 40)
inputJump.Position = UDim2.new(0, 10, 0, 110)
inputJump.PlaceholderText = "Escribe el JumpPower"
inputJump.Text = ""
inputJump.Parent = frame

-- Botón Jump
local buttonJump = Instance.new("TextButton")
buttonJump.Size = UDim2.new(0, 180, 0, 40)
buttonJump.Position = UDim2.new(0, 10, 0, 160)
buttonJump.Text = "Aplicar Jump"
buttonJump.Parent = frame

-- Acción al presionar el botón de Speed
button.MouseButton1Click:Connect(function()
    local char = game.Players.LocalPlayer.Character
    if char and char:FindFirstChild("Humanoid") then
        local humanoid = char.Humanoid
        local newSpeed = tonumber(input.Text) -- usa "input"
        if newSpeed then
            humanoid.WalkSpeed = newSpeed
        else
            warn("Por favor, escribe un número válido para Speed")
        end
    end
end)

-- Acción al presionar el botón de Jump
buttonJump.MouseButton1Click:Connect(function()
    local char = game.Players.LocalPlayer.Character
    local char = game.Players.LocalPlayer.Character
    if char and char:FindFirstChild("HumanoidRootPart") then
        local hrp = char.HumanoidRootPart
        hrp.Velocity = Vector3.new(hrp.Velocity.X, 200, hrp.Velocity.Z) -- 200 = fuerza del salto
    end

end)


-- Botón Super Jump
local buttonSuperJump = Instance.new("TextButton")
buttonSuperJump.Size = UDim2.new(0, 180, 0, 40)
buttonSuperJump.Position = UDim2.new(0, 10, 0, 210)
buttonSuperJump.Text = "Super Jump"
buttonSuperJump.Parent = frame

buttonSuperJump.MouseButton1Click:Connect(function()
    local char = game.Players.LocalPlayer.Character
    if char and char:FindFirstChild("HumanoidRootPart") then
        local hrp = char.HumanoidRootPart
        hrp.Velocity = Vector3.new(hrp.Velocity.X, 200, hrp.Velocity.Z) -- salto fuerte
    end
end)

-- Botón Invertir/Achicar
local isSmall = false
local isFlipped = false

buttonInvert.MouseButton1Click:Connect(function()
    local char = game.Players.LocalPlayer.Character
    if char and char:FindFirstChild("Humanoid") then
        local humanoid = char.Humanoid
        
        -- Toggle tamaño
        if isSmall then
            humanoid.BodyHeightScale.Value = 1
            humanoid.BodyWidthScale.Value = 1
            humanoid.BodyDepthScale.Value = 1
            humanoid.HeadScale.Value = 1
            isSmall = false
        else
            humanoid.BodyHeightScale.Value = 0.5
            humanoid.BodyWidthScale.Value = 0.5
            humanoid.BodyDepthScale.Value = 0.5
            humanoid.HeadScale.Value = 0.5
            isSmall = true
        end

        -- Toggle rotación
        if char.PrimaryPart then
            if isFlipped then
                char:SetPrimaryPartCFrame(char.PrimaryPart.CFrame * CFrame.Angles(0, math.rad(180), 0))
                isFlipped = false
            else
                char:SetPrimaryPartCFrame(char.PrimaryPart.CFrame * CFrame.Angles(0, math.rad(180), 0))
                isFlipped = true
            end
        end
    end
end)









