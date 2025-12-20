
-- user/legacy_ts_links.lua
-- Restaura enlaces clásicos de Tree-sitter → grupos Vim
local legacy = {
  -- Keywords / directivas
  ["@keyword.directive"] = "PreProc",           -- @media, @supports, etc.
}

local function apply()
  for cap, group in pairs(legacy) do
    -- Base
    pcall(vim.api.nvim_set_hl, 0, cap, { link = group })
    -- Variantes de lenguaje comunes, para no ir uno por uno
    for _, lang in ipairs({ ".css", ".tsx", ".typescript", ".javascript", ".html" }) do
      pcall(vim.api.nvim_set_hl, 0, cap .. lang, { link = group })
    end
  end
end

vim.api.nvim_create_augroup("LegacyTSLinks", { clear = true })
vim.api.nvim_create_autocmd("ColorScheme", { group = "LegacyTSLinks", callback = apply })
apply()
