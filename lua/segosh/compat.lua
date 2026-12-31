-- Compatibility shim for plugins still calling the removed
-- `vim.lsp.buf_get_clients()` API (removed in Neovim 0.11 in favour of
-- `vim.lsp.get_clients()`), e.g. renamer.nvim v5.1.0.
if not vim.lsp.buf_get_clients then
    vim.lsp.buf_get_clients = function(bufnr)
        if bufnr == nil or bufnr == 0 then
            bufnr = vim.api.nvim_get_current_buf()
        end
        return vim.lsp.get_clients({ bufnr = bufnr })
    end
end
