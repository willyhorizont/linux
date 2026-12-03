#!/bin/bash

$HOME/willyhorizont.github.io/linux-debian-lxde/confirm-cmd.sh --msg "Confirm Commit" || exit 1

SD=$(dirname "$(realpath "$0")")
RD=$(realpath "$SD/..")
V="0.14.0" # ! DON'T FORGET TO CHANGE VERSION BEFORE RUNNING !!!! run git tag -d "$V" in case accidentally ran
T=$(date "+%d %b %Y @ %I:%M %p")
cd "$RD" || exit

H="
[Last updated: $T][version: $V]
"
H=$(sed -e '/./,$!d' <<< "$H")
# ! DON'T FORGET TO CHANGE COMMIT MESSAGE BEFORE RUNNING !!!!
M="
[new]
delete powr-indctr.sh, move to linux-debian-lxde repo;
delete vol.sh, move to linux-debian-lxde repo;
delete mic.sh, move to linux-debian-lxde repo;
delete cam.sh, move to linux-debian-lxde repo;
delete net.sh, move to linux-debian-lxde repo;
delete bt.sh, move to linux-debian-lxde repo;
delete tux-indctr.sh, move to linux-debian-lxde repo;
delete SPRM-c, move to linux-debian-lxde repo;
delete uptime-c, move to linux-debian-lxde repo;
delete SuckMyClock-c, move to linux-debian-lxde repo;
delete top-bar-free-text.sh, move to linux-debian-lxde repo;
delete kill-until-die.sh, move to linux-debian-lxde repo;
delete wmctrl-lxcapg.sh, move to linux-debian-lxde repo;
delete blu-lght-fltr.sh, move to linux-debian-lxde repo;
delete append-log-msg.sh, move to linux-debian-lxde repo;
delete dmn-auto-tiling.sh, move to linux-debian-lxde repo;
delete dmn-screensavr.sh, move to linux-debian-lxde repo;
delete confirm-cmd.sh, move to linux-debian-lxde repo;
delete detect-tile.sh, move to linux-debian-lxde repo;
delete screensavr-mgr.sh, move to linux-debian-lxde repo;
delete powr-mgr.sh, move to linux-debian-lxde repo;
delete SPRM-cpp, move to linux-debian-lxde repo;
delete SPRM.awk, move to linux-debian-lxde repo;
delete SPRM.pl, move to linux-debian-lxde repo;
delete SPRM.py, move to linux-debian-lxde repo;
delete SPRM.sh, move to linux-debian-lxde repo;
delete uptime-cpp, move to linux-debian-lxde repo;
delete uptime.awk, move to linux-debian-lxde repo;
delete uptime.pl, move to linux-debian-lxde repo;
delete uptime.py, move to linux-debian-lxde repo;
delete uptime.sh, move to linux-debian-lxde repo;
delete SuckMyClock-cpp, move to linux-debian-lxde repo;
delete SuckMyClock.awk, move to linux-debian-lxde repo;
delete SuckMyClock.pl, move to linux-debian-lxde repo;
delete SuckMyClock.py, move to linux-debian-lxde repo;
delete SuckMyClock.sh, move to linux-debian-lxde repo;
delete numrz-wrkspc.py, move to linux-debian-lxde repo;
delete scrn-brghtnss-mgr.sh, move to linux-debian-lxde repo;
delete powr-pfl-mgr.sh, move to linux-debian-lxde repo;
delete blu-lght-fltr-mgr.sh, move to linux-debian-lxde repo;
delete bat-lenovo-thinkpad-mgr.sh, move to linux-debian-lxde repo;
update top-best-list terminal-emulator.csv;
update top-best-list text-editor.csv;
update top-best-list file-manager.csv;
add top-best-list desktop-manager.csv;
update top-best-list panel-bar.csv;
update top-best-list app-launcher.csv;
update top-best-list web-browser.csv;
update README.md;

[working on]

[TODO #1]
create rofi tile-cur-win.sh;
create rofi Windows Notification Area or System Tray / Mac Menu Bar Extras or Status Menus / Linux Status Notifier Area or System Tray;

[TODO #2]
add rofi grid for Windows Start Menu / Mac Launchpad;
try skippy-xd for Windows Task View / Mac Mission Control;
dvd screensaver;
try panel with signal support, IPC?;

[TODO #3]
check *openbox*.sh, remove openbox part if not related;
rename script to job*, kb*, indic*, to match indic*, tui*;
remove separate config and move it to the code instead;
cleanup dev/*
cleanup *i3*
"
M=$(sed -e '/./,$!d' <<< "$M")
M="$H
$M"
touch "$RD/changelog.txt" && awk -v msg="$M" 'BEGIN {print msg; print ""} {print}' "$RD/changelog.txt" > "$RD/changelog.tmp" && mv "$RD/changelog.tmp" "$RD/changelog.txt"
git add changelog.txt
git add .
git commit -m "$M"
git tag -d "$V" 2>/dev/null
git tag -a "$V" -m "$M"
git push origin main
git push origin --tags
