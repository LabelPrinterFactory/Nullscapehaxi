local Mouse = game.Players.LocalPlayer:GetMouse()
for i=1,1000 do
	task.wait()
	for i=1,100 do
		local t2 = {}
		table.insert(t2,{
			Mouse.Hit.Position,0.1
		})
		game.Players.LocalPlayer.Character.Dig.UpdateTerrain:FireServer(Mouse.Hit.Position)
	end
end
