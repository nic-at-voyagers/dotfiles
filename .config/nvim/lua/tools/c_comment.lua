local function comments_to_blocks()
	local buf = 0
	local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
	local out, i = {}, 1
	while i <= #lines do
		local indent, text = lines[i]:match("^(%s*)//%s?(.*)$")
		if indent then
			-- collect the whole run of // lines at the same indent
			local run = {}
			local j = i
			while j <= #lines do
				local ind, t = lines[j]:match("^(%s*)//%s?(.*)$")
				if not ind or ind ~= indent then break end
				table.insert(run, t)
				j = j + 1
			end
			if #run > 1 then
				table.insert(out, indent .. "/*")
				for _, t in ipairs(run) do
					table.insert(out, indent .. " * " .. t)
				end
				table.insert(out, indent .. " */")
			else
				-- single // line stays as-is
				table.insert(out, lines[i])
			end
			i = j
		else
			table.insert(out, lines[i])
			i = i + 1
		end
	end
	vim.api.nvim_buf_set_lines(buf, 0, -1, false, out)
end

vim.api.nvim_create_user_command("commentf", comments_to_blocks, {
	desc = "Convert consecutive // comments into /* * */ doc blocks",
})
