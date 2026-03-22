# @fish-lsp-disable 2002 
fish_vi_key_bindings
alias jq yq

# Don't show the vi mode in the prompt
function fish_default_mode_prompt
end

# Don't prompt a "hello" message
function fish_greeting
end

# Mise Config, needs to be outside the interactive session
if type -q mise
    mise activate fish | source
end

# Everything below this line, is only executed in interactive mode
status is-interactive || exit

# Plugins Installation
type -q fisher; or curl -sL https://git.io/fisher | source && fisher update

# Shell Integrations Config

# FZF Config
set -gx FZF_DEFAULT_OPTS "
--bind 'ctrl-y:execute-silent(wl-copy {})'
--bind ctrl-b:preview-up
--bind ctrl-f:preview-down
--bind alt-k:preview-up
--bind alt-j:preview-down
--bind home:preview-top
--bind end:preview-bottom
--bind change:first
--style full
--cycle
--tmux bottom,99%
--prompt '➜ '
--pointer '➜'
--scrollbar '▌▐'
--layout reverse
--color bg:-1,bg+:-1
--color fg:-1,fg+:-1
--color hl:red,hl+:red
--color info:green,marker:yellow,header:yellow
--color prompt:magenta,spinner:magenta
--color pointer:red,border:blue,label:cyan
"

# Tmux Config 
if type -q tmux
    if not set -q TMUX; and test "$TERM_PROGRAM" != vscode
        if not tmux has-session -t Default
            tmux new -d -s Default
        end

        exec tmux attach -t Default
    end
end

# Starship Config
if type -q starship
    starship init fish | source

    function starship_transient_prompt_func
        starship module character
    end

    function starship_transient_rprompt_func
        starship module time
    end

    # @fish-lsp-disable-next-line 7001
    enable_transience
end

if type -q tv
    tv init fish | source
end

if type -q nix-your-shell
    nix-your-shell fish | source
end

if type -q atuin
    atuin init fish | sed 's/-k\ //' | source
end

# Shell Theme Config
fish_config theme choose catppuccin-mocha
type -q vivid; and set -gx LS_COLORS (vivid generate catppuccin-mocha)

# Abbreviations
abbr q exit
abbr md "mkdir -p"
abbr rd rmdir
abbr . "cd ."
abbr .. "cd .."
abbr "~" "cd ~"
abbr -- - "cd -"
abbr upgrade topgrade
abbr v $EDITOR
abbr lzd lazydocker
abbr lzg lazygit

abbr -a --position anywhere -- --help '--help | bat -Pplhelp'
abbr -a --position anywhere -- -h '-h | bat -Pplhelp'

# Binds
bind --mode insert ctrl-alt-r "clear && exec fish"
bind --mode default ctrl-alt-r "clear && exec fish"

# Alias
alias cat bat
alias ls "eza --oneline --group-directories-first --icons --header --group --octal-permissions --git --no-quotes"
alias ll "ls --long --total-size"
alias la "ll --all"
alias lt "ls --tree"

tv init fish | source

function __tv_complete -d 'fish completion widget with tv'
    # modified from https://github.com/junegunn/fzf/wiki/Examples-(fish)#completion
    # As of 2.6, fish's "complete" function does not understand
    # subcommands. Instead, we use the same hack as __fish_complete_subcommand and
    # extract the subcommand manually.
    set -l cmd (commandline -co) (commandline -ct)

    switch $cmd[1]
        case env sudo
            for i in (seq 2 (count $cmd))
                switch $cmd[$i]
                    case '-*'
                    case '*=*'
                    case '*'
                        set cmd $cmd[$i..-1]
                        break
                end
            end
    end

    set cmd (string join -- ' ' $cmd)

    set -l complist (complete -C$cmd)
    set -l result

    # do nothing if there is nothing to select from
    test -z "$complist"; and return

    set -l compwc (echo $complist | wc -w)
    if test $compwc -eq 1
        # if there is only one option dont open fzf
        set result "$complist"
    else
        set result ( string join -- \n $complist \
          | column -t -l 2 -o \t \
          |  tv \
              --select-1 \
              --no-status-bar \
              --keybindings 'tab="select_next_entry";backtab="select_prev_entry"' \
              --inline  \
              --input-header "$cmd" \
          | string split -m 2 -f 1 \t \
          | string trim --right
        )
    end

    set -l prefix (string sub -s 1 -l 1 -- (commandline -t))
    for i in (seq (count $result))
        set -l r $result[$i]
        switch $prefix
            case "'"
                commandline -t -- (string escape -- $r)
            case '"'
                if string match '*"*' -- $r >/dev/null
                    commandline -t -- (string escape -- $r)
                else
                    commandline -t -- '"'$r'"'
                end
            case '~'
                commandline -t -- (string sub -s 2 (string escape -n -- $r))
            case '*'
                commandline -t -- $r
        end
        # commandline -i ' '
    end
    commandline -f repaint
end

bind -M default tab __tv_complete
bind -M insert tab __tv_complete
