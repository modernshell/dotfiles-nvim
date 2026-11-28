-- https://github.com/modernshell/dotfiles/nvim
-- modern.shell@gmail.com
-- ~/.config/nvim/lua/plugins/neo-tree.lua
-- neovim 0.12

-- Install plugins
vim.pack.add({
    { src = "https://github.com/nvim-lua/plenary.nvim" },
    { src = "https://github.com/MunifTanjim/nui.nvim" },
    { src = "https://github.com/nvim-tree/nvim-web-devicons" },
    {
        src = "https://github.com/nvim-neo-tree/neo-tree.nvim",
        version = "v3.x",
    },
})

-- Configure Neo-tree
require("neo-tree").setup({

    -- General settings
    close_if_last_window = true,
    popup_border_style = "rounded",
    enable_git_status = true,
    enable_diagnostics = true,
    enable_modified_markers = true,
    enable_refresh_on_write = true,

    -- Available sources
    sources = {
        "filesystem",
        "buffers",
        "git_status",
    },

    -- Source selector
    source_selector = {
        winbar = true,
        statusline = false,
    },

    -- Window settings
    window = {
        position = "left",
        width = 35,
        mappings = {
            ["<space>"] = "toggle_node",
            ["<cr>"]    = "open",
            ["l"]       = "open",
            ["h"]       = "close_node",
            ["s"]       = "open_split",
            ["v"]       = "open_vsplit",
            ["t"]       = "open_tabnew",
            ["a"]       = "add",
            ["d"]       = "delete",
            ["r"]       = "rename",
            ["y"]       = "copy_to_clipboard",
            ["x"]       = "cut_to_clipboard",
            ["p"]       = "paste_from_clipboard",
            ["R"]       = "refresh",
            ["q"]       = "close_window",
            ["?"]       = "show_help",
        },
    },

    -- Filesystem settings
    filesystem = {
        bind_to_cwd = false,
        use_libuv_file_watcher = true,
        hijack_netrw_behavior = "open_default",

        follow_current_file = {
            enabled = true,
            leave_dirs_open = false,
        },

        -- File and directory filters
        filtered_items = {
            visible = false,
            hide_dotfiles = false,
            hide_gitignored = false,

            hide_by_name = {
                ".git",
                ".venv",
                "__pycache__",
                ".pytest_cache",
                ".ruff_cache",
                ".mypy_cache",
                ".terraform",
                "node_modules",
            },

            hide_by_pattern = {
                "*.pyc",
                "*.pyo",
            },

            never_show = {
                ".DS_Store",
                "Thumbs.db",
            },
        },
    },

    -- Buffer settings
    buffers = {
        follow_current_file = {
            enabled = true,
        },
        show_unloaded = true,
    },

    -- Git status settings
    git_status = {
        window = {
            position = "float",
        },
    },
})

-- Global key mappings
local map = vim.keymap.set

map("n", "<leader>e", "<cmd>Neotree toggle<CR>",
    { desc = "Toggle file explorer", silent = true })

map("n", "<leader>o", "<cmd>Neotree focus<CR>",
    { desc = "Focus file explorer", silent = true })

map("n", "<leader>r", "<cmd>Neotree reveal<CR>",
    { desc = "Reveal current file", silent = true })

map("n", "<leader>b", "<cmd>Neotree buffers toggle<CR>",
    { desc = "Show buffers", silent = true })

map("n", "<leader>g", "<cmd>Neotree git_status toggle float<CR>",
    { desc = "Show Git status", silent = true })
