local Base = workspace:WaitForChild("Base")
local Bin = Base:WaitForChild("Parts"):WaitForChild("Bin")
Bin.Deposit:FireServer(game.Players.LocalPlayer:WaitForChild("Resources").Rock.Name, 1)
Bin.Withdraw:FireServer(5)

game.Players.LocalPlayer.Character.Dig.DigOre:FireServer(workspace.Deposits.Saltpeterr,true)

for i,v in pairs(workspace.Deposits:GetChildren()) do
	
end
