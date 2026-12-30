# dotfiles

Dotfiles managed with [chezmoi](https://chezmoi.io). This repo is public and contains no secrets: the SSH key used for GitHub and commit signing lives in Proton Pass.

## Set up a new Mac

1. Install [Homebrew](https://brew.sh), then:

   ```bash
   brew install chezmoi mise
   brew install --cask proton-pass
   ```

2. Sign in to Proton Pass and turn on **Settings → General → Use Proton Pass as SSH agent**. The socket should be `~/.ssh/proton-pass-ssh-agent.sock`.

3. Apply the dotfiles (this also installs the packages in `.brewrc`):

   ```bash
   chezmoi init --apply https://github.com/UnbearableBear/dotfiles.git
   ```

4. Open a new terminal, then install Node and Python and check the SSH key:

   ```bash
   mise install
   ssh -T git@github.com
   ```

## Day to day

- `chezmoi diff` shows what `chezmoi apply` would change.
- `chezmoi add <file>` saves a changed file to this repo.
- After changing `.brewrc`, run `brew bundle install --file ~/.brewrc`.
