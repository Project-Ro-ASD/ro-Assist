// SPDX-License-Identifier: GPL-3.0-or-later
import QtQuick
import QtQuick.Layouts
import QtQuick.Shapes
import QtQuick.Controls as QQC2
import org.kde.kirigami as Kirigami
import org.roasd.RoAssist

Item {
    ColumnLayout {
        anchors.centerIn: parent
        width: Math.min(parent.width - 2 * Theme.space5, 640)
        spacing: Theme.space5

        // Yay ve onay işareti (Ro'nun halka/yay imzası)
        Shape {
            Layout.alignment: Qt.AlignHCenter
            Layout.preferredWidth: 96
            Layout.preferredHeight: 96
            preferredRendererType: Shape.CurveRenderer
            ShapePath {
                fillColor: "transparent"
                strokeColor: Theme.accent
                strokeWidth: 4
                capStyle: ShapePath.RoundCap
                PathAngleArc { centerX: 48; centerY: 48; radiusX: 40; radiusY: 40; startAngle: -90; sweepAngle: 270 }
            }
            ShapePath {
                fillColor: "transparent"
                strokeColor: Theme.accent
                strokeWidth: 4
                capStyle: ShapePath.RoundCap
                joinStyle: ShapePath.RoundJoin
                startX: 32; startY: 49
                PathLine { x: 43; y: 60 }
                PathLine { x: 65; y: 36 }
            }
        }

        QQC2.Label {
            Accessible.role: Accessible.Heading
            Layout.fillWidth: true
            horizontalAlignment: Text.AlignHCenter
            font.pixelSize: 32
            font.styleName: "SemiBold"
            text: qsTr("You're all set")
        }
        QQC2.Label {
            Layout.fillWidth: true
            horizontalAlignment: Text.AlignHCenter
            wrapMode: Text.Wrap
            font.pixelSize: 16
            color: Theme.subText
            text: qsTr("If you have a question, the documentation is on our website. You can open this tour again from Welcome in the application launcher.")
        }
        RowLayout {
            Layout.alignment: Qt.AlignHCenter
            spacing: Theme.space2
            QQC2.Button {
                text: qsTr("Website")
                icon.name: "internet-services"
                onClicked: TourBackend.openUrl(TourData.websiteUrl)
            }
            QQC2.Button {
                text: qsTr("Source code")
                icon.name: "code-context"
                onClicked: TourBackend.openUrl(TourData.sourceUrl)
            }
        }
    }
}
