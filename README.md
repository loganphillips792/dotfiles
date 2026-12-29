# dotfiles

These are the dofiles I use on Mac OS.

Since we are changing the deafult location of .zshrc and .vimrc, we need to use symlinks:
- `ln -s ~/dotfiles/.zshrc ~/.zshrc` (Now, editing ~/dotfiles/.zshrc will update ~/.zshrc as well)
- `ln -s ~/dotfiles/.vimrc ~/.vimrc`
- `ln -s ~/dotfiles/nvim ~/.config/nvim`
- `ln -s ~/dotfiles/wezterm-config/.wezterm.lua ~/.wezterm.lua`
- `ln -s ~/dotfiles/vscode/keybindings.json ~/Library/Application\ Support/Code/User/keybindings.json`
- `ln -s ~/dotfiles/vscode/settings.json ~/Library/Application\ Support/Code/User/settings.json`
- `ln -s ~/dotfiles/tmux/.tmux.conf ~/.tmux.conf`
- `ln -s ~/dotfiles/claude/settings.json ~/.claude/settings.json`
- `ln -s ~/dotfiles/claude/CLAUDE.md ~/.claude/CLAUDE.md`
- `ln -s ~/dotfiles/claude/skills ~/.claude/skills`
- `ln -s ~/dotfiles/agents ~/.claude/agents`
- `ln -s ~/dotfiles/opencode/opencode.json ~/.config/opencode/opencode.json`
- `ln -s ~/dotfiles/opencode/cli.json ~/.config/opencode/cli.json`
- `ln -s ~/dotfiles/.clang-format ~/.clang-format` (global C/C++ format style, Google)
- `ln -s ~/dotfiles/ai/AGENTS.md ~/.codex/AGENTS.md` (shared global agent instructions; also linked for opencode and pi, and imported by `claude/CLAUDE.md`)

# Zshell

`zsh --version`

`echo $SHELL`

## Setup

If you keep your zshrc somewhere other than your home directory (~), then you wil have to use a symlink. For example, I store my dot files in ~/dotfiles.

When you restart your terminal, you should see your Zshr configured properly

## Oh My ZSH

