--- @sync entry
-- pandoc-pptx: Bidirectional conversion between Markdown and PPTX

local function entry(_, job)
	local args = job.args or {}
	local reference_doc = args[1]

	local h = cx.active.current.hovered
	if not h then
		ya.notify({ title = "Pandoc PPTX", content = "No file selected", level = "warn", timeout = 3 })
		return
	end

	local url = tostring(h.url)
	local path = url:gsub("^file:///", ""):gsub("^file://", "")
	local normalized = path:gsub("\\", "/")

	local ext = normalized:match("%.(%w+)$")
	if not ext then
		ya.notify({ title = "Pandoc PPTX", content = "No file extension", level = "warn", timeout = 3 })
		return
	end

	ext = ext:lower()
	local filename = normalized:match("([^/]+)$") or "output"
	local basename = filename:match("(.+)%..+$") or filename
	local dir = normalized:match("(.+)/[^/]+$") or "."

	local cmd, output, output_name

	if ext == "md" or ext == "markdown" then
		output = dir .. "/" .. basename .. ".pptx"
		output_name = basename .. ".pptx"
		ya.notify({ title = "Pandoc PPTX", content = "Converting to PPTX: " .. filename, level = "info", timeout = 2 })
		if reference_doc then
			cmd = string.format('pandoc "%s" -t pptx -o "%s" --reference-doc="%s"', path, output, reference_doc)
		else
			cmd = string.format('pandoc "%s" -t pptx -o "%s"', path, output)
		end

	elseif ext == "pptx" then
		output = dir .. "/" .. basename .. ".md"
		output_name = basename .. ".md"
		ya.notify({ title = "Pandoc PPTX", content = "Converting to Markdown: " .. filename, level = "info", timeout = 2 })
		cmd = string.format('pandoc "%s" -f pptx -t markdown -o "%s" --wrap=none --extract-media="%s"', path, output, dir)

	else
		ya.notify({ title = "Pandoc PPTX", content = "Unsupported file type: " .. ext, level = "warn", timeout = 3 })
		return
	end

	local exit_code = os.execute(cmd)

	if exit_code == 0 or exit_code == true then
		ya.notify({ title = "Pandoc PPTX", content = "Created: " .. output_name, level = "info", timeout = 3 })
	else
		ya.notify({ title = "Pandoc PPTX", content = "Conversion failed", level = "error", timeout = 5 })
	end
end

return { entry = entry }
