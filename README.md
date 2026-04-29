# git-edit-commit-template

A tiny POSIX shell utility for managing a per-repository commit message
template. It creates (or edits) a template file inside the repo's `.git`
directory and registers it with `git config --local commit.template` so that
`git commit` will pre-fill every new commit message with it.

## What it does

When you run `git-edit-commit-template` inside a git repository:

1. Verifies `git` is installed and that you are inside a working tree.
2. Resolves the template path to `<git-dir>/commit_msg_template.txt`.
3. If the file already exists, prints its contents and asks whether to edit
   it. Answer `n` to abort without changes; anything else opens the editor.
4. If the file does not exist, creates an empty file and opens the editor.
5. After the editor closes, runs:

   ```sh
   git config --local commit.template <git-dir>/commit_msg_template.txt
   ```

The template is local to the repository (no global side effects) and is not
committed because it lives inside `.git/`.

## Requirements

- `git`
- A POSIX shell (`/bin/sh`)
- `make` (only for installation)
- An editor. The script uses `$EDITOR` if set, otherwise falls back to
  `nano`.

## Install

System-wide (default `PREFIX=/usr/local`):

```sh
sudo make install
```

User-local (no `sudo`):

```sh
make install PREFIX=$HOME/.local
```

Make sure the chosen `bin` directory is on your `$PATH`.

## Uninstall

```sh
sudo make uninstall              # or
make uninstall PREFIX=$HOME/.local
```

## Usage

```sh
cd /path/to/your/repo
git-edit-commit-template
```

Then, on your next commit, the editor will open with the template
pre-filled:

```sh
git commit
```

To stop using the template in this repo:

```sh
git config --local --unset commit.template
```

## License

MIT. See [LICENSE](LICENSE).
