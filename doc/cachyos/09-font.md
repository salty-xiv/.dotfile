# serious-shanns

main font. used by alacritty on both cachyos and macos. has bold and italic

https://github.com/kaBeech/serious-shanns

does not have an arch or aur package so need to install by hand. the files are already in this repo

## install

```bash
# this installs fonts but just for 1 user. easier than systemwide
mkdir -p $HOME/.local/share/fonts
cp $HOME/.dotfile/assets/font/SeriousShanns-6.0.0/SeriousShanns/nerdfont/*.otf $HOME/.local/share/fonts/

# to refresh font cache
fc-cache -f
```

## check

```bash
# should say SeriousShannsNerdFontMono-Regular.otf
# if it says another font then it is not installed
fc-match "SeriousShanns Nerd Font Mono"

# should list regular, bold, italic, bold italic and light
fc-list | grep "SeriousShannsNerdFontMono"
```

close all alacritty windows and open it again

## name to use in configs

```text
SeriousShanns Nerd Font Mono
```

# jetbrain

nice default when serious-shanns is not working

```bash
sudo pacman -S ttf-jetbrains-mono-nerd
```

# google fonts

```bash
paru -S ttf-google-fonts-git
fc-cache -f
```
