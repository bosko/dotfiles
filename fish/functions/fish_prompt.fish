function fish_prompt
    # Kali Linux default two-line prompt, ported from ~/.bashrc
    # Full directory path + coloured git branch (from fish's default prompt)
    set -l symbol ㉿
    set -l prompt_color green   # \033[;32m
    set -l info_color blue      # \033[1;34m (bold applied below)

    if test (id -u) -eq 0
        set symbol 💀
        set prompt_color brblue # \033[;94m
        set info_color red      # \033[1;31m
    end

    # Since we display the prompt on a new line, allow the directory names
    # to be longer (0 = no abbreviation, shows the full path).
    set -q fish_prompt_pwd_dir_length
    or set -lx fish_prompt_pwd_dir_length 0

    # Git branch colour, same as fish's default prompt
    set -l vcs_color (set_color brpurple)

    set_color $prompt_color
    printf '┌──('
    set_color -o $info_color
    printf '%s%s%s' (whoami) $symbol (prompt_hostname)
    set_color $prompt_color
    printf ')-['
    set_color --bold
    printf '%s' (prompt_pwd)
    set_color $prompt_color
    printf ']'
    printf '%s' $vcs_color (fish_vcs_prompt)
    set_color normal
    printf '\n'
    set_color $prompt_color
    printf '└─'
    set_color -o $info_color
    printf '$ '
    set_color normal
end
