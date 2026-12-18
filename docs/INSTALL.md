# Installation & System Integration

This guide covers installing **ro-Assist** on Ro-ASD (Fedora 44, KDE Plasma).

---

## 1. Install an RPM

```bash
sudo dnf install -y ./ro-assist-<version>-<release>.<arch>.rpm
```

The package targets `x86_64` and `aarch64`. It needs Qt 6 Quick, Kirigami,
the Qt image formats plugin (for the WebP scene frames) and, in a KDE session,
`kioclient` from `kde-cli-tools` to open apps.

## 2. Installed Files

| Component | Path | Purpose |
| :--- | :--- | :--- |
| Launcher | `/usr/bin/ro-assist` | Skips autostart for the setup-wizard user, then starts the application. |
| Application | `/usr/libexec/ro-assist/ro-assist` | Qt Quick binary; scenes and translations are built in. |
| Desktop entry | `/usr/share/applications/ro-assist.desktop` | Application launcher entry (*Welcome*). |
| Autostart entry | `/etc/xdg/autostart/ro-assist-autostart.desktop` | First KDE login launch. |
| AppStream metadata | `/usr/share/metainfo/io.github.project_ro_asd.ro_assist.metainfo.xml` | Software Store metadata. |
| Icon | `/usr/share/icons/hicolor/scalable/apps/ro-assist.svg` | Application icon. |

## 3. First-Login Behavior

KDE runs `ro-assist --autostart` after the panel is available. The tour opens
only when `welcome/completed` is false. Finishing, skipping or closing the
tour sets it, so later logins do not show it again. The tour can always be
opened from the application launcher.

```bash
ro-assist --reset-welcome   # show it again on the next login
```

## 4. Apps Opened by the Tour

| Page | Desktop id | When missing |
| :--- | :--- | :--- |
| Software Store | `org.projectro.RoStore` | Button hidden |
| Hardware Center | `io.github.projectroasd.rocontrol` | Button hidden |
| Gallery | `ro-gallery` | Button hidden |
| Music | `org.roasd.RoMusic` | Opens `ro-music` in the Software Store |

## 5. Removal

```bash
sudo dnf remove -y ro-assist
```

To reset the stored flag manually, delete
`~/.config/Project-Ro-ASD/ro-assist.conf`.
