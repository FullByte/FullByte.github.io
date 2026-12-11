---
date: 2023-12-22
modified: 2025-01-21
description: Git setup, useful commands, history maintenance and experiments.
tags:
- Tech
- Tools
---

# Git

| What          | Where                           |
|---------------|---------------------------------|
| Official Page | <https://git-scm.com/>          |
| Download      | <https://git-scm.com/downloads> |
| Docs          | <https://git-scm.com/doc>       |
| Windows       | `choco install git`             |
| Ubuntu        | `sudo apt-get install git`      |

![xkdc-git](_xkdc-git.webp)

```txt
+---------------------------------------------------------------+
|      * * * PUSH REJECTED BY EVIL DRAGON BUREAUCRATS * * *     |
+---------------------------------------------------------------+
             \
              \                    ^    /^
               \                  / \  // \
                \   |\___/|      /   \//  .\
                 \  /V  V  \__  /    //  | \ \           *----*
                   /     /  \/_/    //   |  \  \          \   |
                   @___@`    \/_   //    |   \   \         \/\ \
                  0/0/|       \/_ //     |    \    \         \  \
              0/0/0/0/|        \///      |     \     \       |  |
           0/0/0/0/0/_|_ /   (  //       |      \     _\     |  /
        0/0/0/0/0/0/`/,_ _ _/  ) ; -.    |    _ _\.-~       /   /
                    ,-}        _      *-.|.-~-.           .~    ~
  *     \__/         `/\      /                 ~-. _ .-~      /
   \____(Oo)            *.   }            {                   /
   (    (..)           .----~-.\        \-`                 .~
   //___\\\\  \ DENIED!  ///.----..<        \             _ -~
  //     \\\\                ///-._ _ _ _ _ _ _{^ - - - - ~
```

## Tools and Helper

- GitHub quick stats: <https://github.com/arzzen/git-quick-stats>
- [tig](https://github.com/jonas/tig) is a terminal interface for viewing Git history and changes
- [grv](https://github.com/rgburke/grv) is a terminal repository viewer
- [lazygit](https://github.com/jesseduffield/lazygit) is a simple terminal UI for git commands
- A collection of [.gitignore](https://github.com/github/gitignore) templates
- Game to learn git: [ohmygit](https://ohmygit.org/)

## Setup

### Basics

Set global user name and email (remove --global flag for specific repo only):

``` sh
git config --global user.name "0xfab1"
git config --global user.email "f@bi.an"
```

View current config: ```git config --global --list```

### Setup SSH login

Create a new key with a passphrase; do not overwrite an existing key. These agent commands are for Bash on Unix/Git Bash, not native PowerShell's Windows `ssh-agent` service. Reuse an existing agent where available rather than starting one for each command.

``` sh
ssh-keygen -t ed25519
# Start an agent for this shell if needed, then add the private key
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519
ssh-add -l
```

Copy only the **public** key to [GitHub](https://github.com/settings/ssh/new). Never upload or share `id_ed25519`.

``` sh
cat ~/.ssh/id_ed25519.pub
```

Test the connection to GitHub, verifying any host-key prompt against GitHub's published SSH fingerprints. A successful authentication message is expected; GitHub provides no shell, so this test normally exits with status 1 even on success.

``` sh
ssh -T git@github.com
```

Test cloning, committing and pushing only on a repository you own or are allowed to modify. The following is an example test repository, not a command to run against an arbitrary project:

``` sh
git clone git@github.com:FullByte/git-test.git
cd git-test/
nano script.sh
chmod u+x script.sh
git add script.sh
git update-index --chmod=+x script.sh
git commit -m "adding script"
git push
```

## Commands

- Get unique authors from the current history (PowerShell): ```git log --format='%aN <%aE>' | Sort-Object -Unique```
- Download a specific branch: ```git clone --branch master --single-branch https://github.com/microsoft/project-nodejs-express-webapp/```. Replace `master` with an existing branch; old examples using a Dependabot branch may no longer resolve.

List tracked files recursively by their last commit's Unix timestamp, newest first (Bash). NUL-delimited input and quoting preserve spaces in filenames; the final display is line-based, so filenames containing newlines are not rendered unambiguously.

``` bash
set -o pipefail
git ls-tree -r -z --name-only HEAD -- foldername/ |
while IFS= read -r -d '' filename; do
    timestamp=$(git log -1 --format=%ct -- "$filename") || exit 1
    printf '%s %s\n' "$timestamp" "$filename"
done | sort -k1,1nr
```

Clean up only after backing up anything you may need to recover. Normal `git gc` is usually sufficient; unreachable objects can include discarded commits that are still useful for recovery.

- Delete all the objects w/o references: ```git prune --progress``` add ```--dry-run``` for a test
- Aggressively collect garbage: ```git gc --aggressive```

Do not run standalone `git prune` concurrently with other Git operations. `--aggressive` is expensive and is not routine maintenance.

## Remove Tags

Tag deletion can break release references. Coordinate published-tag removal with collaborators and replace `TAG_NAME` with the intended tag (Bash):

``` sh
git fetch origin
git tag
tag="TAG_NAME"
git tag -d "$tag"
git push origin --delete "refs/tags/$tag"
```

## Remove git history

This **destructively replaces the history of `main`** with its current committed snapshot; it does not erase other branches, tags, forks, caches or old clones. Do not use it to revoke leaked credentials: rotate those first.

Use only with a verified backup, a clean working tree and explicit agreement from collaborators. Confirm that `origin` is the intended repository and that `latest_branch` does not already exist. Branch protections may correctly reject the push. The explicit lease rejects a remote change made since the fetch (Bash):

``` bash
set -e
git switch main
git fetch origin main
expected_main=$(git rev-parse FETCH_HEAD)
git checkout --orphan latest_branch main
git commit -m "fresh start"
git branch -D main
git branch -m main
git push --force-with-lease="refs/heads/main:$expected_main" origin main
```

For other clones, a fresh clone is usually the simplest option; preserve local work first. Do not merge the old history back into the rewritten branch.

The alternative below discards tracked local changes and local `main` commits. Back up unpublished work before using it; it does not generally remove untracked files:

``` sh
git fetch origin
git switch main
git reset --hard origin/main
```

## Rename master to main

Rename the branch, not the repository. Check that local `main` does not already exist, then publish the new name:

``` sh
git branch -m master main
git checkout main
git push -u origin main
```

Update the hosting service's default branch, branch protections, CI references and open PR targets before deleting the old remote branch. Coordinate the change with collaborators:

``` sh
git push origin --delete master
```

Collaborators who still have a local `master` branch can update its name and upstream (preserve local changes and check for an existing `main` first):

``` sh
git checkout master
git branch -m master main
git fetch origin
git branch -u origin/main
```

## .gitignore

Git can ignore an untracked `.gitignore` with `.gitignore` in `.gitignore`.

Initialize a new repository and add a `.gitignore` containing `.gitignore` to instruct Git to ignore the file itself. Ignore rules affect untracked files, not files already tracked. Example in a disposable directory:

``` sh
git init -b main .
echo ".gitignore" > .gitignore
git status
```

Result:

``` txt
On branch main
No commits yet
nothing to commit (create/copy files and use "git add" to track)
```

A list of gitignore files based on programming language is [available here](https://github.com/github/gitignore).

## Pretend to be busy

This is a synthetic-history joke for a disposable repository, not evidence of real work. Do not run it inside a real project or publish generated activity as genuine contributions. GitHub's contribution rules also determine whether commits appear on a profile.

Create a new empty test repository (the original example cloned <https://github.com/FullByte/git-test>; use such a remote only if it is yours and empty):

``` sh
git init -b main activity-demo
cd activity-demo
git config user.email "f@bi.an"
git config user.name "Busy Bee"
```

Configure identity locally, not globally. Save the following as `script.sh` in that empty repository:

``` sh
nano script.sh
chmod u+x script.sh
./script.sh
```

This generates 12 commits on each of the first 28 days of every month from 2018 through 2022: 20,160 commits. Adjust the years only for your local experiment.

``` bash
#!/usr/bin/env bash
set -euo pipefail

for Y in {2018..2022}
do
    mkdir "$Y"
    cd "$Y"
    for M in {01..12}
    do
        mkdir "$M"
        cd "$M"
        for D in {01..28}
        do
            mkdir "$D"
            cd "$D"
            for i in {01..12}
            do
                echo "$i on $M/$D/$Y" > commit.md
                git add commit.md
                GIT_COMMITTER_DATE="$Y-$M-${D}T12:$i:00+00:00" \
                GIT_AUTHOR_DATE="$Y-$M-${D}T12:$i:00+00:00" \
                git commit -m "$i on $M $D $Y"
            done
            cd ../
        done
        cd ../
    done
    cd ../
done
```

Dates are scoped to each commit command and minutes stay valid for `01` through `12`. Publishing is deliberately not automatic.

To remove the generated directories from the current snapshot only:

``` sh
git rm -r -- 2018 2019 2020 2021 2022
git commit -m "cleanup"
```

This adds a cleanup commit; it does not remove earlier commits or their contribution dates.
