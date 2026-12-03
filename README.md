# nixos-config

Personal [nixOS](https://nixos.org/) configuration,
using flakes and [home-manager](https://github.com/nix-community/home-manager).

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
