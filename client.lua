local hatStored = nil
local wasInVehicle = false

local function IsAllowedHat(drawable, texture)
    if drawable == -1 then return false end
    if not Config.AllowedHats[drawable] then return false end

    if Config.MatchTexture then
        return Config.AllowedHatTextures[drawable]
            and Config.AllowedHatTextures[drawable][texture] == true
    end

    return true
end

local function LoadAnimDict(dict)
    RequestAnimDict(dict)
    while not HasAnimDictLoaded(dict) do
        Wait(10)
    end
end

-- dpclothing-style hat/prop animation
local function PlayHatAnim()
    local ped = PlayerPedId()
    local dict = "missheist_agency2ahelmet"
    local anim = "take_off_helmet_stand"

    LoadAnimDict(dict)
    TaskPlayAnim(ped, dict, anim, 8.0, -8.0, 700, 48, 0, false, false, false)
    Wait(500)
    ClearPedTasks(ped)
end

CreateThread(function()
    while true do
        Wait(Config.CheckDelay)

        local ped = PlayerPedId()

        if not DoesEntityExist(ped) or IsEntityDead(ped) then
            goto continue
        end

        local inVehicle = IsPedInAnyVehicle(ped, false)

        -- Player just entered vehicle
        if inVehicle and not wasInVehicle then
            local drawable = GetPedPropIndex(ped, 0)
            local texture = GetPedPropTextureIndex(ped, 0)

            if IsAllowedHat(drawable, texture) then
                hatStored = {
                    drawable = drawable,
                    texture = texture
                }

                PlayHatAnim()
                ClearPedProp(ped, 0)
            end
        end

        -- Player just exited vehicle
        if not inVehicle and wasInVehicle then
            if hatStored then
                PlayHatAnim()
                SetPedPropIndex(
                    ped,
                    0,
                    hatStored.drawable,
                    hatStored.texture,
                    true
                )

                hatStored = nil
            end
        end

        wasInVehicle = inVehicle

        ::continue::
    end
end)