if vim.g.neovide then
  -- Font & giãn dòng
  vim.o.guifont = "JetBrainsMono Nerd Font:h12"
  vim.opt.linespace = 10

  -- Theme cửa sổ (thanh tiêu đề) tối, khớp Catppuccin
  vim.g.neovide_theme = "dark"

  -- Cursor: chỉ trail, không particle
  vim.g.neovide_cursor_vfx_mode = ""
  vim.g.neovide_cursor_animation_length = 0.100
  vim.g.neovide_cursor_short_animation_length = 0.04
  vim.g.neovide_cursor_trail_size = 0.8 -- 0.0–1.0, thấp hơn = mượt nhưng trễ hơn
  vim.g.neovide_cursor_antialiasing = true
  vim.g.neovide_cursor_animate_in_insert_mode = true
  vim.g.neovide_cursor_unfocused_outline_width = 0.125

  -- Nhấp nháy mượt (cần guicursor có blinkon/blinkoff/blinkwait)
  vim.g.neovide_cursor_smooth_blink = true
  vim.o.guicursor =
    "n-v-c:block-blinkon500-blinkoff500-blinkwait500,i-ci-ve:ver25-blinkon500-blinkoff500-blinkwait500,r-cr:hor20"

  -- Cuộn & di chuyển cửa sổ
  vim.g.neovide_scroll_animation_length = 0.2
  vim.g.neovide_scroll_animation_far_lines = 1
  vim.g.neovide_position_animation_length = 0.15

  -- Độ trong suốt
  vim.g.neovide_opacity = 0.8
  vim.g.neovide_normal_opacity = 0.8

  -- -- Cửa sổ nổi (popup, completion)
  -- vim.g.neovide_floating_shadow = true
  -- vim.g.neovide_floating_blur_amount_x = 2.0
  -- vim.g.neovide_floating_blur_amount_y = 2.0
  -- vim.g.neovide_floating_corner_radius = 0.3

  -- Ẩn chuột khi gõ
  vim.g.neovide_hide_mouse_when_typing = true

  -- Nếu thấy chữ mảnh: tăng độ tương phản (cần Neovide 0.13+)
  -- vim.g.neovide_text_gamma = 0.8
  -- vim.g.neovide_text_contrast = 0.1

  -- Giữ nền tối dù Windows đang ở Light mode
  vim.o.background = "dark"
  vim.api.nvim_create_autocmd({ "VimEnter", "OptionSet" }, {
    pattern = { "*", "background" },
    callback = function()
      if vim.o.background ~= "dark" then
        vim.o.background = "dark"
        pcall(vim.cmd.colorscheme, "catppuccin-mocha")
      end
    end,
  })
  vim.o.shell = "zsh"
end
-- Đóng Neo-tree trước khi persistence.nvim lưu session
vim.api.nvim_create_autocmd("User", {
  pattern = "PersistenceSavePre",
  callback = function() pcall(vim.cmd, "Neotree close") end,
})

-- Xóa buffer Neo-tree cũ còn sót lại sau khi khôi phục session
vim.api.nvim_create_autocmd("SessionLoadPost", {
  callback = function()
    for _, buf in ipairs(vim.api.nvim_list_bufs()) do
      local name = vim.api.nvim_buf_get_name(buf)
      if name:match "neo%-tree" then pcall(vim.api.nvim_buf_delete, buf, { force = true }) end
    end
  end,
})
