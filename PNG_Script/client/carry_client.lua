local carryingBackInProgress = false
local carryAnimNamePlaying = ""
local carryAnimDictPlaying = ""
local carryControlFlagPlaying = 0
local Requests = {}

RegisterNetEvent('CarryPeople:DaryaftDarkhast')
AddEventHandler('CarryPeople:DaryaftDarkhast', function(Sender)
	table.insert(Requests, Sender)
end)

RegisterCommand("carry", function(source, args)
	if not carryingBackInProgress then
		local closestPlayer = GetClosestPlayer(2)
		if closestPlayer ~= -1 and closestPlayer ~= nil then
			TriggerServerEvent('CarryPeople:ErsalDarkhast', GetPlayerServerId(closestPlayer))
		else
			TriggerEvent("chatMessage", "[ Carry ] ", {255, 0, 0}, "^0Hich Fardi Nazdik Shoma Baraye Ersal Darkhast Nist!")
		end
	else
		carryingBackInProgress = false
		ClearPedSecondaryTask(PlayerPedId())
		DetachEntity(PlayerPedId(), true, false)
		local closestPlayer = GetClosestPlayer(2)
		target = GetPlayerServerId(closestPlayer)
		if target ~= 0 then 
			TriggerServerEvent("CarryPeople:stop", target)
		end
	end
end, false)

RegisterCommand('acarry', function(source, args)
	if args[1] then
		if tonumber(args[1]) then
			local Sender = tonumber(args[1])
			local Find = false
			for i=1, #Requests, 1 do
				if Requests[i] == Sender then
					Find = true
					break
				end
			end
			if Find then
				local player = PlayerPedId()	
				local targetPed = GetPlayerPed(GetPlayerFromServerId(Sender))
				if targetPed ~= -1 and targetPed ~= nil then
					local coords       = GetEntityCoords(player)
					local targetCoords = GetEntityCoords(targetPed)
					local distance     = GetDistanceBetweenCoords(targetCoords, coords.x, coords.y, coords.z, true)
					if distance < 2.0 then
						Requests = {}
						TriggerServerEvent('CarryPeople:Accept', Sender)
					else
						TriggerEvent("chatMessage", "[ Carry ] ", {255, 0, 0}, "^0Player Az Shoma Door Shode!")
					end
				else
					table.remove(Requests, Sender)
					TriggerEvent("chatMessage", "[ Carry ] ", {255, 0, 0}, "^0Player Vojod Nadarad")
				end
			else
				TriggerEvent("chatMessage", "[ Carry ] ", {255, 0, 0}, "^0In ID Be Shoma ^2Darkhast Carry ^1Nadade ^0Ast!")
			end
		else
			TriggerEvent("chatMessage", "[ Carry ] ", {255, 0, 0}, "^0Shoma Dar Ghesmat ^1ID ^0Bayad ^2Adad ^0Vared Konid")
		end
	else
		TriggerEvent("chatMessage", "[ Carry ] ", {255, 0, 0}, "^0Shoma Dar Ghesmat ^1Aval ^0Bayad ^2ID ^0Vared Konid")
	end
end, false)

RegisterNetEvent('CarryPeople:Accepted')
AddEventHandler('CarryPeople:Accepted', function(Target)
	local player = PlayerPedId()	
	lib = 'missfinale_c2mcs_1'
	anim1 = 'fin_c2_mcs_1_camman'
	lib2 = 'nm'
	anim2 = 'firemans_carry'
	distans = 0.15
	distans2 = 0.27
	height = 0.63
	spin = 0.0		
	length = 100000
	controlFlagMe = 49
	controlFlagTarget = 33
	animFlagTarget = 1
	local targetPed = GetPlayerPed(GetPlayerFromServerId(Target))
	carryingBackInProgress = true
	TriggerServerEvent('CarryPeople:sync', lib, lib2, anim1, anim2, distans, distans2, height, Target, length, spin, controlFlagMe, controlFlagTarget, animFlagTarget)
end)

RegisterNetEvent('CarryPeople:syncTarget')
AddEventHandler('CarryPeople:syncTarget', function(target, animationLib, animation2, distans, distans2, height, length,spin,controlFlag)
	local playerPed = PlayerPedId()
	local targetPed = GetPlayerPed(GetPlayerFromServerId(target))
	carryingBackInProgress = true
	RequestAnimDict(animationLib)

	while not HasAnimDictLoaded(animationLib) do
		Wait(10)
	end
	if spin == nil then spin = 180.0 end
	AttachEntityToEntity(PlayerPedId(), targetPed, 0, distans2, distans, height, 0.5, 0.5, spin, false, false, false, false, 2, false)
	if controlFlag == nil then controlFlag = 0 end
	TaskPlayAnim(playerPed, animationLib, animation2, 8.0, -8.0, length, controlFlag, 0, false, false, false)
	carryAnimNamePlaying = animation2
	carryAnimDictPlaying = animationLib
	carryControlFlagPlaying = controlFlag
end)

RegisterNetEvent('CarryPeople:syncMe')
AddEventHandler('CarryPeople:syncMe', function(animationLib, animation,length,controlFlag,animFlag)
	local playerPed = PlayerPedId()
	RequestAnimDict(animationLib)

	while not HasAnimDictLoaded(animationLib) do
		Wait(10)
	end
	Wait(500)
	if controlFlag == nil then controlFlag = 0 end
	TaskPlayAnim(playerPed, animationLib, animation, 8.0, -8.0, length, controlFlag, 0, false, false, false)
	carryAnimNamePlaying = animation
	carryAnimDictPlaying = animationLib
	carryControlFlagPlaying = controlFlag
end)

RegisterNetEvent('CarryPeople:cl_stop')
AddEventHandler('CarryPeople:cl_stop', function()
	carryingBackInProgress = false
	ClearPedSecondaryTask(PlayerPedId())
	DetachEntity(PlayerPedId(), true, false)
end)

Citizen.CreateThread(function()
	while true do
		if carryingBackInProgress then 
			while not IsEntityPlayingAnim(PlayerPedId(), carryAnimDictPlaying, carryAnimNamePlaying, 3) do
				TaskPlayAnim(PlayerPedId(), carryAnimDictPlaying, carryAnimNamePlaying, 8.0, -8.0, 100000, carryControlFlagPlaying, 0, false, false, false)
				Wait(10)
			end
		end
		Wait(0)
	end
end)

function GetPlayers()
    local players = {}

    for i = 0, 255 do
        if NetworkIsPlayerActive(i) then
            table.insert(players, i)
        end
    end

    return players
end

function GetClosestPlayer(radius)
    local players = GetPlayers()
    local closestDistance = -1
    local closestPlayer = -1
    local ply = PlayerPedId()
    local plyCoords = GetEntityCoords(ply, 0)

    for index,value in ipairs(players) do
        local target = GetPlayerPed(value)
        if(target ~= ply) then
            local targetCoords = GetEntityCoords(GetPlayerPed(value), 0)
            local distance = GetDistanceBetweenCoords(targetCoords['x'], targetCoords['y'], targetCoords['z'], plyCoords['x'], plyCoords['y'], plyCoords['z'], true)
            if(closestDistance == -1 or closestDistance > distance) then
                closestPlayer = value
                closestDistance = distance
            end
        end
    end
	if closestDistance <= radius then
		return closestPlayer
	else
		return nil
	end
end