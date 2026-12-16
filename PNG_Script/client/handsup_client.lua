handsup = false
active = true
Citizen.CreateThread(function()
	local dict = "missfra1mcs_2_crew_react"
	RequestAnimDict(dict)
	while not HasAnimDictLoaded(dict) do
		Wait(10)
	end

	while true do
		Wait(10)
		    if IsPedReloading(GetPlayerPed(-1)) then
			 active = false
			 Citizen.SetTimeout(3000, function()
			 active = true

			end)
		end	
	end
end)


AddEventHandler('handappstate',function(state)
	active = state
end)

AddEventHandler("onKeyDown", function(key)
	local dict = "missfra1mcs_2_crew_react"
	if key == "x" and ESX.GetPlayerData()['IsDead'] ~= 1 and active then
		if not handsup then
			TaskPlayAnim(PlayerPedId(), dict, "handsup_standing_base", 8.0, 8.0, -1, 50, 0, false, false, false)
			handsup = true
			Citizen.CreateThread(function()
				while true do 
					Wait(0)
					if IsEntityPlayingAnim(GetPlayerPed(-1), dict,"handsup_standing_base", 3) then
						DisableControlAction(0, 37, true)
						DisableControlAction(0, 25, true)
						DisablePlayerFiring(PlayerPedId(), true)
					end
					if handsup and IsPedInAnyVehicle(GetPlayerPed(-1), false) then
						handsup = false
						ClearPedTasks(PlayerPedId())
					end
				end
			end)
		else
			handsup = false
			ClearPedTasks(PlayerPedId())
		end	
    end
end)


