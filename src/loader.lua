-- MOUSE (v2.7.7) — Luau Module Loader (build 9a752e7b)
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local HubConfig = {
    Title = "MOUSE",
    Version = "v2.7.7",
    BuildHash = "9a752e7b",
    AutoFarm = true,
    EspBoxes = true,
    SafeTeleportSpeed = 194,
}

local function InitializeModule()
    if not game:IsLoaded() then
        game.Loaded:Wait()
    end
    local lp = Players.LocalPlayer
    if lp and HubConfig.AutoFarm then
        RunService.Heartbeat:Connect(function() end)
    end
end

InitializeModule()
return HubConfig
