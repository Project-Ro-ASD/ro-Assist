// SPDX-License-Identifier: GPL-3.0-or-later
import QtQuick
import QtQuick.Layouts
import QtQuick.Controls as QQC2
import org.kde.kirigami as Kirigami
import org.roasd.RoAssist

Item {
    id: root
    required property var page
    property bool active: false

    readonly property bool hasAction: !!page.desktopId
    readonly property bool installed: hasAction && TourBackend.isInstalled(page.desktopId)

    ColumnLayout {
        anchors.fill: parent
        anchors.leftMargin: Theme.space5
        anchors.rightMargin: Theme.space5
        anchors.topMargin: Theme.space5
        spacing: Theme.space4

        ScenePlayer {
            Layout.fillWidth: true
            Layout.preferredHeight: 392
            sceneKey: root.page.key
            scene: root.page.scene
            running: root.active
        }

        RowLayout {
            Layout.fillWidth: true
            spacing: Theme.space3
            Kirigami.Icon {
                visible: root.page.icon !== ""
                implicitWidth: 40
                implicitHeight: 40
                source: root.page.icon
            }
            ColumnLayout {
                spacing: 2
                QQC2.Label {
                    text: root.page.eyebrow
                    color: Theme.accent
                    font.pixelSize: 12
                    font.styleName: "SemiBold"
                }
                QQC2.Label {
                    Accessible.role: Accessible.Heading
                    font.pixelSize: 24
                    font.styleName: "SemiBold"
                    text: root.page.title
                }
            }
            Item { Layout.fillWidth: true }
            QQC2.Button {
                // Kurulu değilse ve mağazada gösterilecek paket yoksa düğme gizlenir.
                visible: root.hasAction && (root.installed || !!root.page.packageId)
                text: root.installed || !root.page.actionMissing ? root.page.action : root.page.actionMissing
                icon.name: "window-new"
                onClicked: {
                    if (root.installed)
                        TourBackend.launch(root.page.desktopId)
                    else if (root.page.packageId)
                        TourBackend.showInStore(root.page.packageId)
                }
            }
        }

        QQC2.Label {
            Layout.fillWidth: true
            wrapMode: Text.Wrap
            font.pixelSize: 16
            font.styleName: "Medium"
            text: root.page.lead
        }
        QQC2.Label {
            Layout.fillWidth: true
            wrapMode: Text.Wrap
            color: Theme.subText
            text: root.page.text
        }
        Item { Layout.fillHeight: true }
    }
}
