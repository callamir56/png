RegisterNetEvent("PNG:Community:peds")
AddEventHandler("PNG:Community:peds", function()
    local PedStatus = 0
    for peds in EnumeratePeds() do
        PedStatus = PedStatus+1
        if not IsPedAPlayer(peds) then
            RemoveAllPedWeapons(peds, true)
            DeleteEntity(peds)
        end
    end
end)

RegisterNetEvent("PNG:Community:vehi2")
AddEventHandler("PNG:Community:vehi2", function()
    for vehicles in EnumerateVehicles() do
        if not IsPedInVehicle(GetPlayerPed(-1), vehicles, true) then
            SetEntityAsMissionEntity(vehicles, 1, 1)
            DeleteEntity(vehicles)
        end
    end
end)

RegisterNetEvent("PNG:Community:Deleteobject")
AddEventHandler("PNG:Community:Deleteobject", function()
    local ObjectNum = 0
    for objects in EnumerateObjects() do
        ObjectNum = ObjectNum+1
        DeleteEntity(objects)
    end
end)