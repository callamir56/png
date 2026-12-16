ESX = nil

Citizen.CreateThread(function()
    while ESX == nil do
        TriggerEvent("esx:getSharedObject", function(obj) ESX = obj end)
        Wait(10)
    end
    DecorRegister('typing', 2)
    DecorSetInt(PlayerPedId(), 'typing', 0)
end)

local mpGamerTags = {}
local mpGamerTagSettings = {}
local ShowPlayersId = false
local Admins = {}
local AdminTags = {}

local gtComponent = {
    GAMER_NAME = 0,
    CREW_TAG = 1,
    healthArmour = 2,
    BIG_TEXT = 3,
    AUDIO_ICON = 4,
    MP_USING_MENU = 5,
    MP_PASSIVE_MODE = 6,
    WANTED_STARS = 7,
    MP_DRIVER = 8,
    MP_CO_DRIVER = 9,
    MP_TAGGED = 10,
    GAMER_NAME_NEARBY = 11,
    ARROW = 12,
    MP_PACKAGES = 13,
    INV_IF_PED_FOLLOWING = 14,
    RANK_TEXT = 15,
    MP_TYPING = 16
}

local function makeSettings()
    return {
        nameTag = nil,
        colors = {},
        toggle = false,
    }
end

function updatePlayerNames()
    Citizen.SetTimeout(250, updatePlayerNames)
    local localCoords = GetEntityCoords(PlayerPedId())
    for _, i in ipairs(GetActivePlayers()) do
        if i ~= PlayerId() then
            local ped = GetPlayerPed(i)
            local serverId = GetPlayerServerId(i)
            local pedCoords = GetEntityCoords(ped)
            if not mpGamerTagSettings[serverId] then
                mpGamerTagSettings[serverId] = makeSettings()
            end
            if not mpGamerTags[serverId] or mpGamerTags[serverId].ped ~= ped or not IsMpGamerTagActive(mpGamerTags[serverId].tag) then
                local nameTag = mpGamerTagSettings[serverId].nameTag or ('[%s]'):format(serverId)
                if mpGamerTags[serverId] then
                    RemoveMpGamerTag(mpGamerTags[serverId].tag)
                end
                mpGamerTags[serverId] = {
                    tag = CreateMpGamerTag(GetPlayerPed(i), nameTag, false, false, '', 0),
                    ped = ped
                }
            end
            local tag = mpGamerTags[serverId].tag
            local distance = #(pedCoords - localCoords)
            if distance < 15 and HasEntityClearLosToEntity(PlayerPedId(), ped, 17) and not mpGamerTagSettings[serverId].toggle then
                SetMpGamerTagVisibility(tag, gtComponent.MP_TYPING, DecorGetInt(ped, 'typing'))
                if ShowPlayersId or NetworkIsPlayerTalking(i) or mpGamerTagSettings[serverId].nameTag then
                    SetMpGamerTagVisibility(tag, gtComponent.AUDIO_ICON, NetworkIsPlayerTalking(i))
                    SetMpGamerTagAlpha(tag, gtComponent.AUDIO_ICON, 255)
                    SetMpGamerTagVisibility(tag, gtComponent.GAMER_NAME, true)
                    for k, v in pairs(mpGamerTagSettings[serverId].colors) do
                        SetMpGamerTagColour(tag, gtComponent[k], v)
                    end
                    if mpGamerTagSettings[serverId].nameTag then
                        SetMpGamerTagColour(tag, gtComponent.GAMER_NAME, 6)
                    end
                else
                    SetMpGamerTagVisibility(tag, gtComponent.GAMER_NAME, false)
                    SetMpGamerTagVisibility(tag, gtComponent.AUDIO_ICON, false)
                end
            else
                SetMpGamerTagVisibility(tag, gtComponent.MP_TYPING, false)
                SetMpGamerTagVisibility(tag, gtComponent.GAMER_NAME, false)
                SetMpGamerTagVisibility(tag, gtComponent.AUDIO_ICON, false)
            end
        end
    end
end

Citizen.SetTimeout(250, updatePlayerNames)

AddEventHandler('onKeyUP', function(key)
    if key == "numpad7" then
        if not ShowPlayersId then
            ShowPlayersId = true
            TriggerServerEvent("3dme:shareDisplay",
                'Player [' .. GetPlayerServerId(PlayerId()) .. "] Be ID Ha Negah Kard", true)
            Citizen.SetTimeout(5000, function()
                ShowPlayersId = false
            end)
        end
    end
end)

RegisterNetEvent("ShowID")
AddEventHandler("ShowID", function(state)
    if state == true then
        ShowPlayersId = true
    else
        ShowPlayersId = false
    end
end)

RegisterNetEvent("UpdateAdminTags")
AddEventHandler("UpdateAdminTags", function(Tags)
    Admins = {}
    Admins = Tags
end)

function UpdateAdminTags()
    Citizen.SetTimeout(250, UpdateAdminTags)
    for k, v in pairs(GetActivePlayers()) do
        for j, c in pairs(Admins) do
            if c.ID == GetPlayerServerId(v) then
                CreateMpGamerTagForNetPlayer(v, "[" .. c.Tag .. "] " .. GetPlayerName(v), false, false, '', 0, 0, 0, 0)
                if GetDistanceBetweenCoords(GetEntityCoords(PlayerPedId()), GetEntityCoords(GetPlayerPed(v)), true) < 15.0 and DoesEntityExist(GetPlayerPed(v)) and c.Toggle then
                    if DecorGetInt(GetPlayerPed(v), 'typing') == 1 or NetworkIsPlayerTalking(v) then
                        SetMpGamerTagVisibility(GetPlayerPed(v), 0, false)
                    else
                        SetMpGamerTagVisibility(GetPlayerPed(v), 0, true)
                    end
                    SetMpGamerTagColour(GetPlayerPed(v), 0, 12)
                    SetMpGamerTagAlpha(GetPlayerPed(v), 0, 255)
                else
                    SetMpGamerTagVisibility(GetPlayerPed(v), 0, false)
                end
            end
        end
    end
end

Citizen.SetTimeout(250, UpdateAdminTags)
