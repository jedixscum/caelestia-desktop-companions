import QtQuick

Item {
    id: root

    required property rect playArea
    required property string spriteDir

    readonly property real minX: playArea.x
    readonly property real maxX: Math.max(minX, playArea.x + playArea.width - width)
    readonly property real minY: playArea.y
    readonly property real floorY: Math.max(minY, playArea.y + playArea.height - height)

    property real vx: 0
    property real vy: 0
    readonly property real gravity: 1.35

    property bool onGround: false
    property bool dragging: false
    property point dragOffset: Qt.point(0, 0)
    property real lastX: 0
    property real lastY: 0
    property real dragVx: 0
    property real dragVy: 0
    property real walkTarget: -1

    property string currentAnim: "idle"
    property int frameIndex: 0
    property bool facingRight: true

    // These are the original numbered Shimeji frames. Keep the PNGs intact:
    // the animation is a frame selection, never a redraw or sprite-sheet crop.
    function animFrame(anim, index) {
        const frames = {
            idle: [1, 2, 3],
            walk: [42, 43, 44, 45, 46],
            sleep: [20, 21, 20, 21],
            lookUp: [26],
            roll: [4, 5, 6, 7, 8, 9, 10],
            climb: [34, 35, 36],
            tumble: [37],
            eatDonut: [38, 39, 40, 41],
            eatMouse: [30, 31, 32, 33],
            eatIceCream: [15, 16, 17],
            sit: [11, 12, 13, 14]
        };
        const list = frames[anim] || frames.idle;
        return "shime" + list[index % list.length] + ".png";
    }

    function setAnimation(name) {
        currentAnim = name;
        frameIndex = 0;
    }

    function pickIdle() {
        const roll = Math.random();
        if (roll < 0.42)
            setAnimation("idle");
        else if (roll < 0.60)
            setAnimation("lookUp");
        else if (roll < 0.78)
            setAnimation("sleep");
        else
            setAnimation("sit");
    }

    function walkRandom() {
        const margin = Math.min(90, Math.max(0, (maxX - minX) / 4));
        walkTarget = minX + margin + Math.random() * Math.max(0, maxX - minX - margin * 2);
        setAnimation("walk");
        facingRight = walkTarget > root.x;
    }

    function tick(dt) {
        if (dragging)
            return;

        const timeScale = Math.min(3, Math.max(0, dt / 0.030));

        if (!onGround) {
            vy += gravity * timeScale;
            vx *= Math.pow(0.985, timeScale);
        } else if (Math.abs(vx) > 0.1) {
            vx *= Math.pow(0.3, timeScale);
            if (Math.abs(vx) < 0.5)
                vx = 0;
        }

        if (walkTarget >= 0) {
            const dx = walkTarget - root.x;
            if (Math.abs(dx) < 5) {
                walkTarget = -1;
                vx = 0;
                pickIdle();
            } else {
                vx = Math.sign(dx) * 2.1;
                facingRight = vx > 0;
                if (currentAnim !== "walk")
                    setAnimation("walk");
            }
        }

        root.x += vx * timeScale;
        root.y += vy * timeScale;

        if (root.x < minX) {
            root.x = minX;
            vx = Math.abs(vx) * 0.65;
            facingRight = true;
        } else if (root.x > maxX) {
            root.x = maxX;
            vx = -Math.abs(vx) * 0.65;
            facingRight = false;
        }

        if (root.y >= floorY) {
            root.y = floorY;
            if (Math.abs(vy) > 2.2) {
                vy = -vy * 0.38;
                onGround = false;
            } else {
                vy = 0;
                onGround = true;
                if (walkTarget < 0 && Math.abs(vx) < 0.5 && currentAnim === "walk")
                    pickIdle();
                if (walkTarget < 0 && Math.abs(vx) < 0.5 && Math.random() < 0.012 * timeScale)
                    walkRandom();
            }
        } else if (root.y < minY) {
            root.y = minY;
            vy = Math.abs(vy) * 0.45;
        }
    }

    x: minX
    y: floorY
    width: 128
    height: 128

    Component.onCompleted: {
        const margin = Math.min(50, Math.max(0, (maxX - minX) / 3));
        x = minX + margin + Math.random() * Math.max(0, maxX - minX - margin * 2);
        y = floorY;
        onGround = true;
        vx = 0;
        vy = 0;
        pickIdle();
    }

    onDraggingChanged: {
        if (!dragging) {
            vx = dragVx * 1.7;
            vy = dragVy * 1.7;
            if (Math.abs(vx) < 1)
                vx = 0;
            if (Math.abs(vy) < 1)
                vy = 0;
            onGround = false;
            walkTarget = -1;
            pickIdle();
        }
    }

    MouseArea {
        id: grabArea
        anchors.fill: parent
        hoverEnabled: false
        preventStealing: true
        cursorShape: dragging ? Qt.ClosedHandCursor : Qt.OpenHandCursor
        acceptedButtons: Qt.LeftButton

        onPressed: mouse => {
            dragging = true;
            setAnimation("idle");
            walkTarget = -1;
            dragOffset = Qt.point(mouse.x, mouse.y);
            lastX = root.x;
            lastY = root.y;
            dragVx = 0;
            dragVy = 0;
            vx = 0;
            vy = 0;
        }

        onPositionChanged: mouse => {
            if (dragging) {
                const newX = Math.max(minX, Math.min(maxX, root.x + mouse.x - dragOffset.x));
                const newY = Math.max(minY, Math.min(floorY, root.y + mouse.y - dragOffset.y));
                dragVx = newX - lastX;
                dragVy = newY - lastY;
                lastX = newX;
                lastY = newY;
                root.x = newX;
                root.y = newY;
            }
        }

        onReleased: dragging = false
        onCanceled: dragging = false
    }

    Image {
        id: spriteImage
        anchors.fill: parent
        source: root.spriteDir + root.animFrame(root.currentAnim, root.frameIndex)
        sourceSize: Qt.size(128, 128)
        fillMode: Image.PreserveAspectFit
        mirror: root.facingRight
        smooth: false
        mipmap: false
        asynchronous: true
    }

    FrameAnimation {
        running: true
        onTriggered: root.tick(frameTime)
    }

    Timer {
        interval: root.currentAnim === "walk" ? 115 : 230
        repeat: true
        running: !root.dragging
        onTriggered: root.frameIndex++
    }

    Timer {
        interval: 2600 + Math.random() * 4200
        repeat: true
        running: true
        onTriggered: {
            if (!root.dragging && root.onGround && root.walkTarget < 0 && Math.abs(root.vx) < 0.5) {
                const roll = Math.random();
                if (roll < 0.34)
                    root.pickIdle();
                else if (roll < 0.60)
                    root.walkRandom();
                else if (roll < 0.72)
                    root.setAnimation("eatDonut");
                else if (roll < 0.82)
                    root.setAnimation("eatMouse");
                else if (roll < 0.91)
                    root.setAnimation("eatIceCream");
                else
                    root.setAnimation("roll");
            }
        }
    }
}
