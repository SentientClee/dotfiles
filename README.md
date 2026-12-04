## My Dotfiles

These are dotfiles for my apps which I've spent time configuring
and want to keep consistent across machines.

### Installation

I'm utilizing `stow` and the `install.sh` script will first run any
package install `scripts/` and then `stow` the package directory.

So the command to install is

```sh
./install.sh zsh nvim fish
```
