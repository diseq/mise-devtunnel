local M = {}

local cli_base_url = "https://tunnelsassetsprod.blob.core.windows.net/cli"
local livecheck_url = cli_base_url .. "/cli-version.json"

local function normalize_version(version)
    return tostring(version):gsub("^v", "")
end

local function platform_key()
    local os = RUNTIME.osType
    local arch = RUNTIME.archType

    if arch == "x64" or arch == "x86_64" or arch == "amd64" then
        arch = "x64"
    elseif arch == "arm64" or arch == "aarch64" then
        arch = "arm64"
    else
        error("Unsupported devtunnel architecture: " .. tostring(RUNTIME.archType))
    end

    if os == "linux" then
        return "linux-" .. arch
    elseif os == "darwin" then
        return "osx-" .. arch
    end

    error("Unsupported devtunnel OS: " .. tostring(os))
end

function M.fetch_latest_version()
    local http = require("http")
    local json = require("json")
    local resp, err = http.get({
        url = livecheck_url,
    })

    if err ~= nil then
        error("Failed to fetch devtunnel livecheck metadata: " .. err)
    end

    if resp.status_code ~= 200 then
        error("Dev Tunnels livecheck returned HTTP " .. resp.status_code .. ": " .. resp.body)
    end

    local metadata = json.decode(resp.body)
    return normalize_version(metadata.version)
end

function M.asset_name(version)
    local key = platform_key()

    if key:match("^osx%-") then
        return key .. "-devtunnel-zip"
    end

    return key .. "-devtunnel"
end

function M.download_url(version)
    local normalized = normalize_version(version)
    return cli_base_url .. "/" .. normalized .. "/" .. M.asset_name(normalized)
end

function M.binary_candidates(version)
    return {
        "devtunnel",
        M.asset_name(version),
    }
end

return M
