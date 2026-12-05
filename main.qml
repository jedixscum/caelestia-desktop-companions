import QtQuick
import Quickshell
import Quickshell.Wayland

// Source-only desktop companions. All characters are drawn locally with Canvas.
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
            width: settings.petsVisible && companions.count > 0 ? 94 : 0
            height: settings.petsVisible && companions.count > 0 ? 92 : 0
        }
        Region {
            x: settings.petsVisible && companions.count > 1 ? companions.get(1).x : 0
            y: settings.petsVisible && companions.count > 1 ? companions.get(1).y : 0
            width: settings.petsVisible && companions.count > 1 ? 94 : 0
            height: settings.petsVisible && companions.count > 1 ? 92 : 0
        }
        Region {
            x: settings.petsVisible && companions.count > 2 ? companions.get(2).x : 0
            y: settings.petsVisible && companions.count > 2 ? companions.get(2).y : 0
            width: settings.petsVisible && companions.count > 2 ? 94 : 0
            height: settings.petsVisible && companions.count > 2 ? 92 : 0
        }
        Region {
            x: settings.petsVisible && companions.count > 3 ? companions.get(3).x : 0
            y: settings.petsVisible && companions.count > 3 ? companions.get(3).y : 0
            width: settings.petsVisible && companions.count > 3 ? 94 : 0
            height: settings.petsVisible && companions.count > 3 ? 92 : 0
        }
        Region {
            x: settings.petsVisible && companions.count > 4 ? companions.get(4).x : 0
            y: settings.petsVisible && companions.count > 4 ? companions.get(4).y : 0
            width: settings.petsVisible && companions.count > 4 ? 94 : 0
            height: settings.petsVisible && companions.count > 4 ? 92 : 0
        }
        Region {
            x: settings.petsVisible && companions.count > 5 ? companions.get(5).x : 0
            y: settings.petsVisible && companions.count > 5 ? companions.get(5).y : 0
            width: settings.petsVisible && companions.count > 5 ? 94 : 0
            height: settings.petsVisible && companions.count > 5 ? 92 : 0
        }
        Region {
            x: settings.petsVisible && companions.count > 6 ? companions.get(6).x : 0
            y: settings.petsVisible && companions.count > 6 ? companions.get(6).y : 0
            width: settings.petsVisible && companions.count > 6 ? 94 : 0
            height: settings.petsVisible && companions.count > 6 ? 92 : 0
        }
        Region {
            x: settings.petsVisible && companions.count > 7 ? companions.get(7).x : 0
            y: settings.petsVisible && companions.count > 7 ? companions.get(7).y : 0
            width: settings.petsVisible && companions.count > 7 ? 94 : 0
            height: settings.petsVisible && companions.count > 7 ? 92 : 0
        }
        Region {
            x: settings.petsVisible && companions.count > 8 ? companions.get(8).x : 0
            y: settings.petsVisible && companions.count > 8 ? companions.get(8).y : 0
            width: settings.petsVisible && companions.count > 8 ? 94 : 0
            height: settings.petsVisible && companions.count > 8 ? 92 : 0
        }
        Region {
            x: settings.petsVisible && companions.count > 9 ? companions.get(9).x : 0
            y: settings.petsVisible && companions.count > 9 ? companions.get(9).y : 0
            width: settings.petsVisible && companions.count > 9 ? 94 : 0
            height: settings.petsVisible && companions.count > 9 ? 92 : 0
        }
        Region {
            x: settings.petsVisible && companions.count > 10 ? companions.get(10).x : 0
            y: settings.petsVisible && companions.count > 10 ? companions.get(10).y : 0
            width: settings.petsVisible && companions.count > 10 ? 94 : 0
            height: settings.petsVisible && companions.count > 10 ? 92 : 0
        }
        Region {
            x: settings.petsVisible && companions.count > 11 ? companions.get(11).x : 0
            y: settings.petsVisible && companions.count > 11 ? companions.get(11).y : 0
            width: settings.petsVisible && companions.count > 11 ? 94 : 0
            height: settings.petsVisible && companions.count > 11 ? 92 : 0
        }
        Region {
            x: settings.petsVisible && companions.count > 12 ? companions.get(12).x : 0
            y: settings.petsVisible && companions.count > 12 ? companions.get(12).y : 0
            width: settings.petsVisible && companions.count > 12 ? 94 : 0
            height: settings.petsVisible && companions.count > 12 ? 92 : 0
        }
        Region {
            x: settings.petsVisible && companions.count > 13 ? companions.get(13).x : 0
            y: settings.petsVisible && companions.count > 13 ? companions.get(13).y : 0
            width: settings.petsVisible && companions.count > 13 ? 94 : 0
            height: settings.petsVisible && companions.count > 13 ? 92 : 0
        }
        Region {
            x: settings.petsVisible && companions.count > 14 ? companions.get(14).x : 0
            y: settings.petsVisible && companions.count > 14 ? companions.get(14).y : 0
            width: settings.petsVisible && companions.count > 14 ? 94 : 0
            height: settings.petsVisible && companions.count > 14 ? 92 : 0
        }
        Region {
            x: settings.petsVisible && companions.count > 15 ? companions.get(15).x : 0
            y: settings.petsVisible && companions.count > 15 ? companions.get(15).y : 0
            width: settings.petsVisible && companions.count > 15 ? 94 : 0
            height: settings.petsVisible && companions.count > 15 ? 92 : 0
        }
    }

    property var species: [
        "cat", "dog", "fox", "bunny", "frog", "duck",
        "ghost", "slime", "penguin", "dragon", "robot",
        "raccoon", "owl", "capybara", "red-panda", "axolotl",
        "bee", "bat", "panda", "unicorn"
    ]
    property var palettes: ({
        cat: "#24242d", dog: "#b97845", fox: "#d87936",
        bunny: "#e9d9d0", frog: "#68bd78", duck: "#f2cf4d",
        ghost: "#d8e7ff", slime: "#8cdbbc", penguin: "#39465b",
        dragon: "#8c75c8", robot: "#91a8bb",
        raccoon: "#85858d", owl: "#a98761", capybara: "#a87955",
        "red-panda": "#c66d42", axolotl: "#ef9bb5", bee: "#e8bf36",
        bat: "#5d536f", panda: "#f0eee8", unicorn: "#d7b9ef"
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
        property bool showNames: true
        property bool ambientEffects: true
        property real movementSpeed: 1.0
        onPetsVisibleChanged: canvas.requestPaint()
        onShowNamesChanged: canvas.requestPaint()
        onAmbientEffectsChanged: canvas.requestPaint()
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
            y: 70 + Math.random() * Math.max(1, h - 70),
            flying: flying,
            name: petNames[Math.floor(Math.random() * petNames.length)],
            mood: moods[Math.floor(Math.random() * moods.length)],
            phase: Math.random() * 6.28,
            speed: 0.65 + Math.random() * 1.15,
            scale: 0.82 + Math.random() * 0.32
        })
        nextId += 1
        canvas.requestPaint()
    }

    function addRandom() {
        var kind = species[Math.floor(Math.random() * species.length)]
        addCompanion(kind, false)
    }

    function moveCompanion(index, dx, dy) {
        if (index < 0 || index >= companions.count)
            return
        var p = companions.get(index)
        companions.setProperty(index, "x", Math.max(0, Math.min(root.width - 90, p.x + dx)))
        companions.setProperty(index, "y", Math.max(0, Math.min(root.height - 90, p.y + dy)))
        canvas.requestPaint()
    }

    function toggleFlight(index) {
        if (index < 0 || index >= companions.count)
            return
        var p = companions.get(index)
        companions.setProperty(index, "flying", !p.flying)
        canvas.requestPaint()
    }

    function drawPet(ctx, p) {
        var cx = p.x + 47
        var cy = p.y + 43 + Math.sin(p.phase) * (p.flying ? 5 : 1.8)
        var body = palettes[p.kind] || "#777777"
        var light = p.kind === "cat" ? "#777787" : "#f3e8d7"
        var dark = "#292b38"

        ctx.save()
        ctx.translate(cx, cy)
        ctx.scale(p.scale, p.scale)

        // Shadow
        ctx.globalAlpha = p.flying ? 0.12 : 0.22
        ctx.fillStyle = "#111111"
        ctx.beginPath()
        ctx.ellipse(0, 29, p.flying ? 18 : 25, 5, 0, 0, Math.PI * 2)
        ctx.fill()
        ctx.globalAlpha = 1

        // Tail
        ctx.strokeStyle = body
        ctx.lineWidth = 7
        ctx.lineCap = "round"
        ctx.beginPath()
        ctx.moveTo(18, 9)
        ctx.quadraticCurveTo(34, 1, 27, -13)
        ctx.stroke()

        // Jetpack, straps and animated exhaust
        if (p.kind === "cat" && p.flying) {
            ctx.fillStyle = "#8997aa"
            ctx.fillRect(-28, -10, 10, 27)
            ctx.fillStyle = "#d3d9e2"
            ctx.fillRect(-30, -14, 14, 7)
            ctx.fillStyle = "#ff9f43"
            ctx.beginPath()
            ctx.moveTo(-25, 17)
            ctx.lineTo(-32, 31 + Math.sin(p.phase * 3) * 4)
            ctx.lineTo(-20, 27)
            ctx.closePath()
            ctx.fill()
            ctx.fillStyle = "#ffe28a"
            ctx.beginPath()
            ctx.moveTo(-25, 18)
            ctx.lineTo(-27, 27 + Math.sin(p.phase * 3) * 3)
            ctx.lineTo(-22, 25)
            ctx.closePath()
            ctx.fill()
            ctx.fillStyle = "#b9c6d5"
            ctx.fillRect(-29, -8, 3, 17)
        }

        // Body
        ctx.fillStyle = body
        ctx.beginPath()
        ctx.ellipse(0, 8, 24, 22, 0, 0, Math.PI * 2)
        ctx.fill()

        // Face / head
        ctx.beginPath()
        ctx.arc(0, -13, 21, 0, Math.PI * 2)
        ctx.fill()

        // Ears
        ctx.fillStyle = body
        ctx.beginPath()
        if (p.kind === "bunny") {
            ctx.ellipse(-10, -38, 6, 17, -0.18, 0, Math.PI * 2)
            ctx.ellipse(10, -38, 6, 17, 0.18, 0, Math.PI * 2)
        } else if (p.kind === "duck") {
            ctx.ellipse(-14, -28, 5, 7, 0, 0, Math.PI * 2)
            ctx.ellipse(14, -28, 5, 7, 0, 0, Math.PI * 2)
        } else {
            ctx.moveTo(-19, -25)
            ctx.lineTo(-17, -43)
            ctx.lineTo(-5, -30)
            ctx.closePath()
            ctx.moveTo(19, -25)
            ctx.lineTo(17, -43)
            ctx.lineTo(5, -30)
            ctx.closePath()
        }
        ctx.fill()

        // Belly patch
        ctx.fillStyle = light
        ctx.globalAlpha = 0.82
        ctx.beginPath()
        ctx.ellipse(0, 13, 13, 12, 0, 0, Math.PI * 2)
        ctx.fill()
        ctx.globalAlpha = 1

        // Expressive eyes: sleepy companions blink with little curved lines.
        ctx.fillStyle = dark
        ctx.strokeStyle = dark
        ctx.lineWidth = 2
        ctx.beginPath()
        if (p.mood === "sleepy") {
            ctx.moveTo(-10, -14)
            ctx.quadraticCurveTo(-7, -10, -4, -14)
            ctx.moveTo(4, -14)
            ctx.quadraticCurveTo(7, -10, 10, -14)
            ctx.stroke()
        } else {
            ctx.arc(-7, -15, 2.5, 0, Math.PI * 2)
            ctx.arc(7, -15, 2.5, 0, Math.PI * 2)
            ctx.fill()
        }

        // Nose / beak / mouth
        if (p.kind === "duck") {
            ctx.fillStyle = "#e99c35"
            ctx.beginPath()
            ctx.moveTo(-5, -8)
            ctx.lineTo(7, -8)
            ctx.lineTo(1, -2)
            ctx.closePath()
            ctx.fill()
        } else {
            ctx.fillStyle = p.kind === "cat" ? "#e9a6b7" : "#473c43"
            ctx.beginPath()
            ctx.arc(0, -7, 2.2, 0, Math.PI * 2)
            ctx.fill()
            ctx.strokeStyle = dark
            ctx.lineWidth = 1.3
            ctx.beginPath()
            ctx.moveTo(0, -5)
            ctx.lineTo(0, -1)
            ctx.stroke()
        }

        // Feet
        ctx.fillStyle = p.kind === "duck" ? "#e99c35" : body
        ctx.beginPath()
        ctx.ellipse(-12, 27, 8, 4, 0, 0, Math.PI * 2)
        ctx.ellipse(12, 27, 8, 4, 0, 0, Math.PI * 2)
        ctx.fill()

        // Ghost sheet / slime sparkle / robot antenna / dragon horns
        if (p.kind === "ghost") {
            ctx.fillStyle = "#ffffff"
            ctx.globalAlpha = 0.28
            ctx.beginPath()
            ctx.arc(0, -13, 18, Math.PI, Math.PI * 2)
            ctx.fill()
            ctx.globalAlpha = 1
        } else if (p.kind === "slime") {
            ctx.fillStyle = "#effff7"
            ctx.beginPath()
            ctx.arc(13, -30, 3, 0, Math.PI * 2)
            ctx.fill()
        } else if (p.kind === "robot") {
            ctx.strokeStyle = "#dce8f4"
            ctx.lineWidth = 2
            ctx.beginPath()
            ctx.moveTo(0, -33)
            ctx.lineTo(0, -42)
            ctx.stroke()
            ctx.fillStyle = "#ff7777"
            ctx.beginPath()
            ctx.arc(0, -44, 3, 0, Math.PI * 2)
            ctx.fill()
        } else if (p.kind === "dragon") {
            ctx.fillStyle = "#d5b4ef"
            ctx.beginPath()
            ctx.moveTo(-12, -30)
            ctx.lineTo(-19, -43)
            ctx.lineTo(-4, -32)
            ctx.moveTo(12, -30)
            ctx.lineTo(19, -43)
            ctx.lineTo(4, -32)
            ctx.fill()
        }

        // Species-specific silhouettes and markings.
        if (p.kind === "raccoon") {
            ctx.fillStyle = "#343541"
            ctx.beginPath()
            ctx.ellipse(-8, -15, 7, 5, -0.12, 0, Math.PI * 2)
            ctx.ellipse(8, -15, 7, 5, 0.12, 0, Math.PI * 2)
            ctx.fill()
            ctx.fillStyle = "#f1e5d6"
            ctx.beginPath()
            ctx.arc(0, -7, 2, 0, Math.PI * 2)
            ctx.fill()
        } else if (p.kind === "owl") {
            ctx.fillStyle = "#f5e6c9"
            ctx.beginPath()
            ctx.arc(-9, -15, 7, 0, Math.PI * 2)
            ctx.arc(9, -15, 7, 0, Math.PI * 2)
            ctx.fill()
            ctx.fillStyle = "#d99b45"
            ctx.beginPath()
            ctx.moveTo(-3, -7)
            ctx.lineTo(3, -7)
            ctx.lineTo(0, -2)
            ctx.closePath()
            ctx.fill()
        } else if (p.kind === "axolotl") {
            ctx.strokeStyle = "#f49bb8"
            ctx.lineWidth = 4
            for (var g = -1; g <= 1; ++g) {
                ctx.beginPath()
                ctx.moveTo(-17, -17 + g * 4)
                ctx.lineTo(-27, -22 + g * 7)
                ctx.stroke()
                ctx.beginPath()
                ctx.moveTo(17, -17 + g * 4)
                ctx.lineTo(27, -22 + g * 7)
                ctx.stroke()
            }
        } else if (p.kind === "bee") {
            ctx.fillStyle = "#fff4d6"
            ctx.globalAlpha = 0.82
            ctx.beginPath()
            ctx.ellipse(-13, -28, 8, 12, -0.65, 0, Math.PI * 2)
            ctx.ellipse(13, -28, 8, 12, 0.65, 0, Math.PI * 2)
            ctx.fill()
            ctx.globalAlpha = 1
            ctx.strokeStyle = "#443c31"
            ctx.lineWidth = 5
            ctx.beginPath()
            ctx.moveTo(-14, 7)
            ctx.lineTo(14, 7)
            ctx.stroke()
        } else if (p.kind === "bat") {
            ctx.fillStyle = "#51465f"
            ctx.beginPath()
            ctx.moveTo(-16, 1)
            ctx.lineTo(-34, -11)
            ctx.lineTo(-29, 9)
            ctx.lineTo(-17, 17)
            ctx.moveTo(16, 1)
            ctx.lineTo(34, -11)
            ctx.lineTo(29, 9)
            ctx.lineTo(17, 17)
            ctx.closePath()
            ctx.fill()
        } else if (p.kind === "panda") {
            ctx.fillStyle = "#292b35"
            ctx.beginPath()
            ctx.ellipse(-8, -15, 5, 7, -0.25, 0, Math.PI * 2)
            ctx.ellipse(8, -15, 5, 7, 0.25, 0, Math.PI * 2)
            ctx.arc(-16, -31, 7, 0, Math.PI * 2)
            ctx.arc(16, -31, 7, 0, Math.PI * 2)
            ctx.fill()
        } else if (p.kind === "unicorn") {
            ctx.fillStyle = "#f6dc83"
            ctx.beginPath()
            ctx.moveTo(-4, -30)
            ctx.lineTo(0, -49)
            ctx.lineTo(5, -30)
            ctx.closePath()
            ctx.fill()
            ctx.strokeStyle = "#ffffff"
            ctx.lineWidth = 2
            ctx.beginPath()
            ctx.moveTo(-1, -33)
            ctx.lineTo(2, -43)
            ctx.stroke()
        } else if (p.kind === "capybara") {
            ctx.fillStyle = "#4a3429"
            ctx.beginPath()
            ctx.arc(-10, -27, 3, 0, Math.PI * 2)
            ctx.arc(10, -27, 3, 0, Math.PI * 2)
            ctx.fill()
        } else if (p.kind === "red-panda") {
            ctx.strokeStyle = "#f1c7a3"
            ctx.lineWidth = 3
            for (var stripe = 0; stripe < 3; ++stripe) {
                ctx.beginPath()
                ctx.moveTo(22 + stripe * 2, 2 + stripe * 3)
                ctx.lineTo(29 + stripe * 2, -2 + stripe * 3)
                ctx.stroke()
            }
        }

        if (settings.ambientEffects) {
            ctx.fillStyle = "#fff1b8"
            ctx.globalAlpha = 0.72
            ctx.beginPath()
            ctx.arc(-31, -29 + Math.sin(p.phase * 2) * 3, 2, 0, Math.PI * 2)
            ctx.arc(31, -3 + Math.cos(p.phase * 1.7) * 3, 1.7, 0, Math.PI * 2)
            ctx.fill()
            ctx.globalAlpha = 1
        }

        if (settings.showNames) {
            ctx.font = "bold 10px sans-serif"
            ctx.textAlign = "center"
            ctx.fillStyle = "#ffffff"
            ctx.shadowColor = "#171923"
            ctx.shadowBlur = 4
            ctx.fillText(p.name + " · " + p.mood, 0, 54)
            ctx.shadowBlur = 0
        }

        ctx.restore()
    }

    Canvas {
        id: canvas
        anchors.fill: parent
        renderStrategy: Canvas.Cooperative
        onPaint: {
            var ctx = getContext("2d")
            ctx.clearRect(0, 0, width, height)
            if (settings.petsVisible) {
                for (var i = 0; i < companions.count; ++i)
                    root.drawPet(ctx, companions.get(i))
            }
        }
    }

    Repeater {
        model: companions
        delegate: Item {
            id: hitTarget
            required property int index
            x: companions.get(index).x
            y: companions.get(index).y
            width: 94
            height: 92
            visible: settings.petsVisible
            z: 2

            property real pressX: 0
            property real pressY: 0

            MouseArea {
                anchors.fill: parent
                acceptedButtons: Qt.LeftButton | Qt.RightButton
                onPressed: {
                    hitTarget.pressX = mouse.x
                    hitTarget.pressY = mouse.y
                }
                onPositionChanged: {
                    if (pressed) {
                        root.moveCompanion(hitTarget.index,
                                           mouse.x - hitTarget.pressX,
                                           mouse.y - hitTarget.pressY)
                    }
                }
                onClicked: {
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
                var direction = 1

                if (p.flying) {
                    x += Math.sin(phase * 0.8) * p.speed * 1.8
                    y += Math.sin(phase * 1.7) * p.speed * 1.25 - 0.22
                } else {
                    x += Math.sin(phase * 0.55) * p.speed * 0.8
                    y += Math.sin(phase * 1.3) * 0.22
                }

                if (x < 4 || x > root.width - 100)
                    x = Math.max(4, Math.min(root.width - 100, x))
                if (y < 48 || y > root.height - 105)
                    y = Math.max(48, Math.min(root.height - 105, y))

                companions.setProperty(i, "phase", phase)
                companions.setProperty(i, "x", x)
                companions.setProperty(i, "y", y)
            }
            canvas.requestPaint()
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
        height: 260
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
        addCompanion("cat", false)
        addCompanion("dog", false)
        addCompanion("frog", false)
        addCompanion("cat", true)
    }
}
