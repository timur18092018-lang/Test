local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ESP_Menu"
ScreenGui.Parent = CoreGui
ScreenGui.ResetOnSpawn = false

local ToggleButton = Instance.new("TextButton")
ToggleButton.Name = "ToggleButton"
ToggleButton.Parent = ScreenGui
ToggleButton.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
ToggleButton.Position = UDim2.new(0, 50, 0, 50)
ToggleButton.Size = UDim2.new(0, 120, 0, 50)
ToggleButton.Font = Enum.Font.SourceSansBold
ToggleButton.Text = "ESP NPC: OFF"
ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleButton.TextSize = 16
ToggleButton.Active = true
ToggleButton.Draggable = true

local espEnabled = false
local activeHighlights = {}

local function removeESP(obj)
    if activeHighlights[obj] then
        if activeHighlights[obj].Parent then
            activeHighlights[obj]:Destroy()
        end
        activeHighlights[obj] = nil
    end
end

local function createESP(obj)
    if activeHighlights[obj] or not obj.Parent then return end
    if obj == LocalPlayer.Character or obj:IsDescendantOf(LocalPlayer.Character) then return end
    if Players:GetPlayerFromCharacter(obj) or Players:GetPlayerFromCharacter(obj.Parent) then return end
    
    if obj:FindFirstChildOfClass("Humanoid") or obj.Name:lower():find("monster") or obj.Name:lower():find("npc") or obj.Name:lower():find("ani") or obj.Name:lower():find("teacher") then
        local highlight = Instance.new("Highlight")
        highlight.Name = "NPC_Highlight"
        highlight.Adornee = obj
        highlight.FillColor = Color3.fromRGB(255, 0, 0)
        highlight.FillTransparency = 0.5
        highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
        highlight.OutlineTransparency = 0
        highlight.Parent = obj
        
        activeHighlights[obj] = highlight
    end
end

ToggleButton.MouseButton1Click:Connect(function()
    espEnabled = not espEnabled
    if espEnabled then
        ToggleButton.Text = "ESP NPC: ON"
        ToggleButton.TextColor3 = Color3.fromRGB(0, 255, 0)
    else
        ToggleButton.Text = "ESP NPC: OFF"
        ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
        for obj, _ in pairs(activeHighlights) do
            removeESP(obj)
        end
    end
end)

task.spawn(function()
    while true do
        if espEnabled then
            for _, obj in ipairs(Workspace:GetDescendants()) do
                if obj:IsA("Model") then
                    createESP(obj)
                end
            end
        end
        task.wait(1)
    end
end)
