--config to store variables and information for the job
local CONFIG = {
    hub = { x = 0.0, y = 0.0, z = 72.0 },         -- Use Dev Menu to grab real coords
    veh_spawn = { x = 5.0, y = 0.0, z = 72.0 },
    dropoff = { x = 250.0, y = 300.0, z = 72.0 },
    trigger_radius = 4.0,
    payout_Cargocash = 1500,
    payout_Cargoxp = 50
}
-- vehicle catalog for purchasable vehicles
local OWNEDVEHICLE_CATALOG = {
    { model = "rumpo", label = "Starter Delivery Van", price = 2000, req_xp = 0 },
    { model = "mule",  label = "Heavy Box Truck",      price = 10000, req_xp = 300 }
}
-- job vehicle catalog for vehicles that can be used for the job if no owned vehicle to be used
local JOBVEHICLE_CATALOG = {
    { model = "rumpo", label = "Starter Delivery Van"},
    { model = "mule",  label = "Heavy Box Truck"}
}
--player save info
local State = {
    job_bank = 0,
    job_xp = 0,
    owned = {}       -- e.g. { rumpo = true }
}
-- save data to file for player
local function SaveData()
    local owned_list = {}
    for model, has in pairs(State.owned) do
        if has then table.insert(owned_list, model) end
    end
    local raw = string.format("bank=%d\nxp=%d\nowned=%s",
        State.job_bank, State.job_xp, table.concat(owned_list, ","))
    vh.write_file("save.dat", raw)
end
--load save data function
local function LoadData()
    local raw = vh.read_file("save.dat")
    if not raw then return end
    local bank = raw:match("bank=(%d+)")
    local xp = raw:match("xp=(%d+)")
    local owned_str = raw:match("owned=([^\n]*)")
    if bank then State.job_bank = math.tointeger(bank) end
    if xp then State.job_xp = math.tointeger(xp) end
    if owned_str then
        State.owned = {}
        for m in owned_str:gmatch("[^,]+") do
            State.owned[m] = true
        end
    end
end
