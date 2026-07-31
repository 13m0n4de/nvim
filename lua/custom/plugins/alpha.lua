vim.pack.add {
  'https://github.com/goolord/alpha-nvim',
  'https://github.com/nvim-mini/mini.icons',
  'https://github.com/nvim-lua/plenary.nvim',
}

local alpha = require 'alpha'
local dashboard = require 'alpha.themes.dashboard'

local logo = {
  '                   ####                  ',
  '                  ######                 ',
  '                   ####                  ',
  '                                         ',
  '                ##########               ',
  '       ###    ###        ###    ###      ',
  '     ###     ##            ##     ###    ',
  '    ###     ##     ####     ##     ###   ',
  '   ###     ###    ######    ###     ###  ',
  '    ###    ###    ######    ###    ###   ',
  '     ###    ##     ####     ##    ###    ',
  '       ###   ##            ##   ###      ',
  '  ###         ###        ###         ### ',
  ' #####          ###    ###          #####',
  '  ###            ##    ##            ### ',
  '                 ##    ##                ',
  '           ###   ##    ##   ###          ',
  '            ######      ######           ',
}

dashboard.section.header.val = logo
dashboard.section.header.opts.hl = 'Keyword'

alpha.setup(dashboard.config)
