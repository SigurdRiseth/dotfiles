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
	-- rust-analyzer: types, hover, completion, rustfmt. clippy: lint on save
	vim.lsp.config('rust_analyzer', {
	    settings = {
		['rust-analyzer'] = {
		    check = { command = 'clippy' }
		},
	    },
	})
	vim.lsp.enable({ 'basedpyright', 'ruff', 'rust_analyzer' })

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

	-- Format on save
	local formatters = { python = 'ruff', rust = 'rust_analyzer' }
	vim.api.nvim_create_autocmd('BufWritePre', {
	    pattern = { '*.py', '*.rs' },
	    callback = function(args)
		local name = formatters[vim.bo[args.buf].filetype]
		if name then
		    vim.lsp.buf.format({ bufnr = args.buf, name = name })
		end
	    end,
	})
    end
}
