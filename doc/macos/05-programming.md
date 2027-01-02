# vscode

- install code
- install extensinos
  - theme
  - formatter
  - linter
  - lsp?
  - tmux
  - debugger
  - neoscroll.lua
  - smear-cursor.lua
  - harpoon.lua
  - telescope.lua
  - trouble.lua

# godot

```bash
# godot
brew install --cask godot
```

# java

```bash
# temurin # a vendor provided java. easier to manage then openjdk
# jdtls # java lsp
brew install --cask temurin@25
brew install jdtls
```

# love2d

```bash
# not on homebrew because macos gatekeeper
https://love2d.org/
# install app to application
```

```bash
# softlinks the love app to path
sudo ln -s /Applications/love.app/Contents/MacOS/love /usr/local/bin/love
```

# node

nvm is used to manage node. use the install script on both machines so nvm works the same from the shared `.zshrc`

https://github.com/nvm-sh/nvm

```bash
# nvm # node version manager. includes npm with each node
# PROFILE=/dev/null stops the script from editing .zshrc
PROFILE=/dev/null bash -c 'curl -fsSL https://raw.githubusercontent.com/nvm-sh/nvm/v0.42.0/install.sh | bash'
```

make sure `.zshrc` has this. only needed once since it is shared

```bash
export NVM_DIR="$([ -z "${XDG_CONFIG_HOME-}" ] && printf %s "${HOME}/.nvm" || printf %s "${XDG_CONFIG_HOME}/nvm")"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh" # This loads nvm
```

open a new terminal

```bash
nvm install --lts
nvm alias default 'lts/*'
```

# debuggers

used by nvim-dap in neovim. they live outside of the dotfiles so install them on each machine

## lua / love2d debugger

needs node and npm, see the node section above

```bash
# local-lua-debugger-vscode # lua debugger that works with love2d
mkdir -p $HOME/.local/share/dap
git clone https://github.com/tomblind/local-lua-debugger-vscode $HOME/.local/share/dap/local-lua-debugger-vscode
cd $HOME/.local/share/dap/local-lua-debugger-vscode
npm ci
npm run build
```

add this to the very top of `main.lua` in each game. it only runs when the game is started from the debugger

```lua
if os.getenv("LOCAL_LUA_DEBUGGER_VSCODE") == "1" then
  require("lldebugger").start()
end
```

if the game has a `conf.lua`, keep `t.console = false` (the default) or the debugger can't talk to the game

## java debugger

jdtls loads this jar. newer versions are listed at
https://repo1.maven.org/maven2/com/microsoft/java/com.microsoft.java.debug.plugin/

keep only one version of the jar in the folder

```bash
# java-debug # java debugger for jdtls
mkdir -p $HOME/.local/share/dap/java-debug
cd $HOME/.local/share/dap/java-debug
curl -fLO https://repo1.maven.org/maven2/com/microsoft/java/com.microsoft.java.debug.plugin/0.53.1/com.microsoft.java.debug.plugin-0.53.1.jar
```
