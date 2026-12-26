# Claude Code UI Interaction

A Claude Code skill and native macOS helper for clicking a visible desktop control. Claude Code needs a supported way to observe the desktop. The helper posts a click at a point using Quartz.

## Install

Clone this repository, enter its directory, and run `sh install.sh` on macOS with the Xcode Command Line Tools installed. Restart Claude Code if needed, then invoke `/ui-interaction` with the task you want it to perform.

The helper needs macOS Accessibility permission for the invoking terminal. It can check that permission with `~/.claude/skills/ui-interaction/ui-click --check`. Service or tool restrictions still apply. Interactive sign-in and consent steps reserved for the account holder are handed back to the user.
