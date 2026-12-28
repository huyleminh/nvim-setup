# Vim guide

Edit this file freely. `:w` saves it.

## Works on any server

### Move

| Keys | Goes to |
| --- | --- |
| `h` `j` `k` `l` | left, down, up, right |
| `w` / `b` | next / previous word |
| `0` / `$` | start / end of line |
| `gg` / `G` | top / bottom of file |
| `Ctrl-d` / `Ctrl-u` | half a page down / up |
| `f` then a letter | next such letter in the line |
| `/text` then `n` / `N` | search, next / previous match |

### Edit

| Keys | Does |
| --- | --- |
| `i` / `a` / `o` | insert before / after / on a new line |
| `Esc` | back to normal mode |
| `dd` / `yy` / `p` | cut line / copy line / paste |
| `ciw` | replace the word under the cursor |
| `ci"` | replace the text inside quotes |
| `u` / `Ctrl-r` | undo / redo |
| `.` | repeat the last change |

### Save and quit

| Keys | Does |
| --- | --- |
| `:w` | save |
| `:q` / `:q!` | quit / quit without saving |
| `:wq` | save and quit |

## Only in this LazyVim setup

| Keys | Does |
| --- | --- |
| `Space` then wait | show all shortcuts |
| `Space Space` | find a file |
| `Space /` | search text in the project |
| `Space e` | file explorer |
| `Space g g` | Git screen |
| `Space u B` | Git info on the current line on / off |
| `Space g h b` | full Git details for the line |
| `Space g h B` | Git info for every line |
| `Space s k` | search shortcuts |
| `Space v` | this guide |
| `Space u v` | motion hints on / off |
| `Space u t` | sticky function name on / off |
| `Space u m` | Markdown styling on / off |
| `Space c p` | Markdown preview in the browser |
