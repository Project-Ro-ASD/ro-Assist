# Configuration Reference

ro-Assist uses Qt's INI `QSettings` backend with organization
`Project-Ro-ASD` and application name `ro-assist`. On Fedora, its user-scope
settings are normally stored at:

```text
~/.config/Project-Ro-ASD/ro-assist.conf
```

## Stored Preferences

| Key | Type | Default | Meaning |
| :--- | :--- | :--- | :--- |
| `welcome/completed` | bool | `false` | The tour has been seen (finished, skipped or closed). |
| `autostart/welcomeShown` | bool | legacy fallback | Read only as a compatibility fallback for 0.2.x installations. |

Keys written by the 0.2 maintenance center (`telemetry/*`,
`printer/supportPreference`) are no longer read.

## Showing the Tour Again

```bash
ro-assist --reset-welcome
```

## Language

ro-Assist follows the system locale. It ships Qt translations for Turkish,
English, Spanish, German, French, Brazilian Portuguese, Italian, Russian,
Simplified Chinese, Japanese, Arabic and Persian; any other locale uses
English. Arabic and Persian use a right-to-left layout. For testing, the
language can be set with `ro-assist --language <code>`.

Screen descriptions of the scene frames (for screen readers) are translated
to Turkish only; other languages read them in English.
