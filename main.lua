--- @sync entry
-- pptx2md.yazi: PPTX to Markdown conversion using pptx2md

local function entry(_, job)
	local h = cx.active.current.hovered
	if not h then
		ya.notify({ title = "pptx2md", content = "No file selected", level = "warn", timeout = 3 })
		return
	end

	local url = tostring(h.url)
	local path = url:gsub("^file:///", ""):gsub("^file://", "")
	local normalized = path:gsub("\\", "/")

	local ext = normalized:match("%.(%w+)$")
	if not ext then
		ya.notify({ title = "pptx2md", content = "No file extension", level = "warn", timeout = 3 })
		return
	end

	ext = ext:lower()
	if ext ~= "pptx" then
		ya.notify({ title = "pptx2md", content = "Unsupported file type: " .. ext, level = "warn", timeout = 3 })
		return
	end

	local filename = normalized:match("([^/]+)$") or "output"
	local basename = filename:match("(.+)%..+$") or filename
	local dir = normalized:match("(.+)/[^/]+$") or "."

	local output = dir .. "/" .. basename .. ".md"
	local img_dir = dir .. "/" .. basename .. "_img"
	local output_name = basename .. ".md"

	ya.notify({ title = "pptx2md", content = "Converting to Markdown: " .. filename, level = "info", timeout = 2 })

	local cmd = string.format('pptx2md "%s" -o "%s" -i "%s"', path, output, img_dir)
	local exit_code = os.execute(cmd)

	if exit_code == 0 or exit_code == true then
		ya.notify({ title = "pptx2md", content = "Created: " .. output_name, level = "info", timeout = 3 })
	else
		ya.notify({ title = "pptx2md", content = "Conversion failed", level = "error", timeout = 5 })
	end
end

return { entry = entry }
