# tony-dot-profiles

My tmux settings and git aliases, for setting up a new Mac quickly.

## Install

On a new Mac, first install git and tmux if they are missing:

```sh
xcode-select --install       # git and the other command-line tools
# Homebrew, from https://brew.sh, then run the commands it prints to add brew to your PATH
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
brew install tmux
```

Then:

```sh
git clone https://github.com/tonygwu/tony-dot-profiles.git ~/tony-dot-profiles
~/tony-dot-profiles/install.sh
```

`install.sh` does two things:

- It links `~/.tmux.conf` to `tmux.conf` in this repo. If a `~/.tmux.conf` already exists, the script moves it to `~/.tmux.conf.backup-<timestamp>` first. If tmux is running, the script reloads it.
- It adds `gitconfig` from this repo to your global git config with `include.path`. It changes nothing else in the git config, so your name and email stay as they are. If you already have an alias with the same name as one here, the one here wins.

Running the script again changes no files. If tmux is not on your PATH, the script says so.

Edit these files in one place and only pull them on other machines. Because `~/.tmux.conf` and the git include point into this repo, a pull changes your settings at once, so look before you pull:

```sh
cd ~/tony-dot-profiles && git fetch && git diff HEAD origin/main
```

## The tmux settings

- The prefix key is backtick (`` ` ``) instead of Ctrl-b. Press it twice for a new window. Because of this, you cannot type a literal backtick inside tmux.
- `` ` `` then a digit from 0 to 9 selects that window. `` ` k `` and `` ` j ``, or the left and right arrows, move to the previous or next window.
- `` ` r `` renames the current window, and the prompt starts with the current name.
- `` ` x `` kills the tmux server.
- Shift-Enter, terminal notifications and focus events reach Claude Code.
- A bell in any window shows up both as a sound and in the status line, so you can see which window needs attention.

The settings need tmux 3.3 or later, because `allow-passthrough` arrived in 3.3.

## The git aliases

`co` is `checkout`, `s` is `status`, and `dd` is `add`. The rest catch typos, such as `chekcout`, `stauts` and `bramch`.

## Where these files come from

- `tmux.conf`: commit 9a8de26 of 2026-04-07 in my older private repo `profiles`, with later edits on 2026-04-18, 2026-05-25, 2026-06-06 and 2026-06-14.
- `gitconfig`: the alias section of `.gitconfig` in commit d3802c5 of 2013-02-22 in the same repo.
- `install.sh` and this README: written on 2026-12-01.
