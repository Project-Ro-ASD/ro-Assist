# ro-Assist

**Welcome: the Ro-ASD first-login tour.**

---

## Overview

**ro-Assist** (shown to users as *Welcome*, *Hoş Geldiniz* in Turkish) is a
short, guided tour that opens on the first KDE Plasma login of a Ro-ASD
installation. It introduces the desktop and the apps that come with the
system:

| Page | What it shows |
| :--- | :--- |
| KDE Plasma | The panel and the application launcher. |
| Search and switch | KRunner (Alt + Space) and Overview (Meta + W). |
| Software Store | Finding a game by category and its preview. |
| Hardware Center | The live overview and the power profile. |
| Gallery | Photos by month and a live photo. |
| Music | Albums, songs and Now Playing. |
| Everyday tasks | Files, Screenshot and Printers. |

Each page plays a short scene made from real screenshots of the app, with an
animated pointer, a click ring and a slow zoom. When animations are turned
off in Plasma, the scene shows its final frame instead. App pages have a
button that opens the app, or shows it in the Software Store when it is not
installed.

ro-Assist does no system work: it does not update packages, install drivers
or change settings. The maintenance center of the 0.2 series was removed;
updates live in the Software Store and printers in System Settings.

The interface is available in the same languages as the Ro-ASD installer:
Turkish, English, Spanish, German, French, Brazilian Portuguese, Italian,
Russian, Simplified Chinese, Japanese, Arabic and Persian (right-to-left).

---

## Command-Line Quick Reference

| Command | Description |
| :--- | :--- |
| `ro-assist` | Opens the tour. |
| `ro-assist --autostart` | Opens the tour only if it has not been seen yet (used by the login autostart entry). |
| `ro-assist --reset-welcome` | Shows the tour again on the next login. |
| `ro-assist --language <code>` | Uses another interface language, for example `tr`, `pt_BR` or `ar`. |
| `ro-assist --page <n>` | Opens the tour at page *n* (0 = welcome, 8 = finish). |
| `ro-assist --smoke-test` | Walks through every page, checks every scene frame and exits. |
| `ro-assist --screenshot <file>` | Saves a window screenshot after `--screenshot-delay` ms and exits (QA). |

---

## Documentation

- 📦 **[Installation & System Integration](docs/INSTALL.md)**
- 🛠️ **[Build & Testing Guide](docs/BUILD.md)**
- 🏗️ **[Architecture](docs/ARCHITECTURE.md)**
- ⚙️ **[Configuration Reference](docs/CONFIGURATION.md)**
- 🇹🇷 **[Türkçe README](docs/README.tr.md)**
- 🤝 **[Contributing Guidelines](CONTRIBUTING.md)**
- 🔒 **[Security Policy](SECURITY.md)**

---

## License

ro-Assist is open-source software licensed under the **GNU General Public
License v3.0 or later** (GPL-3.0-or-later). See [LICENSE](LICENSE) for details.
