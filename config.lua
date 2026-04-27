Config = {}

-- Hat prop slot is always 0
-- Add the hat drawable IDs that should auto-remove in vehicles.
Config.AllowedHats = {
    [10] = true,
    [11] = true,
    [145] = true
}

-- If true, texture must match too.
Config.MatchTexture = false

Config.AllowedHatTextures = {
    -- [drawable] = { [texture] = true }
    -- [145] = { [0] = true, [1] = true }
}

Config.CheckDelay = 300