local S = {
  'petertriho/nvim-scrollbar',
  event = 'BufReadPost',
}

S.config = function ()
  local scrollbar = require 'scrollbar'
  local colors = require 'agr.core.colors'

  scrollbar.setup {
    exclude = {
      buftypes = {
        'nofile',
      },
      filetypes = {
        'alpha',
        'neo-tree',
        'neo-tree-popup',
        'notify',
        'sagarename',
        'TelescopePrompt',
      },
    },
    providers = {
      gitsigns = true,
      search = true,
    },
    marks = {
      Cursor = {
        highlight = 'NeoTreeIndentMarker',
        text = '',
      },
      Search = {
        highlight = 'CmpItemKindConstant',
      },
    },
    scrollbar = {
      thumb = {
        highlight = {
          fg = colors.dracula_colors.menu,
        },
      },
    },
  }
end

return S
