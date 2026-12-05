import QtQuick
import Quickshell
import Quickshell.Wayland

ShellRoot {
    PersistentProperties {
        id: preferences
        reloadableId: "caelestiaDesktopCompanionsStandalone"
        property bool wandering: true
        property bool nameVisible: false
        property int petSize: 176
    }

    Variants {
        model: Quickshell.screens

        PanelWindow {
            id: desktopLayer
            required property var modelData
            screen: modelData

            anchors { top: true; bottom: true; left: true; right: true }
            color: "transparent"
            exclusionMode: ExclusionMode.Ignore
            mask: Region {
                item: petHitArea
                Region { item: companionMenu }
            }

            WlrLayershell.layer: WlrLayer.Top
            WlrLayershell.keyboardFocus: WlrKeyboardFocus.None
            WlrLayershell.namespace: "caelestia-desktop-companions"

            property int direction: -1
            property bool dragging: false
            property bool menuOpen: false

            Item {
                id: petRoot
                width: preferences.petSize
                height: preferences.petSize
                x: Math.max(12, desktopLayer.width - width - 36)
                y: Math.max(12, desktopLayer.height - height - 16)
                z: 2
                property real bob: 0

                SequentialAnimation on bob {
                    loops: Animation.Infinite
                    NumberAnimation { to: -4; duration: 920; easing.type: Easing.InOutSine }
                    NumberAnimation { to: 0; duration: 920; easing.type: Easing.InOutSine }
                }

                Item {
                    id: petHitArea
                    anchors.fill: parent

                    Image {
                        id: kitten
                        x: 4
                        y: 3 + petRoot.bob
                        width: parent.width - 8
                        height: parent.height - 8
                        source: Qt.resolvedUrl("assets/pets/cream-kitten.svg")
                        fillMode: Image.PreserveAspectFit
                        smooth: true
                        mirror: desktopLayer.direction > 0
                    }

                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.bottom: parent.bottom
                        visible: preferences.nameVisible
                        text: "Mochi"
                        color: "#fff4e9"
                        font.family: "Sans Serif"
                        font.pixelSize: 12
                        font.weight: Font.DemiBold
                        style: Text.Outline
                        styleColor: "#493d42"
                    }

                    MouseArea {
                        id: petMouse
                        anchors.fill: parent
                        acceptedButtons: Qt.LeftButton | Qt.RightButton
                        hoverEnabled: true
                        drag.target: petRoot
                        drag.smoothed: true
                        drag.minimumX: 0
                        drag.maximumX: Math.max(0, desktopLayer.width - petRoot.width)
                        drag.minimumY: 0
                        drag.maximumY: Math.max(0, desktopLayer.height - petRoot.height)

                        onPressed: function(mouse) {
                            desktopLayer.dragging = true
                            if (mouse.button === Qt.RightButton)
                                desktopLayer.menuOpen = !desktopLayer.menuOpen
                        }
                        onReleased: desktopLayer.dragging = false
                        onCanceled: desktopLayer.dragging = false
                        onClicked: function(mouse) {
                            if (mouse.button === Qt.LeftButton && !desktopLayer.menuOpen) {
                                jumpAnimation.from = petRoot.y
                                jumpAnimation.to = Math.max(0, petRoot.y - 64)
                                jumpAnimation.restart()
                            }
                        }
                        onDoubleClicked: desktopLayer.menuOpen = !desktopLayer.menuOpen
                    }
                }
            }

            NumberAnimation {
                id: jumpAnimation
                target: petRoot
                property: "y"
                from: 0
                to: 0
                duration: 190
                easing.type: Easing.OutCubic
                onFinished: {
                    landAnimation.from = petRoot.y
                    landAnimation.to = Math.min(desktopLayer.height - petRoot.height, petRoot.y + 64)
                    landAnimation.start()
                }
            }

            NumberAnimation {
                id: landAnimation
                target: petRoot
                property: "y"
                from: 0
                to: 0
                duration: 280
                easing.type: Easing.OutBounce
            }

            Timer {
                id: wanderTimer
                interval: 32
                repeat: true
                running: preferences.wandering && !desktopLayer.dragging && !desktopLayer.menuOpen
                onTriggered: {
                    petRoot.x += desktopLayer.direction * 0.62
                    if (petRoot.x <= 8) {
                        petRoot.x = 8
                        desktopLayer.direction = 1
                    } else if (petRoot.x >= desktopLayer.width - petRoot.width - 8) {
                        petRoot.x = desktopLayer.width - petRoot.width - 8
                        desktopLayer.direction = -1
                    }
                }
            }

            Rectangle {
                id: companionMenu
                visible: desktopLayer.menuOpen
                z: 10
                width: 206
                height: menuColumn.implicitHeight + 24
                x: Math.max(12, Math.min(desktopLayer.width - width - 12, petRoot.x + (petRoot.width - width) / 2))
                y: Math.max(12, petRoot.y - height - 10)
                radius: 18
                color: "#f4eee8"
                border.color: "#d9c9bf"
                border.width: 1

                Column {
                    id: menuColumn
                    anchors.fill: parent
                    anchors.margins: 12
                    spacing: 8

                    Text {
                        text: "Mochi's little corner"
                        color: "#493d42"
                        font.pixelSize: 14
                        font.weight: Font.Bold
                    }

                    Rectangle { width: parent.width; height: 1; color: "#dfd4cc" }

                    Rectangle {
                        width: parent.width
                        height: 32
                        radius: 9
                        color: wanderMouse.containsMouse ? "#e5d9d1" : "transparent"
                        Row {
                            anchors.fill: parent
                            anchors.leftMargin: 8
                            anchors.rightMargin: 8
                            Text { anchors.verticalCenter: parent.verticalCenter; text: "Wandering"; color: "#493d42"; font.pixelSize: 12 }
                            Item { width: 1; height: 1 }
                            Text { anchors.verticalCenter: parent.verticalCenter; text: preferences.wandering ? "On" : "Paused"; color: "#8a655c"; font.pixelSize: 12; font.weight: Font.DemiBold }
                        }
                        MouseArea {
                            id: wanderMouse
                            anchors.fill: parent
                            hoverEnabled: true
                            onClicked: preferences.wandering = !preferences.wandering
                        }
                    }

                    Rectangle {
                        width: parent.width
                        height: 32
                        radius: 9
                        color: nameMouse.containsMouse ? "#e5d9d1" : "transparent"
                        Text {
                            anchors.verticalCenter: parent.verticalCenter
                            anchors.left: parent.left
                            anchors.leftMargin: 8
                            text: preferences.nameVisible ? "Hide Mochi's name" : "Show Mochi's name"
                            color: "#493d42"
                            font.pixelSize: 12
                        }
                        MouseArea {
                            id: nameMouse
                            anchors.fill: parent
                            hoverEnabled: true
                            onClicked: preferences.nameVisible = !preferences.nameVisible
                        }
                    }

                    Rectangle {
                        width: parent.width
                        height: 32
                        radius: 9
                        color: sizeMouse.containsMouse ? "#e5d9d1" : "transparent"
                        Row {
                            anchors.fill: parent
                            anchors.leftMargin: 8
                            anchors.rightMargin: 8
                            Text { anchors.verticalCenter: parent.verticalCenter; text: "Size"; color: "#493d42"; font.pixelSize: 12 }
                            Item { width: 1; height: 1 }
                            Text { anchors.verticalCenter: parent.verticalCenter; text: preferences.petSize + " px  ↻"; color: "#8a655c"; font.pixelSize: 11; font.weight: Font.DemiBold }
                        }
                        MouseArea {
                            id: sizeMouse
                            anchors.fill: parent
                            hoverEnabled: true
                            onClicked: preferences.petSize = preferences.petSize >= 224 ? 128 : preferences.petSize + 24
                        }
                    }
                }
            }
        }
    }
}