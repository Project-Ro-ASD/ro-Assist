// SPDX-License-Identifier: GPL-3.0-or-later
import QtQuick
import QtQuick.Layouts
import QtQuick.Controls as QQC2
import org.roasd.RoAssist

QQC2.ApplicationWindow {
    id: window

    property int startPage: 0
    property bool smokeTest: false

    readonly property int pageCount: TourData.pages.length + 2 // karşılama + sayfalar + bitiş
    property int current: Math.max(0, Math.min(pageCount - 1, startPage))
    readonly property bool isLast: current === pageCount - 1

    title: qsTr("Welcome")
    width: 1040
    height: 664
    minimumWidth: 900
    minimumHeight: 620
    visible: !smokeTest
    color: Theme.background

    LayoutMirroring.enabled: Qt.application.layoutDirection === Qt.RightToLeft
    LayoutMirroring.childrenInherit: true

    // Tur bir kez gösterilir: kapatınca da görülmüş sayılır.
    onClosing: TourBackend.markCompleted()

    function go(index) {
        current = Math.max(0, Math.min(pageCount - 1, index))
    }

    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        StackLayout {
            id: stack
            Layout.fillWidth: true
            Layout.fillHeight: true
            currentIndex: window.current

            WelcomePage {
                onStartRequested: window.go(1)
                onDismissRequested: window.close()
            }
            Repeater {
                model: TourData.pages
                delegate: FeaturePage {
                    required property var modelData
                    required property int index
                    page: modelData
                    active: window.current === index + 1 && window.visible
                }
            }
            DonePage {}
        }

        RowLayout {
            Layout.fillWidth: true
            Layout.preferredHeight: 60
            Layout.leftMargin: Theme.space5
            Layout.rightMargin: Theme.space5
            visible: window.current > 0
            spacing: Theme.space2

            RowLayout {
                Layout.fillWidth: true
                Layout.preferredWidth: 1
                QQC2.Button {
                    text: qsTr("Back")
                    icon.name: window.LayoutMirroring.enabled ? "go-next" : "go-previous"
                    onClicked: window.go(window.current - 1)
                }
                Item { Layout.fillWidth: true }
            }

            RowLayout {
                spacing: Theme.space2
                ArcProgress {
                    value: window.current / (window.pageCount - 1)
                }
                QQC2.Label {
                    text: qsTr("%1 of %2").arg(window.current).arg(window.pageCount - 1)
                    color: Theme.subText
                    font.pixelSize: 12
                }
            }

            RowLayout {
                Layout.fillWidth: true
                Layout.preferredWidth: 1
                spacing: Theme.space2
                Item { Layout.fillWidth: true }
                QQC2.Button {
                    visible: !window.isLast
                    flat: true
                    text: qsTr("Skip Tour")
                    onClicked: window.go(window.pageCount - 1)
                }
                QQC2.Button {
                    visible: !window.isLast
                    Accessible.defaultButton: true // org.kde.desktop varsayılan düğmeyi vurgu rengiyle çizer
                    text: qsTr("Next")
                    icon.name: window.LayoutMirroring.enabled ? "go-previous" : "go-next"
                    onClicked: window.go(window.current + 1)
                }
                QQC2.Button {
                    visible: window.isLast
                    Accessible.defaultButton: true // org.kde.desktop varsayılan düğmeyi vurgu rengiyle çizer
                    text: qsTr("Finish")
                    onClicked: window.close()
                }
            }
        }
    }

    // --smoke-test: her sayfayı aç, her sahne karesinin yüklendiğini doğrula, çık.
    Component {
        id: probe
        Image { asynchronous: false }
    }
    Timer {
        running: window.smokeTest
        interval: 30
        repeat: true
        onTriggered: {
            if (window.current < window.pageCount - 1) {
                window.go(window.current + 1)
                return
            }
            stop()
            let missing = 0
            for (const p of TourData.pages) {
                for (const dark of [false, true]) {
                    for (let n = 0; n < p.scene.frames; n++) {
                        const img = probe.createObject(window, { source: TourData.frameSource(p.key, dark, n) })
                        if (img.status !== Image.Ready) {
                            console.warn("missing frame", img.source)
                            missing++
                        }
                        img.destroy()
                    }
                }
            }
            console.info("smoke-test: pages", window.pageCount, "missing frames", missing)
            Qt.exit(missing === 0 ? 0 : 3)
        }
    }
}
