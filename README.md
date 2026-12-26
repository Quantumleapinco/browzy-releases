# Browzy

A fast web browser for Windows. This repository holds releases only.

## Install
Run in PowerShell:

```powershell
irm https://raw.githubusercontent.com/Quantumleapinco/browzy-releases/main/install.ps1 | iex
```

Or download `BrowzySetup.exe` from the [latest release](https://github.com/Quantumleapinco/browzy-releases/releases/latest) and run it.
The program is not code signed, so Windows may show a warning: "More info", then "Run anyway".

Installs for the current user only. Remove it from Windows Settings, "Installed apps".
Needs the Microsoft Edge WebView2 Runtime, which Windows 11 includes.

## Portable
`Browzy-portable.zip` from the latest release runs from any folder and keeps its data beside it.
It does not update itself.

## What goes out to the network
Besides the sites you visit: filter lists (EasyList, EasyPrivacy, Fanboy, EasyList Hebrew,
URLhaus), the update check (GitHub), and, when the feature is used, translation, the video
component (GitHub), currency rates and the leaked-password check. On YouTube the video's id is
sent to returnyoutubedislikeapi.com to show dislikes; it can be turned off in the menu. Search
suggestions are off unless turned on. The engine, Microsoft Edge WebView2, follows Windows'
diagnostic settings. Browzy itself collects nothing.

## התקנה
מריצים ב-PowerShell את הפקודה למעלה, או מורידים את `BrowzySetup.exe` מהגרסה האחרונה.
