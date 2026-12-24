--- Returns the release archive and its published checksum
function PLUGIN:PreInstall(ctx)
    local blood = require("blood")

    local version = ctx.version
    local archive = "blood-" .. version .. "-" .. blood.host() .. ".tar.gz"
    local base = "https://github.com/" .. blood.repo .. "/releases/download/v" .. version .. "/"

    local sha256
    for line in blood.get(base .. "SHA256SUMS.txt"):gmatch("[^\r\n]+") do
        local sum, name = line:match("^(%x+)%s+%*?(%S+)$")
        if name == archive then
            sha256 = sum
        end
    end
    if not sha256 then
        error("No checksum for " .. archive .. " in the Blood " .. version .. " release")
    end

    return {
        version = version,
        url = base .. archive,
        sha256 = sha256,
    }
end
