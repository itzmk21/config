-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local map = vim.keymap.set

map("n", "<C-d>", "<C-d>zz", { noremap = true })
map("n", "<C-u>", "<C-u>zz", { noremap = true })
map("n", "n", "nzz", { noremap = true })
map("n", "N", "Nzz", { noremap = true })

map("i", "<C-h>", "<Left>", { noremap = true })
map("i", "<C-l>", "<Right>", { noremap = true })
map("i", "<C-j>", "<Up>", { noremap = true })
map("i", "<C-k>", "<Down>", { noremap = true })

map("n", "gd", "gdzz", { noremap = true })
map("n", "gI", "gIzz", { noremap = true })
