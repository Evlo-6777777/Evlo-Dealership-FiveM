local shopOpen = false
local showroomPed = nil
local previewVeh = nil
local showroomCam = nil
local activeColor = DealerCfg.Colors[1]
local testDriveActive = false

local function drawPrompt(text)
    SetTextFont(4)
    SetTextScale(0.36, 0.36)
    SetTextColour(245, 245, 245, 235)
    SetTextCentre(true)
    SetTextOutline()
    BeginTextCommandDisplayText('STRING')
    AddTextComponentSubstringPlayerName(text)
    EndTextCommandDisplayText(0.5, 0.86)
end

local function loadModel(model)
    local hash = type(model) == 'string' and GetHashKey(model) or model
    if not IsModelInCdimage(hash) then return nil end
    RequestModel(hash)
    local tries = 0
    while not HasModelLoaded(hash) and tries < 100 do
        Wait(15)
        tries = tries + 1
    end
    return HasModelLoaded(hash) and hash or nil
end

local function clearPreview()
    if previewVeh and DoesEntityExist(previewVeh) then
        DeleteEntity(previewVeh)
    end
    previewVeh = nil
end

local function applyColor(veh, colorId)
    for _, c in ipairs(DealerCfg.Colors) do
        if c.id == colorId then
            activeColor = c
            break
        end
    end
    if veh and DoesEntityExist(veh) then
        SetVehicleColours(veh, activeColor.primary, activeColor.secondary)
    end
end

local function getVehicleStats(model)
    local hash = GetHashKey(model)
    local top = math.min(100, math.floor((GetVehicleModelEstimatedMaxSpeed(hash) / 60.0) * 100))
    local accel = math.min(100, math.floor(GetVehicleModelAcceleration(hash) * 230))
    local brake = math.min(100, math.floor(GetVehicleModelMaxBraking(hash) * 75))
    local hand = math.min(100, math.floor(GetVehicleModelMaxTraction(hash) * 36))
    return {
        speed = math.max(25, top),
        accel = math.max(25, accel),
        braking = math.max(25, brake),
        handling = math.max(25, hand)
    }
end

local function spawnPreview(model)
    clearPreview()
    local hash = loadModel(model)
    if not hash then return nil end

    local s = DealerCfg.Showroom.spawn
    previewVeh = CreateVehicle(hash, s.x, s.y, s.z, s.w, false, false)
    SetEntityAsMissionEntity(previewVeh, true, true)
    SetVehicleOnGroundProperly(previewVeh)
    FreezeEntityPosition(previewVeh, true)
    SetEntityInvincible(previewVeh, true)
    SetVehicleDirtLevel(previewVeh, 0.0)
    SetVehicleNumberPlateText(previewVeh, 'PDM')
    applyColor(previewVeh, activeColor.id)
    SetModelAsNoLongerNeeded(hash)

    return getVehicleStats(model)
end

local function closeShop()
    if not shopOpen then return end
    shopOpen = false
    SetNuiFocus(false, false)
    clearPreview()

    if showroomCam then
        RenderScriptCams(false, true, 300, true, true)
        DestroyCam(showroomCam, false)
        showroomCam = nil
    end

    DisplayRadar(true)
    SendNUIMessage({ action = 'close' })
end

local function openShowroomCam()
    showroomCam = CreateCam('DEFAULT_SCRIPTED_CAMERA', true)
    local c = DealerCfg.Showroom.cam
    local l = DealerCfg.Showroom.lookAt
    SetCamCoord(showroomCam, c.x, c.y, c.z)
    PointCamAtCoord(showroomCam, l.x, l.y, l.z)
    SetCamFov(showroomCam, 42.0)
    RenderScriptCams(true, true, 300, true, true)
end

-- spawn dealership NPC
CreateThread(function()
    local hash = loadModel(DealerCfg.Npc.model)
    if not hash then return end

    local c = DealerCfg.Npc.coords
    showroomPed = CreatePed(4, hash, c.x, c.y, c.z - 1.0, c.w, false, true)
    SetEntityInvincible(showroomPed, true)
    SetBlockingOfNonTemporaryEvents(showroomPed, true)
    FreezeEntityPosition(showroomPed, true)
    if DealerCfg.Npc.scenario then
        TaskStartScenarioInPlace(showroomPed, DealerCfg.Npc.scenario, 0, true)
    end
    SetModelAsNoLongerNeeded(hash)
end)

