import QtQuick

Rectangle {
    id: root
    FontLoader{id:jetbrainsmono; source: "qrc:/qt/qml/syscheck/fonts/JetBrainsMono.ttf"}

    property string title
    property color accentColor: "#00D4FF"

    signal clicked()

    implicitWidth: label.implicitWidth + 32
    implicitHeight: 34
    radius: 6
    color: mouseArea.pressed ? Qt.rgba(accentColor.r, accentColor.g, accentColor.b, 0.22)
                             : mouseArea.containsMouse ? Qt.rgba(accentColor.r, accentColor.g, accentColor.b, 0.12)
                                                       : "transparent"
    border.width: 1
    border.color: Qt.rgba(accentColor.r, accentColor.g, accentColor.b, 0.55)

    Text {
        id: label
        anchors.centerIn: parent
        text: root.title
        color: root.accentColor
        font.family: jetbrainsmono.name
        font.pixelSize: 12
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: root.clicked()
    }
}
