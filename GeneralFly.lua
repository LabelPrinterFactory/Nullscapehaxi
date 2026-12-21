task.wait(3)
local C
local Gyro = Instance.new("BodyGyro",game.Players.LocalPlayer.Character.HumanoidRootPart)
Gyro.MaxTorque = Vector3.one*60000
Gyro.P = 60000
local BodyVel = Instance.new("BodyVelocity",game.Players.LocalPlayer.Character.HumanoidRootPart)
BodyVel.MaxForce = Vector3.one*60000000
BodyVel.Velocity = Vector3.zero
local Speed = 10000
C = game["Run Service"].RenderStepped:Connect(function(deltaTime: number) 
	local char = game.Players.LocalPlayer.Character
	if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.Equals) or char == nil then
		C:Disconnect()
		Gyro:Destroy()
		BodyVel:Destroy()
	end
	Gyro.CFrame = game.Workspace.CurrentCamera.CFrame
	BodyVel.Velocity = Vector3.zero
	Speed = 100
	if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.LeftShift) then
		Speed = 10000
	end
	if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.RightShift) then
		Speed = 1000
	end
	if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.W) then
		BodyVel.Velocity += game.Workspace.CurrentCamera.CFrame.LookVector * Speed
	end
	if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.A) then
		BodyVel.Velocity += game.Workspace.CurrentCamera.CFrame.RightVector * -Speed
	end
	if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.S) then
		BodyVel.Velocity += game.Workspace.CurrentCamera.CFrame.LookVector * -Speed
	end
	if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.D) then
		BodyVel.Velocity += game.Workspace.CurrentCamera.CFrame.RightVector * Speed
	end
end)
