# nixfrost

[English](./README.md) | [简体中文](./README.zh-CN.md)

一个受 NixOS 配色启发的 [Oh My Posh](https://ohmyposh.dev) 极简（Lean）主题，内置暗色和亮色两套配色。

![暗色模式](./assets/preview-dark.png)

![亮色模式](./assets/preview-light.png)

## 依赖

- Oh My Posh（支持 v4 配置）
- [Nerd Font v3](https://www.nerdfonts.com) 字体（如 `JetBrainsMono Nerd Font`）

## 使用方法

先下载 [`nixfrost.omp.json`](./nixfrost.omp.json)：

```bash
mkdir -p ~/.config/oh-my-posh
curl -fsSL https://raw.githubusercontent.com/gate-guardian/nixfrost/main/nixfrost.omp.json \
  -o ~/.config/oh-my-posh/nixfrost.omp.json
```

在对应 Shell 配置文件中启用：

**PowerShell**（`$PROFILE`）：
```powershell
oh-my-posh init pwsh --config "$env:USERPROFILE\.config\oh-my-posh\nixfrost.omp.json" | Invoke-Expression
```

**Zsh**（`~/.zshrc`）：
```zsh
eval "$(oh-my-posh init zsh --config ~/.config/oh-my-posh/nixfrost.omp.json)"
```

**Bash**（`~/.bashrc`）：
```bash
eval "$(oh-my-posh init bash --config ~/.config/oh-my-posh/nixfrost.omp.json)"
```

**Fish**（`~/.config/fish/config.fish`）：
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

也可以直接通过 `inputs.nixfrost.themes.default` 读取主题文件。

## 切换亮色模式

默认使用暗色模式，设置环境变量 `NIXFROST_THEME=light` 即可切到亮色：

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
