for i,v in pairs(workspace:GetChildren()) do
	if v.Name == "NewShip" or v.Name == "ShipTemplate" then
		if v:WaitForChild("Parts"):FindFirstChild("Round Table") and v:WaitForChild("Parts"):FindFirstChild("Bed") and v:WaitForChild("Parts"):FindFirstChild("Wooden Chair") and v:WaitForChild("Parts"):FindFirstChild("Jar") then
			v.Name = "Base"
		end
	end
end
local Base = workspace:WaitForChild("Base")

print("START!!!")

while task.wait(0.04) do
	if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.Equals) then
		print("byebye!")
		break
	end
	for i,v in pairs(game.Players.LocalPlayer.Resources:GetChildren()) do
		if v.Value >= 100 then
			local ItemToDeposit = v.Name
			for i,v in pairs(Base:WaitForChild("Parts"):GetChildren()) do
				if v.Name == "Bin" then
					local Capacity = 500
					if v.UniversalBin.Amount.Value < Capacity then
						if v.UniversalBin.Resource.Value == ItemToDeposit or v.UniversalBin.Amount.Value == 0 then
							v.Deposit:FireServer(ItemToDeposit, 100)
							break
						end
					end
				end
			end
		end
	end
end
