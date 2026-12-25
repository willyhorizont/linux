## Usage

### neovim
```bash
termul -e git difftool -y -x 'nvim -u NORC -d' --staged
```

### vim
```bash
termul -e git difftool -y -x 'vim -u NORC -d' --staged
```

### org.kde.kdiff3
```bash
git difftool --staged -y -x 'flatpak run --filesystem=host --filesystem=/tmp org.kde.kdiff3 "$LOCAL" "$REMOTE"'
```

### org.kde.kompare
```bash
git difftool --staged -y -x 'flatpak run --filesystem=host --filesystem=/tmp org.kde.kompare "$LOCAL" "$REMOTE"'
```

## Set Default Git difftool
```bash
git config --global diff.tool diffuse
git config --global difftool.prompt false
git config --global difftool.diffuse.cmd 'diffuse "$LOCAL" "$REMOTE"'
# usage:
# git difftool --staged -- path/to/file.ext
# git difftool --staged -t nvimdiff -- path/to/file.ext
# git difftool --staged -t vimdiff -- path/to/file.ext
```
