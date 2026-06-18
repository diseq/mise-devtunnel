local devtunnel = require("lib/devtunnel")

function PLUGIN:Available(ctx)
    local version = devtunnel.fetch_latest_version()

    return {
        {
            version = version,
            note = "latest",
        },
    }
end
