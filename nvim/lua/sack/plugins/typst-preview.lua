return {
	"chomosuke/typst-preview.nvim",
	ft = "typst",
	opts = {
		dependencies_bin = { tinymist = "tinymist" },
	},
	keys = {
		{ "<localleader>p", "<cmd>TypstPreviewToggle<cr>", ft = "typst", desc = "Typst preview" },
	},
}
