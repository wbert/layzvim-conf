-- For random each launch:
math.randomseed(os.time())
-- For quote-of-the-day instead, use: math.randomseed(tonumber(os.date("%Y%m%d")))

-- Define a function to generate the header
local function get_dynamic_header()
  -- Define the static part of the header (your ASCII art)
  -- Note: I had to fix the ASCII art slightly as it had a 'm' in it
  local ascii_art = [[
███╗   ███╗██╗   ██╗ ██████╗ ███████╗███╗   ██╗
████╗ ████║██║   ██║██╔════╝ ██╔════╝████╗  ██║
██╔████╔██║██║   ██║██║  ███╗█████╗  ██╔██╗ ██║
██║╚██╔╝██║██║   ██║██║   ██║██╔══╝  ██║╚██╗██║
██║ ╚═╝ ██║╚██████╔╝╚██████╔╝███████╗██║ ╚████║
╚═╝     ╚═╝ ╚═════╝  ╚═════╝ ╚══════╝╚═╝  ╚═══╝

無限
]]

  -- Define the dynamic part (your quotes)
  local quotes = {
    "You do not rise to the level of your goals. You fall to the level of your systems.",
    "Habits are the compound interest of self-improvement.",
    "Every action you take is a vote for the type of person you wish to become.",
    "Success is the product of daily habits—not once-in-a-lifetime transformations.",
    "Small habits make a big difference.",
  }
  local dynamic_quote = quotes[math.random(#quotes)]

  -- Simple centering for the quote.
  -- Adjust 'width' to match the perceived width of your ASCII art.
  local width = 57
  local padding_len = math.floor((width - #dynamic_quote) / 2)
  local padding = (" "):rep(padding_len > 0 and padding_len or 0)

  -- Combine the static art and the dynamic quote
  return ascii_art .. "\n\n" .. padding .. dynamic_quote .. "\n"
end

return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  opts = {

    bigfile = { enabled = true },
    dashboard = {
      preset = {
        pick = function(cmd, opts)
          return LazyVim.pick(cmd, opts)()
        end,
        -- Assign the *result* of the function (a string) to header
        -- This will be dynamic on load, but not every time the dashboard opens.
        header = get_dynamic_header(),
        -- stylua: ignore
        ---@type snacks.dashboard.Item[]
        keys = {
          { icon = " ", key = "f", desc = "Find File", action = ":lua Snacks.dashboard.pick('files')" },
          { icon = " ", key = "n", desc = "New File", action = ":ene | startinsert" },
          { icon = " ", key = "g", desc = "Find Text", action = ":lua Snacks.dashboard.pick('live_grep')" },
          { icon = " ", key = "r", desc = "Recent Files", action = ":lua Snacks.dashboard.pick('oldfiles')" },
          { icon = " ", key = "c", desc = "Config", action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})" },
          { icon = " ", key = "s", desc = "Restore Session", section = "session" },
          { icon = " ", key = "x", desc = "Lazy Extras", action = ":LazyExtras" },
          { icon = "󰒲 ", key = "l", desc = "Lazy", action = ":Lazy" },
          { icon = " ", key = "q", desc = "Quit", action = ":qa" },
        },
        -- I noticed you defined 'footer_text' but didn't use it.
        -- Your footer is still static. You could make it dynamic
        -- the same way as the header, or assign your variable:
        -- footer = footer_text, -- (if you had kept footer_text defined outside)
        footer = [[hello world]],
      },
    },
    indent = { enabled = false },
    input = { enabled = true },
    picker = { enabled = true },
    notifier = { enabled = true },
    quickfile = { enabled = true },
    scroll = { enabled = true },
    statuscolumn = { enabled = true },
    words = { enabled = true },
  },
}
