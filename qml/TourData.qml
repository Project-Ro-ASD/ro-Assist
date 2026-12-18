// SPDX-License-Identifier: GPL-3.0-or-later
pragma Singleton

import QtQuick

// Tur sayfaları ve sahneleri. Sahne kareleri Ro-ASD test diskinde (QEMU, %200 ölçek)
// çekilmiş gerçek ekranlardır; senaryo: docs/tour-scenes.md.
// Koordinatlar karenin oranıdır (0–1). steps[n], n. kareden n+1. kareye geçişi anlatır:
//   to: imleç bu noktaya gider ve tıklar · keys: tuş göstergesi · hold: bekleme (ms)
//   cursor: otomatik geçişte imleç görünür kalsın mı
QtObject {
    // Uygulama adları sistem diline göre işlevsel addır (repo adı değil).
    readonly property var apps: [
        { key: "store", name: qsTr("Software Store"), icon: "ro-store" },
        { key: "control", name: qsTr("Hardware Center"), icon: "io.github.projectroasd.rocontrol" },
        { key: "gallery", name: qsTr("Gallery"), icon: "ro-gallery" },
        { key: "music", name: qsTr("Music"), icon: "org.roasd.RoMusic" },
        { key: "files", name: qsTr("Files"), icon: "org.kde.dolphin" },
        { key: "shot", name: qsTr("Screenshot"), icon: "org.ro_asd.ro_screenshot" },
        { key: "printers", name: qsTr("Printers"), icon: "preferences-devices-printer" }
    ]

    readonly property var pages: [
        {
            key: "desktop",
            eyebrow: qsTr("Desktop"), title: qsTr("KDE Plasma"), icon: "",
            lead: qsTr("Ro-ASD comes with the KDE Plasma desktop."),
            text: qsTr("The panel at the bottom of the screen is where everything starts: the launcher on the left opens every app, open windows sit in the middle, and sound, network and notifications live in the tray on the right."),
            scene: {
                frames: 2, crop: false,
                alts: [qsTr("Ro desktop with the panel at the bottom"), qsTr("Launcher open, Favorites")],
                start: [0.55, 0.45],
                steps: [{ to: [0.031, 0.954], hold: 700 }],
                zoom: [0.2, 0.45]
            }
        },
        {
            key: "search",
            eyebrow: qsTr("Desktop"), title: qsTr("Search and switch"), icon: "",
            lead: qsTr("Work without leaving the keyboard."),
            text: qsTr("Alt + Space opens search, Meta + W shows all windows, Alt + Tab switches between them. Meta is the key with the Windows logo."),
            scene: {
                frames: 5, crop: true,
                alts: [qsTr("Two windows on the desktop"), qsTr("KRunner with m typed"), qsTr("KRunner with mu typed"),
                       qsTr("KRunner, first result Music"), qsTr("Overview: windows and desktops")],
                start: [0.5, 0.5],
                steps: [{ keys: ["Alt", "space"] }, { hold: 350 }, { hold: 1600 }, { keys: ["Meta", "W"] }],
                zoom: null
            }
        },
        {
            key: "store",
            eyebrow: qsTr("App"), title: qsTr("Software Store"), icon: "ro-store",
            desktopId: "org.projectro.RoStore", action: qsTr("Open Software Store"),
            lead: qsTr("Find, install and update apps in one place."),
            text: qsTr("You choose apps like your web browser and office suite. System and app updates and Flatpak apps are in the same place."),
            scene: {
                frames: 3, crop: true,
                alts: [qsTr("Software Store home"), qsTr("Explore, Games category"), qsTr("SuperTuxKart preview with Install")],
                start: [0.6, 0.8],
                steps: [{ to: [0.053, 0.499] }, { to: [0.34, 0.7] }],
                zoom: [0.675, 0.348]
            }
        },
        {
            key: "control",
            eyebrow: qsTr("App"), title: qsTr("Hardware Center"), icon: "io.github.projectroasd.rocontrol",
            desktopId: "io.github.projectroasd.rocontrol", action: qsTr("Open Hardware Center"),
            lead: qsTr("See what is inside your computer."),
            text: qsTr("Watch the temperature and load of your processor, graphics card and disks live; install the recommended graphics driver and pick a power profile that fits your work."),
            scene: {
                frames: 3, crop: true,
                alts: [qsTr("Hardware Center overview"), qsTr("Power page, Balanced selected"), qsTr("Power page, Performance selected")],
                start: [0.55, 0.3],
                steps: [{ to: [0.05, 0.597] }, { to: [0.398, 0.448] }],
                zoom: [0.398, 0.452]
            }
        },
        {
            key: "gallery",
            eyebrow: qsTr("App"), title: qsTr("Gallery"), icon: "ro-gallery",
            desktopId: "ro-gallery", action: qsTr("Open Gallery"),
            lead: qsTr("Your photos and videos in one place."),
            text: qsTr("Gallery arranges the photos and videos in the folders you choose by the date they were taken, and recognises live photos and 360° content. Your files stay on your computer."),
            scene: {
                frames: 5, crop: true,
                alts: [qsTr("Gallery by month"), qsTr("Live photo in the viewer"), qsTr("Live photo playing"),
                       qsTr("Live photo playing"), qsTr("Live photo playing")],
                start: [0.55, 0.55],
                steps: [{ to: [0.077, 0.507] }, { to: [0.916, 0.103], hold: 300 },
                        { hold: 450, cursor: true }, { hold: 450, cursor: true }],
                zoom: [0.5, 0.452]
            }
        },
        {
            key: "music",
            eyebrow: qsTr("App"), title: qsTr("Music"), icon: "org.roasd.RoMusic",
            desktopId: "org.roasd.RoMusic", packageId: "ro-music",
            action: qsTr("Open Music"), actionMissing: qsTr("Show in Software Store"),
            lead: qsTr("Your music library builds itself."),
            text: qsTr("Music plays the songs on your computer and builds a library by album, artist and genre from your folders. It has gapless playback and a 10-band equalizer."),
            scene: {
                frames: 3, crop: true,
                alts: [qsTr("Music, Albums"), qsTr("Music, Songs"), qsTr("Now Playing")],
                start: [0.5, 0.75],
                steps: [{ to: [0.234, 0.165] }, { to: [0.936, 0.296] }],
                zoom: [0.69, 0.538]
            }
        },
        {
            key: "tools",
            eyebrow: qsTr("Apps"), title: qsTr("Everyday tasks"), icon: "",
            lead: qsTr("Files, Screenshot and Printers are ready."),
            text: qsTr("Your documents and drives are in Files; the Print Screen key opens Screenshot; Printers adds USB and network printers."),
            scene: {
                frames: 5, crop: true,
                alts: [qsTr("Files, Documents folder"), qsTr("Context menu: Cut, Copy, Rename, Move to Trash"),
                       qsTr("Screenshot region selection"), qsTr("Region selected, toolbar"), qsTr("System Settings, Printers")],
                start: [0.6, 0.85],
                steps: [{ to: [0.285, 0.559] }, { keys: ["Print"] }, { hold: 900, cursor: false }, { hold: 1200 }],
                zoom: [0.753, 0.079]
            }
        }
    ]

    readonly property string websiteUrl: "https://www.ro-asd.org"
    readonly property string sourceUrl: "https://github.com/Project-Ro-ASD"

    function frameSource(key, dark, n) {
        return "qrc:/tour/" + key + "-" + (dark ? "dark" : "light") + "-" + (n < 9 ? "0" : "") + (n + 1) + ".webp"
    }
}
