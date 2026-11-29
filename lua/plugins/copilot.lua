-- https://github.com/modernshell/dotfiles/nvim
-- modern.shell@gmail.com
-- ~/.config/nvim/lua/plugins/copilot.lua

-- GitHub Copilot configuration for Neovim

vim.g.copilot_no_tab_map = true

-- Enable Copilot for selected file types
vim.g.copilot_filetypes = {
    ["*"] = true,
    gitcommit = true,
    markdown = true,
}

-- Install GitHub Copilot
vim.pack.add({
    { src = "https://github.com/github/copilot.vim" },
})

-- Accept suggestion
vim.keymap.set("i", "<C-J>", 'copilot#Accept("")', {
    expr = true,
    silent = true,
    replace_keycodes = false,
    desc = "Copilot: Accept suggestion",
})

-- Enable and disable Copilot
vim.keymap.set("n", "<leader>ae", "<cmd>Copilot enable<CR>",
    { desc = "Copilot: Enable" })

vim.keymap.set("n", "<leader>ad", "<cmd>Copilot disable<CR>",
    { desc = "Copilot: Disable" })
