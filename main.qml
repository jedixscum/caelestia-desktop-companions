import QtQuick
import Quickshell
import Quickshell.Wayland

// Source-only desktop companions. Character artwork is bundled in the local SVG atlas.
PanelWindow {
    id: root
    visible: true
    color: "transparent"
    anchors {
        top: true
        bottom: true
        left: true
        right: true
    }
    exclusionMode: ExclusionMode.Ignore
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.None

    // Keep the full-screen visual surface click-through everywhere except
    // the companion hitboxes and the small control strip.
    mask: Region {
        Region { item: toolbar }
        Region { item: speciesPanel }
        Region { item: settingsPanel }
        Region {
            x: settings.petsVisible && companions.count > 0 ? companions.get(0).x : 0
            y: settings.petsVisible && companions.count > 0 ? companions.get(0).y : 0
            width: settings.petsVisible && companions.count > 0 ? 128 : 0
            height: settings.petsVisible && companions.count > 0 ? 142 : 0
        }
        Region {
            x: settings.petsVisible && companions.count > 1 ? companions.get(1).x : 0
            y: settings.petsVisible && companions.count > 1 ? companions.get(1).y : 0
            width: settings.petsVisible && companions.count > 1 ? 128 : 0
            height: settings.petsVisible && companions.count > 1 ? 142 : 0
        }
        Region {
            x: settings.petsVisible && companions.count > 2 ? companions.get(2).x : 0
            y: settings.petsVisible && companions.count > 2 ? companions.get(2).y : 0
            width: settings.petsVisible && companions.count > 2 ? 128 : 0
            height: settings.petsVisible && companions.count > 2 ? 142 : 0
        }
        Region {
            x: settings.petsVisible && companions.count > 3 ? companions.get(3).x : 0
            y: settings.petsVisible && companions.count > 3 ? companions.get(3).y : 0
            width: settings.petsVisible && companions.count > 3 ? 128 : 0
            height: settings.petsVisible && companions.count > 3 ? 142 : 0
        }
        Region {
            x: settings.petsVisible && companions.count > 4 ? companions.get(4).x : 0
            y: settings.petsVisible && companions.count > 4 ? companions.get(4).y : 0
            width: settings.petsVisible && companions.count > 4 ? 128 : 0
            height: settings.petsVisible && companions.count > 4 ? 142 : 0
        }
        Region {
            x: settings.petsVisible && companions.count > 5 ? companions.get(5).x : 0
            y: settings.petsVisible && companions.count > 5 ? companions.get(5).y : 0
            width: settings.petsVisible && companions.count > 5 ? 128 : 0
            height: settings.petsVisible && companions.count > 5 ? 142 : 0
        }
        Region {
            x: settings.petsVisible && companions.count > 6 ? companions.get(6).x : 0
            y: settings.petsVisible && companions.count > 6 ? companions.get(6).y : 0
            width: settings.petsVisible && companions.count > 6 ? 128 : 0
            height: settings.petsVisible && companions.count > 6 ? 142 : 0
        }
        Region {
            x: settings.petsVisible && companions.count > 7 ? companions.get(7).x : 0
            y: settings.petsVisible && companions.count > 7 ? companions.get(7).y : 0
            width: settings.petsVisible && companions.count > 7 ? 128 : 0
            height: settings.petsVisible && companions.count > 7 ? 142 : 0
        }
        Region {
            x: settings.petsVisible && companions.count > 8 ? companions.get(8).x : 0
            y: settings.petsVisible && companions.count > 8 ? companions.get(8).y : 0
            width: settings.petsVisible && companions.count > 8 ? 128 : 0
            height: settings.petsVisible && companions.count > 8 ? 142 : 0
        }
        Region {
            x: settings.petsVisible && companions.count > 9 ? companions.get(9).x : 0
            y: settings.petsVisible && companions.count > 9 ? companions.get(9).y : 0
            width: settings.petsVisible && companions.count > 9 ? 128 : 0
            height: settings.petsVisible && companions.count > 9 ? 142 : 0
        }
        Region {
            x: settings.petsVisible && companions.count > 10 ? companions.get(10).x : 0
            y: settings.petsVisible && companions.count > 10 ? companions.get(10).y : 0
            width: settings.petsVisible && companions.count > 10 ? 128 : 0
            height: settings.petsVisible && companions.count > 10 ? 142 : 0
        }
        Region {
            x: settings.petsVisible && companions.count > 11 ? companions.get(11).x : 0
            y: settings.petsVisible && companions.count > 11 ? companions.get(11).y : 0
            width: settings.petsVisible && companions.count > 11 ? 128 : 0
            height: settings.petsVisible && companions.count > 11 ? 142 : 0
        }
        Region {
            x: settings.petsVisible && companions.count > 12 ? companions.get(12).x : 0
            y: settings.petsVisible && companions.count > 12 ? companions.get(12).y : 0
            width: settings.petsVisible && companions.count > 12 ? 128 : 0
            height: settings.petsVisible && companions.count > 12 ? 142 : 0
        }
        Region {
            x: settings.petsVisible && companions.count > 13 ? companions.get(13).x : 0
            y: settings.petsVisible && companions.count > 13 ? companions.get(13).y : 0
            width: settings.petsVisible && companions.count > 13 ? 128 : 0
            height: settings.petsVisible && companions.count > 13 ? 142 : 0
        }
        Region {
            x: settings.petsVisible && companions.count > 14 ? companions.get(14).x : 0
            y: settings.petsVisible && companions.count > 14 ? companions.get(14).y : 0
            width: settings.petsVisible && companions.count > 14 ? 128 : 0
            height: settings.petsVisible && companions.count > 14 ? 142 : 0
        }
        Region {
            x: settings.petsVisible && companions.count > 15 ? companions.get(15).x : 0
            y: settings.petsVisible && companions.count > 15 ? companions.get(15).y : 0
            width: settings.petsVisible && companions.count > 15 ? 128 : 0
            height: settings.petsVisible && companions.count > 15 ? 142 : 0
        }
    }

    property var species: [
        "cat", "dog", "fox", "bunny", "frog", "duck",
        "ghost", "slime", "penguin", "dragon", "robot",
        "raccoon", "owl", "capybara", "red-panda", "axolotl",
        "bee", "bat", "panda", "unicorn",
        "mushroom", "demon", "alien", "drone"
    ]
    property var palettes: ({
        cat: "#24242d", dog: "#b97845", fox: "#d87936",
        bunny: "#e9d9d0", frog: "#68bd78", duck: "#f2cf4d",
        ghost: "#d8e7ff", slime: "#8cdbbc", penguin: "#39465b",
        dragon: "#8c75c8", robot: "#91a8bb",
        raccoon: "#85858d", owl: "#a98761", capybara: "#a87955",
        "red-panda": "#c66d42", axolotl: "#ef9bb5", bee: "#e8bf36",
        bat: "#5d536f", panda: "#f0eee8", unicorn: "#d7b9ef",
        mushroom: "#e58a91", demon: "#8060b5", alien: "#91d66d", drone: "#8bb8d0"
    })
    property int nextId: 0
    property var petNames: [
        "Mochi", "Pickles", "Miso", "Biscuit", "Pixel", "Noodle",
        "Pebble", "Waffles", "Sprout", "Boba", "Pudding", "Orbit",
        "Toast", "Muffin", "Pippin", "Bean", "Cosmo", "Cricket"
    ]
    property var moods: ["curious", "sleepy", "happy", "zoomies"]

    PersistentProperties {
        id: settings
        reloadableId: "caelestiaDesktopCompanionsSettings"
        property bool paused: false
        property bool petsVisible: true
        property bool showNames: false
        property bool ambientEffects: false
        property real movementSpeed: 1.0
}

    ListModel {
        id: companions
    }

    function addCompanion(kind, flying) {
        // Bound the number of active hit regions and keep the overlay light.
        if (companions.count >= 16)
            companions.remove(0)
        var w = Math.max(140, root.width - 130)
        var h = Math.max(140, root.height - 150)
        companions.append({
            kind: kind,
            x: 30 + Math.random() * Math.max(1, w - 30),
            y: flying ? Math.max(70, root.height * 0.42) : Math.max(48, root.height - 166),
            flying: flying,
            direction: Math.random() < 0.5 ? -1 : 1,
            name: petNames[Math.floor(Math.random() * petNames.length)],
            mood: moods[Math.floor(Math.random() * moods.length)],
            phase: Math.random() * 6.28,
            speed: 0.65 + Math.random() * 0.55,
            scale: 1.08
        })
        nextId += 1
        
    }

    function addRandom() {
        var kind = species[Math.floor(Math.random() * species.length)]
        addCompanion(kind, false)
    }

    function moveCompanion(index, dx, dy) {
        if (index < 0 || index >= companions.count)
            return
        var p = companions.get(index)
        companions.setProperty(index, "x", Math.max(0, Math.min(root.width - 132, p.x + dx)))
        companions.setProperty(index, "y", Math.max(0, Math.min(root.height - 145, p.y + dy)))
        
    }

    function toggleFlight(index) {
        if (index < 0 || index >= companions.count)
            return
        var p = companions.get(index)
        companions.setProperty(index, "flying", !p.flying)
        
    }

    function spriteIndex(index) {
        var pet = companions.get(index)
        if (pet.kind === "cat" && pet.flying)
            return 20
        var cell = root.species.indexOf(pet.kind)
        return cell > 19 ? cell + 1 : cell
    }

    Repeater {
        model: companions
        delegate: Item {
            id: hitTarget
            required property int index
            x: companions.get(index).x
            y: companions.get(index).y
            width: 128
            height: 142
            visible: settings.petsVisible
            z: 2

            Image {
                id: sprite
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.top: parent.top
                width: 128
                height: 128
                source: Qt.resolvedUrl("assets/pets/companions.svg")
                sourceSize: Qt.size(640, 2560)
                sourceClipRect: {
                    var speciesCell = root.spriteIndex(hitTarget.index)
                    var frame = Math.floor((companions.get(hitTarget.index).phase * 2.0) % 4)
                    var cell = speciesCell * 4 + frame
                    return Qt.rect((cell % 5) * 128, Math.floor(cell / 5) * 128, 128, 128)
                }
                fillMode: Image.PreserveAspectFit
                smooth: true
                mipmap: true
                mirror: companions.get(hitTarget.index).direction < 0 && !companions.get(hitTarget.index).flying
                scale: companions.get(hitTarget.index).scale *
                       (1 + Math.sin(companions.get(hitTarget.index).phase * 2) * 0.018)
                rotation: companions.get(hitTarget.index).flying
                          ? Math.sin(companions.get(hitTarget.index).phase) * 4
                          : Math.sin(companions.get(hitTarget.index).phase * 1.4) * 1.1
            }

            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.bottom: parent.bottom
                anchors.bottomMargin: 1
                text: settings.showNames ? companions.get(hitTarget.index).name : ""
                color: "#fff7ff"
                font.pixelSize: 10
                font.bold: true
                style: Text.Outline
                styleColor: "#282239"
            }

            Text {
                x: 7
                y: 12
                visible: settings.ambientEffects
                text: "✦"
                color: "#e7c7ff"
                font.pixelSize: 15
                opacity: 0.8
            }

            property real pressX: 0
            property real pressY: 0

            MouseArea {
                anchors.fill: parent
                acceptedButtons: Qt.LeftButton | Qt.RightButton
                onPressed: function(mouse) {
                    hitTarget.pressX = mouse.x
                    hitTarget.pressY = mouse.y
                }
                onPositionChanged: function(mouse) {
                    if (pressed) {
                        root.moveCompanion(hitTarget.index,
                                           mouse.x - hitTarget.pressX,
                                           mouse.y - hitTarget.pressY)
                    }
                }
                onClicked: function(mouse) {
                    if (mouse.button === Qt.RightButton)
                        companions.remove(hitTarget.index)
                    else
                        root.toggleFlight(hitTarget.index)
                }
                cursorShape: Qt.OpenHandCursor
            }
        }
    }

    Timer {
        interval: 32
        running: !settings.paused && settings.petsVisible
        repeat: true
        onTriggered: {
            for (var i = 0; i < companions.count; ++i) {
                var p = companions.get(i)
                var moodPace = p.mood === "sleepy" ? 0.38 : 1.0
                var phase = p.phase + 0.055 * p.speed * settings.movementSpeed * moodPace
                var x = p.x
                var y = p.y
                var direction = p.direction

                if (p.flying) {
                    x += Math.sin(phase * 0.8) * p.speed * 1.8
                    y += Math.sin(phase * 1.7) * p.speed * 1.25 - 0.22
                } else {
                    x += direction * p.speed * 0.48
                    y = Math.max(48, root.height - 166 + Math.sin(phase * 2.0) * 0.6)
                    if (x < 8) {
                        x = 8
                        direction = 1
                    } else if (x > root.width - 136) {
                        x = root.width - 136
                        direction = -1
                    }
                }

                if (p.flying) {
                    if (x < 4 || x > root.width - 132)
                        x = Math.max(4, Math.min(root.width - 100, x))
                    if (y < 48 || y > root.height - 145)
                        y = Math.max(48, Math.min(root.height - 105, y))
                }

                companions.setProperty(i, "phase", phase)
                companions.setProperty(i, "direction", direction)
                companions.setProperty(i, "x", x)
                companions.setProperty(i, "y", y)
            }
            
        }
    }

    Rectangle {
        id: toolbar
        z: 10
        anchors.top: parent.top
        anchors.right: parent.right
        anchors.topMargin: 18
        anchors.rightMargin: 18
        width: controls.implicitWidth + 22
        height: 44
        radius: 22
        color: "#dd202431"
        border.color: "#667b8da8"

        Row {
            id: controls
            anchors.centerIn: parent
            spacing: 7

            Rectangle {
                width: 76
                height: 30
                radius: 15
                color: chooseFriend.containsMouse ? "#596b83" : "#39475c"
                Text { anchors.centerIn: parent; text: "Choose"; color: "white"; font.pixelSize: 12 }
                MouseArea { id: chooseFriend; anchors.fill: parent; hoverEnabled: true; onClicked: speciesPanel.visible = !speciesPanel.visible }
            }
            Rectangle {
                width: 104
                height: 30
                radius: 15
                color: addFriend.containsMouse ? "#596b83" : "#39475c"
                Text { anchors.centerIn: parent; text: "＋ Friend"; color: "white"; font.pixelSize: 12 }
                MouseArea { id: addFriend; anchors.fill: parent; hoverEnabled: true; onClicked: root.addRandom() }
            }
            Rectangle {
                width: 112
                height: 30
                radius: 15
                color: jetpack.containsMouse ? "#8b572d" : "#704526"
                Text { anchors.centerIn: parent; text: "🚀 Jetpack cat"; color: "white"; font.pixelSize: 12 }
                MouseArea { id: jetpack; anchors.fill: parent; hoverEnabled: true; onClicked: root.addCompanion("cat", true) }
            }
            Rectangle {
                width: 34
                height: 30
                radius: 15
                color: pauseButton.containsMouse ? "#596b83" : "#39475c"
                Text { anchors.centerIn: parent; text: settings.paused ? "▶" : "Ⅱ"; color: "white"; font.pixelSize: 15 }
                MouseArea { id: pauseButton; anchors.fill: parent; hoverEnabled: true; onClicked: settings.paused = !settings.paused }
            }
            Rectangle {
                width: 34
                height: 30
                radius: 15
                color: settingsButton.containsMouse ? "#596b83" : "#39475c"
                Text { anchors.centerIn: parent; text: "⚙"; color: "white"; font.pixelSize: 16 }
                MouseArea { id: settingsButton; anchors.fill: parent; hoverEnabled: true; onClicked: settingsPanel.visible = !settingsPanel.visible }
            }
            Rectangle {
                width: 30
                height: 30
                radius: 15
                color: hideButton.containsMouse ? "#a54b55" : "#743c49"
                Text { anchors.centerIn: parent; text: settings.petsVisible ? "◉" : "○"; color: "white"; font.pixelSize: 16 }
                MouseArea { id: hideButton; anchors.fill: parent; hoverEnabled: true; onClicked: settings.petsVisible = !settings.petsVisible }
            }
        }
    }


    Rectangle {
        id: speciesPanel
        z: 11
        visible: false
        anchors.top: toolbar.bottom
        anchors.right: toolbar.right
        anchors.topMargin: 8
        width: 278
        height: 310
        radius: 16
        color: "#ee202431"
        border.color: "#667b8da8"

        Grid {
            anchors.fill: parent
            anchors.margins: 9
            columns: 3
            spacing: 6

            Repeater {
                model: root.species
                delegate: Rectangle {
                    required property string modelData
                    width: 80
                    height: 29
                    radius: 9
                    color: speciesButton.containsMouse ? "#596b83" : "#39475c"
                    Text {
                        anchors.centerIn: parent
                        text: modelData.charAt(0).toUpperCase() + modelData.slice(1)
                        color: "white"
                        font.pixelSize: 11
                    }
                    MouseArea {
                        id: speciesButton
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: {
                            root.addCompanion(modelData, false)
                            speciesPanel.visible = false
                        }
                    }
                }
            }
        }
    }

    Rectangle {
        id: settingsPanel
        z: 12
        visible: false
        anchors.top: toolbar.bottom
        anchors.right: toolbar.right
        anchors.topMargin: 8
        width: 224
        height: 158
        radius: 16
        color: "#ee202431"
        border.color: "#667b8da8"

        Grid {
            anchors.fill: parent
            anchors.margins: 10
            columns: 2
            spacing: 8

            Rectangle {
                width: 94; height: 30; radius: 9
                color: namesToggle.containsMouse ? "#596b83" : "#39475c"
                Text { anchors.centerIn: parent; text: "Names: " + (settings.showNames ? "On" : "Off"); color: "white"; font.pixelSize: 11 }
                MouseArea { id: namesToggle; anchors.fill: parent; hoverEnabled: true; onClicked: settings.showNames = !settings.showNames }
            }
            Rectangle {
                width: 94; height: 30; radius: 9
                color: sparklesToggle.containsMouse ? "#596b83" : "#39475c"
                Text { anchors.centerIn: parent; text: "Sparkles: " + (settings.ambientEffects ? "On" : "Off"); color: "white"; font.pixelSize: 11 }
                MouseArea { id: sparklesToggle; anchors.fill: parent; hoverEnabled: true; onClicked: settings.ambientEffects = !settings.ambientEffects }
            }
            Rectangle {
                width: 94; height: 30; radius: 9
                color: speedDown.containsMouse ? "#596b83" : "#39475c"
                Text { anchors.centerIn: parent; text: "Speed −"; color: "white"; font.pixelSize: 11 }
                MouseArea { id: speedDown; anchors.fill: parent; hoverEnabled: true; onClicked: settings.movementSpeed = Math.max(0.35, settings.movementSpeed - 0.15) }
            }
            Rectangle {
                width: 94; height: 30; radius: 9
                color: speedUp.containsMouse ? "#596b83" : "#39475c"
                Text { anchors.centerIn: parent; text: "Speed +"; color: "white"; font.pixelSize: 11 }
                MouseArea { id: speedUp; anchors.fill: parent; hoverEnabled: true; onClicked: settings.movementSpeed = Math.min(2.0, settings.movementSpeed + 0.15) }
            }
            Rectangle {
                width: 94; height: 30; radius: 9
                color: clearPets.containsMouse ? "#a54b55" : "#743c49"
                Text { anchors.centerIn: parent; text: "Clear pets"; color: "white"; font.pixelSize: 11 }
                MouseArea { id: clearPets; anchors.fill: parent; hoverEnabled: true; onClicked: companions.clear() }
            }
            Rectangle {
                width: 94; height: 30; radius: 9
                color: closeSettings.containsMouse ? "#596b83" : "#39475c"
                Text { anchors.centerIn: parent; text: "Done"; color: "white"; font.pixelSize: 11 }
                MouseArea { id: closeSettings; anchors.fill: parent; hoverEnabled: true; onClicked: settingsPanel.visible = false }
            }
        }
    }

    Component.onCompleted: {
        // Start with one companion, as a traditional Shimeji does.
        addCompanion("cat", false)
    }
}
