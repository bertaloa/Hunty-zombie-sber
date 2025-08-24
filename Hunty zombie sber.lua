-- // SBER HUB COMPLETO - ESP Full Body Mobs
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local CoreGui = game:GetService("CoreGui")
local Teams = game:GetService("Teams")

-- Variables
local WalkSpeedValue = 80
local WalkSpeedEnabled = false
local NoclipEnabled = false
local ESPMobsEnabled = false
local AttackMobEnabled = false

-- GUI
local ScreenGui = Instance.new("ScreenGui", CoreGui)
ScreenGui.Name = "SBER_MENU"

local FloatBtn = Instance.new("TextButton")
FloatBtn.Size = UDim2.new(0,120,0,40)
FloatBtn.Position = UDim2.new(0,20,0,200)
FloatBtn.Text = "SBER MENU"
FloatBtn.BackgroundColor3 = Color3.fromRGB(0,162,255)
FloatBtn.TextColor3 = Color3.fromRGB(255,255,255)
FloatBtn.TextScaled = true
FloatBtn.Active = true
FloatBtn.Draggable = true
FloatBtn.Parent = ScreenGui

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0,350,0,300)
Frame.Position = UDim2.new(0.5,-175,0.5,-150)
Frame.BackgroundColor3 = Color3.fromRGB(20,20,40)
Frame.Visible = false
Frame.Active = true
Frame.Draggable = true
Frame.Parent = ScreenGui

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,0,0,40)
Title.Position = UDim2.new(0,0,0,0)
Title.BackgroundTransparency = 1
Title.Font = Enum.Font.SourceSansBold
Title.TextScaled = true
Title.Text = "SBER HUB"
Title.TextColor3 = Color3.fromRGB(0,200,255)
Title.Parent = Frame

-- Crear toggle
local function CreateToggle(name, y, getVar, setVar, applyFunc)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0,260,0,30)
    btn.Position = UDim2.new(0,20,0,y)
    btn.BackgroundColor3 = Color3.fromRGB(0,100,200)
    btn.TextColor3 = Color3.new(1,1,1)
    btn.Text = name.." [OFF]"
    btn.Parent = Frame

    btn.MouseButton1Click:Connect(function()
        local value = not getVar()
        setVar(value)
        btn.Text = name.." ["..(value and "ON" or "OFF").."]"
        if applyFunc then applyFunc(value) end
    end)
end

-- WalkSpeed constante
RunService.RenderStepped:Connect(function()
    local char = LocalPlayer.Character
    if char and char:FindFirstChildOfClass("Humanoid") and WalkSpeedEnabled then
        char.Humanoid.WalkSpeed = WalkSpeedValue
    end
end)

-- Noclip
local function applyNoclip(state)
    if state then
        RunService.Stepped:Connect(function()
            if LocalPlayer.Character then
                for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                    end
                end
            end
        end)
    end
end

-- ESP Full Body para mobs (usando Highlight)
RunService.RenderStepped:Connect(function()
    if ESPMobsEnabled then
        for _, mob in pairs(Workspace:GetDescendants()) do
            if mob:IsA("Model") and mob:FindFirstChild("HumanoidRootPart") then
                local mobPlayer = Players:GetPlayerFromCharacter(mob)
                if not mobPlayer then
                    local highlight = mob:FindFirstChild("SBER_HIGHLIGHT")
                    if not highlight then
                        highlight = Instance.new("Highlight")
                        highlight.Adornee = mob
                        highlight.FillColor = Color3.fromRGB(0,255,0) -- color verde
                        highlight.FillTransparency = 0.5
                        highlight.OutlineTransparency = 1
                        highlight.Name = "SBER_HIGHLIGHT"
                        highlight.Parent = mob
                    end
                end
            end
        end
    else
        -- Desactivar ESP
        for _, mob in pairs(Workspace:GetDescendants()) do
            local h = mob:FindFirstChild("SBER_HIGHLIGHT")
            if h then
                h:Destroy()
            end
        end
    end
end)

-- Attack Mob seguro para team
local function attackMob(state)
    _G.SBER_ATTACK = state
    task.spawn(function()
        while _G.SBER_ATTACK do
            task.wait()
            local char = LocalPlayer.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            local humanoid = char and char:FindFirstChildOfClass("Humanoid")
            local myTeam = LocalPlayer.Team
            if hrp and humanoid and humanoid.Health > 0 then
                for _, mob in pairs(Workspace:GetDescendants()) do
                    if mob:IsA("Model") and mob:FindFirstChild("HumanoidRootPart") then
                        local mobPlayer = Players:GetPlayerFromCharacter(mob)
                        if not mobPlayer or mobPlayer.Team ~= myTeam then
                            hrp.CFrame = mob.HumanoidRootPart.CFrame + Vector3.new(0,5,0)
                        end
                    end
                end
            end
        end
    end)
end

-- Crear toggles
CreateToggle("WalkSpeed", 50, function() return WalkSpeedEnabled end, function(v) WalkSpeedEnabled=v end, nil)
CreateToggle("Noclip", 90, function() return NoclipEnabled end, function(v) NoclipEnabled=v end, applyNoclip)
CreateToggle("ESP Mobs", 130, function() return ESPMobsEnabled end, function(v) ESPMobsEnabled=v end, nil)
CreateToggle("Attack Mob", 170, function() return AttackMobEnabled end, function(v) AttackMobEnabled=v end, attackMob)

-- Abrir/Cerrar menú
FloatBtn.MouseButton1Click:Connect(function()
    Frame.Visible = not Frame.Visible
end) con este pero ufucalo
