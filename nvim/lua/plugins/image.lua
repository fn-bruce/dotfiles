return {
  '3rd/image.nvim',
  -- needs the kitty graphics protocol + ImageMagick; Windows terminals don't have it
  enabled = vim.fn.has 'win32' == 0,
  build = false, -- so that it doesn't build the rock https://github.com/3rd/image.nvim/issues/91#issuecomment-2453430239
  opts = {
    processor = 'magick_cli',
  },
}
