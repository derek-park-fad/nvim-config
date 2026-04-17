return {
  'vim-airline/vim-airline',
  dependencies = { 'vim-airline/vim-airline-themes' },
  config = function()
    -- 기본 활성화 설정
    vim.g['airline#extensions#tabline#enabled'] = 1
    vim.g['airline#extensions#tabline#formatter'] = 'default'
    vim.g.airline_theme = 'dark'

    -- 일자형 Divider 설정 (아이콘 미사용 컨셉)
    vim.g['airline#extensions#tabline#left_sep'] = '|'
    vim.g['airline#extensions#tabline#left_alt_sep'] = '|'

    vim.cmd([[AirlineTheme base16color]])
  end
}
