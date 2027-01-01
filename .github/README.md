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
