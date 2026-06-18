local devtunnel = require("lib/devtunnel")

function PLUGIN:PreInstall(ctx)
    local version = ctx.version:gsub("^v", "")

    return {
        version = version,
        url = devtunnel.download_url(version),
        note = "Installing devtunnel " .. version .. " from " .. devtunnel.asset_name(version),
    }
end
