
local lsp = require('lsp-zero')

lsp.extend_lspconfig()
lsp.setup()

-- LSP document highlighting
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

        -- Show diagnostics when the cursor stops moving
        vim.api.nvim_create_autocmd("CursorHold", {
            buffer = args.buf,
            callback = function()
                vim.diagnostic.open_float(nil, {
                    focus = false,
                    border = "rounded",
                    source = true,
                })
            end,
        })
    end,
})

-- Diagnostic appearance
vim.diagnostic.config({
    virtual_text = {
        prefix = "●",
        spacing = 2,
    },
    signs = true,
    underline = true,
    update_in_insert = false,
    severity_sort = true,
    float = {
        border = "rounded",
        source = true,
    },
})

-- Diagnostic signs
local signs = {
    Error = "E",
    Warn = "W",
    Hint = "H",
    Info = "I",
}

for type, icon in pairs(signs) do
    local hl = "DiagnosticSign" .. type

    vim.fn.sign_define(hl, {
        text = icon,
        texthl = hl,
        numhl = "",
    })
end

-- Diagnostic navigation
vim.keymap.set("n", "[d", vim.diagnostic.goto_prev)
vim.keymap.set("n", "]d", vim.diagnostic.goto_next)
vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float)
vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist)

