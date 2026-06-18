local function quote(path)
    return '"' .. path:gsub('"', '\\"') .. '"'
end

function PLUGIN:PostInstall(ctx)
    local devtunnel = require("lib/devtunnel")
    local sdk = ctx.sdkInfo["devtunnel"]
    local install_path = sdk.path
    local bin_dir = install_path .. "/bin"
    local target = bin_dir .. "/devtunnel"
    local source = nil

    if RUNTIME.osType == "windows" then
        error("devtunnel installation is not implemented for Windows")
    end

    for _, candidate in ipairs(devtunnel.binary_candidates(sdk.version)) do
        local candidate_path = install_path .. "/" .. candidate
        local ok = os.execute("test -f " .. quote(candidate_path))
        if ok == 0 then
            source = candidate_path
            break
        end
    end

    if source == nil then
        error("Failed to find downloaded devtunnel binary")
    end

    local result = os.execute("mkdir -p " .. quote(bin_dir))
    if result ~= 0 then
        error("Failed to create " .. bin_dir)
    end

    result = os.execute("mv " .. quote(source) .. " " .. quote(target))
    if result ~= 0 then
        error("Failed to move devtunnel binary into " .. bin_dir)
    end

    result = os.execute("chmod +x " .. quote(target))
    if result ~= 0 then
        error("Failed to make devtunnel executable")
    end
end
