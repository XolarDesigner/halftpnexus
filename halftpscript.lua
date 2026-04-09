-- GUI erstellen
local ScreenGui = Instance.new("ScreenGui")
local Frame = Instance.new("Frame")
local Title = Instance.new("TextLabel")

local tpBase1 = Instance.new("TextButton")
local tpBase2 = Instance.new("TextButton")
local autoAP = Instance.new("TextButton")

ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")

-- Frame (Haupt GUI)
Frame.Parent = ScreenGui
Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Frame.Size = UDim2.new(0, 250, 0, 300)
Frame.Position = UDim2.new(1, -260, 0.5, -150)

-- Titel
Title.Parent = Frame
Title.Size = UDim2.new(1, 0, 0, 40)
Title.Text = "nexus"
Title.TextColor3 = Color3.new(1,1,1)
Title.BackgroundTransparency = 1

-- TP Base 1 Button
tpBase1.Parent = Frame
tpBase1.Size = UDim2.new(1, -20, 0, 40)
tpBase1.Position = UDim2.new(0, 10, 0, 80)
tpBase1.Text = "tp base 1"

-- TP Base 2 Button
tpBase2.Parent = Frame
tpBase2.Size = UDim2.new(1, -20, 0, 40)
tpBase2.Position = UDim2.new(0, 10, 0, 130)
tpBase2.Text = "tp base 2"

-- Auto AP Button (optional wie im Bild)
autoAP.Parent = Frame
autoAP.Size = UDim2.new(1, -20, 0, 40)
autoAP.Position = UDim2.new(0, 10, 0, 180)
autoAP.Text = "auto ap (optional)"

---------------------------------------------------
-- ⚙️ TELEPORT SYSTEM
---------------------------------------------------

local player = game.Players.LocalPlayer

-- WICHTIG: Diese Positionen musst du evtl. anpassen!
local base1Pos = Vector3.new(-50, 5, 0)   -- linke Base
local base2Pos = Vector3.new(50, 5, 0)    -- rechte Base
local returnPos = Vector3.new(0, 5, 0)    -- Boden Punkte

-- TP Base 1
tpBase1.MouseButton1Click:Connect(function()
    local char = player.Character
    if char and char:FindFirstChild("HumanoidRootPart") then
        
        -- zur Base
        char.HumanoidRootPart.CFrame = CFrame.new(base1Pos)
        
        wait(1) -- kurz warten
        
        -- zurück zu Punkt
        char.HumanoidRootPart.CFrame = CFrame.new(returnPos)
    end
end)

-- TP Base 2
tpBase2.MouseButton1Click:Connect(function()
    local char = player.Character
    if char and char:FindFirstChild("HumanoidRootPart") then
        
        char.HumanoidRootPart.CFrame = CFrame.new(base2Pos)
        
        wait(1)
        
        char.HumanoidRootPart.CFrame = CFrame.new(returnPos)
    end
end)