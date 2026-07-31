vim.api.nvim_create_autocmd('PackChanged', {
  callback = function(ev)
    local path, kind = ev.data.path, ev.data.kind
    if kind == 'install' or kind == 'update' then
      vim
        .system({
          'deno',
          'task',
          '--quiet',
          'build:fast',
        }, {
          cwd = path,
        })
        :wait()
    end
  end,
})

vim.pack.add { 'https://github.com/toppair/peek.nvim' }

require('peek').setup {
  app = 'browser',
}

vim.api.nvim_create_user_command('PeekOpen', require('peek').open, {})
vim.api.nvim_create_user_command('PeekClose', require('peek').close, {})
