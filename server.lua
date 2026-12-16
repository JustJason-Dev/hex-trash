local inventoryId
local hooks = {}
local function allowed(source)
    return source > 0 and IsPlayerAceAllowed(source, Config.Permission)
end
local function notify(source, message)
    TriggerClientEvent('ox_lib:notify', source, {description = message, type = 'error'})
end
local function setup()
    if inventoryId then return end
    local ox = exports.ox_inventory
    inventoryId = ox:CreateTemporaryStash({
        label = Config.Label,
        slots = Config.Slots,
        maxWeight = Config.MaxWeight
    })
    hooks[#hooks + 1] = ox:registerHook('openInventory', function(payload)
        if payload.inventoryId == inventoryId and not allowed(payload.source) then return false end
    end)
    hooks[#hooks + 1] = ox:registerHook('swapItems', function(payload)
        if (payload.fromInventory == inventoryId or payload.toInventory == inventoryId) and not allowed(payload.source) then return false end
    end)
end
RegisterCommand(Config.Command, function(source)
    if source == 0 then return end
    if not allowed(source) then return notify(source, 'You do not have permission to use Hex Trash.') end
    if GetResourceState('ox_inventory') ~= 'started' then return notify(source, 'Inventory is unavailable.') end
    setup()
    exports.ox_inventory:forceOpenInventory(source, 'stash', inventoryId)
end, false)
AddEventHandler('onResourceStop', function(resource)
    if resource == 'ox_inventory' then inventoryId = nil; hooks = {}; return end
    if resource ~= GetCurrentResourceName() then return end
    if GetResourceState('ox_inventory') ~= 'started' then return end
    if inventoryId then exports.ox_inventory:RemoveInventory(inventoryId) end
    for _, id in ipairs(hooks) do exports.ox_inventory:removeHooks(id) end
end)
