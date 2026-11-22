local lsp = require('lsp-zero')

lsp.extend_lspconfig()

lsp.setup()

vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(args)
        local client = vim.lsp.get_client_by_id(args.data.client_id)

        if client and client.server_capabilities.documentHighlightProvider then
            local opts = { buffer = args.buf }

            vim.keymap.set("n", "<leader>h", vim.lsp.buf.document_highlight, opts)
            vim.keymap.set("n", "<leader>H", vim.lsp.buf.clear_references, opts)

            vim.api.nvim_create_autocmd(
                { "CursorHold", "CursorHoldI" },
                {
                    buffer = args.buf,
                    callback = vim.lsp.buf.document_highlight,
                }
            )

            vim.api.nvim_create_autocmd("CursorMoved", {
                buffer = args.buf,
                callback = vim.lsp.buf.clear_references,
            })
        end
    end,
})
