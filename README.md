# Dotfiles

Personal Vim, Neovim, and Zsh configuration.

## Machine-local environment (`~/.env`)

The shared `zshrc` loads `~/.env` before configuring paths, completions, SSH, editors, and language tools. Keep installation paths, OS-specific options, and local credentials in that file rather than in the shared configuration.

This file lives in your home directory, outside the dotfiles repository. Do not commit your real `~/.env` or copy its credentials into this README. All paths and values below are examples; add only settings needed on the current machine.

### Create and reload

```sh
touch "$HOME/.env"
chmod 600 "$HOME/.env"
"${EDITOR:-vi}" "$HOME/.env"
```

Use shell assignments such as `export NAME="value"`. The file is sourced as Zsh code. Double quotes expand `$HOME`; single quotes keep values literal. Paths containing spaces should be quoted.

After saving, open a new terminal or reload the shell:

```sh
exec zsh
```

### Editor and general preferences

| Variable | Purpose | Default when not configured |
|---|---|---|
| `EDITOR` | Preferred editor for Git and other command-line tools. Example: `nvim`. | First available of `nvim`, `vim`, or `vi`. |
| `VISUAL` | Editor for tools that prefer this variable. | The value of `EDITOR`. |
| `NVIM_APPNAME` | Selects Neovim's named configuration and data directories. | `nvim-next`. |
| `REVIEW_BASE` | Base branch used by review-related Git aliases. | `master`. |
| `LANG` | Locale available on this machine. Use `locale -a` to inspect installed locales. | Inherited from the environment. |
| `ZSH` | Oh My Zsh installation directory. | `$HOME/.oh-my-zsh`. |
| `ZSH_CUSTOM` | Optional Oh My Zsh custom directory, including custom plugins. | Oh My Zsh's `$ZSH/custom` convention. |

```sh
export EDITOR="nvim"
export VISUAL="nvim"
export NVIM_APPNAME="nvim-next"
export REVIEW_BASE="master"
# Set LANG only to a locale installed on this machine.
```

### Installation paths and language tools

| Variable | Purpose | Example or behavior |
|---|---|---|
| `ZSH_EXTRA_PATH` | Colon-separated machine-specific executable directories. | Only existing directories are added to `PATH`; duplicates are removed. |
| `ZSH_EXTRA_FPATH` | Colon-separated machine-specific Zsh completion directories. | Registered before completion initialization; absent directories are skipped. |
| `DOTNET_ROOT` | .NET installation root when explicitly needed. | Also added to `PATH` if it exists. Choose the location for the installed architecture. |
| `JAVA_HOME` | JDK installation root. | `$JAVA_HOME/bin` is added to `PATH` if it exists. |
| `MAVEN_HOME` | Maven installation root. | `$MAVEN_HOME/bin` is added to `PATH` if it exists. |
| `M2_HOME` | Optional compatibility variable for tooling expecting a Maven home. | Usually the same value as `MAVEN_HOME`; optional. |
| `NVM_DIR` | Node Version Manager installation directory. | Defaults to `$HOME/.nvm`; NVM is loaded only if its scripts exist. |
| `ZSH_PYTHON_VENV` | Python virtual environment to activate automatically in each shell. | Omit to avoid automatic activation; `bin/activate` must exist. |
| `NVIM_NETCOREDBG` | Full path to the native .NET debugger executable. | Neovim uses this instead of its Mason debugger path when set. |
| `ARCHFLAGS` | Explicit compiler architecture override, only if required for a particular machine. | Cleared before `~/.env` loads; normally leave unset so compilation uses native defaults. |
| `MSBuildSDKsPath` | Explicit MSBuild SDK-directory override for exceptional setups. | Cleared before `~/.env` loads; normally leave unset to allow SDK selection. |

The shared configuration already adds these directories when they exist, so they do not need to appear in `ZSH_EXTRA_PATH`:

- `$HOME/.local/bin`
- `$HOME/.dotnet/tools`
- `$HOME/.yarn/bin`
- `$HOME/.config/yarn/global/node_modules/.bin`

NVM selects its default Node version when available. Installation-root variables do not install the corresponding tools.

Example for an Apple Silicon Mac with Homebrew and Docker Desktop:

