vim.opt.expandtab = true
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.number = true
vim.opt.relativenumber = true

require("config.lazy")

vim.o.background = "dark" -- or "light" for light mode
vim.cmd([[colorscheme gruvbox]])

local builtin = require("telescope.builtin")
vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Telescope find files" })
vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Telescope live grep" })
vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Telescope buffers" })
vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Telescope help tags" })

-- Centering
vim.keymap.set("n", "<C-o>", "<C-o>zz", { desc = "Jump back + center" })
vim.keymap.set("n", "<C-i>", "<C-i>zz", { desc = "Jump forward + center" })
vim.keymap.set("n", "gg", "<Cmd>keepjumps normal! ggzz<CR>", { silent = true })
vim.keymap.set("n", "G", "<Cmd>keepjumps normal! Gzz<CR>", { silent = true })
vim.keymap.set("n", "<C-d>", "<Cmd>keepjumps normal! <C-d>zz<CR>", { silent = true })
vim.keymap.set("n", "<C-u>", "<Cmd>keepjumps normal! <C-u>zz<CR>", { silent = true })

-- VSCode-ish quick actions: <leader>.
vim.keymap.set({ "n", "v" }, "<leader>.", function()
	vim.lsp.buf.code_action()
end, { desc = "LSP Code Action" })

vim.lsp.config("rust_analyzer", {
	cmd = { "rust-analyzer" },
	filetypes = { "rust" },
	root_markers = { "Cargo.toml", ".git" },
})
vim.lsp.enable("rust_analyzer")

vim.diagnostic.config({
	virtual_lines = { virtual_text = false },
})

vim.keymap.set("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" })

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(args)
		local bufnr = args.buf
		local function map(lhs, rhs, desc)
			vim.keymap.set("n", lhs, rhs, { buffer = bufnr, silent = true, desc = desc })
		end

		local tb = require("telescope.builtin")
		map("gd", tb.lsp_definitions, "Go to definition (Telescope)")
		map("gr", tb.lsp_references, "Find references (Telescope)")
	end,
})
