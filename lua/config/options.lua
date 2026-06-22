-- Ensure nvm-managed node/npm is in PATH for Mason and LSP servers
local nvm_bin = vim.env.NVM_BIN
if not nvm_bin then
    local nvm_dir = vim.env.NVM_DIR or (vim.env.HOME .. "/.nvm")
    local versions_dir = nvm_dir .. "/versions/node"
    local handle = io.popen("ls -1 " .. versions_dir .. " 2>/dev/null | tail -1")
    if handle then
        local version = handle:read("*l")
        handle:close()
        if version and version ~= "" then
            nvm_bin = versions_dir .. "/" .. version .. "/bin"
        end
    end
end
if nvm_bin and not vim.env.PATH:find(nvm_bin, 1, true) then
    vim.env.PATH = nvm_bin .. ":" .. vim.env.PATH
end

-- OPTIONS
local set = vim.opt

--line nums
set.number = true
set.relativenumber = true

-- cursor
set.guicursor =
"n-v-c:block-Cursor/lCursor,i-ci-ve:ver25-Cursor/lCursor,r-cr:hor20-Cursor/lCursor,o:hor50-Cursor/lCursor,a:blinkwait100-blinkon100-blinkoff100"

-- indentation and tabs
set.tabstop = 4
set.shiftwidth = 4
set.autoindent = true
set.expandtab = true

-- search settings
set.ignorecase = true
set.smartcase = true

-- appearance
set.termguicolors = true
set.background = "dark"
set.signcolumn = "yes"

-- cursor line
set.cursorline = true

-- 80th column
set.colorcolumn = "80"

-- clipboard
set.clipboard:append("unnamedplus")

-- backspace
set.backspace = "indent,eol,start"

-- split windows
set.splitbelow = true
set.splitright = true

-- dw/diw/ciw works on full-word
set.iskeyword:append("-")

-- keep cursor at least 8 rows from top/bot
set.scrolloff = 8

-- undo dir settings
set.swapfile = false
set.backup = false
set.undodir = os.getenv("HOME") .. "/.vim/undodir"
set.undofile = true

-- incremental search
set.incsearch = true

-- faster cursor hold
set.updatetime = 50
