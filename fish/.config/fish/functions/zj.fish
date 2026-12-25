function zj --description 'Attach to (or create) a zellij session named after the current project folder'
    if set -q ZELLIJ
        echo "already inside zellij session '$ZELLIJ_SESSION_NAME'" >&2
        return 1
    end
    set -l name $argv[1]
    if test -z "$name"
        # name = git repo root folder, else the current folder
        set -l root (git rev-parse --show-toplevel 2>/dev/null)
        test -n "$root"; or set root $PWD
        set name (path basename $root)
    end
    zellij attach -c $name
end