```sh
export ZSH_EXTRA_PATH="/opt/homebrew/bin:/Applications/Docker.app/Contents/Resources/bin"
export ZSH_EXTRA_FPATH="$HOME/.docker/completions"
export DOTNET_ROOT="/usr/local/share/dotnet"
# Replace this with the JDK directory actually installed on this machine.
export JAVA_HOME="/Library/Java/JavaVirtualMachines/YOUR_JDK/Contents/Home"
export MAVEN_HOME="$HOME/Applications/maven"
export M2_HOME="$MAVEN_HOME"
export NVM_DIR="$HOME/.nvm"
# Optional: activates this environment automatically in each shell.
export ZSH_PYTHON_VENV="$HOME/VirtualEnvs/YOUR_ENVIRONMENT"
# Replace with the actual path to your native debugger executable.
export NVIM_NETCOREDBG="$HOME/.local/opt/YOUR_DEBUGGER_DIRECTORY/netcoredbg"
```

Example for Linux with user-managed installations:

```sh
export ZSH_EXTRA_PATH="$HOME/tools/bin"
# Set these only when the tools are actually installed at these locations.
export DOTNET_ROOT="$HOME/.dotnet"
export JAVA_HOME="$HOME/tools/jdk"
export MAVEN_HOME="$HOME/tools/maven"
export M2_HOME="$MAVEN_HOME"
export NVM_DIR="$HOME/.nvm"
export NVIM_NETCOREDBG="$HOME/tools/netcoredbg/netcoredbg"
```

These Linux paths are illustrative, not distribution defaults. For system-installed tools already available on `PATH`, omit unnecessary installation-root variables. Keep a separate `~/.env` for each machine.

### Machine-specific SSH identities

The Oh My Zsh SSH-agent plugin reuses an existing agent when available and adds identities that are not already loaded. It is enabled only when `ssh-agent` and `ssh-add` are available and Oh My Zsh is installed.

| Variable | Purpose |
|---|---|
| `ZSH_SSH_IDENTITIES` | Colon-separated private-key filenames, resolved relative to `~/.ssh/`. Absolute paths are also supported. If omitted, the plugin looks for standard default key filenames. |
| `ZSH_SSH_ADD_ARGS` | Additional arguments passed to `ssh-add`. Keep OS-specific flags here. |

```sh
# Private-key filenames, not .pub files. Replace these with this machine's keys.
export ZSH_SSH_IDENTITIES="id_ed25519:work_key"
```

On macOS, to store key passphrases in Keychain:

```sh
export ZSH_SSH_ADD_ARGS="--apple-use-keychain"
```

On Linux, use no platform-specific arguments:

```sh
export ZSH_SSH_ADD_ARGS=""
```

You do not need to put `ssh-add` commands in the shared `zshrc`. After changing identities, reload the shell and list loaded identities:

```sh
exec zsh
ssh-add -l
```

### Project-specific environment variables

The following variables may also belong in your private `~/.env` when required by your development tooling. The shell exports them; individual projects and tools determine how they are used.

| Variable | Purpose |
|---|---|
| `AWS_PROFILE` | Local AWS configuration profile to select. |
| `AWS_REGION` | AWS region used by tools honoring this variable. |
| `STAGE` | Environment/stage selector used by project tooling. |
| `SONARCLOUD_TOKEN` | SonarCloud authentication token; obtain privately. |
| `VSTS_NUGET_ACCESS_KEY` | Credential used by the project's Azure DevOps/NuGet tooling; obtain privately. |
| `GBM_NPM_AUTH_TOKEN` | Private package-registry token used by project tooling; obtain privately. |

No real profile names, account identifiers, tokens, passwords, or private-key contents are included in this documentation. Set credential values only in your local file; do not add empty token assignments unless a tool specifically needs them, as they may override valid inherited credentials.

### Neovim reference

The configured shortcuts are documented in [the Neovim cheat sheet](nvim-next/CHEATSHEET.md). Open it from Neovim with **Space → ?**.


## Configure `nvim-next` on macOS or Linux

The same `nvim-next/` directory is used on both operating systems. Keep local installation paths in `~/.env`; do not copy one machine's `.env` onto another without adapting its paths and SSH options. This guide installs tools on the new machine; it does not change application repositories.

### Requirements

- Neovim **0.12 or newer** for the current Roslyn plugin and Treesitter configuration. This setup was exercised with Neovim 0.12.6.
- Git, curl, tar, unzip, a C compiler, Ripgrep, and `fd` for plugin installation, parser compilation, and searching.
- Tree-sitter CLI **0.26.1 or newer**, installed through a package manager or an official binary, rather than npm.
- Node.js and npm for JS/TS language servers and the browser debugger. Node 24 matches the currently used development environment; use each repository's declared version when different.
- .NET **10 SDK** for the C# projects and current Roslyn server. A runtime-only installation is insufficient.
- Terraform for infrastructure editing, and Google Chrome for the configured browser-debug launch target.

