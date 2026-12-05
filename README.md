# nixos-config

Personal [nixOS](https://nixos.org/) configuration,
using flakes and [home-manager](https://github.com/nix-community/home-manager).

## How I work
I do a bit of everything in my computer, mostly programming (c++, bash, some rust)
and gaming.

### Gaming
I don’t like competitive games, and I’m not much of a fan of games 
that are primarily PvP either. Due to this, linux is awesome for me :>

I play mostly through [Heroic games](https://heroicgameslauncher.com/) (GOG) and steam.
The nix packages has worked flawesly for now.

### Development
I use always as I can a nix flake mkShell. Feel free to check my 
[cpp-project-template](https://github.com/TheLazyFerret/cpp-project-template).

As a fallback, I use a [distrobox](https://distrobox.it/) container with the
latest fedora. image.

## Structure

```
├── flake.lock
├── flake.nix
├── home-manager
│   └── lazyferret     # My own user config and dotfiles.
├── hosts
│   ├── nixos-desktop  # My main desktop, an AMD Ryzen 5 5600.
│   └── nixos-laptop   # My work laptop, a Thinkpad L14 gen 5.
├── LICENSE
├── modules/
│   ├── common.nix     # My basic configuration setup.
│   ├── desktop        # My desktop setup with [GNOME](https://www.gnome.org/es/).
│   └── user.nix       # My user declaration in nixOS.
├── README.md
```

## License

Under the [MIT](./LICENSE) license.
