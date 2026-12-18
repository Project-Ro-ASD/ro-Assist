// SPDX-License-Identifier: GPL-3.0-or-later
import QtQuick
import QtQuick.Controls as QQC2
import org.roasd.RoAssist

// Bir tur sahnesini oynatır: imleç hedefe gider, tıklama halkası açılır, sonraki kareye
// 200 ms çapraz geçiş yapılır, sonda tıklanan yere yavaşça yakınlaşılır ve döngü baştan
// başlar. Hareketi azalt açıksa yalnız son kare durgun gösterilir.
Rectangle {
    id: root

    required property string sceneKey
    required property var scene
    property bool running: true

    property int frame: 0
    property var cursorPos: scene.start
    property bool cursorShown: false
    property var keys: []
    property bool zoomed: false
    property bool paused: false

    readonly property real aspect: scene.crop ? 1280 / 743 : 1280 / 800
    readonly property bool animate: running && !paused && !Theme.reduceMotion

    radius: Theme.radiusMd
    color: Theme.card
    clip: true

    Accessible.role: Accessible.Animation
    Accessible.name: scene.alts[frame] || ""

    Item {
        id: box
        anchors.centerIn: parent
        height: parent.height - 2 * Theme.space2
        width: Math.min(parent.width - 2 * Theme.space5, height * root.aspect)
        clip: true

        Rectangle {
            anchors.fill: parent
            radius: Theme.radiusSm
            color: Theme.background
        }

        Item {
            id: zoomLayer
            anchors.fill: parent
            layer.enabled: true
            layer.smooth: true

            property real zoom: root.zoomed ? 1.14 : 1
            Behavior on zoom {
                NumberAnimation { duration: root.zoomed ? 2400 : 900; easing.type: Easing.InOutSine }
            }
            transform: Scale {
                origin.x: (root.scene.zoom ? root.scene.zoom[0] : 0.5) * zoomLayer.width
                origin.y: (root.scene.zoom ? root.scene.zoom[1] : 0.5) * zoomLayer.height
                xScale: zoomLayer.zoom
                yScale: zoomLayer.zoom
            }

            Repeater {
                model: root.scene.frames
                delegate: Image {
                    required property int index
                    anchors.fill: parent
                    source: TourData.frameSource(root.sceneKey, Theme.dark, index)
                    fillMode: Image.PreserveAspectFit
                    smooth: true
                    mipmap: true
                    opacity: index === root.frame ? 1 : 0
                    Behavior on opacity { NumberAnimation { duration: 200 } }
                }
            }

            Rectangle {
                id: ripple
                width: 44
                height: 44
                radius: 22
                x: root.cursorPos[0] * zoomLayer.width - width / 2
                y: root.cursorPos[1] * zoomLayer.height - height / 2
                color: "transparent"
                border.width: 2
                border.color: Theme.accent
                opacity: 0
                ParallelAnimation {
                    id: rippleAnim
                    NumberAnimation { target: ripple; property: "scale"; from: 0.4; to: 1.5; duration: 500; easing.type: Easing.OutCubic }
                    NumberAnimation { target: ripple; property: "opacity"; from: 1; to: 0; duration: 500 }
                }
            }

            Image {
                id: cursor
                source: "qrc:/brand/cursor.svg"
                width: 20
                height: 24
                sourceSize: Qt.size(40, 48)
                x: root.cursorPos[0] * zoomLayer.width
                y: root.cursorPos[1] * zoomLayer.height
                opacity: root.cursorShown ? 1 : 0
                Behavior on x { enabled: root.animate; NumberAnimation { duration: 1300; easing.type: Easing.OutCubic } }
                Behavior on y { enabled: root.animate; NumberAnimation { duration: 1300; easing.type: Easing.OutCubic } }
                Behavior on opacity { NumberAnimation { duration: 300 } }
            }
        }

        Row {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.bottom
            anchors.bottomMargin: Theme.space4
            spacing: Theme.space2
            visible: root.keys.length > 0
            Repeater {
                model: root.keys
                delegate: Row {
                    id: keyDelegate
                    required property int index
                    required property string modelData
                    spacing: Theme.space2
                    QQC2.Label {
                        visible: keyDelegate.index > 0
                        anchors.verticalCenter: parent.verticalCenter
                        text: "+"
                        color: "white"
                        font.styleName: "SemiBold"
                    }
                    Rectangle {
                        width: Math.max(40, keyLabel.implicitWidth + 2 * Theme.space3)
                        height: 40
                        radius: Theme.radiusSm
                        color: Qt.rgba(0.12, 0.12, 0.13, 0.86)
                        QQC2.Label {
                            id: keyLabel
                            anchors.centerIn: parent
                            text: keyDelegate.modelData === "space" ? qsTr("Space") : keyDelegate.modelData
                            color: "white"
                            font.styleName: "SemiBold"
                            font.pixelSize: 16
                        }
                    }
                }
            }
        }
    }

    Row {
        anchors.left: parent.left
        anchors.bottom: parent.bottom
        anchors.margins: Theme.space3
        spacing: 6
        Repeater {
            model: root.scene.frames
            delegate: Rectangle {
                required property int index
                width: index === root.frame ? 16 : 6
                height: 6
                radius: 3
                color: index === root.frame ? Theme.accent : Theme.groove
                Behavior on width { NumberAnimation { duration: 200 } }
            }
        }
    }

    QQC2.ToolButton {
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        anchors.margins: Theme.space3
        visible: !Theme.reduceMotion
        icon.name: root.paused ? "media-playback-start" : "media-playback-pause"
        text: root.paused ? qsTr("Play scene") : qsTr("Pause scene")
        display: QQC2.AbstractButton.IconOnly
        QQC2.ToolTip.text: text
        QQC2.ToolTip.visible: hovered
        onClicked: root.paused = !root.paused
    }

    // --- zaman çizelgesi ---
    property var schedule: []
    property int scheduleIndex: 0

    Timer {
        id: ticker
        repeat: false
        onTriggered: root.advance()
    }

    function at(t, fn) {
        schedule.push({ t: t, fn: fn })
    }

    function advance() {
        const sched = schedule
        const ev = sched[scheduleIndex]
        ev.fn()
        if (sched !== schedule)
            return // olay sahneyi yeniden başlattı
        scheduleIndex++
        if (scheduleIndex < schedule.length) {
            ticker.interval = Math.max(1, schedule[scheduleIndex].t - ev.t)
            ticker.start()
        }
    }

    function restart() {
        ticker.stop()
        rippleAnim.stop()
        ripple.opacity = 0
        keys = []
        zoomed = false
        const last = scene.steps.length
        if (!animate) {
            cursorShown = false
            if (Theme.reduceMotion || !running)
                frame = last
            return
        }
        frame = 0
        cursorShown = false
        cursorPos = scene.start
        schedule = []
        scheduleIndex = 0

        let t = 500
        const firstMouse = scene.steps.findIndex(s => s.to !== undefined)
        scene.steps.forEach((s, n) => {
            if (s.keys) {
                at(t, () => { root.cursorShown = false; root.keys = s.keys })
                t += 900
                at(t, () => { root.frame = n + 1 })
                t += 300
                at(t, () => { root.keys = [] })
                t += 700
            } else if (s.to) {
                at(n === firstMouse ? t - 300 : t, () => { root.cursorShown = true })
                at(t, () => { root.cursorPos = s.to })
                t += 1400
                at(t, () => { rippleAnim.restart() })
                t += 200
                at(t, () => { root.frame = n + 1 })
                t += 400 + (s.hold || 900)
            } else {
                at(t, () => { root.frame = n + 1; root.cursorShown = !!s.cursor })
                t += s.hold || 450
            }
        })
        if (scene.zoom) {
            at(t, () => { root.zoomed = true })
            t += 2600
            at(t, () => { root.zoomed = false; root.cursorShown = false })
            t += 900
        } else {
            t += 1400
            at(t, () => { root.cursorShown = false })
            t += 400
        }
        at(t, () => { root.restart() })
        schedule.sort((a, b) => a.t - b.t)
        ticker.interval = schedule[0].t
        ticker.start()
    }

    onAnimateChanged: restart()
    onSceneKeyChanged: restart()
    Component.onCompleted: restart()
    Connections {
        target: Theme
        function onDarkChanged() { root.restart() }
    }
}
