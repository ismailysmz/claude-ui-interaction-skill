# Claude Code UI Interaction

A Claude Code skill and native macOS app for clicking visible desktop controls. Quartz posts the click. Claude Code uses its available computer-use tools to observe the screen and verify the result.

## Install the Claude Code skill

1. Clone this repository and enter its directory.
2. On macOS with the Xcode Command Line Tools installed, run `sh install.sh`.
3. Enable macOS Accessibility access for the terminal that runs Claude Code, then start a new Claude Code session and invoke `/ui-interaction` with your task.

The skill can proceed on a matching, supported permission prompt when you already authorized the requested access. Bot verification, additional access, and account-holder-only controls require user interaction.

## Build and open the app

```sh
sh build-app.sh
open "build/UI Interaction.app"
```

The app walks through the Claude Code setup. Its coordinate form can check Accessibility permission or schedule one left click with a three-second countdown. Coordinates are global Quartz points. Enable Accessibility for the app before using its click control.

nexsusllm.com sitesinin bünyesinde yapılmıştır
