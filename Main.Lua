-- NuclearX V3
-- For your own Roblox Studio game

local Players = game:GetService("Players")

local Config = {
    ReloadTime = 15,
    Ammo = 1,
    MaxAmmo = 5,
    RocketPower = 100,
    RapidFireDelay = 2,
    IsReloading = false,
    IsReady = true,
    DamageStats = {}
}

local function Reload()
    if Config.IsReloading or Config.Ammo >= Config.MaxAmmo then return end

    Config.IsReloading = true
    Config.IsReady = false

    task.wait(Config.ReloadTime)

    Config.Ammo = Config.MaxAmmo
    Config.IsReady = true
    Config.IsReloading = false

    print("☢️ NUCLEAR READY!")
end

local function LaunchRocket(target)
    if not target or not target.Character then return end
    if Config.Ammo <= 0 then return end

    Config.Ammo -= 1
    print("🚀 Rocket launched at " .. target.Name)
end

local function MultiLaunch(target, amount)
    for i = 1, amount do
        LaunchRocket(target)
        task.wait(Config.RapidFireDelay)
    end
end

local function GetTargets()
    return Players:GetPlayers()
end

local function DefenseSystem()
    print("🛡️ Defense System Active")
end

local function PowerBoost(amount)
    Config.RocketPower += amount
end

local function GetStats()
    return Config.DamageStats
end

return {
    Reload = Reload,
    LaunchRocket = LaunchRocket,
    MultiLaunch = MultiLaunch,
    GetTargets = GetTargets,
    DefenseSystem = DefenseSystem,
    PowerBoost = PowerBoost,
    GetStats = GetStats,
    Config = Config
}