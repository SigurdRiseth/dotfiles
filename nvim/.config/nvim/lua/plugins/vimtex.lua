return {
    'lervag/vimtex',
    lazy = false, -- VimTeX handles its own lazy loading
    init = function()
	vim.g.vimtex_view_method = 'skim'
    end,
}
