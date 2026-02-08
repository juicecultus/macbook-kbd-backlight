# macbook-kbd-backlight

Keyboard backlight key handler for MacBook 12-inch (8,1 / 9,1 / 10,1) running Linux.

Maps the F5 (dim) and F6 (brighten) keys to the `spi::kbd_backlight` LED via `brightnessctl`. Runs as a lightweight systemd service.

## Why?

The MacBook 12-inch uses an Apple SPI keyboard (`applespi` driver). The F5/F6 keys emit `KEY_KBDILLUMDOWN` / `KEY_KBDILLUMUP` correctly, but most Linux desktop environments (including COSMIC, GNOME on Wayland, etc.) don't map these to the `spi::kbd_backlight` LED device. This service bridges that gap.

## Requirements

- `evtest`
- `brightnessctl`
- `applespi` kernel module (loaded by default on supported MacBooks)

### Install dependencies

**Arch Linux:**
```bash
sudo pacman -S evtest brightnessctl
```

**Debian / Ubuntu:**
```bash
sudo apt install evtest brightnessctl
```

**Fedora:**
```bash
sudo dnf install evtest brightnessctl
```

## Install

```bash
git clone https://github.com/juicecultus/macbook-kbd-backlight.git
cd macbook-kbd-backlight
chmod +x install.sh
./install.sh
```

## Uninstall

```bash
./uninstall.sh
```

## Configuration

Edit `/usr/local/bin/kbd-backlight-handler` to change the step size (default: 16 out of 255).

## Supported Models

| Model | Year | Identifier |
|-------|------|------------|
| MacBook | 2015 | MacBook8,1 |
| MacBook | 2016 | MacBook9,1 |
| MacBook | 2017 | MacBook10,1 |

Should also work on any Mac with `applespi` keyboard and `spi::kbd_backlight` LED.

## License

MIT
