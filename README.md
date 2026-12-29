<div align="center">

# 0ld3r/tap

**Mac apps by [0ld3r](https://github.com/0ld3r), installed with [Homebrew](https://brew.sh).**

[Apps](#apps) · [Install](#install) · [Update](#update) · [Uninstall](#uninstall) · [Help](#help)

</div>

## Apps

<table>
<tr>
<td width="96" align="center"><a href="https://github.com/0ld3r/BackgroundCheck"><img src="icons/backgroundcheck.png" width="72" alt="BackgroundCheck icon"></a></td>
<td><b><a href="https://github.com/0ld3r/BackgroundCheck">BackgroundCheck</a></b><br>Tells you when something starts running by itself, a browser gets a new extension or a security setting changes.<br><code>backgroundcheck</code> · macOS 13 or later · Apple silicon and Intel</td>
</tr>
</table>

## Install

```sh
brew install --cask 0ld3r/tap/backgroundcheck
```

The app goes to your Applications folder. Every app here is signed with a Developer ID and notarized by Apple, and Homebrew checks the download against the checksum in this repository.

## Update

```sh
brew update
brew upgrade --cask 0ld3r/tap/backgroundcheck
```

## Uninstall

```sh
brew uninstall --cask backgroundcheck
```

To remove the app's settings and history too:

```sh
brew uninstall --zap --cask backgroundcheck
```

If you don't use any other app from here, remove the tap as well:

```sh
brew untap 0ld3r/tap
```

## Help

Something wrong with an app? Open an issue in its own repository, for example [BackgroundCheck](https://github.com/0ld3r/BackgroundCheck/issues). If the installation itself fails, [open one here](https://github.com/0ld3r/homebrew-tap/issues).
