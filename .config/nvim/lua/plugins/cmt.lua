return {
    'numToStr/Comment.nvim',
	lazy = false,
    config = function()
        require('Comment').setup()
		local ft = require("Comment.ft")
		ft.set("c",   { "// %s ", "/* %s */" })
		ft.set("cpp", { "// %s ", "/* %s */" })
		ft.set("css", { "/* %s */", "/* %s */" })
		ft.set("gd", {"# %s"})
    end
}
