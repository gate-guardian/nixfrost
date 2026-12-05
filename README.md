# nixfrost

[English](./README.md) | [简体中文](./README.zh-CN.md)

A lean NixOS-inspired theme for [Oh My Posh](https://ohmyposh.dev), with dark and light palettes.

![Dark](./assets/preview-dark.png)

![Light](./assets/preview-light.png)

## Requirements

- Oh My Posh (`version: 4` config support)
- A [Nerd Font v3](https://www.nerdfonts.com) (e.g. `JetBrainsMono Nerd Font`)

## Usage

Download [`nixfrost.omp.json`](./nixfrost.omp.json):

```bash
mkdir -p ~/.config/oh-my-posh
curl -fsSL https://raw.githubusercontent.com/gate-guardian/nixfrost/main/nixfrost.omp.json \
  -o ~/.config/oh-my-posh/nixfrost.omp.json
```

Then enable it in your shell config:

**PowerShell** (`$PROFILE`):
```powershell
oh-my-posh init pwsh --config "$env:USERPROFILE\.config\oh-my-posh\nixfrost.omp.json" | Invoke-Expression
```

**Zsh** (`~/.zshrc`):
```zsh
eval "$(oh-my-posh init zsh --config ~/.config/oh-my-posh/nixfrost.omp.json)"
```

**Bash** (`~/.bashrc`):
```bash
eval "$(oh-my-posh init bash --config ~/.config/oh-my-posh/nixfrost.omp.json)"
```

**Fish** (`~/.config/fish/config.fish`):
```fish
oh-my-posh init fish --config ~/.config/oh-my-posh/nixfrost.omp.json | source
```

### Nix / Home Manager

```nix
# flake.nix
{
  inputs.nixfrost.url = "github:gate-guardian/nixfrost";
}
```

```nix
# home.nix
{ inputs, ... }: {
  imports = [ inputs.nixfrost.homeManagerModules.default ];
}
```

Or load the JSON directly via `inputs.nixfrost.themes.default`.

## Light Mode

Dark mode is enabled by default. Set `NIXFROST_THEME=light` to switch to the light palette:

```powershell
# PowerShell
$env:NIXFROST_THEME = "light"
```

```bash
# Bash / Zsh
export NIXFROST_THEME=light
```

```fish
# Fish
set -gx NIXFROST_THEME light
```

```nix
# Home Manager (home.nix)
home.sessionVariables.NIXFROST_THEME = "light";
```

## License

[MIT](./LICENSE)
