local ESX = nil

Citizen.CreateThread(function()
    while ESX == nil do
        TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
        Wait(0)
    end
end)

local Drift = {
    Enabled = false,
    limit = 100.0,
    Cooldown = false,
    Holding = false
}

AddEventHandler('onKeyDown',function(key)
    if key == "numpad9" then
        if Drift.Cooldown then
            return ESX.ShowNotification('~h~~r~Lotfan Drift Spam Nakonid')
        end
        if Drift.Enabled then
            Drift.Enabled = false
            ESX.ShowNotification('~h~~r~Drift Mode ~r~: ~w~Qeyr Faal')
        else
            Drift.Enabled = true
            ESX.ShowNotification('~h~~g~Drift Mode ~r~: ~w~Faal')
        end
        Drift.Cooldown = true
        Citizen.SetTimeout(1000, function()
            Drift.Cooldown = false
        end)
    elseif key == 'lshift' then
        if Drift.Enabled then
            Drift.Holding = true
        end
    end
end)

AddEventHandler('onKeyUP', function(key)
    if key == 'lshift' and Drift.Enabled then
        Drift.Holding = false
    end
end)

Citizen.CreateThread(function()
    local vehicle
    while true do
        Wait(50)
        local vehicle = GetVehiclePedIsIn(GetPlayerPed(-1), false)
        if Drift.Enabled then
            if IsPedInAnyVehicle(GetPlayerPed(-1), false) then
                if GetPedInVehicleSeat(vehicle, -1) == GetPlayerPed(-1) then
                    if GetEntitySpeed(vehicle) * 3.6 <= Drift.limit then
                        if Drift.Holding then
                            SetVehicleReduceGrip(vehicle, true)
                        else
                            SetVehicleReduceGrip(vehicle, false)
                        end
                    end
                end
            else
                Drift.Enabled = false
            end
        else
            if vehicle and vehicle ~= 0 then
                SetVehicleReduceGrip(vehicle, false)
            end
        end
    end
end)