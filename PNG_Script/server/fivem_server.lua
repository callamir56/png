local ESX = nil
TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

local lastKnown = {}

local function GetIdentifier(source)
    if ESX then
        local xPlayer = ESX.GetPlayerFromId(source)
        if xPlayer and xPlayer.identifier then
            return xPlayer.identifier
        end
    end
    local identifiers = GetPlayerIdentifiers(source)
    if identifiers then
        for _, id in ipairs(identifiers) do
            if id:sub(1, 8) == 'license:' then
                return id
            end
        end
        return identifiers[1]
    end
    return nil
end

local function SavePosition(identifier, x, y, z, heading)
    MySQL.Async.execute('INSERT INTO png_lastposition (identifier, x, y, z, heading) VALUES (@id, @x, @y, @z, @h) ON DUPLICATE KEY UPDATE x = @x, y = @y, z = @z, heading = @h', {
        ['@id'] = identifier,
        ['@x'] = x,
        ['@y'] = y,
        ['@z'] = z,
        ['@h'] = heading
    })
end

AddEventHandler('onResourceStart', function(resourceName)
    if resourceName ~= GetCurrentResourceName() then
        return
    end
    MySQL.Async.execute('CREATE TABLE IF NOT EXISTS png_lastposition (identifier VARCHAR(120) NOT NULL PRIMARY KEY, x DOUBLE NOT NULL, y DOUBLE NOT NULL, z DOUBLE NOT NULL, heading DOUBLE NOT NULL)', {})
end)

RegisterServerEvent('PNG:Position:Save')
AddEventHandler('PNG:Position:Save', function(coords)
    local source = source
    if type(coords) ~= 'table' then
        return
    end
    local x = tonumber(coords.x)
    local y = tonumber(coords.y)
    local z = tonumber(coords.z)
    local heading = tonumber(coords.heading) or 0.0
    if not x or not y or not z then
        return
    end
    local identifier = lastKnown[source] and lastKnown[source].identifier or GetIdentifier(source)
    if not identifier then
        return
    end
    lastKnown[source] = {
        identifier = identifier,
        x = x,
        y = y,
        z = z,
        heading = heading
    }
    SavePosition(identifier, x, y, z, heading)
end)

AddEventHandler('esx:playerLoaded', function(source)
    local identifier = GetIdentifier(source)
    if not identifier then
        return
    end
    MySQL.Async.fetchAll('SELECT x, y, z, heading FROM png_lastposition WHERE identifier = @id', {
        ['@id'] = identifier
    }, function(rows)
        local row = rows and rows[1]
        if not row then
            return
        end
        lastKnown[source] = {
            identifier = identifier,
            x = tonumber(row.x),
            y = tonumber(row.y),
            z = tonumber(row.z),
            heading = tonumber(row.heading) or 0.0
        }
        TriggerClientEvent('PNG:Position:Set', source, {
            x = tonumber(row.x),
            y = tonumber(row.y),
            z = tonumber(row.z),
            heading = tonumber(row.heading) or 0.0
        })
    end)
end)

AddEventHandler('playerDropped', function()
    local source = source
    local pos = lastKnown[source]
    if pos then
        SavePosition(pos.identifier, pos.x, pos.y, pos.z, pos.heading)
    end
    lastKnown[source] = nil
end)
