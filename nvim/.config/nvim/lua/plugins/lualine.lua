vim.pack.add({
  { src = "https://github.com/nvim-lualine/lualine.nvim" },
  { src = "https://github.com/nvim-tree/nvim-web-devicons" },
})

-- Pull a foreground color out of a highlight group (so components track the theme).
local function fg(name)
  return function()
    local hl = vim.api.nvim_get_hl(0, { name = name, link = false })
    if hl and hl.fg then
      return { fg = string.format("#%06x", hl.fg) }
    end
  end
end

-- Split the current file into "dir/" and "file", relative to cwd, collapsing
-- long paths. Two components so the dir can be dimmed and the file highlighted.
local function split_path()
  local path = vim.fn.expand("%:p")
  if path == "" then
    return "", "[No Name]"
  end
  local cwd = vim.fn.getcwd()
  if path:sub(1, #cwd + 1) == cwd .. "/" then
    path = path:sub(#cwd + 2)
  else
    path = vim.fn.expand("%:~:.")
  end
  local parts = vim.split(path, "/")
  if #parts > 4 then
    parts = { parts[1], "…", parts[#parts - 1], parts[#parts] }
  end
  local file = table.remove(parts)
  local dir = #parts > 0 and (table.concat(parts, "/") .. "/") or ""
  return dir, file
end

local function path_dir()
  return (select(1, split_path()))
end

local function path_file()
  local _, file = split_path()
  if vim.bo.modified then
    file = file .. " ●"
  end
  return file
end

local function root_dir()
  return "\u{f07b} " .. vim.fn.fnamemodify(vim.fn.getcwd(), ":t")
end

require("lualine").setup({
  options = {
    theme = "auto", -- follows the active colorscheme (updates with <leader>nt)
    globalstatus = true,
    -- Plain block separators (no powerline arrow glyphs); sections are
    -- distinguished by their background colors instead.
    section_separators = "",
    component_separators = "",
  },
  sections = {
    lualine_a = { "mode" },
    lualine_b = { "branch" },
    lualine_c = {
      { root_dir, color = fg("Special") },
      { "filetype", icon_only = true, separator = "", padding = { left = 1, right = 0 } },
      { path_dir, color = fg("Comment"), padding = { left = 1, right = 0 } },
      { path_file, padding = { left = 0, right = 1 } },
    },
    lualine_x = {
      { "diagnostics" },
      {
        "diff",
        source = function()
          local gs = vim.b.gitsigns_status_dict
          if gs then
            return { added = gs.added, modified = gs.changed, removed = gs.removed }
          end
        end,
      },
      { "encoding" },
      { "filetype" },
    },
    lualine_y = {
      { "progress", separator = " ", padding = { left = 1, right = 0 } },
      { "location", padding = { left = 0, right = 1 } },
    },
    lualine_z = {},
  },
  extensions = { "oil", "fzf", "quickfix", "nvim-dap-ui" },
})
