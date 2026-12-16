local function ApplySpawn(coords)
    local ped = PlayerPedId()
    if not DoesEntityExist(ped) then
        return
    end
    RequestCollisionAtCoord(coords.x, coords.y, coords.z)
    SetEntityCoords(ped, coords.x, coords.y, coords.z, false, false, false, true)
    SetEntityHeading(ped, coords.heading or 0.0)
end

local function ApplySpawnLater(coords, delay)
    Citizen.SetTimeout(delay, function()
        ApplySpawn(coords)
    end)
end

RegisterNetEvent('PNG:Position:Set')
AddEventHandler('PNG:Position:Set', function(coords)
    if type(coords) ~= 'table' then
        return
    end
    local x = tonumber(coords.x)
    local y = tonumber(coords.y)
    local z = tonumber(coords.z)
    if not x or not y or not z then
        return
    end
    local target = { x = x, y = y, z = z, heading = tonumber(coords.heading) or 0.0 }
    ApplySpawnLater(target, 0)
    ApplySpawnLater(target, 1500)
    ApplySpawnLater(target, 4000)
end)

Citizen.CreateThread(function()
    while true do
        Wait(30000)
        local ped = PlayerPedId()
        if DoesEntityExist(ped) then
            local c = GetEntityCoords(ped)
            TriggerServerEvent('PNG:Position:Save', {
                x = c.x,
                y = c.y,
                z = c.z,
                heading = GetEntityHeading(ped)
            })
        end
    end
end)
