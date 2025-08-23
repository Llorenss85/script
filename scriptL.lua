--[[
  GUI completo: Speed, Jump, Super Jump, Animaciones y Toggle de menú
--]]

local player = game.Players.LocalPlayer

-- Crear ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Parent = player:WaitForChild("PlayerGui")

-- Frame principal
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 200, 0, 500)
frame.Position = UDim2.new(0.5, -100, 0.5, -220)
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

-- Animaciones
local animations = {
    ["Zombie"] = "rbxassetid://148840371", -- ID actualizado
    ["Dance"] = "rbxassetid://5917459365", -- ID actualizado
}

-- Sistema de animaciones mejorado
local animationTracks = {}
local currentAnimation = nil

local function loadAnimations()
    local char = player.Character
    if char and char:FindFirstChild("Humanoid") then
        local humanoid = char.Humanoid
        local animator = humanoid:FindFirstChildOfClass("Animator")
        if not animator then
            animator = Instance.new("Animator")
            animator.Parent = humanoid
        end
        
        -- Limpiar animaciones anteriores
        for name, track in pairs(animationTracks) do
            track:Stop()
        end
        animationTracks = {}
        
        -- Cargar nuevas animaciones
        for name, id in pairs(animations) do
            local animation = Instance.new("Animation")
            animation.AnimationId = id
            animationTracks[name] = animator:LoadAnimation(animation)
        end
    end
end

-- Conectar eventos de personaje
player.CharacterAdded:Connect(function(char)
    char:WaitForChild("Humanoid")
    loadAnimations()
end)

if player.Character then
    loadAnimations()
end

-- Botones de animaciones
local animStartY = 260
for i, name in ipairs({"Zombie", "Dance"}) do
    local animButton = Instance.new("TextButton")
    animButton.Size = UDim2.new(0, 180, 0, 40)
    animButton.Position = UDim2.new(0, 10, 0, animStartY + (i-1)*50)
    animButton.Text = name
    animButton.Parent = frame

    animButton.MouseButton1Click:Connect(function()
        if animationTracks[name] then
            -- Detener animación actual
            if currentAnimation then
                currentAnimation:Stop()
            end
            -- Reproducir nueva animación
            animationTracks[name]:Play()
            currentAnimation = animationTracks[name]
        else
            warn("Animación no cargada: " .. name)
        end
    end)
end

-- Cargar animaciones cuando el personaje aparezca
player.CharacterAdded:Connect(loadAnimations)
if player.Character then
    loadAnimations()
end

-- Botones de animaciones
local animStartY = 260
for i, name in ipairs({"Zombie", "Dance"}) do
    local animButton = Instance.new("TextButton")
    animButton.Size = UDim2.new(0, 180, 0, 40)
    animButton.Position = UDim2.new(0, 10, 0, animStartY + (i-1)*50)
    animButton.Text = name
    animButton.Parent = frame

    animButton.MouseButton1Click:Connect(function()
        if animationTracks[name] then
            -- Detener todas las animaciones primero
            for _, track in pairs(animationTracks) do
                track:Stop()
            end
            -- Reproducir la animación seleccionada
            animationTracks[name]:Play()
        else
            warn("Animación '" .. name .. "' no cargada")
        end
    end)
end

-- Toggle menú
local toggleButton = Instance.new("TextButton")
toggleButton.Size = UDim2.new(0, 180, 0, 30)
toggleButton.Position = UDim2.new(0, 10, 0, 460)
toggleButton.Text = "Ocultar Menu"
toggleButton.Parent = frame

local menuVisible = true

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
        frame.Size = UDim2.new(0, 200, 0, 500)
        for _, child in ipairs(frame:GetChildren()) do
            child.Visible = true
        end
        toggleButton.Text = "Ocultar Menu"
        menuVisible = true
    end
end)

-- Funciones de botones
buttonSpeed.MouseButton1Click:Connect(function()
    local char = player.Character
    if char and char:FindFirstChild("Humanoid") then
        local humanoid = char.Humanoid
        local newSpeed = tonumber(inputSpeed.Text)
        if newSpeed then
            humanoid.WalkSpeed = newSpeed
        else
            warn("Escribí un número válido para Speed")
        end
    end
end)

buttonJump.MouseButton1Click:Connect(function()
    local char = player.Character
    if char and char:FindFirstChild("Humanoid") then
        local humanoid = char.Humanoid
        local jumpPower = tonumber(inputJump.Text)
        if jumpPower then
            humanoid.JumpPower = jumpPower
            humanoid.Jump = true
        else
            warn("Escribí un número válido para Jump")
        end
    end
end)

buttonSuperJump.MouseButton1Click:Connect(function()
    local char = player.Character
    if char and char:FindFirstChild("Humanoid") then
        local humanoid = char.Humanoid
        humanoid.JumpPower = 300
        humanoid.Jump = true
    end
end)






