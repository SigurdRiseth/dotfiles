return {
    'lervag/vimtex',
    lazy = false, -- VimTeX handles its own lazy loading
    init = function()
	vim.g.vimtex_view_method = 'skim'
	vim.g.vimtex_compiler_latexmk = {
	    aux_dir = '.build', -- keep auxiliary files out of the source directory
	}
    end,
}
