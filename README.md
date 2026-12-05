# wiki-plugin-skin-screen

> Screen page + data page + theme page = the screen.

A proof, 5 December 2026. `client/skin.html` is the **screen engine**: one self-contained file that draws a federated wiki page as a phone screen. It is not on npm and not yet installed as a skin. It runs from a site's assets folder:

    http://alice.localhost:4242/assets/screen/index.html#/timebank-app-home

## The three pages

- **Screen page**: any wiki page with two `code` items. The one that begins `SCREEN` is the manifest. The one that begins `<` is the layout.
- **Data page**: the ledger named on the `DATA` line. The engine reads it and its period pages the way wiki-plugin-timebank does.
- **Theme page**: the page named on the `THEME` line. Its `code` items are the css, applied inside a shadow root.

## Manifest lines

    SCREEN
    TITLE Say thank you
    DATA [[Alice's Ledger]]
    THEME [[Timebank App Theme]]
    ACTION thank
    CODE https://github.com/Hitchhikers-Guide-to-the-Galaxy/wiki-plugin-skin-screen@<commit>

`ACTION` declares each action the layout may ask for. `CODE` names the code the page was written for: this repo and a commit, which may be shortened to seven or more characters. The engine compares the line with its own identity and holds every action when they differ. It never fetches code.

## Installing a copy

    scripts/deploy.sh <site-folder>

copies the engine to `<site-folder>/assets/screen/index.html` with the commit it was built from stamped in, and prints the `CODE` line to put on screen pages. A tree with uncommitted changes is stamped `<commit>-dirty`, which matches no `CODE` line, so that copy draws screens but holds their actions.

## Layout

Plain markup, copied through an allow-list of tags and attributes. Script, style, images, links and inline handlers are dropped.

- `{{owner.name}}`, `{{balance.net}}`, `{{site}}` and the like: text slots
- `<template data-each="recent">`: repeat for each ledger line (`what`, `who`, `direction`, `date`, `amount`, `sign`)
- `data-widget="choice" data-field="who" data-from="people"`: the engine's chips
- `data-widget="stepper" data-field="minutes" data-step="15"`: the engine's stepper
- `<input data-field="what">`, `<input type="date" data-field="when">`: fields
- `data-open="Page Title"`: go to another screen page
- `data-action="thank"`: ask for a named action

## What the engine keeps

The widgets, the actions and the read-back sheet are the engine's own. The read-back is drawn outside the shadow root, so a theme cannot restyle it. `thank` reads back the page and ledger line it would write and stops there. Nothing in this proof writes.
