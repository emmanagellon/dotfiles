# fish shell 

if status is-interactive
    # starship prompt
    starship init fish | source

    # disable Fish's default greeting
    set -g fish_greeting

    # editor
    set -gx EDITOR nvim
    set -gx VISUAL nvim

    # useful paths
    fish_add_path $HOME/.local/bin
    fish_add_path $HOME/.cargo/bin

    # package management 
    alias rmv 'sudo pacman -Rns'
    alias clean 'sudo pacman -Sc'
    alias mirror 'sudo reflector --latest 10 --protocol https --sort rate --save /etc/pacman.d/mirrorlist'
    
    # system information
    alias mem 'free -h'
    alias disk 'df -h'
    alias cpu 'lscpu'

    # package management
    alias search 'pacman -Ss'
    alias info 'pacman -Si'
    alias clean 'sudo pacman -Sc'

    # USB management 
    alias um 'umount'
    alias ej 'udisksctl power-off -b'
    alias blk 'lsblk'
    alias blf 'lsblk -f'
    alias mt 'mount'
    alias usb 'lsblk -o NAME,SIZE,FSTYPE,MOUNTPOINTS,MODEL'

    # terminal shortcuts 
    alias cls 'clear'
    alias ll 'ls -lah'

    # fastfetch
    alias ff 'fastfetch'
    alias fetch 'fastfetch'

    # clean command-line behavior
    set -g fish_color_autosuggestion 686868
    set -g fish_color_command a6a6a6
    set -g fish_color_error c4c4c4
    set -g fish_color_param a6a6a6
    set -g fish_color_quote 888888
end
