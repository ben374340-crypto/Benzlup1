– HUB BETA by bencutololden

local Players = game:GetService(“Players”) local player =
Players.LocalPlayer local char = player.Character or
player.CharacterAdded:Wait() local hum = char:WaitForChild(“Humanoid”)
local root = char:WaitForChild(“HumanoidRootPart”)

– SETTINGS local Settings = { AutoFarm = false, KillAura = false, Magnet
= false, AutoBone = false,

    Weapon = "Melee",

    Speed = false,
    Jump = false,

    WalkSpeed = 50,
    JumpPower = 100

}

– UI BASE local gui = Instance.new(“ScreenGui”) gui.Name = “DevHubPro”
gui.Parent = game.CoreGui

local main = Instance.new(“Frame”,gui) main.Size =
UDim2.new(0,520,0,360) main.Position = UDim2.new(0.5,-260,0.5,-180)
main.BackgroundColor3 = Color3.fromRGB(25,25,25)

local title = Instance.new(“TextLabel”,main) title.Size =
UDim2.new(1,0,0,40) title.Text = “DEV HUB PRO” title.TextScaled = true
title.BackgroundColor3 = Color3.fromRGB(20,20,20) title.TextColor3 =
Color3.new(1,1,1)

– BUTTON FUNCTION local function Button(text,pos,callback) local b =
Instance.new(“TextButton”,main) b.Size = UDim2.new(0,230,0,35)
b.Position = pos b.Text = text b.BackgroundColor3 =
Color3.fromRGB(45,45,45) b.TextColor3 = Color3.new(1,1,1)

    b.MouseButton1Click:Connect(callback)

end

– FARM TAB Button(“Auto Farm”,UDim2.new(0,10,0,60),function()
Settings.AutoFarm = not Settings.AutoFarm end)

Button(“Kill Aura”,UDim2.new(0,10,0,100),function() Settings.KillAura =
not Settings.KillAura end)

Button(“Magnet Enemy”,UDim2.new(0,10,0,140),function() Settings.Magnet =
not Settings.Magnet end)

Button(“Auto Bone”,UDim2.new(0,10,0,180),function() Settings.AutoBone =
not Settings.AutoBone end)

– COMBAT TAB Button(“Use Melee”,UDim2.new(0,270,0,60),function()
Settings.Weapon = “Melee” end)

Button(“Use Sword”,UDim2.new(0,270,0,100),function() Settings.Weapon =
“Sword” end)

Button(“Use Gun”,UDim2.new(0,270,0,140),function() Settings.Weapon =
“Gun” end)

Button(“Use Fruit”,UDim2.new(0,270,0,180),function() Settings.Weapon =
“Fruit” end)

– TELEPORT Button(“Teleport Turtle
Island”,UDim2.new(0,10,0,240),function() root.CFrame =
CFrame.new(-12000,400,-9000) end)

Button(“Teleport Hydra Island”,UDim2.new(0,10,0,280),function()
root.CFrame = CFrame.new(5750,600,-300) end)

Button(“Teleport Castle Island”,UDim2.new(0,270,0,240),function()
root.CFrame = CFrame.new(-5000,300,-2500) end)

– MISC Button(“Speed Boost”,UDim2.new(0,270,0,280),function()
Settings.Speed = not Settings.Speed end)

Button(“High Jump”,UDim2.new(0,270,0,320),function() Settings.Jump = not
Settings.Jump end)

– MAIN LOOP while task.wait(0.2) do

    if Settings.Speed then
        hum.WalkSpeed = Settings.WalkSpeed
    else
        hum.WalkSpeed = 16
    end

    if Settings.Jump then
        hum.JumpPower = Settings.JumpPower
    else
        hum.JumpPower = 50
    end

    if Settings.KillAura then
        for _,enemy in pairs(workspace.Enemies:GetChildren()) do

            if enemy:FindFirstChild("HumanoidRootPart")
            and enemy:FindFirstChild("Humanoid")
            and enemy.Humanoid.Health > 0 then

                local dist = (enemy.HumanoidRootPart.Position-root.Position).Magnitude

                if dist < 25 then
                    print("Attack with "..Settings.Weapon)
                end

                if Settings.Magnet then
                    enemy.HumanoidRootPart.CFrame = root.CFrame * CFrame.new(0,0,-5)
                end

            end

        end
    end

end
