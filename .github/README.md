# Install Dotfiles

Install dependencies

`git fish neovim skim ripgrep fd`

Clone bare repo config

`git clone --bare https://github.com/liambutterworth/dotfiles ~/.dotfiles`

Checkout config files

`git --git-dir=$HOME/.dotfiles --work-tree=$HOME checkout`

Stop git from showing untracked files

`git --git-dir=$HOME/.dotfiles config status.showUntrackedFiles no`

Change shell to fish

`chsh -s (which fish)`

# Setup Linux

Install window manager

`sudo pacman -S hyprland hyprpaper hypridle hyprlock hyprshot hyprpicker`

Install 

# Setup SSH

Generate the key

`ssh-keygen -t ed25519 -C "your@email.com"`

Start the agent

`eval (ssh-agent -c)`

Add the key

`ssh-add ~/.ssh/id_ed25519`

Copy the key (paste into github)

`cat ~/.ssh/id_ed25519.pub | wl-copy`

Verify authentication

`ssh -T git@github.com`

Set remote to use ssh instead of https

`dot remote set-url origin git@github.com:liambutterworth/dotfiles.git`
