-- Aegisub Script: Delete line by style name
-- Author: Knyxoree
-- Version: 1.0

script_name = "Delete Lines by Style Name"
script_description = "Menghapus semua line dengan style yang dimasukkan user"
script_author = "Knyxoree"
script_version = "1.0"

include("karaskel.lua")

function delete_lines_by_style(subs, sel)
    
    local dialog_config = {
        { class = "label", label = "Masukkan nama style yang ingin dihapus:", x = 0, y = 0 },
        { class = "edit", name = "target_style", value = "", x = 0, y = 1 }
    }

    local pressed, result = aegisub.dialog.display(dialog_config, {"OK", "Cancel"})
    if pressed ~= "OK" or result.target_style == "" then
        aegisub.cancel()
    end

    local style_name = result.target_style
    local deleted = 0

    
    for i = #subs, 1, -1 do
        local line = subs[i]
        if line.class == "dialogue" and line.style == style_name then
            subs.delete(i)
            deleted = deleted + 1
        end
    end

    aegisub.dialog.display({
        { class = "label", label = "Berhasil menghapus " .. deleted .. " line dengan style '" .. style_name .. "'." }
    }, {"OK"})

    aegisub.set_undo_point("Delete lines with style: " .. style_name)
end

aegisub.register_macro(script_name, script_description, delete_lines_by_style)
