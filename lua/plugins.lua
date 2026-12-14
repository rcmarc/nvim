vim.api.nvim_create_autocmd('PackChanged', {
	desc = 'plugins setup',
	callback = function(ev)
		local name, kind = ev.data.spec.name, ev.data.kind

		if name == 'nvim-treesitter' and kind == 'update' then
			if not ev.data.active then
				vim.cmd.packadd('nvim-treesitter')
			end
			vim.cmd('TSUpdate')
		end
	end,
})

vim.pack.add({
	'https://github.com/neovim/nvim-lspconfig',
	'https://github.com/nvim-treesitter/nvim-treesitter',
	'https://github.com/tpope/vim-fugitive',
	'https://github.com/windwp/nvim-autopairs',
	'https://github.com/sainnhe/gruvbox-material',
	'https://github.com/nvim-mini/mini.pick',
})

require('nvim-autopairs').setup()

vim.o.background = 'dark'
vim.g.gruvbox_material_background = 'soft'
vim.g.gruvbox_material_better_performance = 1
vim.g.gruvbox_material_float_style = 'blend'
vim.g.gruvbox_material_diagnostic_virtual_text = 'colored'
vim.cmd.colorscheme('gruvbox-material')

local pick = require('mini.pick')
pick.setup()
vim.keymap.set('n', '<leader>ff', pick.builtin.files)
vim.keymap.set('n', '<leader>fg', function() pick.builtin.files({ tool = 'git' }) end)
vim.keymap.set('n', '<leader>fb', pick.builtin.buffers)
vim.keymap.set('n', '<leader>fw', pick.builtin.grep_live)

-- enable treesitter highlight for every installed parser
vim.api.nvim_create_autocmd('FileType', {
	callback = function(ev)
		local lang = vim.treesitter.language.get_lang(ev.match)
		if lang and vim.treesitter.language.add(lang) then
			vim.treesitter.start(ev.buf, lang)
		end
	end,
})
