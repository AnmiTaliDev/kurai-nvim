local M = {}

local p = require("kurai.palette")

function M.load()
    local groups = require("kurai.highlights").groups
    for name, opts in pairs(groups) do
        vim.api.nvim_set_hl(0, name, opts)
    end

    vim.g.terminal_color_0  = "#282C34"
    vim.g.terminal_color_1  = p.syntax.red
    vim.g.terminal_color_2  = p.syntax.green
    vim.g.terminal_color_3  = p.syntax.yellow
    vim.g.terminal_color_4  = "#61AFEF"
    vim.g.terminal_color_5  = p.syntax.purple
    vim.g.terminal_color_6  = p.syntax.cyan
    vim.g.terminal_color_7  = "#ABB2BF"
    vim.g.terminal_color_8  = "#5C6370"
    vim.g.terminal_color_9  = "#F78166"
    vim.g.terminal_color_10 = "#4EC994"
    vim.g.terminal_color_11 = "#FAE3B0"
    vim.g.terminal_color_12 = p.syntax.blue
    vim.g.terminal_color_13 = "#D19FFF"
    vim.g.terminal_color_14 = "#76E3EA"
    vim.g.terminal_color_15 = "#FFFFFF"
end

return M
