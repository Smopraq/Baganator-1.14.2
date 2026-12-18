# Baganator for the 1.14.2 client

![Baganator with the Clean skin](.github/clean.png)

A port of **Baganator** with **Syndicator** built in, for the World of Warcraft Classic Era **1.14.2** client. It is used with JimsProxy to play on a 1.12.1 server.

Baganator gives you combined bag and bank views, sorting and item search. Syndicator tracks items across your characters and adds item counts to tooltips. In this port both are one addon: Syndicator lives in the `Syndicator` subfolder and needs no separate install.

## Features

- Bag and bank views, either as one combined grid or split into categories, with sorting and item search.
- Saved searches, a New items highlight and a Recent category.
- Lockpicking support and a red tint on items your character can't use.
- Items that don't fit the open vendor or auction house are faded out.
- 10 skins, picked from a preview grid, plus Normal, Compact and Grid layouts and several item border styles.
- All options in one panel with four tabs: Look, Categories, Bags and Advanced.

## What the port changes

- Fills in the APIs the 1.14.2 client lacks (Classic Era got them in 1.14.4), such as `C_Container`, `Enum.BagIndex` and the `PLAYER_INTERACTION_MANAGER` events, in `Compatibility/Era1142.lua`, which loads first. The filled-in APIs are kept in Baganator's own table and are not written into the client's global tables, so other addons that check for them are not affected.
- Merges Syndicator into Baganator as one addon. Its saved variables (`SYNDICATOR_CONFIG`, `SYNDICATOR_DATA`, `SYNDICATOR_SUMMARIES`) are declared in `Baganator.toc`.
- Moves all Baganator and Syndicator options into one panel: Interface Options → AddOns → Baganator. `/bgr` and the options button on the bag window open it.

## Install

1. Download the zip from [Releases](https://github.com/Smopraq/Baganator-1.14.2/releases/latest) and copy the `Baganator` folder into `World of Warcraft\_classic_era_\Interface\AddOns\`.
2. Disable any other bag addon (for example Bagnon) and any separate Syndicator install.
3. Start the game.

## Credits

- **plusmouse**, the original author of [Baganator](https://github.com/Baganator/Baganator) and [Syndicator](https://github.com/Baganator/Syndicator). All the original code is theirs.
- **Smopraq**, the 1.14.2 port.

## License

MIT, as in the original addons. See [LICENSE](LICENSE) and [Syndicator/LICENSE](Syndicator/LICENSE).
