# ansible-mac
Idempotent bootstrap for provisioning a mac.

## New Mac
1. `xcode-select --install` to get git.
2. `git clone https://github.com/willothewispx/ansible-mac.git ~/code/ansible-mac && cd ~/code/ansible-mac`
3. `./bootstrap.sh`

## Bootstrap
```
./bootstrap.sh                 # everything
./bootstrap.sh brewfile macos  # only some steps
GIT_USER_NAME="..." GIT_USER_EMAIL="..." ./bootstrap.sh git
DOTFILES_PROFILE=work ./bootstrap.sh dotfiles
```
The dotfiles step clones the private dotfiles repo over SSH. On a new Mac it stops and lists how to add an SSH key to GitHub, then you continue with `./bootstrap.sh dotfiles hooks`.
The dotfiles step asks for the personal or work profile once and saves it to `~/.zprofile`.
Steps: homebrew, brewfile, remove-preinstalled-apps, git, macos, dotfiles, hooks.
Before deleting the preinstalled apps, the remove-preinstalled-apps step asks you to allow your terminal in System Settings > Privacy & Security > App Management and waits for Return.
No secrets are stored in this repo. `./bootstrap.sh hooks` enables a gitleaks pre-commit scan.
App Store apps are not automated. Install Canary Mail and WireGuard from the App Store.
Rex has no Homebrew cask. Download it from https://www.superlogical.com/rex.

## Apps

#### Canary Mail
- Import gpg keys
- Add user in keys details to prompt the passphrase input field
- File > Re-Index on loading spinner

## MacOs Settings
- System Settings > Trackpad > Active "Tap to click"
- System Settings > Trackpad > Deactivate "Natural scrolling"
- System Settings > iCloud > iCloud Drive > Sync Desktop and Documents Folder

- System Settings > Desktop & Dock > Reduce dock size
- System Settings > Desktop & Dock > Show suggested and recent apps in Dock
- System Settings > Desktop & Dock > Minimize windows into application icon
- System Settings > Desktop & Dock > Hot corners > disable

- System Settings > Displays > Night Shift

- System Preferences > Keyboard > Adjsut Key Repeat > Fast
- System Preferences > Keyboard > Adjust Delay Until Repeat > Short
- System Preferences > Keyboard > Keyboard Shortcuts > Modifier Keys > Remap

## Misc

### Fonts
- Search available nerd fonts 
```
brew search '/font-.*-nerd-font/'
```

# disable font smoothing https://www.fontsmoothingadjuster.com/
```
defaults -currentHost write -g AppleFontSmoothing -int 0
```
Reset to default with
```
defaults -currentHost delete -g AppleFontSmoothing
```

## ToDos
