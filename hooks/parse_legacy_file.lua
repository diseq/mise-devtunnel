function PLUGIN:ParseLegacyFile(ctx)
    local file = require("file")
    local content = file.read(ctx.filepath)
    if content == nil then
        error("Failed to read " .. ctx.filepath)
    end

    local version = content:match("v?([%w%.%+%-]+)")
    return {
        version = version,
    }
end
