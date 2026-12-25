# cheatsheet > general

## Find distro icon
```sh
find /usr/share/icons/ -name "*<distro>*"
find /usr/share/icons/ -name "*distributor-logo-<distro>*"
```

### List any qt installed
```sh
dpkg -l | grep -i qt
```

### Get window class
```sh
xprop WM_CLASS
```

### Get window name
```sh
xdotool search --onlyvisible --class ".*" | while read id; do name=$(xdotool getwindowname $id 2>/dev/null); [ -n "$name" ] && echo "$id ; $name"; done
```

### Get cur active win id
```sh
cur_actv_win_id_hex=$(xprop -root _NET_ACTIVE_WINDOW | awk '{print $NF}')
cur_actv_win_id_dec=$(xdotool getactivewindow 2>/dev/null)
cur_actv_win_id_hex=$(printf "0x%08llx" "$cur_actv_win_id_dec" 2>/dev/null || printf "0x%08x" "$cur_actv_win_id_dec" 2>/dev/null)
```

### Check is X installed
```sh
X="jq"
if true \
&& [[ $(dpkg-query -W -f='${Status}' "$X" 2>/dev/null) == "install ok installed" ]] \
&& [[ $(dpkg -l "$X" 2>/dev/null | awk '/^ii/ {print $1}') == "ii" ]] \
&& [[ $(dpkg -s "$X" 2>/dev/null | awk -F': ' '/^Status:/ {print $2}') == "install ok installed" ]] \
&& [[ -n $(apt list --installed "$X" 2>/dev/null) ]] \
&& true; then
    X_IS_INSTALLED=true
else
    X_IS_INSTALLED=false
fi
echo "$X_IS_INSTALLED"
```

### Detect key symbol
```sh
xev | grep keysym
```

### Get Window Dimension
```sh
xwininfo | grep -E "Width|Height"
```

### Check if something is installed
```sh
dpkg -l | grep -i something
which something
```

### See command history
```sh
history
```

### Disable GRUB_TIMEOUT
```sh
sudo sed -i 's/^GRUB_TIMEOUT=.*/GRUB_TIMEOUT=0/' /etc/default/grub && sudo update-grub
```

### List all categories
```sh
grep "Categories=" /usr/share/applications/*.desktop
```

### List all workspaces
```sh
wmctrl -d # not consistent in all wms
xprop -root _NET_DESKTOP_NAMES
WS_NMS=$(xprop -root _NET_DESKTOP_NAMES 2>/dev/null | awk -F'"' '{for(i=2; i<=NF; i+=2) {gsub(/[^0-9]/, "", $i); print ($i != "" ? $i : "404")}}')
CUR_WS_I=$(xdotool get_desktop 2>/dev/null)
CUR_WS_NM=$(echo "$WS_NMS" | awk -v ws_i="$CUR_WS_I" 'NR == ws_i + 1 {print $0}')
# _NET_DESKTOP_NAMES(UTF8_STRING) = "Web1 - Desktop 1", "Web2 - Desktop 2", "File Manager - Desktop 3", "TextEditor1 - Desktop 4", "TextEditor2 - Desktop 5"
# WS_NMS 11 22 3 14 25
```

### List all pid program command
```sh
ps -eo pid,comm,args ww >> "$HOME/Codes/linux-debian-lxde/dev/cmd-out-$(date +%Y-%m-%d-%H%M%S-%3N).txt"
pgrep -af "." >> "$HOME/Codes/linux-debian-lxde/dev/cmd-out-$(date +%Y-%m-%d-%H%M%S-%3N).txt"
pstree -ap >> "$HOME/Codes/linux-debian-lxde/dev/cmd-out-$(date +%Y-%m-%d-%H%M%S-%3N).txt"
procs --only pid,name,command >> "$HOME/Codes/linux-debian-lxde/dev/cmd-out-$(date +%Y-%m-%d-%H%M%S-%3N).txt"
```

### List all units
```sh
systemctl list-units --state=running,listening > "$HOME/Codes/linux-debian-lxde/units.txt"
systemctl list-units --state=running,listening --user > "$HOME/Codes/linux-debian-lxde/units-user.txt"
```

### List all unit-files
```sh
systemctl list-unit-files --state=enabled,disabled,masked > "$HOME/Codes/linux-debian-lxde/unit-files.txt"
systemctl list-unit-files --user --state=enabled,disabled,masked > "$HOME/Codes/linux-debian-lxde/unit-files-user.txt"
```

### List all package
```sh
dpkg -l > "$HOME/Codes/linux-debian-lxde/dpkg-l.txt"
```

### List all x-terminal-emulator provider terminal emulator in debian apt install
```bash
apt-cache showpkg x-terminal-emulator
apt-cache showpkg x-terminal-emulator | awk '/Reverse Provides:/,0' | tail -n +2 | awk '{print $1}' | sort -u
apt-cache search --names-only '^x-terminal-emulator$'
command -v aptitude >/dev/null 2>&1 && aptitude search '?provides(x-terminal-emulator)'
X="dctrl-tools"
if true \
&& [[ $(dpkg-query -W -f='${Status}' "$X" 2>/dev/null) == "install ok installed" ]] \
&& [[ $(dpkg -l "$X" 2>/dev/null | awk '/^ii/ {print $1}') == "ii" ]] \
&& [[ $(dpkg -s "$X" 2>/dev/null | awk -F': ' '/^Status:/ {print $2}') == "install ok installed" ]] \
&& [[ -n $(apt list --installed "$X" 2>/dev/null) ]] \
&& true; then
    X_IS_INSTALLED=true
else
    X_IS_INSTALLED=false
fi
[[ $X_IS_INSTALLED == true ]] && command -v grep-aptavail >/dev/null 2>&1 && grep-aptavail -F Provides -s Package x-terminal-emulator
xdg-open https://packages.debian.org/trixie/x-terminal-emulator
```

