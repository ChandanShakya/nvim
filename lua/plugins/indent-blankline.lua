-- Indent guides
return {
  {
    "lukas-reineke/indent-blankline.nvim",
    event = { "BufReadPre", "BufNewFile" },
    main = "ibl",
    opts = {
      indent = { char = "\u{2502}" },
      scope = { enabled = true },
    },
  },
}
