local o = vim.opt
-- files
o.fileencodings={"utf-8","sjis","iso-2022-jp","euc-jp"}
o.encoding="utf-8"
o.fileencoding = "utf-8"
o.fileformats={"unix","dos","mac"}
o.swapfile = false
o.helplang = "en"
o.hidden = true
o.autoread = true
o.autowriteall=true

-- cursor and view
o.cursorline = true

-- cursor move

-- menu
o.wildmenu = true
o.cmdheight = 2
o.laststatus = 2
o.showcmd = true

-- search
o.hlsearch = true
o.incsearch = true
o.matchtime = 1
o.smartcase = true

--colorscheme
o.termguicolors = true
o.background = "dark"

-- indent
o.shiftwidth = 4
o.tabstop = 4
o.expandtab = true
o.autoindent = true
o.smartindent = true

-- view
o.number = true
o.relativenumber = true
o.title = true
o.wrap = false
o.showtabline = 1
o.visualbell = false
o.showmatch = true
o.showmode = false

-- interface
o.winblend = 20
o.pumblend = 20
o.signcolumn = "yes"
o.mouse = 'a'
o.scrolloff=10
o.sidescrolloff=16
o.sidescroll=1

-- system
o.ignorecase = true
o.backup = false
o.updatetime = 300

o.clipboard = 'unnamedplus'

o.whichwrap:append("b,s,h,l,<,>,[,]")

-- vim.keymap.set('n','<Leader>a',"<cmd>echo 'hello'<CR>")
--
--language
o.langmenu='en_US.UTF-8'
vim.api.nvim_exec('language message en_US.UTF-8', true)


-- pairs
o.matchpairs:append("（:）,「:」,『:』,【:】,［:］,＜:＞")
