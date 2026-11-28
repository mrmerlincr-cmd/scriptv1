
    
  
if not game:IsLoaded() then
    game.Loaded:Wait()
end

local cloneref = cloneref or function(v) return v end
local Services = setmetatable({}, {
    __index = function(self, name)
        local success, result = pcall(game.GetService, game, name)
        if success then
            local service = cloneref(result)
            rawset(self, name, service)
            return service
        end
        warn("Invalid Service: " .. tostring(name))
    end
})

local Players = Services.Players
repeat task.wait() until Players.LocalPlayer
repeat task.wait() until Players.LocalPlayer.Backpack

local StarterGui = Services.StarterGui
repeat task.wait() until StarterGui:FindFirstChild("LeaderboardGui")

pcall(function()
    if getconnections then
        for _,v in pairs(getconnections(Services.ScriptContext.Error)) do
            v:Disable();
        end
    end
end)

loadstring([[
    function LPH_NO_VIRTUALIZE(f) return f end;
]])();

loadstring([[
    function LPH_ENCSTR(f) return f end;
]])();

loadstring([[
    LPH_OBFUSCATED = false;
]])();

pcall(loadstring([[if not HXD_HWID then HXD_HWID="STUB_HWID" HXD_DISCORD_ID="123456789" HXD_EXPIRES_AT=os.time()+2592000 HXD_STATUS="active" HXD_EXECUTION_COUNT=1 HXD_SECONDS_LEFT=2592000 HXD_UserNote="beta" end]]));
pcall(loadstring([[if not HXD_SANITIZE then function HXD_SANITIZE(value,pattern)if not value or not pattern then return""end;value=tostring(value)local charset=pattern:match("%[(.-)%]")if not charset then return""end;local _,max=pattern:match("{%s*(%d+)%s*,%s*(%d+)%s*}")local max_len=tonumber(max)or#value;local extra_chars="→←↑↓★☆"charset=charset:gsub("%]","%%]")value=value:gsub("[^"..charset..extra_chars.."]","")return value:sub(1,max_len)end end]]));
do
    local existing = rawget(getgenv(), "HXD_SEND_WEBHOOK")
    if not existing or (type(existing) ~= "function" and type(existing) ~= "table") then
        getgenv().HXD_SEND_WEBHOOK = function(url, data)
            local req = http_request or request or (syn and syn.request)
            if not req then warn("[STUB] No HTTP function") return false end
            local body = game:GetService("HttpService"):JSONEncode(data)
            local ok, res = pcall(req, {Url = url, Method = "POST", Headers = {["Content-Type"] = "application/json"}, Body = body})
            if not ok then warn("[STUB] Request failed:", res) return false end
            if type(res) ~= "table" then return true end
            local code = res.StatusCode or res.statusCode or 200
            return code >= 200 and code < 300
        end
    end
end

local anticheat_mode = "Normal"
pcall(function()
    if isfile and readfile and isfile("HYDROXIDE/anticheat_mode.txt") then
        local saved_mode = readfile("HYDROXIDE/anticheat_mode.txt")
        if saved_mode == "Kick" or saved_mode == "Normal" then
            anticheat_mode = saved_mode
        end
    end
end)

local Required = {
	"hookfunction",
	"getconnections",
	"hookmetamethod",
	"bit32",
	"getgenv",
	"setmetatable",
    "clonefunction",
    "cloneref",
    "getconnections",
    "fireclickdetector",
    "checkcaller"
}

local Kick = clonefunction and clonefunction(Services.Players.LocalPlayer.Kick) or Services.Players.LocalPlayer.Kick
for i = 1, #Required do
	local v = Required[i]
	if not getgenv()[v] then
        Kick(Services.Players.LocalPlayer, `Your executor does not support [{v}], which is required to use hydroxide.sol @ Rogue Lineage.`)
	end
end

local function process_string(str, salt)
    salt = salt or 27

