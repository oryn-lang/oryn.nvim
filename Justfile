set shell := ["bash", "-c"]

check:
    stylua --check plugin tests
    nvim --headless -u tests/init.lua -c 'edit tests/fixtures/example.on' -c 'lua assert(vim.bo.filetype == "oryn")' -c 'qa!'
