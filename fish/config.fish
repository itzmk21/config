if status is-interactive
    # Commands to run in interactive sessions can go here
end

function fish_greeting
    return
end

# Format man pages
set -x MANROFFOPT -c
set -x MANPAGER "sh -c 'col -bx | bat -l man -p'"

function history
    builtin history --show-time='%F %T '
end

function copy
    set count (count $argv | tr -d \n)
    if test "$count" = 2; and test -d "$argv[1]"
        set from (echo $argv[1] | trim-right /)
        set to (echo $argv[2])
        command cp -r $from $to
    else
        command cp $argv
    end
end

alias ls='eza -al --color=always --group-directories-first --icons' # preferred listing
alias la='eza -a --color=always --group-directories-first --icons' # all files and dirs
alias ll='eza -l --color=always --group-directories-first --icons' # long format
alias lt='eza -aT --color=always --group-directories-first --icons' # tree listing
alias l.="eza -a | grep -e '^\.'" # show only dotfiles

alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias .....='cd ../../../..'
alias ......='cd ../../../../..'

alias grep='grep --color=auto'
alias fgrep='fgrep --color=auto'
alias egrep='egrep --color=auto'

alias backup 'bash /home/mk/Projects/scripts/backup.sh'
abbr g git
abbr gs 'git status'
alias gc 'git add .; git commit -m'
abbr gp 'git push'
abbr lg lazygit
alias venv 'python -m venv venv; source ./venv/bin/activate.fish; pip install -r requirements.txt'
abbr rmd 'rm -R'
alias mkdir 'mkdir -pv'
alias update 'bash "/home/mk/Projects/scripts/update.sh"'
abbr ipis 'curl ipinfo.io/ip'
alias send 'bash "/home/mk/Projects/scripts/send.sh"'
abbr cr 'crontab -e'
abbr crlogs 'journalctl -xb -u cronie | tail -100'
alias sm 'python "/home/mk/Projects/smart-home/Smart Home CLI/main.py"'
abbr up 'uptime -p'
abbr rbt 'sudo systemctl restart bluetooth; bluetoothctl connect 84:D3:52:CA:D6:66'
abbr n nvim

abbr proxy 'sudo caddy run --config development.Caddyfile'
abbr cdspa 'cd frontend && pnpm run dev'
abbr spa 'pnpm run dev'
abbr cdapi 'cd backend && dotnet watch'
abbr api 'dotnet watch'
abbr db 'docker compose --file docker-compose.development.yaml up db --remove-orphans'
abbr pdfapi 'docker compose --file docker-compose.development.yaml up gotenberg --remove-orphans'
abbr dpush 'docker compose build --push'
abbr bot 'python main.py dev'
abbr minio 'docker compose --file docker-compose.development.yaml up minio --remove-orphans'

function jp
    echo $argv[1] | jq '.' >~/.cache/prettify.json && nvim ~/.cache/prettify.json
end

function vup --description "arg is alias to execute i.e bots which cd into bots and then does a dup"
    set -l target $argv[1]

    if test -z "$target"
        echo "Error: Please provide a project name (e.g., vup bots)"
        return 1
    end

    echo "🚀 Triggering remote update for: $target"

    ssh dock "$target && dup"
end

function print_files
    # Usage: print_files [dir] [-e/--exclude pattern1 pattern2 ...]
    # Examples:
    #   print_files
    #   print_files ./src
    #   print_files -e "*.log" "node_modules" ".git"
    #   print_files ./src -e "*.md" "dist"

    set root "."
    set excludes

    # Parse args
    set i 1
    while test $i -le (count $argv)
        set arg $argv[$i]
        if string match -q -- -e $arg; or string match -q -- --exclude $arg
            set i (math $i + 1)
            while test $i -le (count $argv)
                set next $argv[$i]
                if string match -qr -- "^-" $next
                    break
                end
                set -a excludes $next
                set i (math $i + 1)
            end
        else
            set root $arg
            set i (math $i + 1)
        end
    end

    _print_files_recurse $root $root $excludes
end

function _print_files_recurse
    set base $argv[1]
    set dir $argv[2]
    set excls $argv[3..]

    for entry in $dir/*
        # Skip if nothing matched (empty dir)
        test -e "$entry"; or continue

        set relpath (string replace -- "$base/" "" "$entry")

        # Check exclusions against the basename and relpath
        set skip 0
        set bname (basename $entry)
        for pat in $excls
            if string match -q -- $pat $bname; or string match -q -- $pat $relpath
                set skip 1
                break
            end
        end
        test $skip -eq 1; and continue

        if test -d "$entry"
            _print_files_recurse $base $entry $excls
        else if test -f "$entry"
            echo "────────────────────────────────────────"
            echo "📄 $relpath"
            echo "────────────────────────────────────────"
            cat "$entry"
            echo ""
        end
    end
end

export PATH="$PATH:/home/mk/.dotnet/tools"

export DOCKER_BUILDKIT=1
export COMPOSE_BAKE=1

export FZF_DEFAULT_COMMAND='fd --type f --ignore-file /home/mk/.gitignore'

export SSL_CERT_DIR="$HOME/.aspnet/dev-certs/trust:/etc/ssl/certs"

# must be at the end of file
zoxide init fish | source

fish_vi_key_bindings

set -x -U PNPM_HOME "$HOME/.local/share/pnpm"
set -x PATH $HOME/.local/bin $PATH

fish_add_path $PNPM_HOME

fnm env --use-on-cd | source

starship init fish | source
