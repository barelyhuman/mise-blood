local M = {}

M.repo = "anomalyco/blood"

local hosts = {
    darwin = { arm64 = "macos-arm64" },
    linux = { amd64 = "linux-x86_64", arm64 = "linux-arm64" },
}

--- Name Blood uses for this platform in its release archives
function M.host()
    local os_name = RUNTIME.osType:lower()
    local host = (hosts[os_name] or {})[RUNTIME.archType]
    if not host then
        error(
            "Blood has no prebuilt toolchain supported by this plugin for "
                .. os_name
                .. "/"
                .. RUNTIME.archType
                .. " (supported: macOS arm64, Linux x86_64, Linux arm64)"
        )
    end
    return host
end

function M.get(url)
    local http = require("http")
    local resp, err = http.get({ url = url })
    if err ~= nil then
        error("Request to " .. url .. " failed: " .. err)
    end
    if resp.status_code ~= 200 then
        error("Request to " .. url .. " returned status " .. resp.status_code)
    end
    return resp.body
end

return M
