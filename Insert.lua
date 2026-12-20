local Base = workspace:WaitForChild("Base")
local Bin = Base:WaitForChild("Parts"):WaitForChild("Bin")
Bin.Deposit:FireServer(game.Players.LocalPlayer:WaitForChild("Resources").Rock.Name, 1)
Bin.Withdraw:FireServer(5)

game.Players.LocalPlayer.Character.Dig.DigOre:FireServer(workspace.Deposits.Saltpeterr,true)

local dist = 9000
local cur = nil
for i,v in pairs(workspace.Deposits:GetChildren()) do
	if v.Name == "Coal" then
		local curdist = (game.Players.LocalPlayer.Character.PrimaryPart.Position-v.Position).Magnitude
		if curdist < dist then
			dist = curdist
			cur = v
		end
	end
end
print(cur)
