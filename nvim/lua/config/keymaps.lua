-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
vim.keymap.del("n", "L")
vim.keymap.del("n", "H")

vim.keymap.set("n", "<leader>ww", "<cmd>w<CR><ESC>", { remap = true, desc = "Save Current Buffer" })
vim.keymap.set("n", "<leader>wa", "<cmd>wa<CR><ESC>", { remap = true, desc = "Save All Buffers" })
vim.keymap.set("n", "<leader>qq", "<cmd>q<CR><ESC>", { remap = true, desc = "Close Current Buffer" })
vim.keymap.set("n", "<leader>qa", "<cmd>qa<CR><ESC>", { remap = true, desc = "Close All Buffer" })

-- buffers
vim.keymap.set("n", "<leader>bb", function()
  Snacks.picker.buffers()
end, { desc = "Open Buffer List" })
vim.keymap.set("n", "<leader>bn", "<cmd>BufferLineCycleNext<CR>", { remap = true, desc = "Next Buffer Cycle" })
vim.keymap.set("n", "<leader>bp", "<cmd>BufferLineCyclePrev<CR>", { remap = true, desc = "Prev Buffer Cycle" })
vim.keymap.set("n", "<leader>bd", "<cmd>bdelete<CR>", { remap = true, desc = "Delete Current Buffer " })

-- Session
-- 1. Save Session (Overwrite .session.vim)
vim.keymap.set("n", "<leader>ms", function()
  vim.cmd("mksession! .session.vim")
  vim.notify("Session saved to .session.vim", vim.log.levels.INFO)
end, { desc = "Save Session (Overwrite)" })

-- 2. Load Session (Check if exists first)
vim.keymap.set("n", "<leader>ml", function()
  if vim.fn.filereadable(".session.vim") == 1 then
    vim.cmd("source .session.vim")
    vim.notify("Session loaded", vim.log.levels.INFO)
  else
    vim.notify("No .session.vim file found", vim.log.levels.WARN)
  end
end, { desc = "Load Session" })

-- Navigate to next diff change
vim.keymap.set("n", "]c", function()
  if vim.wo.diff then
    return "]c"
  end
  return "]]"
end, { expr = true, desc = "Next diff change" })

-- Navigate to previous diff change
vim.keymap.set("n", "[c", function()
  if vim.wo.diff then
    return "[c"
  end
  return "[["
end, { expr = true, desc = "Prev diff change" })

-- keymap for open terminal on mac
if vim.fn.has("mac") then
  -- -- Open a horizontal terminal split at the bottom
  -- vim.keymap.set("n", "<C-_>", ":botright split | terminal<CR>", { silent = true })

  -- Easy exit: Press Esc to exit terminal mode back to normal mode
  vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]], { silent = true })

  -- Open terminal in a split window at the bottom
  vim.keymap.set("n", "<leader>th", "<cmd>botright split | terminal<CR>", { desc = "Terminal (Horizontal)" })

  -- Open terminal in a vertical split on the right
  vim.keymap.set("n", "<leader>tv", "<cmd>botright vsplit | terminal<CR>", { desc = "Terminal (Vertical)" })
end

-- Smart Ctrl-K Handler: Shows LSP Hover Doc, or expands Rust Macros if in Rust
local function show_doc_or_macro_expand()
  local ft = vim.bo.filetype

  if ft == "rust" then
    local client = vim.lsp.get_clients({ bufnr = 0, name = "rust-analyzer" })[1]
    if not client then
      vim.lsp.buf.hover()
      return
    end
    local params = vim.lsp.util.make_position_params(0, client.offset_encoding)
    client:request("rust-analyzer/expandMacro", params, function(err, result)
      if not err and type(result) == "table" and type(result.expansion) == "string" and result.expansion ~= "" then
        local lines = vim.split(result.expansion, "\n")
        vim.lsp.util.open_floating_preview(lines, "rust", {
          border = "rounded",
          focus_id = "rust_macro_expansion",
        })
        return
      end
      vim.lsp.buf.hover()
    end, 0)
  else
    vim.lsp.buf.hover()
  end
end

vim.keymap.set({ "n", "i" }, "<C-k>", show_doc_or_macro_expand, { desc = "Show Doc / Expand Rust Macro" })

