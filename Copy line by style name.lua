-- Aegisub Script: Copy line by name style
-- Author: Knyxoree
-- Version: 1.1

script_name = "Copy Lines by Style Name"
script_description = "Menyalin semua line dengan style yang dimasukkan user"
script_author = "Knyxoree"
script_version = "1.1"

include("karaskel.lua")

function copy_lines_by_style(subs, sel)
    
    local dialog_config = {
        { class = "label", label = "Masukkan nama style yang ingin dicopy:", x = 0, y = 0 },
        { class = "edit", name = "target_style", value = "", x = 0, y = 1 }
    }

    local pressed, result = aegisub.dialog.display(dialog_config, {"OK", "Cancel"})
    if pressed ~= "OK" or result.target_style == "" then
        aegisub.cancel()
    end

    local style_name = result.target_style
    local copied = 0

    for i = 1, #subs do
        local line = subs[i]
        if line.class == "dialogue" and line.style == style_name then
            local dup = table.copy(line)
            subs.append(dup)
            copied = copied + 1
        end
    end

    aegisub.dialog.display({
        { class = "label", label = "Berhasil menyalin " .. copied .. " line dengan style '" .. style_name .. "'." }
    }, {"OK"})

    aegisub.set_undo_point("Copy lines with style: " .. style_name)
end

aegisub.register_macro(script_name, script_description, copy_lines_by_style)
