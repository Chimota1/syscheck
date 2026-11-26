import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import "qrc:/qt/qml/syscheck/design/component"

Item {
    id: page
    anchors.fill: parent

    FontLoader{id:jetbrainsmono; source: "qrc:/qt/qml/syscheck/fonts/JetBrainsMono.ttf"}

    property bool minMaxReset: false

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
                spacing: 12

                ActivityStat {
                    title: qsTr("CPU  PACKAGE")
                    value: qsTr("62")
                    unit: qsTr("°C")
                    note: qsTr("max 91 °C")
                    accentColor: "#FF3D3D"
                }

                ActivityStat {
                    title: qsTr("GPU  CORE")
                    value: qsTr("54")
                    unit: qsTr("°C")
                    note: qsTr("max 78 °C")
                    accentColor: "#00C853"
                }

                ActivityStat {
                    title: qsTr("VRM  MOS")
                    value: qsTr("48")
                    unit: qsTr("°C")
                    note: qsTr("max 61 °C")
                    accentColor: "#FFB300"
                }

                ActivityStat {
                    title: qsTr("AIO  PUMP")
                    value: qsTr("2,840")
                    unit: qsTr("RPM")
                    note: qsTr("liquid 31 °C")
                    accentColor: "#00D4FF"
                }
            }

            RowLayout {
                Layout.fillWidth: true
                spacing: 18

                Text {
                    text: page.minMaxReset ? qsTr("Session min / max reset  ·  tracking from now")
                                           : qsTr("Session min / max  ·  since launch")
                    color: "#6F7482"
                    font.family: jetbrainsmono.name
                    font.pixelSize: 11
                }

                Item {
                    Layout.fillWidth: true
                }

                ActionButton {
                    title: qsTr("Reset  Min / Max")
                    accentColor: "#00D4FF"
                    onClicked: page.minMaxReset = true
                }
            }

            RowLayout {
                Layout.fillWidth: true
                spacing: 18

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 18

                    TableCard {
                        Layout.fillWidth: true
                        Layout.fillHeight: false
                        customMaximumWidth: 2000
                        title: qsTr(" CPU  —  Temperatures  &  Power")
                        titleColor: "#FF3D3D"

                        TableHeader {
                            property var headerContent: [
                                { text: "Sensor", colWidth: 0.52 },
                                { text: "Current", colWidth: 0.16 },
                                { text: "Min", colWidth: 0.16 },
                                { text: "Max", colWidth: 0.16 }
                            ]
                            myColumns: headerContent
                        }

                        Repeater {
                            model: [
                                [
                                    { text: "CPU Package", customWidth: 0.52 },
                                    { text: "62 °C", customWidth: 0.16, customColor: "#FFB300" },
                                    { text: "38 °C", customWidth: 0.16, customColor: "#6F7482" },
                                    { text: "91 °C", customWidth: 0.16, customColor: "#6F7482" }
                                ],
                                [
                                    { text: "Core #0", customWidth: 0.52 },
                                    { text: "58 °C", customWidth: 0.16, customColor: "#FFB300" },
                                    { text: "36 °C", customWidth: 0.16, customColor: "#6F7482" },
                                    { text: "87 °C", customWidth: 0.16, customColor: "#6F7482" }
                                ],
                                [
                                    { text: "Core #1", customWidth: 0.52 },
                                    { text: "61 °C", customWidth: 0.16, customColor: "#FFB300" },
                                    { text: "37 °C", customWidth: 0.16, customColor: "#6F7482" },
                                    { text: "89 °C", customWidth: 0.16, customColor: "#6F7482" }
                                ],
                                [
                                    { text: "Core #2", customWidth: 0.52 },
                                    { text: "64 °C", customWidth: 0.16, customColor: "#FFB300" },
                                    { text: "38 °C", customWidth: 0.16, customColor: "#6F7482" },
                                    { text: "91 °C", customWidth: 0.16, customColor: "#6F7482" }
                                ],
                                [
                                    { text: "Core #3", customWidth: 0.52 },
                                    { text: "59 °C", customWidth: 0.16, customColor: "#FFB300" },
                                    { text: "36 °C", customWidth: 0.16, customColor: "#6F7482" },
                                    { text: "88 °C", customWidth: 0.16, customColor: "#6F7482" }
                                ],
                                [
                                    { text: "Core #4", customWidth: 0.52 },
                                    { text: "57 °C", customWidth: 0.16, customColor: "#FFB300" },
                                    { text: "35 °C", customWidth: 0.16, customColor: "#6F7482" },
                                    { text: "86 °C", customWidth: 0.16, customColor: "#6F7482" }
                                ],
                                [
                                    { text: "Core #5", customWidth: 0.52 },
                                    { text: "60 °C", customWidth: 0.16, customColor: "#FFB300" },
                                    { text: "37 °C", customWidth: 0.16, customColor: "#6F7482" },
                                    { text: "90 °C", customWidth: 0.16, customColor: "#6F7482" }
                                ],
                                [
                                    { text: "CPU Socket", customWidth: 0.52 },
                                    { text: "47 °C", customWidth: 0.16, customColor: "#00C853" },
                                    { text: "31 °C", customWidth: 0.16, customColor: "#6F7482" },
                                    { text: "68 °C", customWidth: 0.16, customColor: "#6F7482" }
                                ],
                                [
                                    { text: "CPU Package Power", customWidth: 0.52 },
                                    { text: "88.4 W", customWidth: 0.16, customColor: "#00D4FF" },
                                    { text: "12.1 W", customWidth: 0.16, customColor: "#6F7482" },
                                    { text: "142.6 W", customWidth: 0.16, customColor: "#6F7482" }
                                ],
                                [
                                    { text: "CPU Vcore", customWidth: 0.52 },
                                    { text: "1.284 V", customWidth: 0.16, customColor: "#00D4FF" },
                                    { text: "0.712 V", customWidth: 0.16, customColor: "#6F7482" },
                                    { text: "1.392 V", customWidth: 0.16, customColor: "#6F7482" }
                                ]
                            ]

                            Item {
                                required property var modelData
                                width: parent.width
                                height: 28

                                TableRow {
                                    anchors.verticalCenter: parent.verticalCenter
                                    myColumns: modelData
                                }
                            }
                        }
                    }

                    TableCard {
                        Layout.fillWidth: true
                        Layout.fillHeight: false
                        customMaximumWidth: 2000
                        title: qsTr(" Motherboard  —  Temps  &  Rails")
                        titleColor: "#FF8C00"

                        TableHeader {
                            property var headerContent: [
                                { text: "Sensor", colWidth: 0.52 },
                                { text: "Current", colWidth: 0.16 },
                                { text: "Min", colWidth: 0.16 },
                                { text: "Max", colWidth: 0.16 }
                            ]
                            myColumns: headerContent
                        }

                        Repeater {
                            model: [
                                [
                                    { text: "VRM MOS", customWidth: 0.52 },
                                    { text: "48 °C", customWidth: 0.16, customColor: "#00C853" },
                                    { text: "32 °C", customWidth: 0.16, customColor: "#6F7482" },
                                    { text: "61 °C", customWidth: 0.16, customColor: "#6F7482" }
                                ],
                                [
                                    { text: "PCH", customWidth: 0.52 },
                                    { text: "44 °C", customWidth: 0.16, customColor: "#00C853" },
                                    { text: "35 °C", customWidth: 0.16, customColor: "#6F7482" },
                                    { text: "52 °C", customWidth: 0.16, customColor: "#6F7482" }
                                ],
                                [
                                    { text: "System", customWidth: 0.52 },
                                    { text: "36 °C", customWidth: 0.16, customColor: "#00C853" },
                                    { text: "28 °C", customWidth: 0.16, customColor: "#6F7482" },
                                    { text: "41 °C", customWidth: 0.16, customColor: "#6F7482" }
                                ],
                                [
                                    { text: "Motherboard", customWidth: 0.52 },
                                    { text: "34 °C", customWidth: 0.16, customColor: "#00C853" },
                                    { text: "27 °C", customWidth: 0.16, customColor: "#6F7482" },
                                    { text: "39 °C", customWidth: 0.16, customColor: "#6F7482" }
                                ],
                                [
                                    { text: "+12 V", customWidth: 0.52 },
                                    { text: "12.04 V", customWidth: 0.16, customColor: "#00D4FF" },
                                    { text: "11.86 V", customWidth: 0.16, customColor: "#6F7482" },
                                    { text: "12.12 V", customWidth: 0.16, customColor: "#6F7482" }
                                ],
                                [
                                    { text: "+5 V", customWidth: 0.52 },
                                    { text: "5.02 V", customWidth: 0.16, customColor: "#00D4FF" },
                                    { text: "4.94 V", customWidth: 0.16, customColor: "#6F7482" },
                                    { text: "5.06 V", customWidth: 0.16, customColor: "#6F7482" }
                                ],
                                [
                                    { text: "+3.3 V", customWidth: 0.52 },
                                    { text: "3.31 V", customWidth: 0.16, customColor: "#00D4FF" },
                                    { text: "3.27 V", customWidth: 0.16, customColor: "#6F7482" },
                                    { text: "3.34 V", customWidth: 0.16, customColor: "#6F7482" }
                                ]
                            ]

                            Item {
                                required property var modelData
                                width: parent.width
                                height: 28

                                TableRow {
                                    anchors.verticalCenter: parent.verticalCenter
                                    myColumns: modelData
                                }
                            }
                        }
                    }

                    TableCard {
                        Layout.fillWidth: true
                        Layout.fillHeight: false
                        customMaximumWidth: 2000
                        title: qsTr(" Storage  &  RAM  —  Temperatures")
                        titleColor: "#9B59FF"

                        TableHeader {
                            property var headerContent: [
                                { text: "Sensor", colWidth: 0.52 },
                                { text: "Current", colWidth: 0.16 },
                                { text: "Min", colWidth: 0.16 },
                                { text: "Max", colWidth: 0.16 }
                            ]
                            myColumns: headerContent
                        }

                        Repeater {
                            model: [
                                [
                                    { text: "SSD Controller", customWidth: 0.52 },
                                    { text: "42 °C", customWidth: 0.16, customColor: "#00C853" },
                                    { text: "34 °C", customWidth: 0.16, customColor: "#6F7482" },
                                    { text: "51 °C", customWidth: 0.16, customColor: "#6F7482" }
                                ],
                                [
                                    { text: "SSD NAND", customWidth: 0.52 },
                                    { text: "38 °C", customWidth: 0.16, customColor: "#00C853" },
                                    { text: "30 °C", customWidth: 0.16, customColor: "#6F7482" },
                                    { text: "46 °C", customWidth: 0.16, customColor: "#6F7482" }
                                ],
                                [
                                    { text: "HDD Temp", customWidth: 0.52 },
                                    { text: "36 °C", customWidth: 0.16, customColor: "#00C853" },
                                    { text: "29 °C", customWidth: 0.16, customColor: "#6F7482" },
                                    { text: "41 °C", customWidth: 0.16, customColor: "#6F7482" }
                                ],
                                [
                                    { text: "RAM #0", customWidth: 0.52 },
                                    { text: "39 °C", customWidth: 0.16, customColor: "#00C853" },
                                    { text: "31 °C", customWidth: 0.16, customColor: "#6F7482" },
                                    { text: "44 °C", customWidth: 0.16, customColor: "#6F7482" }
                                ],
                                [
                                    { text: "RAM #1", customWidth: 0.52 },
                                    { text: "40 °C", customWidth: 0.16, customColor: "#00C853" },
                                    { text: "32 °C", customWidth: 0.16, customColor: "#6F7482" },
                                    { text: "45 °C", customWidth: 0.16, customColor: "#6F7482" }
                                ]
                            ]

                            Item {
                                required property var modelData
                                width: parent.width
                                height: 28

                                TableRow {
                                    anchors.verticalCenter: parent.verticalCenter
                                    myColumns: modelData
                                }
                            }
                        }
                    }
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 18

                    TableCard {
                        Layout.fillWidth: true
                        Layout.fillHeight: false
                        customMaximumWidth: 2000
                        title: qsTr(" GPU  —  Temperatures  &  Power")
                        titleColor: "#00C853"

                        TableHeader {
                            property var headerContent: [
                                { text: "Sensor", colWidth: 0.52 },
                                { text: "Current", colWidth: 0.16 },
                                { text: "Min", colWidth: 0.16 },
                                { text: "Max", colWidth: 0.16 }
                            ]
                            myColumns: headerContent
                        }

                        Repeater {
                            model: [
                                [
                                    { text: "GPU Core", customWidth: 0.52 },
                                    { text: "54 °C", customWidth: 0.16, customColor: "#FFB300" },
                                    { text: "33 °C", customWidth: 0.16, customColor: "#6F7482" },
                                    { text: "78 °C", customWidth: 0.16, customColor: "#6F7482" }
                                ],
                                [
                                    { text: "Hot Spot", customWidth: 0.52 },
                                    { text: "67 °C", customWidth: 0.16, customColor: "#FFB300" },
                                    { text: "41 °C", customWidth: 0.16, customColor: "#6F7482" },
                                    { text: "94 °C", customWidth: 0.16, customColor: "#6F7482" }
                                ],
                                [
                                    { text: "Memory Junction", customWidth: 0.52 },
                                    { text: "72 °C", customWidth: 0.16, customColor: "#FF3D3D" },
                                    { text: "44 °C", customWidth: 0.16, customColor: "#6F7482" },
                                    { text: "98 °C", customWidth: 0.16, customColor: "#6F7482" }
                                ],
                                [
                                    { text: "GPU Board Power", customWidth: 0.52 },
                                    { text: "62.7 W", customWidth: 0.16, customColor: "#00D4FF" },
                                    { text: "8.4 W", customWidth: 0.16, customColor: "#6F7482" },
                                    { text: "148.3 W", customWidth: 0.16, customColor: "#6F7482" }
                                ],
                                [
                                    { text: "GPU Core Voltage", customWidth: 0.52 },
                                    { text: "0.912 V", customWidth: 0.16, customColor: "#00D4FF" },
                                    { text: "0.725 V", customWidth: 0.16, customColor: "#6F7482" },
                                    { text: "1.043 V", customWidth: 0.16, customColor: "#6F7482" }
                                ]
                            ]

                            Item {
                                required property var modelData
                                width: parent.width
                                height: 28

                                TableRow {
                                    anchors.verticalCenter: parent.verticalCenter
                                    myColumns: modelData
                                }
                            }
                        }
                    }

                    TableCard {
                        Layout.fillWidth: true
                        Layout.fillHeight: false
                        customMaximumWidth: 2000
                        title: qsTr(" Cooling  —  Fans  &  Pump")
                        titleColor: "#00D4FF"

                        TableHeader {
                            property var headerContent: [
                                { text: "Sensor", colWidth: 0.52 },
                                { text: "Current", colWidth: 0.16 },
                                { text: "Min", colWidth: 0.16 },
                                { text: "Max", colWidth: 0.16 }
                            ]
                            myColumns: headerContent
                        }

                        Repeater {
                            model: [
                                [
                                    { text: "CPU Fan", customWidth: 0.52 },
                                    { text: "1,420 RPM", customWidth: 0.16, customColor: "#00D4FF" },
                                    { text: "980 RPM", customWidth: 0.16, customColor: "#6F7482" },
                                    { text: "1,860 RPM", customWidth: 0.16, customColor: "#6F7482" }
                                ],
                                [
                                    { text: "Chassis Fan #1", customWidth: 0.52 },
                                    { text: "860 RPM", customWidth: 0.16, customColor: "#00D4FF" },
                                    { text: "720 RPM", customWidth: 0.16, customColor: "#6F7482" },
                                    { text: "1,120 RPM", customWidth: 0.16, customColor: "#6F7482" }
                                ],
                                [
                                    { text: "Chassis Fan #2", customWidth: 0.52 },
                                    { text: "810 RPM", customWidth: 0.16, customColor: "#00D4FF" },
                                    { text: "700 RPM", customWidth: 0.16, customColor: "#6F7482" },
                                    { text: "1,090 RPM", customWidth: 0.16, customColor: "#6F7482" }
                                ],
                                [
                                    { text: "GPU Fan #1", customWidth: 0.52 },
                                    { text: "1,680 RPM", customWidth: 0.16, customColor: "#00D4FF" },
                                    { text: "0 RPM", customWidth: 0.16, customColor: "#6F7482" },
                                    { text: "2,240 RPM", customWidth: 0.16, customColor: "#6F7482" }
                                ],
                                [
                                    { text: "GPU Fan #2", customWidth: 0.52 },
                                    { text: "1,650 RPM", customWidth: 0.16, customColor: "#00D4FF" },
                                    { text: "0 RPM", customWidth: 0.16, customColor: "#6F7482" },
                                    { text: "2,210 RPM", customWidth: 0.16, customColor: "#6F7482" }
                                ],
                                [
                                    { text: "AIO Pump", customWidth: 0.52 },
                                    { text: "2,840 RPM", customWidth: 0.16, customColor: "#00D4FF" },
                                    { text: "2,760 RPM", customWidth: 0.16, customColor: "#6F7482" },
                                    { text: "2,910 RPM", customWidth: 0.16, customColor: "#6F7482" }
                                ],
                                [
                                    { text: "Liquid Temp", customWidth: 0.52 },
                                    { text: "31 °C", customWidth: 0.16, customColor: "#00C853" },
                                    { text: "27 °C", customWidth: 0.16, customColor: "#6F7482" },
                                    { text: "34 °C", customWidth: 0.16, customColor: "#6F7482" }
                                ]
                            ]

                            Item {
                                required property var modelData
                                width: parent.width
                                height: 28

                                TableRow {
                                    anchors.verticalCenter: parent.verticalCenter
                                    myColumns: modelData
                                }
                            }
                        }
                    }

                    TableCard {
                        Layout.fillWidth: true
                        Layout.fillHeight: false
                        customMaximumWidth: 2000
                        title: qsTr(" Clocks  —  Real  Time")
                        titleColor: "#00B4D8"

                        TableHeader {
                            property var headerContent: [
                                { text: "Sensor", colWidth: 0.52 },
                                { text: "Current", colWidth: 0.16 },
                                { text: "Min", colWidth: 0.16 },
                                { text: "Max", colWidth: 0.16 }
                            ]
                            myColumns: headerContent
                        }

                        Repeater {
                            model: [
                                [
                                    { text: "BCLK", customWidth: 0.52 },
                                    { text: "100.0 MHz", customWidth: 0.16, customColor: "#00D4FF" },
                                    { text: "99.8 MHz", customWidth: 0.16, customColor: "#6F7482" },
                                    { text: "100.2 MHz", customWidth: 0.16, customColor: "#6F7482" }
                                ],
                                [
                                    { text: "Core #0", customWidth: 0.52 },
                                    { text: "4,850 MHz", customWidth: 0.16, customColor: "#00D4FF" },
                                    { text: "1,200 MHz", customWidth: 0.16, customColor: "#6F7482" },
                                    { text: "5,150 MHz", customWidth: 0.16, customColor: "#6F7482" }
                                ],
                                [
                                    { text: "Core #1", customWidth: 0.52 },
                                    { text: "4,850 MHz", customWidth: 0.16, customColor: "#00D4FF" },
                                    { text: "1,200 MHz", customWidth: 0.16, customColor: "#6F7482" },
                                    { text: "5,150 MHz", customWidth: 0.16, customColor: "#6F7482" }
                                ],
                                [
                                    { text: "Core #2", customWidth: 0.52 },
                                    { text: "4,750 MHz", customWidth: 0.16, customColor: "#00D4FF" },
                                    { text: "1,150 MHz", customWidth: 0.16, customColor: "#6F7482" },
                                    { text: "5,150 MHz", customWidth: 0.16, customColor: "#6F7482" }
                                ],
                                [
                                    { text: "Core #3", customWidth: 0.52 },
                                    { text: "4,850 MHz", customWidth: 0.16, customColor: "#00D4FF" },
                                    { text: "1,200 MHz", customWidth: 0.16, customColor: "#6F7482" },
                                    { text: "5,150 MHz", customWidth: 0.16, customColor: "#6F7482" }
                                ],
                                [
                                    { text: "Core #4", customWidth: 0.52 },
                                    { text: "4,750 MHz", customWidth: 0.16, customColor: "#00D4FF" },
                                    { text: "1,150 MHz", customWidth: 0.16, customColor: "#6F7482" },
                                    { text: "5,100 MHz", customWidth: 0.16, customColor: "#6F7482" }
                                ],
                                [
                                    { text: "Core #5", customWidth: 0.52 },
                                    { text: "4,850 MHz", customWidth: 0.16, customColor: "#00D4FF" },
                                    { text: "1,200 MHz", customWidth: 0.16, customColor: "#6F7482" },
                                    { text: "5,150 MHz", customWidth: 0.16, customColor: "#6F7482" }
                                ],
                                [
                                    { text: "DRAM", customWidth: 0.52 },
                                    { text: "3,200 MHz", customWidth: 0.16, customColor: "#00D4FF" },
                                    { text: "3,200 MHz", customWidth: 0.16, customColor: "#6F7482" },
                                    { text: "3,200 MHz", customWidth: 0.16, customColor: "#6F7482" }
                                ],
                                [
                                    { text: "GPU Core", customWidth: 0.52 },
                                    { text: "2,745 MHz", customWidth: 0.16, customColor: "#00D4FF" },
                                    { text: "210 MHz", customWidth: 0.16, customColor: "#6F7482" },
                                    { text: "2,805 MHz", customWidth: 0.16, customColor: "#6F7482" }
                                ],
                                [
                                    { text: "GPU Memory", customWidth: 0.52 },
                                    { text: "10,501 MHz", customWidth: 0.16, customColor: "#00D4FF" },
                                    { text: "405 MHz", customWidth: 0.16, customColor: "#6F7482" },
                                    { text: "10,501 MHz", customWidth: 0.16, customColor: "#6F7482" }
                                ]
                            ]

                            Item {
                                required property var modelData
                                width: parent.width
                                height: 28

                                TableRow {
                                    anchors.verticalCenter: parent.verticalCenter
                                    myColumns: modelData
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