[Repo Link](https://github.com/ohmyzsh/ohmyzsh/)

- `sh -c "$(curl -fsSL https://raw.github.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"`
    - Installs at ~/.oh-my-zsh
    - ls ~/.oh-my-zsh
- themes located at .oh-my-zsh/themes
    - for example: `git clone --depth=1 https://github.com/romkatv/powerlevel10k.git ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k` (`p10k configure` if configuration wizard does not open after restart)
- To reinstall: Remove `~/.oh-my-zsh` and then run the install command again

- Any plugins from oh-my-zsh you want to use, add to the plugins=() variable
- Zshell plugins: I created a folder `~/zshrc-plugins` and this is where I `git clone` plugins into.
- I am currently using powerlevel10k theme. View the installation instructions [here](https://github.com/romkatv/powerlevel10k#oh-my-zsh). I followed the instructions for 'Oh My ZSH'. It will take you through the "configuration wizard" in order to configure the theme. Ultimtately installs the configuration at ~/.pk10.zsh. Note, this also uses the "Meslo Nerd Font". View the repo to install this font.

`omz update` - Update

### git

https://kapeli.com/cheat_sheets/Oh-My-Zsh_Git.docset/Contents/Resources/Documents/index

### Zsh Autocomplete

Note: You can't add it as a regular oh-my-zsh plugin. Read more here: https://github.com/marlonrichert/zsh-autocomplete?tab=readme-ov-file#keyboard-shortcuts

https://github.com/marlonrichert/zsh-autocomplete?tab=readme-ov-file#keyboard-shortcuts

### Zsh Syntax Highlighting

```
git clone https://github.com/zsh-users/zsh-syntax-highlighting.git ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting
```


### z
 - Enables the use of the z command, which is a tool for jumping to frequently used directories quickly. It keeps track of directories you visit and allows you to navigate to them by typing part of the directory name.
 - Example: If you've visited /usr/local/bin often, typing z bin would quickly take you there.

# Bash

macOS ships with Bash 3.2 (from 2007) due to GPL licensing. To get a modern version, install via Homebrew:

```
brew install bash
```

Check the version:

```
bash --version
```

# Java

## SDKMAN

Can add a `.sdkmanrc` file to java repo

```
curl -s "https://get.sdkman.io" | bash
source ~/.sdkman/bin/sdkman-init.sh
sdk install java 21.0.3-tem
```

Then add this to `~/.sdkman/etc/config` so the `.sdkmanrc` auto-applies:

```
sdkman_auto_env=true
```


```
which java
```

Should output something like:

```
/Users/logan/.sdkman/candidates/java/current/bin/java
```

# Vim

mkdir -p ~/.vim/pack/plugins/start
clone the plugin you want, into that directory
    `git clone https://github.com/franbach/miramare.git ~/.vim/pack/plugins/start/miramare`
    `git clone https://github.com/franbach/miramare.git ~/.vim/pack/plugins/start/miramare`
    `git clone https://github.com/preservim/nerdtree.git ~/.vim/pack/plugins/start/nerdtree`
    `git clone https://github.com/vim-airline/vim-airline ~/.vim/pack/plugins/start/vim-airline`
    `git clone https://github.com/vim-airline/vim-airline-themes ~/.vim/pack/plugins/start/vim-airline-themes`
    `git clone https://github.com/fatih/vim-go.git ~/.vim/pack/plugins/start/vim-go`

# Neovim

[Installation Instructions](https://github.com/neovim/neovim/wiki/Installing-Neovim)

I installed via `brew install neovim`

My inital neovim configuration was copy and pasted from here: https://github.com/nvim-lua/kickstart.nvim/blob/master/init.lua

- mkdir -p ~/.config/nvim
- cd .config/nvim
- nvim init.lua
- Copy and paste kickstart.nvim into init.lua

- This config uses lazy.nvim for package management. To delete and reinstall everything follow the below steps and then reopen neovim:

To uninstall lazy.nvim and its associated package data, you need to remove the following files and directories:

    - data: ~/.local/share/nvim/lazy
    - state: ~/.local/state/nvim/lazy
    - lockfile: ~/.config/nvim/lazy-lock.json

- lazy.nvim - Pluigin manager
- Mason - Installers for LSP, Formatters, Linters, and etc.


When typing commands (:) start typing and hit <tab> to get auto sugestions


- Mason
    - installs packages to `~/.local/share/nvim/mason`
    - MasonInstall autopep8
    - MasonUninstall autopep8    
- nvim-tree (:h nvim-tree) Docs located [here](https://github.com/nvim-tree/nvim-tree.lua/blob/master/doc/nvim-tree-lua.txt#L1508)
    :NvimTreeToggle
    :NvimTreeCollapse




# VS Code

# Neofetch

`brew install neofetch`

# TODO

https://github.com/LunarVim/Neovim-from-scratch/blob/02-keymaps/lua/user/keymaps.lua

https://www.reddit.com/r/neovim/comments/1rhxmyz/show_off_your_neovim_with_a_screensaver_matrix/


## keybinds custom 

https://github.com/ray-x/nvim/blob/a1dbd320fd693a9c9c62041eb062dbe2a16ce939/lua/core/commands.lua#L113

## Null ls

https://www.josean.com/posts/neovim-linting-and-formatting

https://www.youtube.com/watch?v=i04sSQjd-qo 7:12

## Status Line

https://github.com/nvim-lualine/lualine.nvim

## Breadcrums

https://github.com/utilyre/barbecue.nvim

## Lsp saga

https://github.com/bibjaw99/workstation/blob/9481d31a20beffb7c24508b201b486f08aeea5d5/.config/nvim/lua/grimmvim/plugins/lsp/lspsaga.lua#L2

https://nvimdev.github.io/lspsaga/definition/

## Lua Snippets

https://github.com/L3MON4D3/LuaSnip

## Snacks

https://github.com/folke/snacks.nvim

indent

## Basile

https://github.com/davidbasilefilho/basile.nvim

## Zen Mode

https://github.com/davidbasilefilho/basile.nvim/blob/master/lua/custom/plugins/zen-mode.lua

## Avante

https://github.com/yetone/avante.nvim

## alpha

https://github.com/goolord/alpha-nvim/discussions/16#discussioncomment-1309233


NEOVIM Bloody https://patorjk.com/software/taag/#p=display&v=0&f=Bloody&t=NEOVIM




## tmux

https://www.youtube.com/watch?v=H70lULWJeig

https://www.youtube.com/watch?v=wNQpDWLs4To


`brew install tmux`

# Mole

macOS cleanup & system maintenance tool.

`brew install mole`

```
mo                           # Interactive menu
mo clean                     # Deep cleanup + already-uninstalled app leftovers
mo uninstall                 # Remove installed apps + their leftovers
mo optimize                  # Refresh caches & services
mo analyze                   # Visual disk explorer (or 'mo analyse')
mo status                    # Live system health dashboard
mo purge                     # Clean project build artifacts
mo installer                 # Find and remove installer files

mo touchid                   # Configure Touch ID for sudo
mo completion                # Set up shell tab completion
mo update                    # Update Mole
mo update --nightly          # Update to latest unreleased main build, script install only
mo remove                    # Remove Mole from system
mo --help                    # Show help
mo --version                 # Show installed version
```

Preview safely:

```
mo clean --dry-run
mo uninstall --dry-run
mo history
mo history --json
mo purge --dry-run

# Also works with: optimize, installer, remove, completion, touchid enable
mo clean --dry-run --debug   # Preview + detailed logs
mo optimize --whitelist      # Manage protected optimization rules
mo clean --whitelist         # Manage protected caches
mo purge --paths             # Configure project scan directories
mo analyze /Volumes          # Analyze external drives only
```

# Google Workspace CLI

CLI for Drive, Gmail, Calendar, Sheets, Docs, Chat, Admin, and more. Binary is `gws`.

`brew install googleworkspace-cli`

```
gws <service> <resource> [sub-resource] <method> [flags]

gws drive files list --params '{"pageSize": 10}'
gws drive files get --params '{"fileId": "abc123"}'
gws sheets spreadsheets get --params '{"spreadsheetId": "..."}'
gws gmail users messages list --params '{"userId": "me"}'
gws calendar events list --params '{"calendarId": "primary"}'
gws schema drive.files.list          # show the schema for a method
```

Services: `drive`, `sheets`, `gmail`, `calendar`, `docs`, `slides`, `tasks`, `people`, `chat`, `classroom`, `forms`, `keep`, `meet`, `admin-reports`, `script`, `workflow`.

Useful flags:

```
--params <JSON>      URL/query parameters
--json <JSON>        request body (POST/PATCH/PUT)
--upload <PATH>      upload a local file as media content
--output <PATH>      write binary responses to a file
--format <FMT>       json (default), table, yaml, csv
--page-all           auto-paginate, one JSON line per page (NDJSON)
```

### Drive recipes

```
# newest 100 items, only the fields you care about
gws drive files list --params '{"pageSize": 100, "orderBy": "modifiedTime desc",
  "fields": "files(id,name,mimeType,modifiedTime,size)"}'

# everything, as an aligned table
gws drive files list --params '{"pageSize": 1000, "fields": "files(name,mimeType,modifiedTime,size)"}' \
  | jq -r '.files[] | [.modifiedTime[0:10], .mimeType, (.size // "-"), .name] | @tsv' \
  | column -t -s $'\t'

# how many files in total
gws drive files list --params '{"pageSize": 1000, "fields": "files(id)"}' | jq '.files | length'

# search by name / type / parent folder
gws drive files list --params "{\"q\": \"name contains 'budget'\"}"
gws drive files list --params "{\"q\": \"mimeType = 'application/vnd.google-apps.folder'\"}"
gws drive files list --params "{\"q\": \"'<folderId>' in parents\"}"

# download a file
gws drive files get --params '{"fileId": "abc123", "alt": "media"}' --output ./out.pdf
```

Omit `fields` and every response carries the full metadata blob — always pass it.

## Auth

Two separate credential stores. `gcloud` is a **one-time bootstrap on a new machine** — it
creates the GCP project and OAuth client. Day to day you only ever run `gws auth login`.

Current project: `logan-claude-project-2`.

### From scratch on a new machine

Skip to step 5 if `~/.config/gws/client_secret.json` already exists — it carries the project id
and the OAuth client, so none of the bootstrap applies.

**1. Install both CLIs**

```
brew install googleworkspace-cli
brew install --cask gcloud-cli       # 400MB; only needed for this bootstrap
```

**2. Log into the Cloud control plane**

```
gcloud auth login                    # opens browser
```

This lets gcloud create projects and enable APIs. It grants **no** Drive/Gmail access — that is
a separate consent in step 5.

**3. Create the project + OAuth client**

```
gws auth setup                       # new GCP project + OAuth client
gws auth setup --project <id>        # or reuse an existing project
gws auth setup --dry-run             # preview without making changes
gws auth setup --login               # chain `gws auth login` on success
```

`setup` enables the Workspace APIs, configures the consent screen, mints a Desktop-app OAuth
client, and writes `~/.config/gws/client_secret.json`.

**4. If `setup` stops and hands you console links, do those two steps by hand**

Google doesn't expose consent-screen and OAuth-client creation to the API in every case. Both
steps are one-time, per project.

*Step A — consent screen* (skip if already configured):

`https://console.cloud.google.com/apis/credentials/consent?project=<PROJECT_ID>`

→ User Type: **External** → save through all screens. On a personal gmail.com account External
is the only option; add your own address under **Test users**.

*Step B — create an OAuth client:*

`https://console.cloud.google.com/apis/credentials?project=<PROJECT_ID>`

→ **Create Credentials** → **OAuth client ID**
→ Application type: **Desktop app**
→ Redirect URI: `http://localhost` — auto-negotiated, nothing to enter manually.

Then paste the new client's **ID** and **secret** back into the waiting `gws auth setup`
prompt — it writes `~/.config/gws/client_secret.json` for you. No file to download or move.

**5. Grant Workspace access**

```
gws auth login                       # browser consent for Drive/Gmail/Calendar/... scopes
gws auth status                      # confirm project + client id + enabled APIs
```

**6. Verify end to end**

```
gws drive files list --params '{"pageSize": 5}'
```

**7. Stop the weekly re-auth** — flip the consent screen's publishing status from **Testing** to
**In production** in the Cloud console, or refresh tokens expire every 7 days (see Gotchas).

### Day to day

```
gws auth login                       # re-consent (only when the token expires)
gws auth status                      # show current auth state
gws auth logout                      # clear credentials + token cache
```

Credentials land in `~/.config/gws/` (`client_secret.json`, `credentials.enc`), keyring-backed.
`gws auth login` reuses the existing `client_secret.json`, so gcloud is not in the path of any
`gws` command — it's only needed again on a fresh machine, or if you delete that file and re-run
`gws auth setup`.

### Which project / account am I on?

```
gcloud config get-value project      # just the project id
gcloud config list                   # project + active account + config name
gcloud auth list                     # which accounts are credentialed, * = active
gcloud projects list                 # every project the account can see
```

Change with `gcloud config set project <id>` / `gcloud config set account <email>`.

These report **gcloud's** state only. `gws` ignores the active gcloud project — it reads
`project_id` and the client ID/secret straight out of `~/.config/gws/client_secret.json`, so
switching projects in gcloud does not repoint `gws`. Use `gws auth status` for what `gws` is on.

### Moving `gws` to a fresh project

Create and migrate **before** deleting anything — the old project holds the OAuth client that
`client_secret.json` points at, so deleting it first breaks `gws` immediately.

```
# 1. create (ids are globally unique, 6-30 chars, must start with a letter)
gcloud projects create claude-work-8f21 --name="Claude Work"
gcloud config set project claude-work-8f21

# 2. repoint gws — enables the Workspace APIs and mints a new OAuth client
gws auth setup --project claude-work-8f21 --login
#    (if it stops with console links, that's step 4 of the bootstrap above — the
#     consent screen and OAuth client are per-project and must be redone)

# 3. verify BEFORE deleting anything
gws drive files list --params '{"pageSize": 5}'

# 4. only now
gcloud projects delete <old-project-id>
```

No billing link is needed for a Workspace-only project — the Drive/Gmail/Sheets APIs run fine
with `billingEnabled: false`.

Before deleting an old project, check it for forgotten data and live keys:

```
gcloud services list --enabled --project <id>   # what it was used for
gcloud billing projects describe <id>           # is it still spending?
gcloud storage ls --project <id>                # buckets
bq ls --project_id <id>                         # bigquery datasets
```

Gotchas:

- Deletion is a **30-day soft delete** (`gcloud projects undelete <id>` reverses it), but the
  project ID is **reserved forever** — it can never be recreated. Deleted projects still count
  against the project quota until they are purged.
- On a personal gmail.com account the OAuth consent screen is "External", and while its
  publishing status is **Testing**, refresh tokens expire after **7 days** — that's the usual
  reason `gws` suddenly needs another `gws auth login`. Set the consent screen to
  "In production" in the Cloud console to stop the weekly re-auth. A new project starts in
  Testing, so this applies again after every migration.

To skip `gcloud` entirely, supply credentials by env var instead —
`GOOGLE_WORKSPACE_CLI_TOKEN` (pre-obtained OAuth2 token, highest priority),
`GOOGLE_WORKSPACE_CLI_CREDENTIALS_FILE`, or `GOOGLE_WORKSPACE_CLI_CLIENT_ID` /
`GOOGLE_WORKSPACE_CLI_CLIENT_SECRET` — then run `gws auth login`.

# LaTeX

Installed via `brew install --cask mactex` (TeX Live 2026). All tools live at `/Library/TeX/texbin/`, so no extra setup is needed.

This setup uses **latexmk** — that's what the Neovim vimtex config sets as the compiler (`vimtex_compiler_method = "latexmk"`), and the existing `resume.fdb_latexmk` confirms it's what last built the PDF. The file uses only standard packages, so the default **pdfLaTeX** engine is correct (no XeLaTeX/fontspec needed).

Compile from the command line:

```
latexmk -pdf resume.tex
```

That runs pdfLaTeX as many times as needed (resolves refs) and writes `resume.pdf`.

Inside Neovim (vimtex), open `resume.tex` and hit `\ll` to compile, `\lv` to view in Skim.

Clean up the aux junk (`.aux .log .out .fls .fdb_latexmk .synctex.gz`) when you're done:

```
latexmk -c resume.tex     # remove aux files, keep PDF
latexmk -C resume.tex     # also remove the PDF
```

# Pi

## OpenRouter

Pi 1.1.0 supports OpenRouter out of the box, so you don't need to change `models.json` or anything else in your dotfiles. All it needs is your API key. Get one at [openrouter.ai/keys](https://openrouter.ai/keys), then:

Inside pi, run `/login`, choose OpenRouter and paste the key. Pi saves it to `~/.pi/agent/auth.json`. That file isn't symlinked into this repo, so the key won't end up in git.

# OpenCode

## OpenRouter

1. Get an OpenRouter API key from [openrouter.ai/keys](https://openrouter.ai/keys).
2. Add it to OpenCode. Either of these works:
   - In a terminal: run `opencode auth login`, choose OpenRouter and paste the key.
   - Inside the OpenCode TUI: run `/connect` and pick OpenRouter.

# New Machine Setup

Steps to set up zsh, neovim, and wezterm on a fresh Mac.

## 1. Clone the repo

```
git clone <your-repo-url> ~/dotfiles
```

## 2. Install dependencies

```
brew install neovim jq tmux imagemagick eza zoxide bat asciiquarium lazygit fzf ranger ripgrep gh mole googleworkspace-cli poppler
brew install --cask wezterm mactex skim
brew install font-meslo-lg-nerd-font
```

Optional (`setup.sh` warns rather than fails if it's missing):

```
brew install --cask gcloud-cli   # 400MB; only needed for `gws auth setup`
```

## 3. Install Oh My Zsh + plugins

```
sh -c "$(curl -fsSL https://raw.github.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
```

Theme:
```
git clone --depth=1 https://github.com/romkatv/powerlevel10k.git ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k
```

Plugins:
```
git clone https://github.com/zsh-users/zsh-syntax-highlighting.git ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting
git clone https://github.com/zsh-users/zsh-autosuggestions ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions
git clone https://github.com/fdellwing/zsh-bat.git ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-bat
```

zsh-autocomplete (installed separately, not as an oh-my-zsh plugin):
```
mkdir -p ~/zshrc-plugins
git clone https://github.com/marlonrichert/zsh-autocomplete.git ~/zshrc-plugins/zsh-autocomplete
```

Run `p10k configure` if the configuration wizard doesn't start automatically.

## 4. Install NVM, Pyenv, and Go (optional)

These are referenced in .zshrc. Install whichever you need:

```
# NVM (Node Version Manager)
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.1/install.sh | bash

# Pyenv (Python Version Manager)
brew install pyenv

# Go
brew install go
```

## 5. Create symlinks

```
ln -s ~/dotfiles/.zshrc ~/.zshrc
ln -s ~/dotfiles/.vimrc ~/.vimrc
mkdir -p ~/.config
ln -s ~/dotfiles/nvim ~/.config/nvim
ln -s ~/dotfiles/tmux/.tmux.conf ~/.tmux.conf
ln -s ~/dotfiles/wezterm-config/.wezterm.lua ~/.wezterm.lua
ln -s ~/dotfiles/vscode/keybindings.json ~/Library/Application\ Support/Code/User/keybindings.json
ln -s ~/dotfiles/vscode/settings.json ~/Library/Application\ Support/Code/User/settings.json
mkdir -p ~/.claude
ln -s ~/dotfiles/claude/settings.json ~/.claude/settings.json
ln -s ~/dotfiles/claude/CLAUDE.md ~/.claude/CLAUDE.md
ln -s ~/dotfiles/claude/skills ~/.claude/skills
ln -s ~/dotfiles/agents ~/.claude/agents
ln -s ~/dotfiles/opencode/opencode.json ~/.config/opencode/opencode.json
ln -s ~/dotfiles/opencode/cli.json ~/.config/opencode/cli.json
ln -s ~/dotfiles/ai/AGENTS.md ~/.config/opencode/AGENTS.md
mkdir -p ~/.codex
ln -s ~/dotfiles/ai/AGENTS.md ~/.codex/AGENTS.md
ln -s ~/dotfiles/.clang-format ~/.clang-format
mkdir -p ~/.pi/agent
ln -s ~/dotfiles/pi/models.json ~/.pi/agent/models.json
ln -s ~/dotfiles/pi/extensions ~/.pi/agent/extensions
ln -s ~/dotfiles/agents ~/.pi/agent/agents
ln -s ~/dotfiles/pi/prompts ~/.pi/agent/prompts
ln -s ~/dotfiles/pi/settings.json ~/.pi/agent/settings.json
ln -s ~/dotfiles/ai/AGENTS.md ~/.pi/agent/AGENTS.md
```

## 6. Open Neovim

Just run `nvim` — lazy.nvim will auto-install all plugins on first launch. Then run `:Mason` to install any LSP servers/formatters you need.

## 7. Set up GitHub CLI (gh)

`gh` is installed via brew in step 2. Authenticate it so Claude Code has access to Github:

```
gh auth login
```

Follow the prompts:
- Select `GitHub.com`
- Choose `HTTPS` or `SSH` as your preferred protocol
- Authenticate via web browser (easiest) or paste a personal access token

Verify the login:

```
gh auth status
```

## 8. Verify setup

Run the setup check script to confirm all packages are installed and symlinks are correct:

```
chmod +x ~/dotfiles/setup.sh
./setup.sh
```