See the official [Neovim installation guide](https://github.com/neovim/neovim/blob/master/INSTALL.md), [Treesitter requirements](https://github.com/nvim-treesitter/nvim-treesitter#requirements), and [Roslyn requirements](https://github.com/seblyng/roslyn.nvim#%EF%B8%8F-requirements) when upgrading these components.

### macOS prerequisites

Install [Homebrew](https://brew.sh/) first if it is not already available. Install Xcode Command Line Tools if `xcode-select -p` reports that they are missing:

```sh
xcode-select --install
```

Install the editor and supporting tools:

```sh
brew install neovim ripgrep fd tree-sitter-cli cfn-lint
brew install --cask google-chrome
```

Set `ZSH_EXTRA_PATH` in `~/.env` to include the executable directory under `brew --prefix`: usually `/opt/homebrew/bin` on Apple Silicon or `/usr/local/bin` on Intel. Reload the shell after editing it.

Install the native .NET 10 SDK from [Microsoft's macOS instructions](https://learn.microsoft.com/en-us/dotnet/core/install/macos). Install Terraform using [HashiCorp's installation instructions](https://developer.hashicorp.com/terraform/install). Configure `DOTNET_ROOT` only when needed, using the installation actually present on this Mac.

### Linux prerequisites

For Debian/Ubuntu, install supporting tools:

```sh
sudo apt-get update
sudo apt-get install -y git curl unzip tar gzip build-essential ripgrep fd-find python3 python3-venv
mkdir -p "$HOME/.local/bin"
if ! command -v fd >/dev/null 2>&1 && command -v fdfind >/dev/null 2>&1; then
    ln -s "$(command -v fdfind)" "$HOME/.local/bin/fd"
fi
```

For Fedora, use the corresponding packages:

```sh
sudo dnf install git curl unzip tar gzip gcc gcc-c++ make ripgrep fd-find python3 python3-pip
```

Use a distribution package for Neovim only if it provides 0.12 or newer. Otherwise, the following installs the official stable archive in your home directory on supported glibc-based x86-64 or ARM64 Linux systems:

```sh
(
    set -eu
    case "$(uname -m)" in
        x86_64) nvim_arch=x86_64 ;;
        aarch64|arm64) nvim_arch=arm64 ;;
        *) printf 'Use the official installation guide for this architecture.\n' >&2; exit 1 ;;
    esac
    nvim_download="$(mktemp -d)"
    curl -fL "https://github.com/neovim/neovim/releases/latest/download/nvim-linux-${nvim_arch}.tar.gz" \
        -o "$nvim_download/nvim.tar.gz"
    mkdir -p "$HOME/.local/opt/neovim" "$HOME/.local/bin"
    tar -xzf "$nvim_download/nvim.tar.gz" -C "$HOME/.local/opt/neovim" --strip-components=1
    ln -sfn "$HOME/.local/opt/neovim/bin/nvim" "$HOME/.local/bin/nvim"
)
```

For Alpine/musl or other architectures, follow the distribution or source-build instructions instead of using those glibc archives. Ensure `$HOME/.local/bin` is on `PATH`; the shared `zshrc` adds it automatically.

Install a recent Tree-sitter CLI through your distribution, or use the official v0.27.2 binary below. [Release assets](https://github.com/tree-sitter/tree-sitter/releases/tag/v0.27.2)

```sh
(
    set -eu
    case "$(uname -m)" in
        x86_64) ts_arch=x64 ;;
        aarch64|arm64) ts_arch=arm64 ;;
        *) printf 'Choose an appropriate Tree-sitter release asset.\n' >&2; exit 1 ;;
    esac
    ts_download="$(mktemp -d)"
    curl -fL "https://github.com/tree-sitter/tree-sitter/releases/download/v0.27.2/tree-sitter-linux-${ts_arch}.gz" \
        -o "$ts_download/tree-sitter.gz"
    gzip -dc "$ts_download/tree-sitter.gz" > "$ts_download/tree-sitter"
    mkdir -p "$HOME/.local/bin"
    install -m 755 "$ts_download/tree-sitter" "$HOME/.local/bin/tree-sitter"
)
```

For CloudFormation linting, use a dedicated Python environment:

```sh
python3 -m venv "$HOME/.local/share/cfn-lint-venv"
"$HOME/.local/share/cfn-lint-venv/bin/pip" install cfn-lint
mkdir -p "$HOME/.local/bin"
ln -sfn "$HOME/.local/share/cfn-lint-venv/bin/cfn-lint" "$HOME/.local/bin/cfn-lint"
```

Install the .NET 10 SDK using [Microsoft's instructions for your Linux distribution](https://learn.microsoft.com/en-us/dotnet/core/install/linux), including its native dependencies. Install [Terraform](https://developer.hashicorp.com/terraform/install). Do not assume the macOS .NET installation path applies on Linux.

### Node.js on either OS

If using NVM, install it using the [official NVM instructions](https://github.com/nvm-sh/nvm#installing-and-updating), then open a new shell and run:

```sh
nvm install 24
nvm alias default 24
node --version
npm --version
```

The shared `zshrc` loads NVM when installed. If a project declares a different Node version, select that version before starting the project or Neovim.

### Link the configuration on either OS

Run these commands from the root of your cloned dotfiles repository:

```sh
DOTFILES_ROOT="$(pwd -P)"
nvim_config_dir="${XDG_CONFIG_HOME:-$HOME/.config}/nvim-next"
mkdir -p "$(dirname "$nvim_config_dir")"
if [ -e "$nvim_config_dir" ] || [ -L "$nvim_config_dir" ]; then
    printf 'Configuration already exists; inspect before replacing: %s\n' "$nvim_config_dir"
else
    ln -s "$DOTFILES_ROOT/nvim-next" "$nvim_config_dir"
fi
```

Keep the existing `~/.config/nvim` configuration available as a fallback. Add these settings to your private `~/.env`:

```sh
export NVIM_APPNAME="nvim-next"
export EDITOR="nvim"
export VISUAL="nvim"
```

The repository's `zshrc` loads that file automatically. If using a different shell configuration, arrange to load the trusted `~/.env` file there, or launch explicitly with `NVIM_APPNAME=nvim-next nvim`.

Reload the shell and verify prerequisites before the first launch:

```sh
exec zsh
```

```sh
nvim --version
tree-sitter --version
node --version
npm --version
dotnet --list-sdks
cc --version
rg --version
fd --version
terraform version
cfn-lint --version
```

If an older Neovim is found first, inspect `command -v nvim` and adjust the machine-local path order before continuing.

### Install Neovim plugins, language tools, and parsers

Launch the profile:

```sh
NVIM_APPNAME=nvim-next nvim
```

Lazy bootstraps automatically. For the plugin versions recorded in the repository, run `:Lazy restore`, wait for completion, and restart Neovim. The lockfile tracks plugins; Mason tools and syntax parsers are separate per-machine installations.

Inside Neovim, install the external tools:

```vim
:MasonInstall roslyn vtsls eslint-lsp html-lsp css-lsp json-lsp yaml-language-server terraform-ls prettier stylua tflint js-debug-adapter
:TSInstall c_sharp javascript typescript tsx html css scss json yaml terraform lua markdown markdown_inline
```

Restart Neovim after installation. The configuration already includes the additional Mason registry used by `roslyn`, native LSP setup, and Roslyn's dedicated-process command. LuaRocks is disabled because the current plugin setup does not require it.

### Optional AI CLI integrations

The `nvim-next` profile uses `folke/sidekick.nvim` for the Copilot and Codex CLI shortcuts in the [cheat sheet](nvim-next/CHEATSHEET.md). Sidekick is installed with the other Neovim plugins by `:Lazy restore`; install the CLI programs separately and make sure they are on `PATH` when launching Neovim.

Install GitHub Copilot CLI using the [official instructions](https://docs.github.com/en/copilot/how-tos/copilot-cli/set-up-copilot-cli/install-copilot-cli). On macOS with Homebrew:

```sh
brew install --cask copilot-cli
```

Install OpenAI Codex CLI with npm, as described in the [Codex CLI documentation](https://github.com/openai/codex):

```sh
npm install -g @openai/codex
```

Authenticate each CLI using its own login flow:

```sh
copilot login
codex login
```

These CLIs manage their authentication separately from `~/.env`; do not put their credentials in the repository. Confirm both commands are available in the shell before launching Neovim:

```sh
command -v copilot codex
copilot --version
codex --version
```

Use the repository's installed Prettier and ESLint when available. Install application dependencies with its normal package manager before expecting project-specific rules and imports to work.

### Native .NET debugger on each OS

The configuration honors `NVIM_NETCOREDBG` in `~/.env`. Alternatively it falls back to the profile's Mason debugger executable.

For the v3.2.0-1092 release used here, choose the archive matching the OS and the architecture of the .NET process. [Official assets and SHA-256 digests](https://github.com/Samsung/netcoredbg/releases/expanded_assets/3.2.0-1092)

| Platform | Archive |
|---|---|
| macOS Apple Silicon | `netcoredbg-osx-arm64.zip` |
| Linux x86-64 | `netcoredbg-linux-amd64.tar.gz` |
| Linux ARM64 | `netcoredbg-linux-arm64.tar.gz` |
| macOS Intel | This release does not publish an Intel macOS archive; follow upstream's build instructions or select a compatible release. |

The manual install below avoids the stale Mason macOS archive reference encountered during setup. It verifies the release digest and prints the environment setting to add to `~/.env`:

```sh
(
    set -eu
    case "$(uname -s):$(uname -m)" in
        Darwin:arm64)
            debug_asset=netcoredbg-osx-arm64.zip
            debug_sha=f4fa33b3ff874910cc184b4bb3b9c56d0abdf5c6521cee0b144d7c6e4a6e59ea ;;
        Linux:x86_64)
            debug_asset=netcoredbg-linux-amd64.tar.gz
            debug_sha=080eb3b2d2152465f599d3b33d1ee6e747794e11cc0a3773ec689f5e5f2c5afa ;;
        Linux:aarch64|Linux:arm64)
            debug_asset=netcoredbg-linux-arm64.tar.gz
            debug_sha=065ff49badec8a695dbea2de6ab6a330c774a191e426a217ab8cc05250627ccb ;;
        *) printf 'Use upstream build instructions for this OS/architecture.\n' >&2; exit 1 ;;
    esac
    debug_download="$(mktemp -d)"
    debug_install="$HOME/.local/opt/netcoredbg-3.2.0-1092"
    curl -fL "https://github.com/Samsung/netcoredbg/releases/download/3.2.0-1092/$debug_asset" \
        -o "$debug_download/$debug_asset"
    if command -v sha256sum >/dev/null 2>&1; then
        printf '%s  %s\n' "$debug_sha" "$debug_download/$debug_asset" | sha256sum -c -
    else
        printf '%s  %s\n' "$debug_sha" "$debug_download/$debug_asset" | shasum -a 256 -c -
    fi
    mkdir -p "$debug_install"
    case "$debug_asset" in
        *.zip) unzip -o "$debug_download/$debug_asset" -d "$debug_install" ;;
        *) tar -xzf "$debug_download/$debug_asset" -C "$debug_install" ;;
    esac
    debug_executable="$(find "$debug_install" -type f -name netcoredbg -print -quit)"
    test -n "$debug_executable"
    chmod u+x "$debug_executable"
    "$debug_executable" --buildinfo
    printf 'Add to ~/.env:\nexport NVIM_NETCOREDBG="%s"\n' "$debug_executable"
)
```

Reload the shell after adding the printed setting. On Linux, also satisfy the native library requirements documented by [Netcoredbg](https://github.com/Samsung/netcoredbg); availability of an ARM64 build is not a guarantee for every Linux distribution or .NET runtime combination.

### Verify the setup and start development

Inside Neovim:

```vim
:echo stdpath('config')
:checkhealth lazy
:checkhealth mason
:checkhealth vim.lsp
:ConformInfo
```

The configuration directory should end in `nvim-next`. Open a C# file before using `:Roslyn target` or `:checkhealth roslyn`. Missing Mason runtimes for unrelated languages, such as PHP or Julia, do not require installing those languages.

- **C#/.NET:** open Neovim from the API repository root, restore/build the solution, then open a test file or use `:DebugApi`. That custom launch command expects the existing `.vscode/launch.json` configuration named `.NET Core Launch (web)`; it is not a generic launcher for every C# repository.
- **JS/TS/TSX:** install project dependencies, start the dev server with the project's command, then press `F5` and select the browser configuration. Enter the server's full URL, such as `http://localhost:3000`; the current prompt's default is `http://localhost:4200`. Use the browser launched by the debugger.
- **CloudFormation:** open a template and run `:CfnLint`; use `:ConformInfo` to inspect its formatter.
- **Terraform:** initialize the intended module, then check completion, formatting, and `:Lint`. TFLint's AWS ruleset is a separate optional configuration; install it according to its [official setup instructions](https://github.com/terraform-linters/tflint-ruleset-aws#installation).

The shared JS adapter explicitly binds to `127.0.0.1`, matching Neovim's connection host. Keep its `${port}` placeholder: that is the debugger transport port, separate from the web application's port.

For shortcuts, press **Space → ?** or read [the cheat sheet](nvim-next/CHEATSHEET.md). To open the original Neovim profile explicitly:

```sh
NVIM_APPNAME=nvim command nvim
```

## Note to self
If swap errors occur, just run:
```bash
$ sudo chown -R <user>:<user> ~/.local/share/nvim/swap
```

## WSL
To make clipboard work on WSL, install https://github.com/equalsraf/win32yank in windows environment, and then do:
```bash
$ sudo ln -s /path/to/win32yank.exe /usr/bin/win32yank
```
