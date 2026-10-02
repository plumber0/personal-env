-- Yank한 텍스트를 macOS 클립보드에도 복사
vim.opt.clipboard = 'unnamedplus'

-- Telescope: 파일명, 열린 버퍼, 프로젝트 전체 내용 검색
local builtin = require('telescope.builtin')
vim.keymap.set('n', '<C-p>', builtin.find_files, { desc = '파일 찾기' })
vim.keymap.set('n', '<leader>fh', function()
  builtin.find_files({ find_command = { 'rg', '--files', '--hidden', '--no-ignore', '-g', '!.git' } })
end, { desc = '숨김/무시된 파일 찾기' })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = '열린 버퍼 찾기' })
vim.keymap.set('n', '<leader>fg', function()
  builtin.live_grep({ additional_args = { '--case-sensitive' } })
end, { desc = '프로젝트 내용 검색 (대소문자 구분)' })
vim.keymap.set('n', '<leader>fi', function()
  builtin.live_grep({ additional_args = { '--ignore-case' } })
end, { desc = '프로젝트 내용 검색 (대소문자 무시)' })
vim.keymap.set('n', '<leader>fG', function()
  builtin.live_grep({ additional_args = { '--case-sensitive', '--hidden', '--no-ignore', '-g', '!.git' } })
end, { desc = '숨김/무시된 파일 내용 검색 (대소문자 구분)' })
vim.keymap.set('n', '<leader>fI', function()
  builtin.live_grep({ additional_args = { '--ignore-case', '--hidden', '--no-ignore', '-g', '!.git' } })
end, { desc = '숨김/무시된 파일 내용 검색 (대소문자 무시)' })
