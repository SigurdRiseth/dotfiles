return {
    'neovim/nvim-lspconfig',
    config = function()
	-- basedpyright: types, hover, completion. ruff: lint, format, imports
	vim.lsp.config('basedpyright', {
	    settings = {
		basedpyright = {
		    disableOrganizeImports = true,
		    analysis = {
			typeCheckingMode = 'standard',
			autoSearchPaths = true,
			useLibraryCodeForTypes = true,
		    },
		},
	    },
	})
	vim.lsp.enable({ 'basedpyright', 'ruff' })

	vim.api.nvim_create_autocmd('LspAttach', {
	    callback = function(args)
		local client = vim.lsp.get_client_by_id(args.data.client_id)
		if not client then return end

		if client.name == 'ruff' then
		    -- Let basedpyright own hover
		    client.server_capabilities.hoverProvider = false
		end

		-- Popup comes from 'autocomplete'; this makes <C-y> apply side
		-- effects like auto-imports
		if client:supports_method('textDocument/completion') then
		    vim.lsp.completion.enable(true, client.id, args.buf)
		end
	    end,
	})

	-- Format Python with ruff on save
	vim.api.nvim_create_autocmd('BufWritePre', {
	    pattern = '*.py',
	    callback = function(args)
		vim.lsp.buf.format({ bufnr = args.buf, name = 'ruff' })
	    end,
	})
    end
}
