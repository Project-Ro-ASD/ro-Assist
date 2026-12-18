# Architecture

**ro-Assist** is a small C++17 / Qt Quick application. The interface is QML;
C++ only starts the engine and offers a few desktop actions.

```text
┌───────────────────────────────────────────────────────────┐
│ QML (module org.roasd.RoAssist)                            │
│ Main · WelcomePage · FeaturePage · DonePage                │
│ ScenePlayer · ArcProgress · Theme · TourData               │
└───────────────────────────┬───────────────────────────────┘
                            │ TourBackend (QML singleton)
┌───────────────────────────▼───────────────────────────────┐
│ C++                                                        │
│ isInstalled · launch · showInStore · openUrl · completed   │
└───────────────────────────┬───────────────────────────────┘
                            │
┌───────────────────────────▼───────────────────────────────┐
│ Desktop                                                    │
│ .desktop files · kioclient exec · Software Store D-Bus     │
│ (org.projectro.RoStore.Navigation1) · default browser      │
└───────────────────────────────────────────────────────────┘
```

## Source layout

| Path | Responsibility |
| :--- | :--- |
| `src/main.cpp` | Command line, translation loading, layout direction, QML engine. |
| `src/tourbackend.cpp` | Opens apps by desktop id, shows a package in the Software Store, opens https links, stores the "tour seen" flag. |
| `qml/Main.qml` | Window, page stack, footer (Back, arc progress, Skip, Next/Finish) and the `--smoke-test` walk. |
| `qml/TourData.qml` | Page texts and scene data: frame count, pointer start, steps and zoom target. |
| `qml/ScenePlayer.qml` | Plays a scene: pointer, click ring, 200 ms cross-fade, slow zoom, key caps, pause. |
| `qml/Theme.qml` | Ro-Theme sizes; colours follow the system colour scheme through Kirigami. |
| `resources/tour/` | Scene frames, `<scene>-<light|dark>-NN.webp`, 1280 px wide. |
| `translations/` | Qt Linguist files for the 12 installer languages; English is the source language. |

## Scenes

A scene is a list of real screenshots of an app plus a timeline. The frames
were taken on a Ro-ASD test install in QEMU at 200 % scale; app pages show
only the app window (the panel is cropped). The colour scheme picks the light
or dark set. Each step of a scene either moves the pointer to a point and
clicks, shows key caps, or advances on its own. The last frame zooms to 1.14×
around the scene's target, then the scene starts again.

Scenes stop on hidden pages and when the user presses pause. When animations
are turned off in Plasma (`Kirigami.Units.longDuration` is 0) only the final
frame is shown.

QML is compiled to byte code only (`--only-bytecode`), so the binary does not
depend on Qt's private ABI.

## Desktop actions

ro-Assist runs no privileged commands. Apps are started with
`kioclient exec <desktop file>` (or `gtk-launch` outside KDE). A missing app
is opened in the Software Store over its navigation D-Bus interface; the
store itself asks before installing anything. Links are opened only when they
use https.