### List all inode/directory provider file manager in debian apt install
```bash
# zgrep -B 15 "inode/directory" /var/lib/apt/lists/*dep11*Components*.yml.gz 2>/dev/null | awk '/Package:/ {print $2}' | sort -u
# X="appstream"
# if true \
# && [[ $(dpkg-query -W -f='${Status}' "$X" 2>/dev/null) == "install ok installed" ]] \
# && [[ $(dpkg -l "$X" 2>/dev/null | awk '/^ii/ {print $1}') == "ii" ]] \
# && [[ $(dpkg -s "$X" 2>/dev/null | awk -F': ' '/^Status:/ {print $2}') == "install ok installed" ]] \
# && [[ -n $(apt list --installed "$X" 2>/dev/null) ]] \
# && true; then
#     X_IS_INSTALLED=true
# else
#     X_IS_INSTALLED=false
# fi
# [[ $X_IS_INSTALLED == true ]] && appstreamcli search "inode/directory"
xdg-open https://wiki.debian.org/MimeTypesSupport/PackageList
xdg-open https://wiki.debian.org/FileManager
```

### List all text/plain provider text editor in debian apt install
```bash
# zgrep -B 15 "text/plain" /var/lib/apt/lists/*dep11*Components*.yml.gz 2>/dev/null | awk '/Package:/ {print $2}' | sort -u
# X="appstream"
# if true \
# && [[ $(dpkg-query -W -f='${Status}' "$X" 2>/dev/null) == "install ok installed" ]] \
# && [[ $(dpkg -l "$X" 2>/dev/null | awk '/^ii/ {print $1}') == "ii" ]] \
# && [[ $(dpkg -s "$X" 2>/dev/null | awk -F': ' '/^Status:/ {print $2}') == "install ok installed" ]] \
# && [[ -n $(apt list --installed "$X" 2>/dev/null) ]] \
# && true; then
#     X_IS_INSTALLED=true
# else
#     X_IS_INSTALLED=false
# fi
# [[ $X_IS_INSTALLED == true ]] && appstreamcli search "text/plain"
xdg-open https://wiki.debian.org/MimeTypesSupport/PackageList
xdg-open https://wiki.debian.org/TextEditor
```

### Get pid from window id (_NET_WM_PID)
```sh
PID=$(xdotool getwindowpid "$WID" 2>/dev/null)
PID=$(xprop -id "$WID" _NET_WM_PID 2>/dev/null | awk '{print $3}')
PID=$(wmctrl -l -x -p -G | awk -v wid="$WID" '$1 == wid {print $3}')
```

### Kill by pid
```sh
# Graceful Terminate (SIGTERM)
[ -n "$PID" ] && [ "$PID" -gt 0 ] && kill -15 "$PID"

# Hard Kill (SIGKILL)
[ -n "$PID" ] && [ "$PID" -gt 0 ] && kill -9 "$PID"
```

### Kill by window id
```sh
# Graceful Close (EWMH _NET_CLOSE_WINDOW)
wmctrl -i -c "$WID"
xdotool windowclose "$WID"
i3-msg "[id=$WID] kill"

# Hard Kill (X11 XKillClient)
xdotool windowkill "$WID"
xkill -id "$WID"
```

## Restart Display Manager
```sudo systemctl restart lightdm```

## Adjust Default Terminal
check [https://github.com/willyhorizont/linux/blob/main/top-best-list/terminal-emulator.csv](https://github.com/willyhorizont/linux/blob/main/top-best-list/terminal-emulator.csv)
```sh
sudo update-alternatives --config x-terminal-emulator
```

## Adjust Default Text Editor
check [https://github.com/willyhorizont/linux/blob/main/top-best-list/text-editor.csv](https://github.com/willyhorizont/linux/blob/main/top-best-list/text-editor.csv)
```sh
sudo update-alternatives --config editor
```

## Adjust Default File Manager
check [https://github.com/willyhorizont/linux/blob/main/top-best-list/file-manager.csv](https://github.com/willyhorizont/linux/blob/main/top-best-list/file-manager.csv)
```sh
# No sudo update-alternatives --config X version available
```

## Adjust Default Web Browser
check [https://github.com/willyhorizont/linux/blob/main/top-best-list/web-browser.csv](https://github.com/willyhorizont/linux/blob/main/top-best-list/web-browser.csv)
```sh
sudo update-alternatives --config x-www-browser
sudo update-alternatives --config gnome-www-browser
```

## Adjust Cursor Theme
```sh
sudo update-alternatives --set x-cursor-theme /usr/share/icons/DMZ-White/cursor.theme
sudo update-alternatives --config x-cursor-theme
```

## List All Non American English Input
```sh
dpkg -l | grep -i -E "mozc|scim|fcitx"
```
