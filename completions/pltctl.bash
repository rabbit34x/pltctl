# Bash completion for pltctl: pltctl <new|search> [folder] [-t template]
_pltctl() {
    local cur prev pltctl_dir
    cur="${COMP_WORDS[COMP_CWORD]}"
    prev="${COMP_WORDS[COMP_CWORD-1]}"
    pltctl_dir="$(cd "$(dirname "$(readlink -f "$(command -v pltctl)")")/.." 2>/dev/null && pwd)"
    if [ "$prev" = "-t" ] || [ "$prev" = "--template" ]; then
        COMPREPLY=( $(compgen -W "$(ls "$pltctl_dir"/templates/*.txt 2>/dev/null | xargs -n1 basename | sed 's/\.txt$//')" -- "$cur") )
        return
    fi
    case "$COMP_CWORD" in
        1) COMPREPLY=( $(compgen -W "new search pull push index" -- "$cur") ) ;;
        2) COMPREPLY=( $(compgen -W "$(ls -d "${PLT_DIR:-$HOME/plt}"/*/ 2>/dev/null | xargs -n1 basename) -t --template" -- "$cur") ) ;;
        *) COMPREPLY=( $(compgen -W "-t --template" -- "$cur") ) ;;
    esac
}
complete -F _pltctl pltctl p
