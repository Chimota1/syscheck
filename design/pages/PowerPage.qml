import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import "qrc:/qt/qml/syscheck/design/component"

Item {
    id: page
    anchors.fill: parent

    FontLoader{id:jetbrainsmono; source: "qrc:/qt/qml/syscheck/fonts/JetBrainsMono.ttf"}

    property int currentSource: 0
    readonly property bool hasBattery: currentSource === 0

    ScrollView {
        id: scrollView
        width: parent.width
        height: parent.height
        leftPadding: 10
        topPadding: 6
        contentHeight: main.implicitHeight + 20
        ScrollBar.horizontal.policy: ScrollBar.AlwaysOff
        ScrollBar.vertical: ScrollBar {
            background: Rectangle {
                color: "#0F1015"
                radius: 4
            }

            contentItem: Rectangle {
                radius: 4
                color: "#404552"
            }
        }

        ColumnLayout {
            id: main
            width: scrollView.availableWidth
            spacing: 18

            RowLayout {
                Layout.fillWidth: true
                spacing: 10

                DriveTab {
                    modelName: qsTr("Laptop  —  Internal Battery")
                    interfaceName: qsTr("Li-Ion  ·  50 Wh")
                    selected: page.currentSource === 0
                    onClicked: page.currentSource = 0
                }

                DriveTab {
                    modelName: qsTr("Desktop  —  AC Power")
                    interfaceName: qsTr("No battery detected")
                    selected: page.currentSource === 1
                    onClicked: page.currentSource = 1
                }
            }

            RowLayout {
                Layout.fillWidth: true
                spacing: 18

                ColumnLayout {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    Layout.preferredWidth: (main.width - 18) * 0.33
                    spacing: 18

                    InfoCard {
                        Layout.fillWidth: true
                        Layout.fillHeight: false
                        customMaximumWidth: 2000
                        title: qsTr(" Battery  —  Status")
                        titleColor: "#00C853"
                        visible: page.hasBattery

                        Item {
                            width: parent.width
                            height: 210

                            CircleBar {
                                anchors.left: parent.left
                                anchors.leftMargin: 10
                                anchors.top: parent.top
                                width: 200
                                height: 200
                                title: qsTr("CHARGE")
                                value: qsTr("82%")
                                valueColor: "#00C853"
                                precent: 0.82
                            }

                            Column {
                                anchors.left: parent.left
                                anchors.leftMargin: 222
                                anchors.right: parent.right
                                anchors.rightMargin: 16
                                anchors.verticalCenter: parent.verticalCenter
                                spacing: 10

                                Rectangle {
                                    width: 128
                                    height: 30
                                    radius: 6
                                    color: Qt.rgba(1, 0.702, 0, 0.15)
                                    border.width: 1
                                    border.color: Qt.rgba(1, 0.702, 0, 0.55)

                                    Text {
                                        anchors.centerIn: parent
                                        text: "●  " + qsTr("DISCHARGING")
                                        color: "#FFB300"
                                        font.family: jetbrainsmono.name
                                        font.pixelSize: 11
                                    }
                                }

                                Text {
                                    text: qsTr("2h 14m remaining")
                                    color: "#E8EAF0"
                                    font.family: jetbrainsmono.name
                                    font.pixelSize: 14
                                }

                                Text {
                                    text: qsTr("42.5 Wh  of  50.0 Wh")
                                    color: "#6F7482"
                                    font.family: jetbrainsmono.name
                                    font.pixelSize: 11
                                }
                            }
                        }

                        InfoCardSection {
                            sectionTitle: qsTr("Wear  Level")
                        }

                        Repeater {
                            model: [
                                { name: qsTr("Design Capacity"), value: qsTr("50,000 mWh") },
                                { name: qsTr("Full Charge Capacity"), value: qsTr("42,500 mWh") },
                                { name: qsTr("Remaining Capacity"), value: qsTr("34,850 mWh") }
                            ]

                            InfoRow {
                                required property int index
                                required property var modelData

                                nameOfBlock: modelData.name
                                valueOfBlock: modelData.value
                                valueColor: modelData.color ? modelData.color : "#E8EAF0"
                                colorOfBlock: index % 2 === 1 ? "#202329" : "#252830"
                            }
                        }

                        SensorBar {
                            title: qsTr("Wear Level")
                            value: qsTr("15%")
                            precent: 0.15
                            sliderColor: "#FFB300"
                        }

                        InfoCardSection {
                            sectionTitle: qsTr("Electrical")
                        }

                        Repeater {
                            model: [
                                { name: qsTr("Voltage"), value: qsTr("11.84 V") },
                                { name: qsTr("Current"), value: qsTr("-1.42 A") },
                                { name: qsTr("Power Draw"), value: qsTr("16.8 W"), color: "#FFB300" }
                            ]

                            InfoRow {
                                required property int index
                                required property var modelData

                                nameOfBlock: modelData.name
                                valueOfBlock: modelData.value
                                valueColor: modelData.color ? modelData.color : "#E8EAF0"
                                colorOfBlock: index % 2 === 1 ? "#202329" : "#252830"
                            }
                        }

                        InfoCardSection {
                            sectionTitle: qsTr("Passport")
                        }

                        Repeater {
                            model: [
                                { name: qsTr("Manufacturer"), value: qsTr("SMP") },
                                { name: qsTr("Chemistry"), value: qsTr("Li-Ion") },
                                { name: qsTr("Cycle Count"), value: qsTr("214") },
                                { name: qsTr("Temperature"), value: qsTr("31 °C"), color: "#00C853" }
                            ]

                            InfoRow {
                                required property int index
                                required property var modelData

                                nameOfBlock: modelData.name
                                valueOfBlock: modelData.value
                                valueColor: modelData.color ? modelData.color : "#E8EAF0"
                                colorOfBlock: index % 2 === 1 ? "#202329" : "#252830"
                            }
                        }

                        Item {
                            width: parent.width
                            height: 10
                        }
                    }

                    InfoCard {
                        Layout.fillWidth: true
                        Layout.fillHeight: false
                        customMaximumWidth: 2000
                        title: qsTr(" Power  Source  —  AC")
                        titleColor: "#00C853"
                        visible: !page.hasBattery

                        Item {
                            width: parent.width
                            height: 210

                            Text {
                                anchors.left: parent.left
                                anchors.leftMargin: 20
                                anchors.top: parent.top
                                anchors.topMargin: 14
                                text: qsTr("AC POWER CONNECTED")
                                color: "#00C853"
                                font.family: jetbrainsmono.name
                                font.pixelSize: 18
                            }

                            Text {
                                anchors.left: parent.left
                                anchors.leftMargin: 20
                                anchors.top: parent.top
                                anchors.topMargin: 44
                                text: qsTr("No battery detected  ·  Desktop mode")
                                color: "#6F7482"
                                font.family: jetbrainsmono.name
                                font.pixelSize: 11
                            }

                            Item {
                                anchors.left: parent.left
                                anchors.right: parent.right
                                anchors.bottom: parent.bottom
                                height: 92

                                RowLayout {
                                    anchors.fill: parent
                                    anchors.leftMargin: 18
                                    anchors.rightMargin: 18
                                    spacing: 12

                                    ActivityStat {
                                        title: qsTr("ADAPTER  LOAD")
                                        value: qsTr("42")
                                        unit: qsTr("%")
                                        note: qsTr("273 W of 650 W")
                                        accentColor: "#00C853"
                                    }
                                }
                            }
                        }

                        InfoCardSection {
                            sectionTitle: qsTr("Adapter")
                        }

                        Repeater {
                            model: [
                                { name: qsTr("Power Source"), value: qsTr("AC Adapter") },
                                { name: qsTr("Rating"), value: qsTr("650 W") },
                                { name: qsTr("Input"), value: qsTr("230 V  ·  50 Hz") },
                                { name: qsTr("Certification"), value: qsTr("80 Plus Gold"), color: "#00C853" },
                                { name: qsTr("UPS"), value: qsTr("Not detected") }
                            ]

                            InfoRow {
                                required property int index
                                required property var modelData

                                nameOfBlock: modelData.name
                                valueOfBlock: modelData.value
                                valueColor: modelData.color ? modelData.color : "#E8EAF0"
                                colorOfBlock: index % 2 === 1 ? "#202329" : "#252830"
                            }
                        }

                        InfoCardSection {
                            sectionTitle: qsTr("System")
                        }

                        Repeater {
                            model: [
                                { name: qsTr("Chassis"), value: qsTr("Desktop  ·  ATX") },
                                { name: qsTr("Motherboard"), value: qsTr("MSI B650 Tomahawk") },
                                { name: qsTr("PSU"), value: qsTr("Corsair RM650") },
                                { name: qsTr("Efficiency"), value: qsTr("Gold  ·  90%") }
                            ]

                            InfoRow {
                                required property int index
                                required property var modelData

                                nameOfBlock: modelData.name
                                valueOfBlock: modelData.value
                                valueColor: modelData.color ? modelData.color : "#E8EAF0"
                                colorOfBlock: index % 2 === 1 ? "#202329" : "#252830"
                            }
                        }

                        InfoCardSection {
                            sectionTitle: qsTr("Battery")
                        }

                        Repeater {
                            model: [
                                { name: qsTr("Battery"), value: qsTr("Not present"), color: "#6F7482" },
                                { name: qsTr("Runtime"), value: qsTr("AC only"), color: "#00C853" }
                            ]

                            InfoRow {
                                required property int index
                                required property var modelData

                                nameOfBlock: modelData.name
                                valueOfBlock: modelData.value
                                valueColor: modelData.color ? modelData.color : "#E8EAF0"
                                colorOfBlock: index % 2 === 1 ? "#202329" : "#252830"
                            }
                        }

                        Item {
                            width: parent.width
                            height: 10
                        }
                    }

                    InfoCard {
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        customMaximumWidth: 2000
                        title: qsTr(" Power  Plan  —  Windows")
                        titleColor: "#9B59FF"

                        InfoCardSection {
                            sectionTitle: qsTr("Active  Scheme")
                        }

                        Repeater {
                            model: [
                                { name: qsTr("Power Plan"), value: qsTr("Balanced"), color: "#00D4FF" },
                                { name: qsTr("Battery Saver"), value: qsTr("Off") },
                                { name: qsTr("Screen Off"), value: qsTr("10 min") },
                                { name: qsTr("Sleep"), value: qsTr("30 min") },
                                { name: qsTr("Disk Off"), value: qsTr("20 min") },
                                { name: qsTr("Power Button"), value: qsTr("Shut down") }
                            ]

                            InfoRow {
                                required property int index
                                required property var modelData

                                nameOfBlock: modelData.name
                                valueOfBlock: modelData.value
                                valueColor: modelData.color ? modelData.color : "#E8EAF0"
                                colorOfBlock: index % 2 === 1 ? "#202329" : "#252830"
                            }
                        }

                        Item {
                            width: parent.width
                            height: 10
                        }
                    }
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    Layout.preferredWidth: (main.width - 18) * 0.67
                    spacing: 18

                    InfoCard {
                        Layout.fillWidth: true
                        Layout.fillHeight: false
                        customMaximumWidth: 2000
                        title: qsTr(" Live  Power  Draw  —  CPU  /  GPU")
                        titleColor: "#FF3D3D"

                        Item {
                            width: parent.width
                            height: 104

                            RowLayout {
                                anchors.fill: parent
                                anchors.leftMargin: 18
                                anchors.rightMargin: 18
                                spacing: 12

                                ActivityStat {
                                    title: qsTr("CPU  PACKAGE")
                                    value: qsTr("38.4")
                                    unit: qsTr("W")
                                    note: qsTr("peak 92.1 W")
                                    accentColor: "#00D4FF"
                                }

                                ActivityStat {
                                    title: qsTr("GPU  POWER")
                                    value: qsTr("62.7")
                                    unit: qsTr("W")
                                    note: qsTr("peak 148.3 W")
                                    accentColor: "#FFB300"
                                }
                            }
                        }

                        Item {
                            width: parent.width
                            height: 170

                            ActivityChart {
                                anchors.fill: parent
                                anchors.leftMargin: 18
                                anchors.rightMargin: 18
                                anchors.bottomMargin: 8
                                readLabel: qsTr("CPU")
                                writeLabel: qsTr("GPU")
                                readColor: "#00D4FF"
                                writeColor: "#FFB300"
                                historyLabel: qsTr("60s history")
                                samples: [
                                    { read: 32, write: 54 },
                                    { read: 41, write: 62 },
                                    { read: 38, write: 58 },
                                    { read: 55, write: 78 },
                                    { read: 48, write: 71 },
                                    { read: 44, write: 66 },
                                    { read: 61, write: 88 },
                                    { read: 72, write: 104 },
                                    { read: 66, write: 96 },
                                    { read: 58, write: 84 },
                                    { read: 52, write: 76 },
                                    { read: 63, write: 91 },
                                    { read: 81, write: 118 },
                                    { read: 92, write: 148 },
                                    { read: 86, write: 136 },
                                    { read: 74, write: 112 },
                                    { read: 68, write: 98 },
                                    { read: 57, write: 86 },
                                    { read: 49, write: 74 },
                                    { read: 45, write: 68 },
                                    { read: 53, write: 79 },
                                    { read: 64, write: 94 },
                                    { read: 47, write: 72 },
                                    { read: 39, write: 61 }
                                ]
                            }
                        }

                        Item {
                            width: parent.width
                            height: 10
                        }
                    }

                    InfoCard {
                        Layout.fillWidth: true
                        Layout.fillHeight: false
                        customMaximumWidth: 2000
                        title: qsTr(" Voltage  Rails  —  PSU")
                        titleColor: "#FFD600"

                        InfoCardSection {
                            sectionTitle: qsTr("Motherboard  Rails")
                        }

                        SensorBar {
                            title: qsTr("+12 V  Rail")
                            value: qsTr("12.04 V")
                            precent: 0.42
                            sliderColor: "#00C853"
                        }

                        SensorBar {
                            title: qsTr("+5 V  Rail")
                            value: qsTr("5.02 V")
                            precent: 0.28
                            sliderColor: "#00D4FF"
                        }

                        SensorBar {
                            title: qsTr("+3.3 V  Rail")
                            value: qsTr("3.31 V")
                            precent: 0.19
                            sliderColor: "#FFD600"
                        }

                        InfoCardSection {
                            sectionTitle: qsTr("Stability")
                        }

                        Repeater {
                            model: [
                                { name: qsTr("Ripple  (12 V)"), value: qsTr("18 mV") },
                                { name: qsTr("Load Regulation"), value: qsTr("±1.2%") },
                                { name: qsTr("Status"), value: qsTr("Stable"), color: "#00C853" }
                            ]

                            InfoRow {
                                required property int index
                                required property var modelData

                                nameOfBlock: modelData.name
                                valueOfBlock: modelData.value
                                valueColor: modelData.color ? modelData.color : "#E8EAF0"
                                colorOfBlock: index % 2 === 1 ? "#202329" : "#252830"
                            }
                        }

                        Item {
                            width: parent.width
                            height: 10
                        }
                    }

                    InfoCard {
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        customMaximumWidth: 2000
                        title: qsTr(" Power  Budget  —  Session")
                        titleColor: "#00B4D8"

                        InfoCardSection {
                            sectionTitle: qsTr("Current  Draw")
                        }

                        Repeater {
                            model: [
                                { name: qsTr("CPU Package"), value: qsTr("38.4 W") },
                                { name: qsTr("GPU Power"), value: qsTr("62.7 W") },
                                { name: qsTr("System Total"), value: qsTr("118.2 W"), color: "#00D4FF" },
                                { name: qsTr("Peak Draw"), value: qsTr("164.8 W"), color: "#FFB300" }
                            ]

                            InfoRow {
                                required property int index
                                required property var modelData

                                nameOfBlock: modelData.name
                                valueOfBlock: modelData.value
                                valueColor: modelData.color ? modelData.color : "#E8EAF0"
                                colorOfBlock: index % 2 === 1 ? "#202329" : "#252830"
                            }
                        }

                        InfoCardSection {
                            sectionTitle: qsTr("Session")
                        }

                        Repeater {
                            model: [
                                { name: qsTr("Energy Today"), value: qsTr("0.84 kWh") },
                                { name: qsTr("Est. Cost Today"), value: qsTr("$0.11") }
                            ]

                            InfoRow {
                                required property int index
                                required property var modelData

                                nameOfBlock: modelData.name
                                valueOfBlock: modelData.value
                                valueColor: modelData.color ? modelData.color : "#E8EAF0"
                                colorOfBlock: index % 2 === 1 ? "#202329" : "#252830"
                            }
                        }

                        Item {
                            width: parent.width
                            height: 10
                        }
                    }
                }
            }
        }
    }
}
