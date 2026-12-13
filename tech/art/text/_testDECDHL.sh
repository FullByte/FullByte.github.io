#!/usr/bin/env bash

getpos() {
    local response
    printf '\033[6n' >&3
    if ! IFS= read -r -t 1 -d R response <&3; then
        probe_error='No cursor-position reply within one second.'
        return 1
    fi
    if [[ ! $response =~ ^$'\033'\[([1-9][0-9]*)\;([1-9][0-9]*)$ ]]; then
        probe_error='Malformed cursor-position reply.'
        return 1
    fi
    POSITION_ROW=${BASH_REMATCH[1]}
    POSITION_COL=${BASH_REMATCH[2]}
}

clear_probe() {
    printf '\033[%s;1H\033#5\033[2K\033[%s;1H\033#5\033[2K\033[%s;1H' \
        "$probe_row" "$((probe_row + 1))" "$probe_row" >&3
}

probe_decdhl() {
    local glyph=$1 width=$2 i count
    count=$((columns / 2 / width + 1))
    clear_probe || return 1
    printf '\033#3' >&3
    for ((i = 0; i < count; i++)); do
        printf '%s' "$glyph" >&3
    done
    getpos || return 1
    PROBE_RESULT=0
    if ((POSITION_ROW == probe_row + 1 && POSITION_COL == width + 1)); then
        PROBE_RESULT=1
    fi
}

check_decdhl() {
    EMOJI=0
    DECDHL=0
    DECDHL_EMOJI=0
    columns=$(tput cols) || {
        probe_error='Cannot determine terminal width.'
        return 1
    }
    if [[ ! $columns =~ ^[1-9][0-9]*$ ]] || ((columns < 4)); then
        probe_error='The probe requires at least four terminal columns.'
        return 1
    fi

    printf '\n\n\033[2A\r\033#5' >&3
    getpos || return 1
    probe_row=$POSITION_ROW
    printf '✅' >&3
    getpos || return 1
    if ((POSITION_ROW == probe_row && POSITION_COL == 3)); then
        EMOJI=1
    fi

    probe_decdhl x 1 || return 1
    DECDHL=$PROBE_RESULT
    if ((EMOJI == 1)); then
        probe_decdhl ✅ 2 || return 1
        DECDHL_EMOJI=$PROBE_RESULT
    fi
    clear_probe || return 1
    probe_row=''
}

restore_terminal() {
    local status=$?
    trap - EXIT
    if [[ -n ${probe_row:-} ]]; then
        clear_probe || status=1
    fi
    stty "$old_stty" <&3 || status=1
    exec 3>&-
    exit "$status"
}

main() {
    probe_row=''
    probe_error=''
    if ! exec 3<>/dev/tty; then
        printf 'Run this probe in a terminal with a controlling TTY.\n' >&2
        return 1
    fi
    old_stty=$(stty -g <&3) || return 1
    trap restore_terminal EXIT
    trap 'exit 130' INT
    trap 'exit 143' TERM
    trap 'exit 129' HUP
    stty -echo -icanon min 1 time 0 <&3 || return 1
    if ! check_decdhl; then
        if [[ -n $probe_row ]]; then
            clear_probe
            probe_row=''
        fi
        printf '%s\n' "$probe_error" >&2
        return 1
    fi
    printf 'EMOJI=%s, DECDHL=%s, DECDHL_EMOJI=%s\n' \
        "$EMOJI" "$DECDHL" "$DECDHL_EMOJI"
}

if [[ ${BASH_SOURCE[0]} == "$0" ]]; then
    main "$@"
fi
