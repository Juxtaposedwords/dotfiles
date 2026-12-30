# Introduction
Herein lies my attempt at customization. Most developers will begin to tinker and customize their bash interaction. I use bash instead of another shell for it's prevalence on linux systems. I encourage others to use more feature-full shells such as Zshell if they're just working on their machine.

### Reminder:
* .bashrc -  is executed for interactive non-login shells
* .bash_profile - is executed for login shells
Note: Mac's terminal treats new login shell by default 

###Install.d
* Contains a number of shell scripts run by "install.sh"
* Shell script names follow the format: "[level]-[distro]-[desictription].sh"
* The levels, for this directory loosely correspond to:
  * 00 - directories, applies to all distros
  * 10 - system configurations, mainly for the Mac at this point
  * 20 - enviornment tinkering/setting up the package manager and installing packages
  * 30 - configuring UI tools intalled in level 20

### Shell.d, Bashrc.d and Zshrc.d
Both bash and zsh are supported, and are set up to behave the same way.
* `shell.d/*.sh` - shared by both shells: paths, exports, aliases and functions. Must work in bash 3.2 (the version macOS ships) and zsh
* `bashrc.d/*.bash` - bash only: shell options, history, prompt and completion
* `zshrc.d/*.zsh` - the zsh equivalents, plus key bindings that match bash's defaults
* `shell.d` is loaded first, then the directory for the running shell
* files in these directories are named in the format: "[level]-[description].[extension]"
  * 00 - helper functions, has to go first
  * 05 - options, history and prompt
  * 10 - paths (Homebrew and custom scripts)
  * 20 - colors, less and key bindings
  * 50 - programming environments (nodenv, pyenv)
  * 60 - completion
  * 70 - exports
  * 80 - aliases
  * 99 - a catch-all, has to go last situation

### Machine-specific settings
Settings that shouldn't be in this repo go in `~/.shellrc/local`, or in files in `~/.shellrc/local.d/`. Both shells read `local` and `local.d/*.sh`; `local.d/*.bash` and `local.d/*.zsh` are for one shell only.

# Understanding what happens
## In Mac
1. We open up a mac Terminal window
2. Bash loads the bash_profile to find any custom stuff for the present user
   1. Bash sees the following command: if there is a ~/.bashrc file, source(load) it
```
if [ -f $HOME/.bashrc ]; then
  source $HOME/.bashrc
fi
```
   2.

# Installation
To set up only the shell and vim config from a clone of this repo:
```bash
./link.sh -n   # show what would change
./link.sh
```
It is safe to re-run, and moves anything it replaces to `~/.shellrc/backup/`. The clone has to stay where it is, as `~/.shellrc` links to it.

To set up a whole new machine, including packages and macOS system settings:
```bash
bash <( curl -fsSL  https://raw.githubusercontent.com/Juxtaposedwords/dotfiles/master/remote-setup.sh)
```
My dotfiles should work on OSX and linux.  They're based on a fairly bare-bones Ubuntu setup, as that's what I spend most of my time inside.  On OSX, I use [brew](http://brew.sh), and as much of the GNU userland as possible.  I use Bash 4, Bash Completion 2, and GNU find.  These will be installed if you are on OSX.

### Structure
The top-level directory in my home that contains my dotfiles is called `.shellrc`.  This directory contains the git repository itself and all of the necessary directories.  There can also be a `local.d` directory for machine-specific dotfiles.  Other directories are created as symlinks or copies as needed.

My `.bashrc`, `.bash_profile` and `.zshrc` are symlinks too. Installers like to append to them, so check `git diff` after installing something, and move anything specific to one machine to `~/.shellrc/local`.

