# Enable vi binds for fish
fish_vi_key_bindings

# Don't show the vi mode in the prompt
function fish_default_mode_prompt
end

# Don't prompt a "hello" message
function fish_greeting
end

# Mise Config, needs to be outside the interactive session for my workflow with tmux
if type -q mise
    mise activate fish | source
end

# Commands to run in interactive sessions can go here
if status is-interactive

    # atuin initialization
    if type -q atuin
        atuin init fish | source
    end

    fish_config theme choose catppuccin-mocha

    bind --mode default tab __tv_complete
    bind --mode insert tab __tv_complete

    bind --mode insert ctrl-alt-r "clear && exec fish"
    bind --mode default ctrl-alt-r "clear && exec fish"

    alias ? _atuin_ai_question_mark

    abbr q exit
    abbr md "mkdir -p"
    abbr rd rmdir
    abbr . "cd ."
    abbr .. "cd .."
    abbr "~" "cd ~"
    abbr -- - "cd -"

    abbr -a --position anywhere -- --help '--help | bat -Pplhelp'
    abbr -a --position anywhere -- -h '-h | bat -Pplhelp'
end
