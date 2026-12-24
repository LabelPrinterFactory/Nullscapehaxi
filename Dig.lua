



task.wait(1)
local Base = workspace:WaitForChild("Base")

for i,v in pairs(workspace:GetChildren()) do
	if v.Name == "NewShip" or v.Name == "ShipTemplate" then
		if v:WaitForChild("Parts"):FindFirstChild("Atlas Rocket Engine") and v:WaitForChild("Parts"):FindFirstChild("Tarmac") then
			v.Name = "MyRocketShipLOLZZZ"
		end
	end
end
local Rocket = workspace:WaitForChild("MyRocketShipLOLZZZ")

print("START!!!")

local Target
local Interval = 0

local Mouse = game.Players.LocalPlayer:GetMouse()

while task.wait(0.04) do
	if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.Equals) then
		print("byebye!")
		break
	end
	
	local t2 = {}
	table.insert(t2,{
		Mouse.Hit.Position,0.1
	})
	game.Players.LocalPlayer.Character.Dig.UpdateTerrain:FireServer(Mouse.Hit.Position)
	
	for i=1,2 do


		Interval += 1

		if Interval == 10 then
			Interval = 0

			local dist = 9000
			local cur = nil
			for i,v in pairs(workspace.Deposits:GetChildren()) do
				if v.Name == "Saltpeter" or v.Name == "Coal" or v.Name == "Petroleum" then
					local Inst = v
					if v.Name == "Saltpeter" then
						Inst = nil
						local find = v:FindFirstChild("Saltpeter")
						if find then
							Inst = find
						end
					end
					if Inst ~= nil then

						local curdist = (game.Players.LocalPlayer.Character.PrimaryPart.Position-Inst.Position).Magnitude
						if curdist < dist and game.Players.LocalPlayer.Resources:FindFirstChild(v.Name).Value < 75 then
							dist = curdist
							cur = Inst
						end

					end
				end
			end

			Target = cur

		end

		if Target then
			if Target.Parent ~= nil then
				print("WE DIGGIN DEEZ")
				game.Players.LocalPlayer.Character.Dig.DigOre:FireServer(Target,true)
			end
		end

		for i,v in pairs(workspace.DroppedItems:GetChildren()) do
			if v:IsA("BasePart") then
				game.Players.LocalPlayer.Character:PivotTo(v.CFrame)
				task.wait(0.016)
			end
		end

		for i,v in pairs(game.Players.LocalPlayer.Resources:GetChildren()) do
			if v.Value >= 35 then
				local ItemToDeposit = v.Name
				for i,v in pairs(Base:WaitForChild("Parts"):GetChildren()) do
					if v.Name == ItemToDeposit.."Storage" then
						local Capacity = 500
						if v.UniversalBin.Amount.Value < Capacity then
							if v.UniversalBin.Resource.Value == ItemToDeposit or v.UniversalBin.Amount.Value == 0 then
								v.Deposit:FireServer(ItemToDeposit, 35)
								break
							end
						end
					end
				end
			end
		end



	end
end












--[[local Bin = Base:WaitForChild("Parts"):WaitForChild("Bin")
Bin.Deposit:FireServer(game.Players.LocalPlayer:WaitForChild("Resources").Rock.Name, 1)
Bin.Withdraw:FireServer(5)

game.Players.LocalPlayer.Character.Dig.DigOre:FireServer(workspace.Deposits.Saltpeter,true)--]]

--game.Players.LocalPlayer.Character.Dig.UpdateTerrain:FireServer(Vector3.zero,{Vector3.zero,0.05})
