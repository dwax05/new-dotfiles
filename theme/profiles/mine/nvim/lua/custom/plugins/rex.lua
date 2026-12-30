return {
	"mjrmyr/rex.nvim",
	main = "rex",
	lazy = false,
	priority = 1000,
	dependencies = { "echasnovski/mini.nvim" },
	config = function()
		local navigation = require("rex.navigate")
		local in_rex = navigation.rex_session() ~= nil
		require("rex").setup({ theme = in_rex and vim.fn.has("mac") == 1 })
		if not in_rex or vim.fn.executable("rex") == 0 then
			return
		end

		for key, direction in pairs({ h = "left", j = "down", k = "up", l = "right" }) do
			vim.keymap.set("n", "<C-" .. key .. ">", function()
				navigation.navigate(direction)
			end, { desc = "Focus window or Rex pane " .. direction })
		end
	end,
}
