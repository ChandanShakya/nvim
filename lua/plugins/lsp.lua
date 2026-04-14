-- LSP configuration and keybindings
return {
  -- Language server
  {
    "neovim/nvim-lspconfig",
    ft = { "php", "blade" },
    config = function()
      -- Diagnostic display settings
      vim.diagnostic.config({
        virtual_text = true,
        signs = true,
        underline = true,
        update_in_insert = false,
        severity_sort = true,
        float = { border = "rounded" },
      })

      -- Intelephense (PHP/Laravel)
      vim.lsp.config("intelephense", {
        settings = {
          intelephense = {
            files = { maxSize = 5000000 },
            stubs = {
              "bcmath", "bz2", "calendar", "core", "curl", "date", "dom", "fileinfo",
              "filter", "gd", "gmp", "hash", "iconv", "intl", "json",
              "ldap", "libxml", "mbstring", "mysqli", "openssl", "pcre", "pdo",
              "phar", "posix", "reflection", "session", "shmop", "simplexml",
              "soap", "sockets", "sodium", "sqlite3", "standard", "tokenizer",
              "xml", "xmlreader", "xmlwriter", "xsl", "zip", "zlib",
              "laravel", "illuminate", "Illuminate\\Contracts", "Illuminate\\Database",
              "Illuminate\\Http", "Illuminate\\Routing", "Illuminate\\View",
            },
            completion = { sortAlphabetic = true },
            signatureHelp = { enabled = true },
          },
        },
        filetypes = { "php", "blade" },
      })
      vim.lsp.enable("intelephense")

      -- LSP keybindings (set when a server attaches to a buffer)
      vim.api.nvim_create_autocmd("LspAttach", {
        desc = "LSP keybindings",
        callback = function(ev)
          local map = function(keys, func, desc, mode)
            mode = mode or "n"
            vim.keymap.set(mode, keys, func, { buffer = ev.buf, desc = "LSP: " .. desc })
          end

          -- Navigation
          map("gd", vim.lsp.buf.definition, "Go to Definition")
          map("gD", vim.lsp.buf.declaration, "Go to Declaration")
          map("gi", vim.lsp.buf.implementation, "Go to Implementation")
          map("gr", vim.lsp.buf.references, "References")
          map("gt", vim.lsp.buf.type_definition, "Type Definition")

          -- Info
          map("K", vim.lsp.buf.hover, "Hover Documentation")
          map("<C-k>", vim.lsp.buf.signature_help, "Signature Help")
          map("<C-k>", vim.lsp.buf.signature_help, "Signature Help", "i")

          -- Actions
          map("<leader>rn", vim.lsp.buf.rename, "Rename Symbol")
          map("<leader>ca", vim.lsp.buf.code_action, "Code Action")
          map("<leader>ca", vim.lsp.buf.code_action, "Code Action", "v")

          -- Diagnostics
          map("[d", vim.diagnostic.goto_prev, "Previous Diagnostic")
          map("]d", vim.diagnostic.goto_next, "Next Diagnostic")
          map("<leader>e", vim.diagnostic.open_float, "Show Diagnostic")
        end,
      })
    end,
  },

  -- Function signature hints
  {
    "ray-x/lsp_signature.nvim",
    event = "InsertEnter",
    config = function() require("lsp_signature").setup({}) end,
  },
}
