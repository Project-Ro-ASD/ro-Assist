// SPDX-License-Identifier: GPL-3.0-or-later
pragma Singleton

import QtQuick
import org.kde.kirigami as Kirigami

// Ro-Theme ölçüleri (core/tokens) ve sistemin renk şeması (RoLight/RoDark).
// Renkler Kirigami.Theme'den gelir; böylece açık/koyu geçişi kendiliğinden izlenir.
QtObject {
    readonly property color background: Kirigami.Theme.backgroundColor
    readonly property color view: Kirigami.Theme.alternateBackgroundColor
    readonly property color text: Kirigami.Theme.textColor
    readonly property color subText: Kirigami.Theme.disabledTextColor
    readonly property color accent: Kirigami.Theme.highlightColor
    // Kart: zemin + metin × %7 (Ro-Theme-Docs, kartta kenarlık ve gölge yok)
    readonly property color card: mix(background, text, 0.07)
    readonly property color groove: mix(background, text, 0.2)
    readonly property bool dark: Kirigami.ColorUtils.brightnessForColor(background) === Kirigami.ColorUtils.Dark

    readonly property int radiusXs: 4
    readonly property int radiusSm: 8
    readonly property int radiusMd: 12
    readonly property int radiusLg: 18
    readonly property int space1: 4
    readonly property int space2: 8
    readonly property int space3: 12
    readonly property int space4: 16
    readonly property int space5: 24

    // Yazı kalınlığı font.styleName ile verilir ("SemiBold", "Medium"): Plasma stili sistem
    // yazı tipini "Regular" biçim adıyla verdiği için font.weight yok sayılır. Ro her yerde Inter.

    // Hareketi azalt: Plasma'da animasyon hızı sıfırsa longDuration 0 olur.
    readonly property bool reduceMotion: Kirigami.Units.longDuration === 0

    function mix(a, b, t) {
        return Qt.rgba(a.r + (b.r - a.r) * t, a.g + (b.g - a.g) * t, a.b + (b.b - a.b) * t, 1)
    }
}
