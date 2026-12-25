# post-install > debian-apt

## A

1. Setup Github
```bash
git config --global init.defaultBranch main
git config --global user.email "you@example.com"
git config --global user.name "Your Name"
```

2. Github login
```bash
gh auth login
```

3. Setup Flatpak
```bash
sudo apt install --no-install-recommends -y flatpak
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
# Install OBS Studio
flatpak install flathub com.obsproject.Studio
# Install Inkscape
flatpak install flathub org.inkscape.Inkscape
# Install GIMP
flatpak install flathub org.gimp.GIMP
# Install Screenshot Tool
flatpak install flathub org.flameshot.Flameshot
# Install Epiphany GNOME Web Browser
flatpak install flathub org.gnome.Epiphany
# Install CudaText Text Editor
io.github.cudatext.CudaText-Qt
# Install NotepadNext Text Editor
com.github.dail8859.NotepadNext
```
