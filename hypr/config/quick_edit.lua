-- section: quick edit

-- monitor edit:
hl.monitor({
    output   = "eDP-1",
    mode     = "1920x1080@60",
    position = "auto",
    scale    = "1",
})

-- default apps edit:
local terminal    = "kitty"
local fileManager = "dolphin"
local menu        = "rofi"

-- main modifier, super is the windows key edit:
local mainMod = "SUPER"

-- shares the variables above with the other files
return {
    terminal    = terminal,
    fileManager = fileManager,
    menu        = menu,
    mainMod     = mainMod,
}