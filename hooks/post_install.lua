--- Checks that the extracted toolchain is complete and runs
function PLUGIN:PostInstall(ctx)
    local path = ctx.sdkInfo[PLUGIN.name].path
    local quoted = "'" .. path:gsub("'", "'\\''") .. "'"

    local ok = os.execute(
        "test -f " .. quoted .. "/std-store/sysroot.k2 && BLOOD_TOOLCHAIN=local " .. quoted .. "/blood --version"
    )
    if ok ~= 0 and ok ~= true then
        error("The Blood toolchain in " .. path .. " is incomplete or does not run on this machine")
    end
end
