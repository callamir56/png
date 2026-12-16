RegisterCommand('automessage', function(source, args)
    local id = args[1]
    if IsPlayerAceAllowed(source, 'aa.toggle') then
        if tonumber(id) and GetPlayerName(id) ~= nil then
            TriggerClientEvent('aa:toggle', id)
        elseif id == "global" then
            TriggerClientEvent('aa:toggle', -1)
        else
            TriggerClientEvent("aa:toggle", source)
        end
    else
        TriggerClientEvent('chat:addMessage', source, {
            template = '<div style="padding: 0.5vw; margin: 0.5vw; background-color: rgba(50, 0, 0, 0.5); border-radius: 10px;"><font color="FFFF00">{0}:</font>&ensp;<font color="lime">{1}</font></div>',
            args = { 'System', 'Shoma Dastresi Kafi Nadarid!' }
        })
    end
end)
