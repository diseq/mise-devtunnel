function PLUGIN:EnvKeys(ctx)
    return {
        {
            key = "DEVTUNNEL_HOME",
            value = ctx.path,
        },
        {
            key = "PATH",
            value = ctx.path .. "/bin",
        },
    }
end
