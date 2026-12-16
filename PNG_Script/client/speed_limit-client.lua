local useMph = false
local speedLimited = false
local resetSpeedOnEnter = true
local maxSpeed = 0.0
local cruise = 0.0

Citizen.CreateThread(function()
  while true do
    Wait(100)
    local playerPed = GetPlayerPed(-1)
    local vehicle = GetVehiclePedIsIn(playerPed,false)
    if vehicle ~= 0 and GetPedInVehicleSeat(vehicle, -1) == playerPed and IsPedInAnyVehicle(playerPed, false) then

      if resetSpeedOnEnter then
        maxSpeed = GetVehicleHandlingFloat(vehicle,"CHandlingData","fInitialDriveMaxFlatVel")
        SetEntityMaxSpeed(vehicle, maxSpeed)
        resetSpeedOnEnter = false
        speedLimited = false
      end

    else
      resetSpeedOnEnter = true
    end
  end
end)

AddEventHandler('onKeyUP',function(key)
  if key == "b" then
    local playerPed = GetPlayerPed(-1)
    local vehicle = GetVehiclePedIsIn(playerPed,false)
    if GetPedInVehicleSeat(vehicle, -1) == playerPed and IsPedInAnyVehicle(playerPed, false) then
    
      if speedLimited then
		speedLimited = false
        maxSpeed = GetVehicleHandlingFloat(vehicle,"CHandlingData","fInitialDriveMaxFlatVel")
        SetEntityMaxSpeed(vehicle, maxSpeed)
        ESX.ShowNotification("~h~~p~Mahdoudiat Sorat Khamoush Shod")
      elseif not speedLimited then
		speedLimited = true
        cruise = GetEntitySpeed(vehicle)
        SetEntityMaxSpeed(vehicle, cruise)
        if useMph then
			cruise = math.floor(cruise * 2.23694 + 0.5)
			ESX.ShowNotification("~b~Sorat Shoma Roye ~g~"..cruise.."~b~ Mph Mahdoud Shod.")
        else
			cruise = math.floor(cruise * 3.6 + 0.5)
			ESX.ShowNotification("~b~Sorat Shoma Roye ~g~"..cruise.."~b~ KM Mahdoud Shod.")
        end
      end
    else
      resetSpeedOnEnter = true
    end
  end
end)