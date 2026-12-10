---
date: 2023-12-22
modified: 2026-12-10
description: Manage Node.js versions, update npm and Yarn, and use package and script inspection tools.
tags:
- Tech
- Scripting
---

# Node.js

## Versions

Use [nvm](https://github.com/nvm-sh/nvm) on Linux/macOS or in WSL:

``` sh
nvm install --lts
nvm use --lts
node --version
```

On native Windows, [nvm-windows](https://github.com/coreybutler/nvm-windows) is a separate project with different commands:

``` powershell
nvm install lts
nvm use lts
node --version
```

Historical version-switching example:

``` sh
nvm use 16
node -v
# Example output: v16.9.1
nvm use 14
node -v
# Example output: v14.18.0
```

Node.js 14 and 16 are deprecated/end-of-life. As of December 2026, 26, 24 and 22 are LTS branches; see the [official release list](https://nodejs.org/en/about/previous-releases) for their current status.

## Install and Update

Alternatively, use [Chocolatey](https://chocolatey.org/) to install the Node.js LTS package on Windows. Node.js includes npm; installing `yarn` globally this way installs [Yarn Classic](https://classic.yarnpkg.com/en/):

``` ps1
choco install nodejs-lts -y
npm install --global yarn
```

Update that Chocolatey installation and the global npm/Yarn Classic packages:

``` ps1
choco upgrade nodejs-lts -y
npm install --global npm@latest
npm install --global yarn@latest
```

The npm version must support the selected Node.js runtime. Clearing the cache is not a normal update step; `npm cache verify` checks its integrity. `npm audit fix` instead changes a project's dependencies to address reported vulnerabilities.

For a project already using modern Yarn, `yarn set version stable` updates that project's Yarn release, not the globally installed Yarn Classic package.

## npm Tools

### Scripts

`npm run` lists the scripts in the current project's `package.json` without installing another tool:

``` sh
npm run
```

[list-scripts](https://www.npmjs.com/package/list-scripts) and [npm-list-scripts](https://www.npmjs.com/package/npm-list-scripts) provide alternative script listings:

``` sh
npm i -g list-scripts npm-list-scripts
```

### Package Updates

[npm-check-updates](https://www.npmjs.com/package/npm-check-updates) supplies the `ncu` command. Run it in the project directory to inspect newer versions:

``` sh
npm i -g npm-check-updates
ncu
```

`ncu -u` changes version ranges in `package.json`; follow it with `npm install` to update installed packages and the lockfile. `npm update` instead works within the existing declared ranges.

### Internet Speed

[speed-test](https://www.npmjs.com/package/speed-test) measures connection speed. [Loop](https://github.com/Miserlou/Loop) is a separate Unix/Rust tool, not an npm package. With both installed, repeat the test in Bash:

``` sh
loop --every 5s -- 'date +"%T"; speed-test -b -v'
```

### Script Dependencies

Use [npm-scripts-tree](https://www.npmjs.com/package/npm-scripts-tree) to understand the dependencies between scripts calling other scripts.

``` sh
npm i -g npm-scripts-tree
```

### Remove node_modules Directories

[npkill](https://github.com/voidcosmos/npkill) lists `node_modules` directories below the current directory and shows their disk usage. Select directories interactively for deletion:

``` sh
npm i -g npkill
npkill
```
