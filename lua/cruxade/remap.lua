-- moving stuff
vim.keymap.set("n", "<A-k>", ":m .-2<CR>==", { desc = "Move line up" })
vim.keymap.set("n", "<A-j>", ":m .+1<CR>==", { desc = "Move line down" })

vim.keymap.set("v", "<A-j>", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
vim.keymap.set("v", "<A-k>", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- indent / dedent line (normal) or selection (visual) with Alt+> / Alt+<
vim.keymap.set("n", ">", ">>", { desc = "Indent line" })
vim.keymap.set("n", "<", "<<", { desc = "Dedent line" })
vim.keymap.set("x", ">", ">gv", { desc = "Indent selection (keep)" })
vim.keymap.set("x", "<", "<gv", { desc = "Dedent selection (keep)" })

-- deleting stuff without yank
vim.keymap.set({ "n", "v" }, "<leader>d", '"_d', { desc = "Delete without yank" })
vim.keymap.set("n", "x", '"_x', { desc = "Delete char (no yank)" })

-- pasting without yanking | Who thought that was a good idea anyway??
vim.keymap.set("x", "p", '"_dP', { desc = "Paste without yank" })

-- saving
-- I never use this tbh
vim.keymap.set("n", "<C-s>", ":w<CR>", { desc = "Save file" })

-- returning to normal mode
vim.keymap.set("i", "<C-c>", "<Esc>", { desc = "Exit insert mode" })
vim.keymap.set("t", "<C-w>", "<C-\\><C-n><C-w>", { desc = "Exit terminal mode" })

-- quick open terminal in vsp
vim.keymap.set("n", "<leader>t", ":vsp | term<CR><C-w><C-r>i", { desc = "Terminal in vertical split (right)" })

-- quick reload config
-- this might actually be causing me trouble as I keep forgetting this binding exists...
vim.keymap.set("n", "<leader><leader>", function()
	vim.cmd("so")
end)

-- replace current word
vim.keymap.set("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])

-- other useful stuff
vim.keymap.set("n", "J", "mzJ`z", { desc = "Join lines while preserving cursor position" })
vim.keymap.set("n", "n", "nzzzv", { desc = "Next search result centered" })
vim.keymap.set("n", "N", "Nzzzv", { desc = "Previous search result centered" })

vim.keymap.set("n", "<leader>q", ":q<CR>", { desc = "Quit" })
vim.keymap.set("n", "<leader>fq", ":q!<CR>", { desc = "Fucking Quit" })
vim.keymap.set("n", "<leader>ffsq", ":qa!<CR>", { desc = "FOR FUCKS SAKE QUIT" })

vim.keymap.set("n", "<leader>nf", ":e %:h/", { desc = "New file in current directory" })

vim.keymap.set("n", "gg", "gg0", { desc = "gg but it goes to the start of the line." })
vim.keymap.set("n", "G", "G$", { desc = "G but it goes to the end of the line." })

vim.keymap.set("n", "o", "o<esc>", { desc = "o but it doesn't enter insert mode" })
vim.keymap.set("n", "O", "O<esc>", { desc = "O but it doesn't enter insert mode" })
vim.keymap.set("n", "<leader>ww", ":set wrap!<CR>:set linebreak<CR>", { desc = "toggle word wrap" })

vim.keymap.set("n", "<leader>cd", function()
	local current = vim.fn.getcwd()
	local target = vim.g.previous_dir or vim.fn.stdpath("config")

	vim.g.previous_dir = current
	vim.cmd.cd(target)

	vim.notify("Changed directory to: " .. target, vim.log.levels.INFO)
end, { desc = "Toggle between config and previous directory" })

vim.keymap.set("n", "<leader>xd", function()
	local enabled = not vim.diagnostic.is_enabled()
	vim.diagnostic.enable(enabled)

	vim.notify("Diagnostics " .. (enabled and "enabled" or "disabled"), vim.log.levels.INFO)
end, { desc = "Toggle diagnostics" })
