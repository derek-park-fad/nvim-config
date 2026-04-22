return {
  {
    'ludovicchabant/vim-gutentags',
    config = function()
      -- 캐시 디렉토리 경로
      local cache_dir = vim.fn.expand('~/.cache/tags')
      
      -- 디렉토리가 없으면 생성 (이 부분이 누락되어 에러 발생)
      if vim.fn.isdirectory(cache_dir) == 0 then
        vim.fn.mkdir(cache_dir, 'p')
      end

      vim.g.gutentags_cache_dir = cache_dir
      vim.g.gutentags_ctags_tagfile = 'tags'
      
      -- 프로젝트 루트 인식 설정 추가 (권장)
      vim.g.gutentags_project_root = {'.git', '.svn', 'package.json', 'Makefile', '.root'}
    end
  }
}
