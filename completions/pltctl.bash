# Bash completion for pltctl: pltctl <new|search> [folder]
_pltctl() {
    local cur
    cur="${COMP_WORDS[COMP_CWORD]}"
    case "$COMP_CWORD" in
        1) COMPREPLY=( $(compgen -W "new search pull push" -- "$cur") ) ;;
        2) COMPREPLY=( $(compgen -W "$(ls -d "$HOME"/plt/*/ 2>/dev/null | xargs -n1 basename)" -- "$cur") ) ;;
        *) COMPREPLY=() ;;
    esac
}
complete -F _pltctl pltctl p
