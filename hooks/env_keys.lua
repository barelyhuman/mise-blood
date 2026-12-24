--- The release archive keeps `blood` at its root, next to `std-store`
function PLUGIN:EnvKeys(ctx)
    return {
        { key = "PATH", value = ctx.path },
    }
end
