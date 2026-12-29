return {
  "nvim-ufo",
  event = { "BufRead", "BufNewFile" },
  keys = {
    {
      "<leader>zM",
      function()
        require("ufo").closeAllFolds()
      end,
      desc = "Close All Folds (ufo)",
    },
    {
      "<leader>zR",
      function()
        require("ufo").openAllFolds()
      end,
      desc = "Open All Folds (ufo)",
    },
    {
      "<leader>zm",
      function()
        require("ufo").closeFoldsWith()
      end,
      desc = "Close folds with (ufo)",
    },
    {
      "<leader>zr",
      function()
        require("ufo").openFoldsExceptKinds()
      end,
      desc = "Open folds except (ufo)",
    },
  },


  after = function()
    vim.o.foldcolumn = "1"
    vim.o.foldlevel = 99
    vim.o.foldlevelstart = 99
    vim.o.foldenable = true

    vim.o.fillchars = 'eob: ,fold: ,foldopen:,foldsep: ,foldinner: ,foldclose:'
    vim.keymap.set("n", "K", function()
      local winId = require("ufo").peekFoldedLinesUnderCursor()
      if not winId then
        vim.lsp.buf.hover({ border = "rounded" })
      end
    end, { desc = "Hover" })


    local handler = function(virtText, lnum, endLnum, width, truncate)
      local newVirtText = {}
      local suffix = (' 󰁂 %d '):format(endLnum - lnum)
      local sufWidth = vim.fn.strdisplaywidth(suffix)
      local targetWidth = width - sufWidth
      local curWidth = 0
      for _, chunk in ipairs(virtText) do
        local chunkText = chunk[1]
        local chunkWidth = vim.fn.strdisplaywidth(chunkText)
        if targetWidth > curWidth + chunkWidth then
          table.insert(newVirtText, chunk)
        else
          chunkText = truncate(chunkText, targetWidth - curWidth)
          table.insert(newVirtText, { chunkText, chunk[2] })
          chunkWidth = vim.fn.strdisplaywidth(chunkText)
          if curWidth + chunkWidth < targetWidth then
            suffix = suffix .. (' '):rep(targetWidth - curWidth - chunkWidth)
          end
          break
        end
        curWidth = curWidth + chunkWidth
      end
      table.insert(newVirtText, { suffix, 'MoreMsg' })
      return newVirtText
    end

    local ftMap = { vim = 'indent', python = { 'indent', 'lsp' }, git = '' }

    require('ufo').setup({
      open_fold_hl_timeout = 150,
      close_fold_kinds_for_ft = {
        default = { 'imports', 'comment' },
      },
      preview = {
        win_config = {
          border = { '', '─', '', '', '', '─', '', '' },
          winhighlight = 'Normal:Folded',
          winblend = 0
        },
        mappings = {
          scrollU = '<C-u>',
          scrollD = '<C-d>',
          jumpTop = '[',
          jumpBot = ']'
        }
      },

      ---@diagnostic disable-next-line:unused-local
      provider_selector = function(bufnr, filetype, buftype)
        return ftMap[filetype] or { 'lsp', 'indent' }
      end,
      fold_virt_text_handler = handler,
    })
  end
}
