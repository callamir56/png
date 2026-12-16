ESX = nil
local zones = {
	{ ['x'] = 306.18, ['y'] = -587.54, ['z'] = 43.28},
	{ ['x'] = -358.53, ['y'] = -119.32, ['z'] = 38.7},
	{ ['x'] = 109.191, ['y'] = -201.8742, ['z'] = 54.84},
	{ ['x'] = 221.9, ['y'] = -794.75, ['z'] = 30.71},
	{ ['x'] = 448.3, ['y'] = -985.75, ['z'] = 25.27},
	{ ['x'] = -1141.522, ['y'] = -839.2194, ['z'] = 14.7151},
	{ ['x'] = 1450.878, ['y'] = 6547.764, ['z'] = 15.16022},
}

Citizen.CreateThread(function()
	while ESX == nil do
		TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
		Citizen.Wait(0)
	end
end)

local PlayerData = {}

RegisterNetEvent('esx:playerLoaded')
AddEventHandler('esx:playerLoaded', function(xPlayer)
  PlayerData = xPlayer
end)

RegisterNetEvent('esx:setjob')
AddEventHandler('esx:setjob', function(job)
  PlayerData.job = job
end)

local PlayerInZone = false
local PlayerOutZone = false
local ZoneSize = 1


Citizen.CreateThread(function()
	while not NetworkIsPlayerActive(PlayerId()) do
		Citizen.Wait(0)
	end
	
	while true do
		local playerPed = GetPlayerPed(-1)
		local x, y, z = table.unpack(GetEntityCoords(playerPed, true))
		local minDistance = 100000
		for i = 1, #zones, 1 do
			dist = Vdist(zones[i].x, zones[i].y, zones[i].z, x, y, z)
			if dist < minDistance then
				minDistance = dist
				ZoneSize = i
			end
		end
		Citizen.Wait(15000)
	end
end)


local PInZone = false
Citizen.CreateThread(function()
 	while true do
        Citizen.Wait(1000)
		local Player = GetPlayerPed(-1)
		local Vehicle = GetVehiclePedIsIn(Player,false)
		if PInZone == true then
			SetEntityMaxSpeed(Vehicle, 1611.4480)
		end
	end
end)

Citizen.CreateThread(function()
 	while not NetworkIsPlayerActive(PlayerId()) do
 		Citizen.Wait(0)
 	end
	while true do
		Citizen.Wait(0)
		local Player = GetPlayerPed(-1)
		local Vehicle = GetVehiclePedIsIn(Player,false)
		local x,y,z = table.unpack(GetEntityCoords(Player, true))
		local dist = Vdist(zones[ZoneSize].x, zones[ZoneSize].y, zones[ZoneSize].z, x, y, z)
		if PlayerData.job ~= nil and PlayerData.job.name == 'police' then
			PlayerInZone = false
		elseif PlayerData.job ~= nil and PlayerData.job.name == 'rvr' then
			PlayerInZone = false
		elseif PlayerData.job ~= nil and PlayerData.job.name == 'sheriff' then
			PlayerInZone = false
		elseif PlayerData.job ~= nil and PlayerData.job.name == 'fbi' then
			PlayerInZone = false
		else
			if dist <= 80.0 then
				if not PlayerInZone then																			
					NetworkSetFriendlyFireOption(false)
					PInZone = true
					SetEntityMaxSpeed(Vehicle, 16.50)
					ClearPlayerWantedLevel(PlayerId())
					SetCurrentPedWeapon(Player,GetHashKey("WEAPON_STUNGUN"),true)
					PlayerInZone = true
					PlayerOutZone = false
				end
			else
				if not PlayerOutZone then
					PInZone = false
					maxSpeed = GetVehicleHandlingFloat(Vehicle,"CHandlingData","fInitialDriveMaxFlatVel")
					SetEntityMaxSpeed(Vehicle, maxSpeed)
					NetworkSetFriendlyFireOption(true)
					PlayerOutZone = true
					PlayerInZone = false
				end
			end
		end
		if PlayerInZone then
			DisableControlAction(2, 37, true)
			DisableControlAction(1, 140, true)
			DisableControlAction(1, 141, true)
			DisableControlAction(1, 142, true)
			DisableControlAction(1, 6, true)
			DisablePlayerFiring(Player,true)
      		DisableControlAction(0, 106, true)
			if IsDisabledControlJustPressed(2, 37) then
				SetCurrentPedWeapon(Player,GetHashKey("WEAPON_UNARMED"),true)
			end
			if IsDisabledControlJustPressed(0, 106) or IsDisabledControlJustPressed(1, 140) then
				SetCurrentPedWeapon(Player,GetHashKey("WEAPON_UNARMED"),true)
			end
		end
	 	if DoesEntityExist(Player) then	      
	 	end
	end
end)