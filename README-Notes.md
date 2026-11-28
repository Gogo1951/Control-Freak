# Control Freak // Notes

> Where Control Freak departs from the Gogo1951 add-on Style Guide, kept so no review raises it again.

## Exceptions

### Seat words in our own locale strings

- **Departs from:** GAME NAMES, "Locale files hold only our own words."
- **Instead:** the Tank and Healer words that open an Incapacitated line are Control Freak's own translations rather than the client's role labels.
- **Why:** the client's role labels name a role rather than a person, so as the subject of a chat line they read wrongly in several locales and stay English in others.

### Enable Control Freak under Master Switch

- **Departs from:** OPTIONS PANEL → Main Page Layout, "Features never holds a switch for the whole add-on," and its page order, which has no section above Features.
- **Instead:** Enable Control Freak (All Alerts, `ns.db.profile.enabled`) sits alone under a Master Switch header, full width, just above Features. Features holds three block switches, two to a line, drawn from `ns.FEATURES`: Enable Monitoring, Enable Naughty List and Enable Tanking Tools. Each one silences every feature under it without touching their own switches; each feature's own switch stays on its tab, and the Monitoring and Naughty List pages list theirs under the group's switch. All three hide while Enable Control Freak is off. On WoW Forever, Features holds only Taunts and Interrupts, one plain pair.
- **Why:** the switch silences every alert in one click without unloading the add-on or changing any group's or feature's own switch, so switching it back on restores exactly what was on.

### Group pages in the settings tree

- **Departs from:** OPTIONS PANEL → Panels and Registration, "General (root) → feature panels, each followed by its sub-panels."
- **Instead:** Monitoring and Naughty List each have a page under the root with their feature tabs nested beneath it, and Tanking Tools stays directly under the root.
- **Why:** the tree mirrors the General panel's Features groups, so a player finds each tab under the switch that silences it.

### Send Messages In covers announced lines

- **Departs from:** MESSAGES → Editable Messages, where Send Messages In is the language of the whispers alone.
- **Instead:** every line Control Freak announces to party, raid or instance chat goes out in the Send Messages In language too, with the words from our own locale that it carries, while the player's own prints stay in the client's language. Spell, item, mob and player names stay the client's; class names follow Send Messages In (issue #29). Maintainer's pick, UX Review 2026-11-27.
- **Why:** the setting is the language other players read, and they read the announced lines as much as the whispers.
