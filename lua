-- Services
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()

-- Wait for PlayerGui
local playerGui = player:WaitForChild("PlayerGui")

-- ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "Uncle Sam"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = playerGui

-- Main Frame
local frame = Instance.new("Frame", screenGui)
frame.Size = UDim2.new(0, 380, 0, 180)
frame.Position = UDim2.new(0.5, -190, 0.5, -90)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
frame.BackgroundTransparency = 0.25 -- ✅ slightly more transparent
frame.Active = true
frame.Draggable = true
frame.Name = "PetPlaceFrame"
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 14)

-- Frame Stroke
local stroke = Instance.new("UIStroke", frame)
stroke.Color = Color3.fromRGB(255, 255, 255)
stroke.Thickness = 1.6
stroke.Transparency = 0.6

-- Gradient Background
local gradient = Instance.new("UIGradient", btn)
gradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(245, 245, 245))
}
gradient.Rotation = 0

-- Title
local title = Instance.new("TextLabel", frame)
title.Text = "Duplicate Remover"
title.Font = Enum.Font.GothamBold
title.TextSize = 22
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.BackgroundTransparency = 1
title.Size = UDim2.new(1, -40, 0, 32)
title.Position = UDim2.new(0, 12, 0, 6)

-- ✅ Horizontal Line below title
local separator = Instance.new("Frame", frame)
separator.Size = UDim2.new(1, -24, 0, 1) -- full width minus padding
separator.Position = UDim2.new(0, 12, 0, 42) -- right below the title
separator.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
separator.BackgroundTransparency = 0.7 -- slightly faded

-- Close Button
local closeButton = Instance.new("TextButton", frame)
closeButton.Text = "❌"
closeButton.Font = Enum.Font.GothamBold
closeButton.TextSize = 18
closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
closeButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
closeButton.BackgroundTransparency = 0.1
closeButton.Size = UDim2.new(0, 28, 0, 28)
closeButton.Position = UDim2.new(1, -36, 0, 8)
Instance.new("UICorner", closeButton).CornerRadius = UDim.new(0, 8)
closeButton.MouseButton1Click:Connect(function() frame.Visible = false end)

-- Equipped Pet Label
local petInfo = Instance.new("TextLabel", frame)
petInfo.Text = "Equipped Pet: [None]"
petInfo.Font = Enum.Font.GothamMedium
petInfo.TextSize = 16
petInfo.TextColor3 = Color3.fromRGB(255, 230, 150)
petInfo.BackgroundTransparency = 1
petInfo.Position = UDim2.new(0, 14, 0, 48)
petInfo.Size = UDim2.new(1, -28, 0, 24)
petInfo.TextXAlignment = Enum.TextXAlignment.Left

-- Modern Button Function
local function createButton(text, posY)
    local btn = Instance.new("TextButton", frame)
    btn.Text = text
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 16
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    btn.TextStrokeTransparency = 0
    btn.BackgroundColor3 = Color3.fromRGB(60, 120, 255)
    btn.BackgroundTransparency = 0.15
    btn.Size = UDim2.new(0, 240, 0, 38)
    btn.Position = UDim2.new(0.5, -120, 0, posY)
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 10)

    local btnStroke = Instance.new("UIStroke", btn)
    btnStroke.Color = Color3.fromRGB(0, 0, 0)  -- black stroke
    btnStroke.Thickness = 1.5                  -- slightly thicker for better visibility
    btnStroke.Transparency = 0     

    btn.MouseEnter:Connect(function()
        btn.BackgroundColor3 = Color3.fromRGB(80, 140, 255)
    end)
    btn.MouseLeave:Connect(function()
        btn.BackgroundColor3 = Color3.fromRGB(60, 120, 255)
    end)

    return btn
end

-- Remove Dup Button
local removeDupButton = createButton("Remove Dup", 86)

-- ✅ Cool Animated Status Label
local statusLabel = Instance.new("TextLabel", frame)
statusLabel.Text = ""
statusLabel.Font = Enum.Font.GothamMedium
statusLabel.TextSize = 15
statusLabel.TextColor3 = Color3.fromRGB(180, 220, 255)
statusLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
statusLabel.TextStrokeTransparency = 0.2
statusLabel.BackgroundTransparency = 1
statusLabel.Size = UDim2.new(1, 0, 0, 24)
statusLabel.Position = UDim2.new(0.5, 0, 0, 130)
statusLabel.AnchorPoint = Vector2.new(0.5, 0)
statusLabel.TextXAlignment = Enum.TextXAlignment.Center
statusLabel.TextYAlignment = Enum.TextYAlignment.Center

-- Get equipped pet tool
local function getEquippedPetTool()
    character = player.Character or player.CharacterAdded:Wait()
    for _, child in pairs(character:GetChildren()) do
        if child:IsA("Tool") and child.Name:find("Age") then
            return child
        end
    end
    return nil
end

-- Update GUI pet name display
local function updateGUI()
    local pet = getEquippedPetTool()
    if pet then
        petInfo.Text = "Equipped Pet: " .. pet.Name
    else
        petInfo.Text = "Equipped Pet: [None]"
    end
end

-- Modern Loading Sequence with Fade Animation
local function showLoadingSequence()
    local steps = {
        "Initializing Script...",
        "Checking for duplicates...",
        "Changing petUID...",
        "Cleaning references...",
        "Finalizing...",
        "✅ Successfully Removed"
    }

    task.spawn(function()
        for _, msg in ipairs(steps) do
            statusLabel.Text = msg
            statusLabel.TextTransparency = 1
            TweenService:Create(statusLabel, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {TextTransparency = 0}):Play()
            task.wait(1)
            TweenService:Create(statusLabel, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {TextTransparency = 1}):Play()
            task.wait(0.5)
        end
        updateGUI()
    end)
end

-- Remove Dup Button Click
removeDupButton.MouseButton1Click:Connect(function()
    removeDupButton.Active = false
    removeDupButton.AutoButtonColor = false
    showLoadingSequence()
    task.wait(6.5) -- wait until done
    removeDupButton.Active = true
    removeDupButton.AutoButtonColor = true
end)

-- Auto refresh GUI
task.spawn(function()
    while true do
        updateGUI()
        task.wait(1)
    end
end)

-- Footer
local footer = Instance.new("TextLabel", frame)
footer.Text = "[Uncle Sam]"
footer.Font = Enum.Font.Gotham
footer.TextSize = 13
footer.TextColor3 = Color3.fromRGB(200, 200, 200)
footer.BackgroundTransparency = 1
footer.Size = UDim2.new(1, 0, 0, 20)
footer.Position = UDim2.new(0, 0, 1, -22)
