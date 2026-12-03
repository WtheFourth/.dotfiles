profile_file = File.expand_path('~/.config/brew/profile')

profile =
  if ENV['DOTFILES_PROFILE']
    ENV['DOTFILES_PROFILE']
  elsif File.exist?(profile_file)
    File.read(profile_file).strip
  else
    'personal'
  end

work = profile == 'work'
personal = profile == 'personal'
mac = OS.mac?
linux = OS.linux?

# Taps
tap 'jesseduffield/lazygit'

# Shell
brew 'sheldon'
brew 'starship'
brew 'zoxide'
brew 'fzf'
brew 'zsh-history-substring-search'
brew 'bat'
brew 'fd'
brew 'ripgrep'
brew 'stow'
brew 'tmux'
brew 'wget'
brew 'coreutils' if mac && work
brew 'eza'
brew 'glow'

# Git
brew 'git'
brew 'gh'
brew 'lazygit'
brew 'pre-commit' if mac && work

# Languages & version managers
brew 'fnm'
brew 'rbenv'
if work
  brew 'python@3.12'
  brew 'pyenv'
end

# DevOps / cloud
brew 'supabase' if personal
if work
  brew 'awscli'
  brew 'act'
  brew 'mkcert'
  brew 'mongosh'
  brew 'libpq'
  brew 'mysql-client'
end

# Other tools
brew 'bob'
brew 'tree-sitter-cli'
brew 'redis', restart_service: :changed
brew 'openssl@3' if linux
brew 'yq'
if work
  brew 'beads'
  brew 'gnupg'
  brew 'rtk'
end

# Fonts
cask 'font-jetbrains-mono-nerd-font'

# Apps
brew 'docker-engine' if linux
if mac
  cask 'kitty'
  cask 'rancher'
  cask 'audacity'
  cask 'firefox@developer-edition'
  if personal
    cask 'chatgpt'
    cask 'spotify'
  end
end
cask 'claude' if work

# VS Code
if mac
  cask 'visual-studio-code'
  vscode 'astro-build.houston'
  vscode 'catppuccin.catppuccin-vsc'
  vscode 'catppuccin.catppuccin-vsc-icons'
  vscode 'clinyong.vscode-css-modules'
  vscode 'dbaeumer.vscode-eslint'
  vscode 'enkia.tokyo-night'
  vscode 'esbenp.prettier-vscode'
  vscode 'george-alisson.html-preview-vscode'
  vscode 'humao.rest-client'
  vscode 'ms-vscode.live-server'
  vscode 'ms-vscode.vscode-speech'
  vscode 'ms-vscode.vscode-typescript-next'
  vscode 'msjsdiag.vscode-react-native'
  vscode 'stylelint.vscode-stylelint'
  vscode 'unifiedjs.vscode-mdx'
  vscode 'usernamehw.errorlens'
  vscode 'vitest.explorer'
  vscode 'vscode-icons-team.vscode-icons'
  if work
    vscode 'anthropic.claude-code'
    vscode 'eamodio.gitlens'
    vscode 'formulahendry.dotnet-test-explorer'
    vscode 'hashicorp.terraform'
    vscode 'mongodb.mongodb-vscode'
    vscode 'ms-dotnettools.csdevkit'
    vscode 'ms-dotnettools.csharp'
    vscode 'ms-dotnettools.vscode-dotnet-runtime'
  end
end
