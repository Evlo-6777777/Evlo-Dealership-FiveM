local balances = {}

local function getBalance(src)
    if balances[src] == nil then
        balances[src] = DealerCfg.StartingBalance
    end
    return balances[src]
end

local function findVehicle(model)
    for _, v in ipairs(DealerCfg.Vehicles) do
        if v.model == model then
            return v
        end
    end
    return nil
end

-- optional exports so ESX / QBCore / custom economy can plug in
exports('SetBalance', function(src, amount)
    balances[src] = math.max(0, math.floor(tonumber(amount) or 0))
end)

exports('GetBalance', function(src)
    return getBalance(src)
end)

RegisterNetEvent('aypo-dealership:open', function()
    local src = source
    TriggerClientEvent('aypo-dealership:syncOpen', src, getBalance(src))
end)

RegisterNetEvent('aypo-dealership:buy', function(model, colorId)
    local src = source
    local veh = findVehicle(model)
    if not veh then return end

    local bal = getBalance(src)
    if bal < veh.price then
        TriggerClientEvent('aypo-dealership:buyResult', src, false, bal, 'Not enough balance.')
        return
    end

    balances[src] = bal - veh.price
    TriggerClientEvent('aypo-dealership:buyResult', src, true, balances[src], veh.model, colorId)
end)

AddEventHandler('playerDropped', function()
    balances[source] = nil
end)
