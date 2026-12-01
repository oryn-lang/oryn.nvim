vim.filetype.add({
	extension = {
		on = "oryn",
	},
})

vim.api.nvim_create_autocmd("FileType", {
	pattern = "oryn",
	callback = function(args)
		local command = vim.g.oryn_lsp_cmd or { "oryn", "lsp" }

		vim.lsp.start({
			name = "oryn",
			cmd = command,
			root_dir = vim.fs.root(args.buf, { ".git" }) or vim.fn.getcwd(),
		})
	end,
})
