// SPDX-License-Identifier: GPL-3.0-or-later
import QtQuick
import QtQuick.Layouts
import QtQuick.Controls as QQC2
import org.kde.kirigami as Kirigami
import org.roasd.RoAssist

Item {
    id: root
    signal startRequested()
    signal dismissRequested()

    ColumnLayout {
        anchors.centerIn: parent
        width: Math.min(parent.width - 2 * Theme.space5, 720)
        spacing: Theme.space5

        Image {
            Layout.alignment: Qt.AlignHCenter
            source: Theme.dark ? "qrc:/brand/ro-asd-mark-dark.svg" : "qrc:/brand/ro-asd-mark-light.svg"
            sourceSize: Qt.size(192, 192)
            Layout.preferredWidth: 96
            Layout.preferredHeight: 96
            Accessible.name: "Ro-ASD"
        }

        ColumnLayout {
            Layout.alignment: Qt.AlignHCenter
            Layout.maximumWidth: 560
            spacing: Theme.space3
            QQC2.Label {
                Accessible.role: Accessible.Heading
                Layout.fillWidth: true
                horizontalAlignment: Text.AlignHCenter
                font.pixelSize: 32
                font.styleName: "SemiBold"
                wrapMode: Text.Wrap
                text: qsTr("Welcome to Ro-ASD")
            }
            QQC2.Label {
                Layout.fillWidth: true
                horizontalAlignment: Text.AlignHCenter
                wrapMode: Text.Wrap
                font.pixelSize: 16
                color: Theme.subText
                text: qsTr("Take a short tour of your desktop and the apps that come with your system. You can leave the tour at any time.")
            }
        }

        RowLayout {
            Layout.alignment: Qt.AlignHCenter
            spacing: Theme.space2
            QQC2.Button {
                text: qsTr("Start Tour")
                Accessible.defaultButton: true // org.kde.desktop varsayılan düğmeyi vurgu rengiyle çizer
                focus: true
                onClicked: root.startRequested()
            }
            QQC2.Button {
                text: qsTr("Not Now")
                onClicked: root.dismissRequested()
            }
        }

        ColumnLayout {
            Layout.alignment: Qt.AlignHCenter
            Layout.topMargin: Theme.space4
            spacing: Theme.space3
            QQC2.Label {
                Layout.alignment: Qt.AlignHCenter
                text: qsTr("In this tour")
                font.styleName: "SemiBold"
                color: Theme.subText
            }
            RowLayout {
                Layout.alignment: Qt.AlignHCenter
                spacing: Theme.space4
                Repeater {
                    model: TourData.apps
                    delegate: ColumnLayout {
                        required property var modelData
                        Layout.preferredWidth: 88
                        spacing: Theme.space2
                        Kirigami.Icon {
                            Layout.alignment: Qt.AlignHCenter
                            implicitWidth: 48
                            implicitHeight: 48
                            source: modelData.icon
                        }
                        QQC2.Label {
                            Layout.fillWidth: true
                            horizontalAlignment: Text.AlignHCenter
                            wrapMode: Text.Wrap
                            font.pixelSize: 12
                            text: modelData.name
                        }
                    }
                }
            }
        }
    }
}
