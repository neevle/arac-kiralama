local QBCore = exports['qb-core']:GetCoreObject()

local arac = {
    aracinModeli = 't20',
    aracinFiyati = 500
}

local setDatabase = function(gunceldb)
    local encodedDb = json.encode(gunceldb, {
        indent = true
    })
    SaveResourceFile(GetCurrentResourceName(), 'database.json', encodedDb, -1)
end

local getDatabase = function()
    local db = LoadResourceFile(GetCurrentResourceName(), 'database.json')
    return json.decode(db)
end

local playerHandle = {}

RegisterNetEvent("arackiralama", function()
    local src = source
    local player = QBCore.Functions.GetPlayer(src)
    local playerMoney = player.PlayerData.money.cash
    local vehicleHash = GetHashKey(arac.aracinModeli)
    local vehicleCoords = vector4(-1024.4774, -2733.8120, 20.1527, 236.5662)
    local databaseAl = getDatabase()
    local playerIdentifier = GetPlayerIdentifierByType(src, 'license')
    local time = os.time()

    if playerMoney < arac.aracinFiyati then
        player.Functions.Notify('Yeterli paran yok.', 'error', 5000)
        return
    else
        player.Functions.RemoveMoney('cash', arac.aracinFiyati)
        local vehicle = CreateVehicle(vehicleHash, vehicleCoords.x, vehicleCoords.y, vehicleCoords.z, vehicleCoords.w, true, true)
        SetVehicleNumberPlateText(vehicle, 'RENTAL' .. math.random(11, 99))
        local playerPed = GetPlayerPed(src)
        TaskWarpPedIntoVehicle(playerPed, vehicle, -1)
        player.Functions.Notify('Arac basariyla kiralandi.', 'success', 5000)
        Wait(1000)
        local vehiclePlate = GetVehicleNumberPlateText(vehicle)
        playerHandle[src] = {
            vehicle = vehicle,
            vehiclePlate = vehiclePlate
        }
        databaseAl[vehiclePlate] = {
            playerIdentifier = playerIdentifier, 
            time = time
        }
        setDatabase(databaseAl)
    end

    CreateThread(function ()
        while true do
            Wait(1000)
            local aracVarMi = DoesEntityExist(playerHandle[src].vehicle)
            if aracVarMi == false then
                local dbAl = getDatabase()
                dbAl[playerHandle[src].vehiclePlate] = nil
                setDatabase(dbAl)
                break
            end
        end
    end)
end)