local current_dir = ya.sync(function()
	return tostring(cx.active.current.cwd)
end)

return {
	entry = function()
		local cwd = current_dir()
		local name, event = ya.input {
			title = "Create:",
			pos = { "top-center", y = 3, w = 50 },
		}
		if event ~= 1 or not name or name == "" then
			return
		end

		local ext = name:lower():match("%.([^. /]+)$")
		if ext ~= "docx" and ext ~= "xlsx" and ext ~= "pptx" then
			return ya.emit("create", { name })
		end

		local template = os.getenv("HOME") .. "/.config/yazi/plugins/office-create.yazi/templates/blank." .. ext
		local output, err = Command("sh"):arg({ "-c", [[
			cd "$1" && test -f "$3" && mkdir -p "$(dirname "$2")" &&
			set -C && cat "$3" > "$2"
		]], "sh", cwd, name, template }):output()
		if not output or not output.status.success then
			ya.notify {
				title = "Create Office file",
				content = output and output.stderr or tostring(err),
				level = "error",
				timeout = 5,
			}
		end
	end,
}
