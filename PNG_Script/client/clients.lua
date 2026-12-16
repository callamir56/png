local passengerDriveBy = true

Citizen.CreateThread(function()
    while true do
        N_0x4757f00bc6323cfe(-1553120962, 0.0) 
        Wait(0)
    end
end)

RegisterCommand('hash', function(source, args, RawCommand)
    local model = GetHashKey(args[1])
    print(model)
end)


Citizen.CreateThread(function()
	while true do
		Wait(500)
		playerPed = GetPlayerPed(-1)
		car = GetVehiclePedIsIn(playerPed, false)
		if car then
			if GetPedInVehicleSeat(car, -1) == playerPed then
				SetPlayerCanDoDriveBy(PlayerId(), false)
			elseif passengerDriveBy then
				SetPlayerCanDoDriveBy(PlayerId(), true)
			else
				SetPlayerCanDoDriveBy(PlayerId(), false)
			end
		end
	end
end)

Citizen.CreateThread(function()
	while true do
		Citizen.Wait(0)
		SetCanAttackFriendly(GetPlayerPed(-1), true, false)
		NetworkSetFriendlyFireOption(true)
	end
end)


local crouched = false
local isPressing = false

AddEventHandler("onKeyDown", function(key)
	if key == "lcontrol" then
        DisableControlAction(0,36,true)
        isPressing = true
        disableAction()
		local ped = PlayerPedId()
		if IsPedOnFoot(ped) and not IsPedJumping(ped) and not IsPedFalling(ped) then
            RequestAnimSet( "move_ped_crouched" )
            while not HasAnimSetLoaded("move_ped_crouched") do 
                Wait(100)
            end 
            if crouched then 
                crouched = false 
                ResetPedMovementClipset(ped, 0)
            elseif crouched == false then
                crouched = true 
                SetPedMovementClipset(ped, "move_ped_crouched", 0.25)
            end
		end
    end
end)

AddEventHandler("onKeyUP", function(key)
    if key == "lcontrol" and isPressing then
        isPressing = false
	end
end)

function disableAction()
    Citizen.CreateThread(function()
        while isPressing do
            Wait(150)
            DisableControlAction(0,36,true)
        end
    end)
end

Citizen.CreateThread(function()
	while true do
		Citizen.Wait(0)
		HideHudComponentThisFrame(3) 
		HideHudComponentThisFrame(4) 
		HideHudComponentThisFrame(2) 
		HideHudComponentThisFrame(9) 
		HideHudComponentThisFrame(7) 
		HideHudComponentThisFrame(8) 
		HideHudComponentThisFrame(6) 
	end
end)