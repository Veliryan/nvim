# Veliryan's Neovim Config (FULL)
A Full neovim config aiming to replace an IDE (without debugger and refactoring).

## Tips
For a quick tmux config goto [[https://tmux.app/config-generator]]

## Dependencies
- Arch Linux
```bash
sudo pacman -S --needed \
    neovim \
    git \
    lua \
    luarocks \
    tree-sitter-cli \
    fd \
    fzf \
    ripgrep \
    yazi \
    tmux \
    unzip \
    go
```
Additionally a NerdFont is recommended.

- Ollama (macos & linux)
This is only for AI auto completion.
Dependening on your RAM you might want to use OpenAi or 1.5B/3B.
```bash
curl -fsSL https://ollama.com/install.sh | sh
ollama pull qwen2.5-coder:7b
sudo systemctl disable ollama
```
Testing with
```bash
ollama run qwen2.5-coder:7b
```

Start/Stop Ollama
```bash
sudo systemctl start ollama
sudo systemctl stop ollama
```
