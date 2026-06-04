local colors = {
    red = "#dc2626",
    azul = "#008080", --#2720fB",
    black = "#000000",
    dorado = "#ffd90f",
    light_green = "#00CC66",
    yellow = "#ECBE7B",
    cyan = "#FF72EC",
    darkblue = "#0816a3",
    green = "#98be65",
    orange = "#FF8800",
    violet = "#a9a1e1",
    magenta = "#c678dd",
    blue = "#51afef"
}
-- fg=color letra bg=color fondo

local theme = {
    normal = {
        a = {fg = colors.red, bg = colors.black},
        b = {fg = colors.violet, bg = colors.black},
        c = {fg = colors.blue, bg = colors.black},
        z = {fg = colors.magenta, bg = colors.black}
    },
    insert = {a = {fg = colors.dorado, bg = colors.azul}},
    visual = {a = {fg = colors.blue, bg = colors.orange}},
    replace = {a = {fg = colors.darkblue, bg = colors.green}}
}

local empty = require("lualine.component"):extend()
function empty:draw(default_highlight)
    self.status = ""
    self.applied_separator = ""
    self:apply_highlights(default_highlight)
    self:apply_section_separators()
    return self.status
end

-- Put proper separators and gaps between components in sections
local function process_sections(sections)
    for name, section in pairs(sections) do
        local left = name:sub(9, 10) < "x"
        for pos = 1, name ~= "lualine_z" and #section or #section - 1 do
            table.insert(section, pos * 2, {empty, color = {fg = colors.red, bg = colors.dorado}})
        end
        for id, comp in ipairs(section) do
            if type(comp) ~= "table" then
                comp = {comp}
                section[id] = comp
            end
            -- section_separators = { left = '', right = ''},
            -- component_separators = { left = '', right = ''},
            -- comp.separator = left and {right = "◀"} or {left = "▶"}
            comp.separator = left and {right = ""} or {left = ""}
        end
    end
    return sections
end

local function search_result()
    if vim.v.hlsearch == 0 then
        return ""
    end
    local last_search = vim.fn.getreg("/")
    if not last_search or last_search == "" then
        return ""
    end
    local searchcount = vim.fn.searchcount {maxcount = 9999}
    return last_search .. "|" .. searchcount.current .. "/" .. searchcount.total .. "|"
end

local function modified()
    if vim.bo.modified then
        return "️✔"
    elseif vim.bo.modifiable == false or vim.bo.readonly == true then
        return "✘"
    end
    return "♪"
end
--local lsp_progress = require('lualine-lsp_progress')
require("lualine").setup {
    options = {
        icons_enabled = true,
        theme = theme,
        component_separators = "",
        -- section_separators = { left = '', right = '' },
      --  section_separators = {left = "◆", right = "◆"}
    },
    sections = process_sections {
        lualine_a = {
            {
                "mode",
                fmt = function(str)
                    return str:sub(1, 2)
                end
            },
            {
            "tabs"
            },
            --{ 'lsp_progress', },
        },
        lualine_b = {
                {
                    "lsp_status",
                fmt = function(str)
                    return str:sub(3, 9)
                end

                },
		{
                "branch",
                icon = {"", color = {fg = "#999999"}},
                fmt = function(str)
                    return str:sub(1, 1)
                end
            },
    },
           lualine_c = {
	    {"diff"},
            {
                "diagnostics",
                source = {"nvim"},
                sections = {"error"},
                diagnostics_color = {error = {bg = colors.black, fg = colors.dorado}}
            },
            {
                "diagnostics",
                source = {"nvim"},
                sections = {"warn"},
                diagnostics_color = {warn = {bg = colors.orange, fg = colors.dorado}}
            },
            {"filename", file_status = false, path = 0},
            {modified, color = {bg = colors.black}},
            {
                "%w",
                cond = function()
                    return vim.wo.previewwindow
                end
            },
            {
                "%r",
                cond = function()
                    return vim.bo.readonly
                end
            },
            {
                "%q",
                cond = function()
                    return vim.bo.buftype == "quickfix"
                end
            }
        },
        lualine_x = {},
        lualine_y = {search_result, "filetype"},
        lualine_z = {"%l:%c", "%p%%/%L"}
    },
    inactive_sections = {
        lualine_c = {"%f %y %m"},
        lualine_x = {}
    }
}
