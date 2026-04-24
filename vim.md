# 🧠 Vim Commands Cheat Sheet

## 🚀 Basic Modes

* `i` → Insert mode (before cursor)
* `a` → Insert mode (after cursor)
* `o` → New line below
* `O` → New line above
* `Esc` → Back to normal mode

---

## 💾 Save & Quit

* `:w` → Save file
* `:q` → Quit
* `:wq` → Save and quit
* `:q!` → Quit without saving

---

## 🧭 Navigation (VERY IMPORTANT)

* `h` → Left
* `l` → Right
* `j` → Down
* `k` → Up
* `0` → Start of line
* `$` → End of line
* `gg` → Go to top
* `G` → Go to bottom
* `:n` → Go to line number (e.g. `:10`)

---

## ✂️ Editing Text

* `x` → Delete character
* `dd` → Delete line
* `yy` → Copy (yank) line
* `p` → Paste below
* `P` → Paste above
* `u` → Undo
* `Ctrl + r` → Redo

---

## 🔍 Search & Replace

* `/text` → Search forward
* `?text` → Search backward
* `n` → Next match
* `N` → Previous match

Replace:

```bash
:%s/old/new/g
```

* Replace all `old` with `new`

---

## 📄 Visual Mode (Selection)

* `v` → Select characters
* `V` → Select whole line
* `Ctrl + v` → Block selection

---

## ⚡ Advanced & Useful

* `.` → Repeat last command
* `>>` → Indent line
* `<<` → Unindent line
* `:%d` → Delete all content
* `:set number` → Show line numbers
* `:set nonumber` → Hide line numbers

---

## 🪄 Word Navigation

* `w` → Next word
* `b` → Previous word
* `e` → End of word

---

## 🔥 Practical Examples

* Delete 5 lines:

```bash
5dd
```

* Copy 3 lines:

```bash
3yy
```

* Move 10 lines down:

```bash
10j
```

---

## 🧠 Pro Tips

* Always press `Esc` before commands
* Use `:help` inside Vim
* Practice daily — muscle memory matters

---

## 🎯 Bonus (Must Know)

* `:set nu` → Show line numbers
* `:syntax on` → Enable syntax highlighting
* `:noh` → Remove search highlight

---
