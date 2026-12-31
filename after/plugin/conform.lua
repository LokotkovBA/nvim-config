require("conform").setup({
    formatters_by_ft = {
        cs = { "csharpier" },
        dart = { "dart_format" },
    },
    format_on_save = {
        -- These options will be passed to conform.format()
        timeout_ms = 500,
        lsp_format = "fallback",
    },
})
