-- Crear GUI
local player = game.Players.LocalPlayer
local screenGui = Instance.new("ScreenGui")
screenGui.Parent = player:WaitForChild("PlayerGui")

-- Frame (panel)
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 200, 0, 360)
frame.Position = UDim2.new(0.5, -100, 0.5, -180)
frame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
frame.Parent = screenGui

-- Input Speed
local inputSpeed = Instance.new("TextBox")
inputSpeed.Size = UDim2.new(0, 180, 0, 40)
inputSpeed.Position = UDim2.new(0, 10, 0, 10)
inputSpeed.PlaceholderText = "Escribe la velocidad"
inputSpeed.Parent = frame

-- Botón Speed
local buttonSpeed = Instance.new("TextButton")
buttonSpeed.Size = UDim2.new(0, 180, 0, 40)
buttonSpeed.Position = UDim2.new(0, 10, 0, 60)
buttonSpeed.Text = "Aplicar Speed"
buttonSpeed.Parent = frame

-- Input Jump
local inputJump = Instance.new("TextBox")
inputJump.Size = UDim2.new(0, 180, 0, 40)
inputJump.Position = UDim2.new(0, 10, 0, 110)
inputJump.PlaceholderText = "Escribe el JumpPower"
inputJump.Parent = frame

-- Botón Jump
local buttonJump = Instance.new("TextButton")
buttonJump.Size = UDim2.new(0, 180, 0, 40)
buttonJump.Position = UDim2.new(0, 10, 0, 160)
buttonJump.Text = "Aplicar Jump"
buttonJump.Parent = frame

-- Botón Super Jump
local buttonSuperJump = Instance.new("TextButton")
buttonSuperJump.Size = UDim2.new(0, 180, 0, 40)
buttonSuperJump.Position = UDim2.new(0, 10, 0, 210)
buttonSuperJump.Text = "Super Jump"
buttonSuperJump.Parent = frame

--animacion
local char = game.Players.LocalPlayer.Character
if char and char:FindFirstChild("Humanoid") then
    local humanoid = char.Humanoid
    local animator = humanoid:FindFirstChildOfClass("Animator") or Instance.new("Animator", humanoid)

    local animation = Instance.new("Animation")
    animation.AnimationId = "rbxassetid://ANIMATION_ID_AQUI"

    local track = animator:LoadAnimation(animation)
    track:Play()
end
--
local animations = {
    ["Zombie"] = "rbxassetid://507766666",
    ["Dance"] = "rbxassetid://123456789", -- reemplazar con ID real
}

for name, id in pairs(animations) do
    local animButton = Instance.new("TextButton")
    animButton.Size = UDim2.new(0, 180, 0, 40)
    animButton.Position = UDim2.new(0, 10, 0, 260 + 50) -- ajustar según frame
    animButton.Text = name
    animButton.Parent = frame

    animButton.MouseButton1Click:Connect(function()
        local char = game.Players.LocalPlayer.Character
        if char and char:FindFirstChild("Humanoid") then
            local humanoid = char.Humanoid
            local animator = humanoid:FindFirstChildOfClass("Animator") or Instance.new("Animator", humanoid)
            
            local animation = Instance.new("Animation")
            animation.AnimationId = id
            
            local track = animator:LoadAnimation(animation)
            track:Play()
        end
    end)
end


-- Botón Invertir / Achicar
local buttonInvert = Instance.new("TextButton")
buttonInvert.Size = UDim2.new(0, 180, 0, 40)
buttonInvert.Position = UDim2.new(0, 10, 0, 260)
buttonInvert.Text = "Invertir / Achicar"
buttonInvert.Parent = frame

-- Botón Toggle Menu
local toggleButton = Instance.new("TextButton")
toggleButton.Size = UDim2.new(0, 180, 0, 30)
toggleButton.Position = UDim2.new(0, 10, 0, 310)
toggleButton.Text = "Ocultar Menu"
toggleButton.Parent = frame

-- Variables de estado
local menuVisible = true
local isSmall = false
local isFlipped = false

-- Funciones de botones
buttonSpeed.MouseButton1Click:Connect(function()
    local char = player.Character
    if char and char:FindFirstChild("Humanoid") then
        local humanoid = char.Humanoid
        local newSpeed = tonumber(inputSpeed.Text)
        if newSpeed then
            humanoid.WalkSpeed = newSpeed
        else
            warn("Por favor, escribe un número válido para Speed")
        end
    end
end)

buttonJump.MouseButton1Click:Connect(function()
    local char = player.Character
    if char and char:FindFirstChild("HumanoidRootPart") then
        local hrp = char.HumanoidRootPart
        hrp.Velocity = Vector3.new(hrp.Velocity.X, 200, hrp.Velocity.Z)
    end
end)

buttonSuperJump.MouseButton1Click:Connect(function()
    local char = player.Character
    if char and char:FindFirstChild("HumanoidRootPart") then
        local hrp = char.HumanoidRootPart
        hrp.Velocity = Vector3.new(hrp.Velocity.X, 200, hrp.Velocity.Z)
    end
end)

buttonInvert.MouseButton1Click:Connect(function()
    local char = player.Character
    if char and char:FindFirstChild("Humanoid") then
        local humanoid = char.Humanoid
        -- Toggle tamaño
        if humanoid:FindFirstChild("BodyHeightScale") then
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
        end
        -- Toggle rotación
        if char.PrimaryPart then
            char:SetPrimaryPartCFrame(char.PrimaryPart.CFrame * CFrame.Angles(0, math.rad(180), 0))
            isFlipped = not isFlipped
        end
    end
end)

toggleButton.MouseButton1Click:Connect(function()
    if menuVisible then
        frame.Size = UDim2.new(0, 200, 0, 50)
        for _, child in ipairs(frame:GetChildren()) do
            if child ~= toggleButton then
                child.Visible = false
            end
        end
        toggleButton.Text = "Mostrar Menu"
        menuVisible = false
    else
        frame.Size = UDim2.new(0, 200, 0, 360)
        for _, child in ipairs(frame:GetChildren()) do
            child.Visible = true
        end
        toggleButton.Text = "Ocultar Menu"
        menuVisible = true
    end
end)





