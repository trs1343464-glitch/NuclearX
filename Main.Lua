-- NuclearX V3
-- Nuclear Timer + Reload System

local NuclearX = {
    Version = "V3",
    ReloadTime = 15,
    IsReady = true,
    IsReloading = false,
    Ammo = 1
}

function NuclearX:Reload()
    if self.IsReloading or self.Ammo > 0 then
        return
    end

    self.IsReloading = true
    self.IsReady = false

    print("Nuclear Reloading...")

    task.wait(self.ReloadTime)

    self.Ammo = 1
    self.IsReady = true
    self.IsReloading = false

    print("NUCLEAR READY!")
end

function NuclearX:GetStatus()
    return self.IsReady and "READY" or "RELOADING"
end

return NuclearX