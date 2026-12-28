# nvim-setup

My [LazyVim](https://www.lazyvim.org) setup for macOS, with the gruvbox theme.

## Install

```bash
git clone https://github.com/huyleminh/nvim-setup.git ~/nvim-setup
cd ~/nvim-setup
./install.sh
nvim
```

The script installs Homebrew if it's missing, Neovim and the tools it needs, then the plugin versions saved in this repo. It links `~/.config/nvim` to this folder and backs up any older Neovim setup. It is safe to run again.

To get later changes, run `git pull`, then `./install.sh`.

## How it works

Neovim is the editor. LazyVim is a ready-made configuration for it: sensible settings, shortcuts and a list of plugins. A separate tool, lazy.nvim, downloads those plugins and loads each one only when it's needed.

[![Ghostty starts the shell, which runs Neovim. Neovim reads init.lua, which starts lazy.nvim. It loads LazyVim first, then the other plugins when needed.](guide/setup.jpg)][diagram]

[Open the live diagram][diagram] · [DBML source](guide/setup.dbml)

Over SSH, Ghostty stays on the Mac and the rest runs on the server, using whatever Vim setup that server has.

## Customize

| Action | File |
| --- | --- |
| Add or change a plugin | `lua/plugins/` |
| Change a setting, such as line numbers | `lua/config/options.lua` |
| Add a shortcut | `lua/config/keymaps.lua` |
| Run something automatically | `lua/config/autocmds.lua` |
| Turn on a ready-made extra with `:LazyExtras` | `lazyvim.json` |
| Edit the Vim notes | [`guide/vim.md`](guide/vim.md) |
| Update plugins with `:Lazy`, then `U`, and commit the file | `lazy-lock.json` |

## Useful keys

| Keys | Does |
| --- | --- |
| `Space` then wait | Show all shortcuts |
| `Space v` | Open the Vim guide |
| `Space u v` | Vim motion hints on or off |
| `Space u B` | Git info on the current line on or off |
| `Space g h B` | Git info for every line |
| `Space Space` | Find a file |
| `Space e` | File explorer |

[diagram]: https://dbdiagram.io/embed#theme=dark&c=LS0tCmRpYWdyYW1fdHlwZTogYXJjaAotLS0KClVzZXIgWW91IGFzIHlvdSBbTm90ZTogJ1lvdSB0eXBlIGtleXMgYW5kIHJlYWQgdGhlIHNjcmVlbiddCkNMSSBHaG9zdHR5IGFzIGdob3N0dHkgW05vdGU6ICdUaGUgdGVybWluYWwgd2luZG93LiBEcmF3cyB0ZXh0IGFuZCBwYXNzZXMgb24geW91ciBrZXlzLiddCkNMSSAiU2hlbGwgKHpzaCkiIGFzIHNoZWxsIFtOb3RlOiAnWW91ciBwcm9tcHQuIFN0YXJ0cyBOZW92aW0uJ10KClNlcnZpY2UgIk5lb3ZpbSBjb3JlIiBhcyBjb3JlIFtjb2xvcjogIzk4OTcxYSwgTm90ZTogJ01vZGVzLCBtb3Rpb25zLCBmaWxlcyBhbmQgd2luZG93cyddClJlZ2lzdHJ5ICJsYXp5Lm52aW0iIGFzIGxhenkgW2NvbG9yOiAjZDY1ZDBlLCBOb3RlOiAnUGx1Z2luIG1hbmFnZXIuIERvd25sb2FkcyBwbHVnaW5zIGFuZCBsb2FkcyB0aGVtIHdoZW4gbmVlZGVkLiddClNlcnZpY2UgTGF6eVZpbSBhcyBsYXp5dmltIFtjb2xvcjogI2Q2NWQwZSwgTm90ZTogJ0RlZmF1bHQgc2V0dGluZ3MsIHNob3J0Y3V0cyBhbmQgYSBsaXN0IG9mIHBsdWdpbnMnXQpTdG9yYWdlICJZb3VyIGNvbmZpZyIgYXMgY29uZmlnIFtjb2xvcjogI2IxNjI4NiwgTm90ZTogJ1RoZSBudmltLXNldHVwIHJlcG8sIGxpbmtlZCB0byB%2BLy5jb25maWcvbnZpbSddCkNvbnRhaW5lciAiMzggcGx1Z2lucyIgYXMgcGx1Z2lucyBbY29sb3I6ICNiMTYyODZdCgpTZXJ2ZXIgIkxhbmd1YWdlIHNlcnZlcnMiIGFzIGxzcCBbTm90ZTogJ0Vycm9ycyBhbmQgY29tcGxldGlvbiddCkNMSSAiZ2l0LCBsYXp5Z2l0IiBhcyBnaXQKU2VhcmNoICJyaXBncmVwLCBmZCIgYXMgc2VhcmNoClN0b3JhZ2UgIllvdXIgZmlsZXMiIGFzIGZpbGVzCgpHcm91cCAiWW91ciBNYWMiIGFzIG1hYyB7CiAgZ2hvc3R0eQogIHNoZWxsCiAgbnZpbQogIHRvb2xzCn0KCkdyb3VwICJOZW92aW0gcHJvY2VzcyIgYXMgbnZpbSBbY29sb3I6ICM5ODk3MWFdIHsKICBjb3JlCiAgbGF6eQogIGxhenl2aW0KICBjb25maWcKICBwbHVnaW5zCn0KCkdyb3VwICJPdXRzaWRlIE5lb3ZpbSIgYXMgdG9vbHMgW3N0eWxlOiBkYXNoZWRdIHsKICBsc3AKICBnaXQKICBzZWFyY2gKICBmaWxlcwp9CgpMaW5rOiB5b3UgPD4gZ2hvc3R0eSBbbGFiZWw6ICdrZXlzLCBzY3JlZW4nXQpMaW5rOiBnaG9zdHR5ID4gc2hlbGwgW2xhYmVsOiAnc3RhcnRzJ10KTGluazogc2hlbGwgPiBjb3JlIFtsYWJlbDogJ3J1bnMgbnZpbSddCkxpbms6IGNvcmUgPiBjb25maWcgW2xhYmVsOiAncmVhZHMgaW5pdC5sdWEnXQpMaW5rOiBsYXp5ID4gbGF6eXZpbSBbbGFiZWw6ICdsb2FkcyBmaXJzdCddCkxpbms6IGNvbmZpZyA%2BIGxhenkgW2xhYmVsOiAnc3RhcnRzJ10KTGluazogbGF6eSA%2BIHBsdWdpbnMgW2xhYmVsOiAnbG9hZHMgd2hlbiBuZWVkZWQnXQpMaW5rOiBwbHVnaW5zID4gbHNwIFtsYWJlbDogJ3N0YXJ0J10KTGluazogcGx1Z2lucyA%2BIGdpdCBbbGFiZWw6ICdydW4nXQpMaW5rOiBwbHVnaW5zID4gc2VhcmNoIFtsYWJlbDogJ3J1biddCkxpbms6IGNvcmUgPD4gZmlsZXMgW2xhYmVsOiAncmVhZCwgc2F2ZSddCg%3D%3D
