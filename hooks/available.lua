--- Lists released Blood versions, newest first
function PLUGIN:Available(ctx)
    local json = require("json")
    local blood = require("blood")

    local result = {}
    local page = 1
    repeat
        local url = "https://api.github.com/repos/" .. blood.repo .. "/releases?per_page=100&page=" .. page
        local releases = json.decode(blood.get(url))
        for _, release in ipairs(releases) do
            local version = release.tag_name:match("^v(%d+%.%d+%.%d+)$")
            if version and not release.draft and not release.prerelease then
                table.insert(result, { version = version })
            end
        end
        page = page + 1
    until #releases < 100

    return result
end
