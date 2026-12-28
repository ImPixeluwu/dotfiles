# dotfiles

My CachyOS desktop: Hyprland (Lua config) + Noctalia 5, with kitty, fish, starship and anifetch.

The layout mirrors `$HOME`; `system/` mirrors `/`.

| Folder | Contents |
|---|---|
| `.config/` | Hyprland, Noctalia, terminals, fish, GTK/Qt and other apps |
| `.local/state/noctalia/` | Changes made in the Noctalia settings window; they override `.config/noctalia` |
| `.local/share/` | FantasqueSansM Nerd Font, Breeze Dark icons and the anifetch GIF |
| `.icons/` | miku-cursor-linux cursor |
| `system/` | Refresh rate script, udev rule, TLP power settings and ly |
| `packages/` | Lists of installed packages |

## Restore

Back up your own configuration first: these commands overwrite files.

### Packages

```sh
sudo pacman -S --needed hyprland noctalia kitty fish starship eza fastfetch chafa ffmpeg \
    python-pipx jq wtype cliphist breeze-icons ttf-fantasque-nerd tlp tlpui ly
pipx install git+https://github.com/Notenlish/anifetch.git
```

The full lists are in `packages/`. They include packages specific to my hardware, so review them before use.

### User files

```sh
cd ~/dotfiles
cp -r .config .local .icons ~/
cp .zshrc .bashrc .bash_profile .profile ~/
tar -xJf .local/share/icons/breeze-dark.tar.xz -C ~/.local/share/icons/
fc-cache -f
```

### System files

```sh
sudo install -m 755 system/usr/local/bin/ac_refresh.sh /usr/local/bin/
sudo install -m 644 system/etc/udev/rules.d/01-monitor-power.rules /etc/udev/rules.d/
sudo install -m 644 system/etc/tlp.conf /etc/
sudo install -m 644 system/etc/ly/config.ini /etc/ly/
sudo udevadm control --reload
```

### Power settings

`system/etc/tlp.conf` holds the power settings, edited with TLPUI. On battery they disable CPU boost, use the `quiet` platform profile and cap the Intel GPU at 800 MHz.

power-profiles-daemon conflicts with TLP, so it is masked:

```sh
sudo systemctl mask --now power-profiles-daemon
sudo systemctl enable --now tlp
```

## Adapting to another machine

- `.config/hypr/monitors.lua`, `.config/wireplumber` and `system/etc/tlp.conf` depend on the hardware.
- `ac_refresh.sh` targets the `eDP-1` display at 120/60 Hz. Log: `journalctl -t ac_refresh`.
- Noctalia, qt5ct and qt6ct contain paths under `/home/pixel`.
- Set your city in `.config/noctalia/settings.toml`.
- Wallpapers and the avatar are not included.

## Credits

Parts of this configuration come from [caelestia-dots](https://github.com/caelestia-dots/caelestia). The font is distributed under the OFL license. The cursor, icons and GIF belong to their respective authors.
