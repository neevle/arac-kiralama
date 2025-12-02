local QBCore = exports['qb-core']:GetCoreObject()

local pedCoords = vector4(-1026.5796, -2736.6550, 19.1693, 333.1094)

CreateThread(function()
    local pedHash = GetHashKey("s_m_m_autoshop_02")
    while not HasModelLoaded(pedHash) do
        Wait(0)
        RequestModel(pedHash)
    end
    local ped = CreatePed(0, pedHash, pedCoords.x, pedCoords.y, pedCoords.z, pedCoords.w, false, true)
    FreezeEntityPosition(ped, true)
    SetBlockingOfNonTemporaryEvents(ped, true)
    SetPedCombatAttributes(ped, 46, true) 
    SetPedCombatAttributes(ped, 5, false) 
    SetPedFleeAttributes(ped, 0, false)
    SetPedCanRagdoll(ped, false)
    SetPedCanRagdollFromPlayerImpact(ped, false)
    SetPedCanBeTargetted(ped, false)
    SetPedCombatAbility(ped, 0)
    SetPedHearingRange(ped, 0.0)
    SetPedSeeingRange(ped, 0.0)
    SetPedAlertness(ped, 0)
    SetPedCanPlayAmbientAnims(ped, false)
    SetPedCanBeKnockedOffVehicle(ped, false)
    
    while true do
        Wait(0)
        local Player = PlayerPedId()
        local playerCoords = GetEntityCoords(Player)
        local v3pedCoords = vector3(pedCoords.x, pedCoords.y, pedCoords.z)
        local distance = #(playerCoords - v3pedCoords)

        if distance <= 5 then
            QBCore.Functions.DrawText3D(pedCoords.x, pedCoords.y, pedCoords.z+1, 'E - Arac Kirala')
            if IsControlJustPressed(0, 38) then
                TriggerServerEvent("arackiralama")
            end
        end
    end
end)

