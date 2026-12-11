# Bash completion for pltctl: pltctl <action> <target>
_pltctl() {
    local cur
    cur="${COMP_WORDS[COMP_CWORD]}"
    case "$COMP_CWORD" in
        1) COMPREPLY=( $(compgen -W "new search" -- "$cur") ) ;;
        2) COMPREPLY=( $(compgen -W "idea notebook" -- "$cur") ) ;;
        *) COMPREPLY=() ;;
    esac
}
complete -F _pltctl pltctl p
