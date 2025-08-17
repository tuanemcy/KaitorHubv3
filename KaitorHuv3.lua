-- KaitorHub Kill Aura (không cần biết tên)
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")

local range = 200 -- chỉnh max range kill aura (m)

local function equipAxe()
    local axe = LocalPlayer.Backpack:FindFirstChild("Old Axe")
    if axe then
        axe.Parent = LocalPlayer.Character
    end
end

-- Kill Aura Loop
spawn(function()
    while task.wait(0.1) do
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not hrp then continue end

        for _, obj in pairs(workspace:GetChildren()) do
            if obj:FindFirstChild("Humanoid") and obj:FindFirstChild("HumanoidRootPart") then
                if obj ~= LocalPlayer.Character and obj.Humanoid.Health > 0 then
                    local dist = (hrp.Position - obj.HumanoidRootPart.Position).Magnitude
                    if dist <= range then
                        equipAxe()
                        local tool = LocalPlayer.Character:FindFirstChild("Old Axe")
                        if tool then
                            tool:Activate()
                        end
                    end
                end
            end
        end
    end
end)
