-- see https://lazy.folke.io/installation
local lazypath = vim.fn.stdpath "data" .. "/lazy/lazy.nvim"
local lazy_lock = vim.fn.json_decode(table.concat(vim.fn.readfile(vim.fn.stdpath "config" .. "/lazy-lock.json"), "\n"))
local lazy_commit = lazy_lock["lazy.nvim"].commit

local function run(args)
  local out = vim.fn.system(args)
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_err_writeln(vim.trim(out))
    os.exit(1)
  end
  return vim.trim(out)
end

if not (vim.uv or vim.loop).fs_stat(lazypath) then
  run({ "git", "clone", "--filter=blob:none", "https://github.com/folke/lazy.nvim.git", lazypath })
end
if run({ "git", "-C", lazypath, "rev-parse", "HEAD" }) ~= lazy_commit then
  run({ "git", "-C", lazypath, "fetch", "origin", lazy_commit })
  run({ "git", "-C", lazypath, "checkout", "--detach", lazy_commit })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  {
    "AstroNvim/AstroNvim",
    version = "^4",
    import = "astronvim.plugins",
    opts = {
      mapleader = " ",
      maplocalleader = ",",
      update_notifications = true,
    },
  },
  { import = "plugins" },
} --[[@as LazySpec]], {
  install = { colorscheme = { "astrotheme", "habamax" } },
  ui = { backdrop = 100 },
  performance = {
    rtp = {
      disabled_plugins = {
        "gzip",
        "netrwPlugin",
        "tarPlugin",
        "tohtml",
        "zipPlugin",
      },
    },
  },
} --[[@as LazyConfig]])