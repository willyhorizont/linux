#!/bin/bash

LS_SVC=(
    # Unused Heavy Service
    tinysparql-miner-fs-3.service
    tinysparql-miner-fs-control-3.service
    tracker-miner-fs-3.service # todo
    tracker-extract-3.service

    # other-service.service
)
(( ${#LS_SVC[@]} > 0 )) && systemctl --user mask "${LS_SVC[@]}" >/dev/null 2>&1


LS_APP_NAME=(
    "display-im7.q16"
    "libreoffice-startcenter"
    "xfce4-terminal-settings" # todo

    # "nano"
    "something with space"
)
for APP_NAME in "${LS_APP_NAME[@]}"; do
    echo "[Processing][$APP_NAME]"
done

awk '{sub(/#.*/, ""); gsub(/^[ \t]+|[ \t]+$/, ""); if (length($0) > 0) print $0}' << 'EOF' | xargs -r -d '\n' systemctl --user mask >/dev/null 2>&1
# Unused Heavy Service
tinysparql-miner-fs-3.service
tinysparql-miner-fs-control-3.service
tracker-miner-fs-3.service # todo
tracker-extract-3.service

# other-service.service
EOF

awk '{sub(/#.*/, ""); gsub(/^[ \t]+|[ \t]+$/, ""); if (length($0) > 0) print $0}' << 'EOF' | while IFS= read -r APP_NAME; do
display-im7.q16
libreoffice-startcenter
xfce4-terminal-settings # todo

# nano
something with space
EOF
    echo "[Processing][$APP_NAME]"
done

clean_install_aa() {
    local ls_pkg
    ls_pkg=$(awk '{sub(/#.*/, ""); gsub(/^[ \t]+|[ \t]+$/, ""); if (length($0) > 0) print $0}')
    [ -n "$ls_pkg" ] && printf '%s\n' "$ls_pkg" | xargs -r -d '\n' sudo apt install --no-install-recommends -y
}

clean_purge_aa() {
    local ls_pkg
    ls_pkg=$(awk '{sub(/#.*/, ""); gsub(/^[ \t]+|[ \t]+$/, ""); if (length($0) > 0) print $0}')
    [ -n "$ls_pkg" ] && printf '%s\n' "$ls_pkg" | xargs -r -d '\n' sudo apt purge -y && sudo apt autoremove -y --purge
}

clean_install_bb() {
    (( ${#LS_PKG[@]} > 0 )) && sudo apt install --no-install-recommends -y "${LS_PKG[@]}"
}

clean_purge_bb() {
    (( ${#LS_PKG[@]} > 0 )) && sudo apt purge -y "${LS_PKG[@]}" && sudo apt autoremove -y --purge
}
