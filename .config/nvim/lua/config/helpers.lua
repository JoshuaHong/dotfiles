-- Neovim helpers.

local helpers = {}

local function get_last_update_date()
    local file = io.open(vim.fn.stdpath("data") .. "/pack_last_update", "r")
    if not file then
        return nil
    end

    local date = file:read("*a")
    file:close()
    return date
end

local function set_last_update_date()
    local file = io.open(vim.fn.stdpath("data") .. "/pack_last_update", "w")
    if not file then
        return
    end

    file:write(tostring(os.date("%Y-%m-%d")))
    file:close()
end

function helpers.update_pack_daily()
    local today = os.date("%Y-%m-%d")
    if get_last_update_date() == today then
        return
    end

    vim.system(
        { "nvim", "--clean", "--headless",
            "-c", 'lua vim.pack.update(nil, { force = true })',
            "-c", 'if v:errmsg != "" | cquit 1 | else | qa | endif' },
        { text = true },
        function(result)
            vim.schedule(function()
                if result.code == 0 then
                    set_last_update_date()
                    print("All plugins updated.")
                else
                    vim.notify(result.stderr, vim.log.levels.ERROR)
                end
            end)
        end
    )
end

return helpers
