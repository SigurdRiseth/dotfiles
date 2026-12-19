return {
    { -- Git plugin
	'tpope/vim-fugitive'
    },
    { -- Show CSS Colors
	'brenoprata10/nvim-highlight-colors',
	config = function()
	    require('nvim-highlight-colors').setup({})
	end
    },
    { -- Auto-close brackets, quotes etc.
	'windwp/nvim-autopairs',
	event = 'InsertEnter',
	config = function()
	    local npairs = require('nvim-autopairs')
	    local Rule = require('nvim-autopairs.rule')

	    npairs.setup({
		check_ts = true, -- use treesitter to avoid pairing inside strings/comments
		-- Default minus %$, so { pairs inside $|$ in TeX
		ignored_next_char = [=[[%w%%%'%[%"%.%`]]=],
	    })

	    -- ' and ` are apostrophes and ``quotes'' in TeX, not pairs
	    for _, char in ipairs({ "'", '`' }) do
		for _, rule in ipairs(npairs.get_rules(char)) do
		    -- Extend, so built-in exclusions (e.g. ' in Rust) are kept
		    rule.not_filetypes = vim.list_extend(rule.not_filetypes or {}, { 'tex' })
		end
	    end

	    -- Inline math: $|$, typing $ again moves past the closing one
	    npairs.add_rule(Rule('$', '$', 'tex')
		:with_move(function(opts) return opts.next_char == opts.char end))
	end
    },
}
