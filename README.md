# Baganator for the 1.14.2 client

A port of **Baganator 241** with **Syndicator 21** built in, for the World of Warcraft Classic Era **1.14.2** client (build 42597, interface 11402). It is used with JimsProxy to play on a 1.12.1 server.

Baganator gives you combined bag and bank views, sorting and item search. Syndicator tracks items across your characters and adds item counts to tooltips. In this port both are one addon: Syndicator lives in the `Syndicator` subfolder and needs no separate install.

## What the port changes

- Fills in the APIs the 1.14.2 client lacks (Classic Era got them in 1.14.4), such as `C_Container`, `Enum.BagIndex` and the `PLAYER_INTERACTION_MANAGER` events, in `Compatibility/Era1142.lua`, which loads first. The filled-in APIs are kept in Baganator's own table and are not written into the client's global tables, so other addons that check for them are not affected.
- Merges Syndicator into Baganator as one addon. Its saved variables (`SYNDICATOR_CONFIG`, `SYNDICATOR_DATA`, `SYNDICATOR_SUMMARIES`) are declared in `Baganator.toc`.
- Moves all Baganator and Syndicator options into one panel: Interface Options → AddOns → Baganator. `/bgr` and the options button on the bag window open it.

## Install

1. Copy the `Baganator` folder into `World of Warcraft\_classic_era_\Interface\AddOns\`.
2. Disable any other bag addon (for example Bagnon) and any separate Syndicator install.
3. Start the game.

## Credits

- **plusmouse**, the original author of [Baganator](https://github.com/Baganator/Baganator) and [Syndicator](https://github.com/Baganator/Syndicator). All the original code is theirs.
- **Smopraq**, the 1.14.2 port.

## License

MIT, as in the original addons. See [LICENSE](LICENSE) and [Syndicator/LICENSE](Syndicator/LICENSE) (Copyright (c) 2023-2024 plusmouse).
