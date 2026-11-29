-- https://github.com/modernshell/dotfiles/nvim
-- modern.shell@gmail.com
-- ~/.config/nvim/lua/plugins/copilot-chat.lua

-- GitHub Copilot Chat configuration

vim.pack.add({
    { src = "https://github.com/nvim-lua/plenary.nvim" },
    { src = "https://github.com/CopilotC-Nvim/CopilotChat.nvim" },
})

-- Configure Copilot Chat
require("CopilotChat").setup({
    model = "auto",
    temperature = 0.1,

    auto_insert_mode = true,

    window = {
        layout = "vertical",
        width = 0.45,
    },
})

-- Toggle Copilot Chat
vim.keymap.set("n", "<leader>ac",
    "<cmd>CopilotChatToggle<CR>",
    { desc = "Copilot: Toggle chat" })

-- Generate commit message
vim.keymap.set("n", "<leader>am",
    "<cmd>CopilotChatCommit<CR>",
    { desc = "Copilot: Generate commit message" })

-- Review code
vim.keymap.set({ "n", "v" }, "<leader>ar",
    "<cmd>CopilotChatReview<CR>",
    { desc = "Copilot: Review code" })

-- Explain code
vim.keymap.set({ "n", "v" }, "<leader>ax",
    "<cmd>CopilotChatExplain<CR>",
    { desc = "Copilot: Explain code" })

-- Select predefined prompt
vim.keymap.set("n", "<leader>ap",
    "<cmd>CopilotChatPrompts<CR>",
    { desc = "Copilot: Select prompt" })
