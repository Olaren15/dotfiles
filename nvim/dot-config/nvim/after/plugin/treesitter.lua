local ts = require("nvim-treesitter")

-- Lazily install tree-sitter parsers when opening new filetypes
vim.api.nvim_create_autocmd("FileType", {
  callback = function(args)
    local ft = vim.bo[args.buf].filetype
    local lang = vim.treesitter.language.get_lang(ft)
    if not lang then
      return
    end

    if not vim.tbl_contains(ts.get_available(), lang) then
      return
    end

    ts.install(lang):await(function()
      vim.treesitter.start(args.buf, lang)
    end)
  end,
})

require("nvim-ts-autotag").setup({
  opts = {
    enable_close = true,
    enable_rename = true,
    enable_close_on_slash = true,
  },
})

require("nvim-treesitter-textobjects").setup({
  select = {
    enable = true,
    lookahead = true,
  },
})
