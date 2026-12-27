# Zsh prompt

`prompt.zsh` uses only Zsh's built-in `vcs_info` to display the current directory and Git branch. 

From `dev-env`, run `./copy_configs.sh` to copy it to `~/.config/zsh/prompt.zsh`. Add this line to `~/.zshrc` to enable it:

```zsh
[[ -f "$HOME/.config/zsh/prompt.zsh" ]] && source "$HOME/.config/zsh/prompt.zsh"
```

`configs/.zshrc` is ignored by the parent Git repository, so this prompt file is tracked separately. Open a new Zsh session or run `source ~/.zshrc` after applying changes.

# Markdown viewer

Run `./run_install_scripts.sh glow` to install Glow. `markdown.zsh` provides `md README.md` (Glow's pager). Copy the configs with `./copy_configs.sh` and source `~/.config/zsh/markdown.zsh` from `~/.zshrc` to enable it.

# Sleep control

`sleep.zsh` provides `sleepoff` (stay awake even with the lid closed), `sleepon` (restore normal sleep), and `sleepstatus` (`1` = sleep disabled). Copy the configs with `./copy_configs.sh` and source `~/.config/zsh/sleep.zsh` from `~/.zshrc` to enable it.
