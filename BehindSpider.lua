loadstring([[
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
 
local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local hrp = character:WaitForChild("HumanoidRootPart")
 
local mob = workspace:WaitForChild("Spider")
local mobRoot = mob:WaitForChild("HumanoidRootPart")
 
local distancia = 5
 
RunService.Heartbeat:Connect(function()
    if mob and mobRoot and hrp then
        local mobCFrame = mobRoot.CFrame
        local posAtras = mobCFrame.Position - mobCFrame.LookVector * distancia
        hrp.CFrame = CFrame.new(posAtras, mobCFrame.Position)
    end
end)
]])()
 
