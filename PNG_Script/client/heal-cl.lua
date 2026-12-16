marker = {
	Medic = { coords = vector3(322.2237, -590.9171, 42.58407), type = 1, size = { 2.0,2.0, 0.5 },color = { 0, 96, 255, 100 }, dis = 10 },
	Police = { coords = vector3(484.0971, -987.8967, 29.98964),type = 1, size = { 2.0,2.0, 0.5 },color = { 0, 96, 255, 100 }, dis = 10 },
}

local near = { active = false }
ESX = nil


Citizen.CreateThread(function()
	while ESX == nil do
		TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
		Citizen.Wait(0)
	end
end)


DisplayHelpText = function(str)
	SetTextComponentFormat("STRING")
	AddTextComponentString(str)
	DisplayHelpTextFromStringLabel(0, 0, 1, -1)
end
Citizen.CreateThread(function()
	while true do
		Citizen.Wait(5)
		if near.active then

			DrawMarker(near.type, near.coords, 0.0, 0.0, 0.0, 0, 0.0, 0.0, near.sizeX, near.sizeY, near.sizeZ,
				near.colorR, near.colorG, near.colorB, near.colorA, true,
				true, 2,
				true,
				false, false, false)
				if GetDistanceBetweenCoords(GetEntityCoords(GetPlayerPed(-1)), near.coords, true) <= 1 then
					DisplayHelpText('Press [ E ] For Healing')
					if IsControlJustPressed(0, 38) then
						PNG_Start()
					end

				end
			
				
		else
			Citizen.Wait(500)
		end
	end
end)
function NearAny()
	local coords = GetEntityCoords(PlayerPedId())
	for k, zone in pairs(marker) do
		if Vdist(zone.coords, coords) < zone.dis then
			near = {
				active = true,
				coords = zone.coords,
				type = zone.type,
				sizeX = zone.size[1],
				sizeY = zone.size[2],
				sizeZ = zone.size[3],
				colorR = zone.color[1],
				colorG = zone.color[2],
				colorB = zone.color[3],
				colorA = zone.color[4]
			}
			return
		end
	end
	near = { active = false }
end

Citizen.CreateThread(function()
	while true do
		Citizen.Wait(500)
		NearAny()
	end
end)



function PNG_Start()
	ESX.TriggerServerCallback('PNG_healing:system', function(CopsConnected)
		if CopsConnected < 3 then
			ESX.TriggerServerCallback('PNG_healing:moneyamount', function(moneys)
				if moneys then
					local playerheal = GetEntityHealth(PlayerPedId())
					SetEntityHealth(PlayerPedId(), playerheal + 50)
					TriggerEvent('esx:showNotification', 'Shoma Heal Shodid')
					TriggerServerEvent('PNG_healing:removemoney')
				else
					TriggerEvent('esx:showNotification', 'Pool Shoma Baraye Darman Kafi Nmibashad')
				end
			end)
		else
			TriggerEvent('esx:showNotification', 'Bishtar Az 2 Medic Dar Shahr Hast')
		end
	end)
end