-- interaction loop at NPC
CreateThread(function()
    while true do
        local sleep = 500
        if not shopOpen and not testDriveActive then
            local ped = PlayerPedId()
            local dist = #(GetEntityCoords(ped) - vector3(DealerCfg.Npc.coords.x, DealerCfg.Npc.coords.y, DealerCfg.Npc.coords.z))
            if dist <= DealerCfg.InteractDistance then
                sleep = 0
                drawPrompt('Press [E] to go into the shop')
                if IsControlJustReleased(0, 38) then
                    TriggerServerEvent('aypo-dealership:open')
                end
            end
        end
        Wait(sleep)
    end
end)

RegisterNetEvent('aypo-dealership:syncOpen', function(balance)
    if shopOpen then return end
    shopOpen = true
    DisplayRadar(false)
    SetNuiFocus(true, true)
    openShowroomCam()

    local first = DealerCfg.Vehicles[1]
    local stats = first and spawnPreview(first.model) or { speed = 50, accel = 50, braking = 50, handling = 50 }

    SendNUIMessage({
        action = 'open',
        data = {
            shopName = DealerCfg.ShopName,
            balance = balance,
            categories = DealerCfg.Categories,
            vehicles = DealerCfg.Vehicles,
            colors = DealerCfg.Colors,
            initialStats = stats
        }
    })
end)

RegisterNetEvent('aypo-dealership:buyResult', function(ok, balance, modelOrMsg, colorId)
    if not ok then
        SendNUIMessage({ action = 'notify', text = modelOrMsg or 'Purchase failed.' })
        return
    end

    closeShop()
    local hash = loadModel(modelOrMsg)
    if not hash then return end

    local sp = DealerCfg.TestDriveSpawn
    local veh = CreateVehicle(hash, sp.x, sp.y, sp.z, sp.w, true, false)
    SetVehicleOnGroundProperly(veh)
    applyColor(veh, colorId or activeColor.id)
    TaskWarpPedIntoVehicle(PlayerPedId(), veh, -1)
    SetModelAsNoLongerNeeded(hash)
end)

RegisterNUICallback('selectVehicle', function(data, cb)
    if data and data.model then
        local stats = spawnPreview(data.model)
        cb(stats or {})
        return
    end
    cb({})
end)

RegisterNUICallback('selectColor', function(data, cb)
    if data and data.id then
        applyColor(previewVeh, data.id)
    end
    cb('ok')
end)

RegisterNUICallback('buy', function(data, cb)
    if data and data.model then
        TriggerServerEvent('aypo-dealership:buy', data.model, activeColor.id)
    end
    cb('ok')
end)

RegisterNUICallback('testDrive', function(data, cb)
    if not data or not data.model or testDriveActive then
        cb('ok')
        return
    end

    local model = data.model
    closeShop()
    local hash = loadModel(model)
    if not hash then cb('ok') return end

    testDriveActive = true
    local sp = DealerCfg.TestDriveSpawn
    local veh = CreateVehicle(hash, sp.x, sp.y, sp.z, sp.w, true, false)
    SetVehicleOnGroundProperly(veh)
    applyColor(veh, activeColor.id)
    TaskWarpPedIntoVehicle(PlayerPedId(), veh, -1)
    SetModelAsNoLongerNeeded(hash)

    local timer = DealerCfg.TestDriveSeconds
    CreateThread(function()
        while timer > 0 and DoesEntityExist(veh) do
            Wait(1000)
            timer = timer - 1
        end
        if DoesEntityExist(veh) then
            DeleteEntity(veh)
        end
        local ex = DealerCfg.Showroom.exit
        SetEntityCoords(PlayerPedId(), ex.x, ex.y, ex.z, false, false, false, false)
        testDriveActive = false
    end)

    cb('ok')
end)

RegisterNUICallback('close', function(_, cb)
    closeShop()
    cb('ok')
end)

AddEventHandler('onResourceStop', function(res)
    if res ~= GetCurrentResourceName() then return end
    if shopOpen then closeShop() end
    if showroomPed and DoesEntityExist(showroomPed) then
        DeleteEntity(showroomPed)
    end
end)
