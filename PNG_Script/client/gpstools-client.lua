
ESX = nil
local isMinimapEnabled = false
local bigmap = false

Citizen.CreateThread(function()
	while ESX == nil do
		TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
		Wait(50)
	end
end)

RegisterNetEvent('gpstools:setgps')
AddEventHandler('gpstools:setgps', function(pos)
	pos.x = pos.x + 0.00
	pos.y = pos.y + 0.00
	SetNewWaypoint(pos.x, pos.y)
	ESX.ShowHelpNotification(_U('gpstools_setgps_ok'))
end)

RegisterNetEvent('gpstools:getpos')
AddEventHandler('gpstools:getpos', function()
	local playerPed = PlayerPedId()
	local pos      = GetEntityCoords(playerPed)
	local heading  = GetEntityHeading(playerPed)
	local finalPos = {}
	finalPos.x = string.format("%.2f", pos.x)
	finalPos.y = string.format("%.2f", pos.y)
	finalPos.z = string.format("%.2f", pos.z)
	finalPos.h = string.format("%.2f", heading)

	local formattedText = "x = " .. finalPos.x .. ", y = " .. finalPos.y .. ", z = " .. finalPos.z .. ', h = ' .. finalPos.h
	TriggerEvent('chatMessage', '[ System ] : ', { 0, 0, 0 }, formattedText)
	print(formattedText)
end)

RegisterNetEvent('gpstools:togglegps')
AddEventHandler('gpstools:togglegps', function()
	if not isMinimapEnabled then
		SetRadarBigmapEnabled(true, false)
		isMinimapEnabled = true
	else
		SetRadarBigmapEnabled(false, false)
		isMinimapEnabled = false
	end
end)

RegisterNetEvent('gpstools:tpwaypoint')
AddEventHandler('gpstools:tpwaypoint', function()
	local playerPed = GetPlayerPed(-1)
	local blip = GetFirstBlipInfoId(8)

	if DoesBlipExist(blip) then
		local coord = GetBlipInfoIdCoord(blip)
		local groundFound, coordZ = false, 0
		local groundCheckHeights = { 0.0, 50.0, 100.0, 150.0, 200.0, 250.0, 300.0, 350.0, 400.0,450.0, 500.0, 550.0, 600.0, 650.0, 700.0, 750.0, 800.0 }

		for i, height in ipairs(groundCheckHeights) do
		
			ESX.Game.Teleport(playerPed, {
				x = coord.x,
				y = coord.y,
				z = height
			})
			ESX.ShowNotification("~h~~g~Shoma Be Marker Mored Nazar Khod Teleport Shodid!")
			local foundGround, z = GetGroundZFor_3dCoord(coord.x, coord.y, height)
			if foundGround then
				coordZ = z + 3
				groundFound = true
				break
			end
		end
		if not groundFound then
			coordZ = 100
			TriggerEvent('esx:addWeapon', 'GADGET_PARACHUTE', 0)
		end
		ESX.Game.Teleport(playerPed, {
			x = coord.x,
			y = coord.y,
			z = coordZ
		})
	else
	ESX.ShowNotification("~h~~r~Markeri Baraye Teleport Shodan Vojoud Nadarad!")
end
end)

Citizen.CreateThread(function()
    while true do
        Wait(0)
        local player = GetPlayerPed(-1)
        if(IsPedInAnyVehicle(player, false)) then
            local speed = GetEntitySpeed(player);
			local kmh = speed * 3.6;
			if kmh > 100 then
                if bigmap == true then
			        SetRadarZoomLevelThisFrame(600 + kmh)
			    else						
			        SetRadarZoomLevelThisFrame(50 + kmh)
			    end
			end
        else
           
        end

		if bigmap then
		    SetBigmapActive(true,false)
		else
		    SetBigmapActive(false,false)
		end

		if IsControlJustReleased(1,82) then
		    if bigmap then
		        bigmap = false
				ESX.ShowNotification("~h~~o~Small Map Faal Shod")
		    else
		        bigmap = true
				ESX.ShowNotification("~h~~o~Big Map Faal Shod")
		    end
		end
    end
end)
