import QtQuick
import QtQuick.Controls
import QtQuick.Effects // Requires Qt 6.5+

Window {
    width: 800
    height: 600
    visible: true
    title: "System Update"
    color: "#0f0f12" // Deep dark background
    visibility: "Maximized"


    // --- Background Aesthetic ---
    Rectangle {
        id: bgGradient
        anchors.fill: parent
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#1a1a2e" }
            GradientStop { position: 1.0; color: "#0f0f12" }
        }

        // Subtle decorative glow in the corner
        Rectangle {
            width: 400; height: 400
            radius: 200
            x: parent.width - 200; y: -100
            color: "#3a0ca3"
            opacity: 0.2
            layer.enabled: true
            layer.effect: MultiEffect { blurEnabled: true; blur: 1.0 }
        }
    }

    // --- Main Glass Card ---
    Rectangle {
        id: mainCard
        width: 450
        height: 350
        anchors.centerIn: parent
        radius: 30
        color: "#20ffffff" // Semi-transparent white
        border.color: "#30ffffff"
        border.width: 1

        // Animated Entrance
        opacity: 0
        scale: 0.9
        Component.onCompleted: {
            showAnim.start()
        }

        ParallelAnimation {
            id: showAnim
            NumberAnimation { target: mainCard; property: "opacity"; to: 1; duration: 1000; easing.type: Easing.OutCubic }
            NumberAnimation { target: mainCard; property: "scale"; to: 1; duration: 1000; easing.type: Easing.OutBack }
        }

        Column {
            anchors.centerIn: parent
            spacing: 25
            //horizontalAlignment: Text.AlignHCenter

            // Icon Container with Pulsing Glow
            Item {
                width: 100; height: 100
                anchors.horizontalCenter: parent.horizontalCenter

                Rectangle {
                    id: glowRing
                    anchors.fill: parent
                    radius: 50
                    color: "transparent"
                    border.color: "#4cc9f0"
                    border.width: 3

                    SequentialAnimation on opacity {
                        loops: Animation.Infinite
                        NumberAnimation { from: 0.3; to: 1.0; duration: 1500; easing.type: Easing.InOutQuad }
                        NumberAnimation { from: 1.0; to: 0.3; duration: 1500; easing.type: Easing.InOutQuad }
                    }
                }

                Text {
                    anchors.centerIn: parent
                    text: "✓"
                    font.pixelSize: 40
                    color: "#4cc9f0"
                }
            }

            // Text Content
            Column {
                spacing: 8
                //horizontalAlignment: Text.AlignHCenter

                Text {
                    text: "SYSTEM UPDATED"
                    font.pixelSize: 16
                    font.letterSpacing: 4
                    font.weight: Font.DemiBold
                    color: "#88ffffff"
                }

                Text {
                    text: "Version 2.0"
                    font.pixelSize: 42
                    font.weight: Font.Bold
                    color: "#ffffff"
                }
            }

            // Decorative "Live" Badge
            Rectangle {
                width: 120; height: 32
                radius: 16
                color: "#154cc9f0"
                border.color: "#4cc9f0"
                anchors.horizontalCenter: parent.horizontalCenter

                Text {
                    anchors.centerIn: parent
                    text: "STABLE BUILD"
                    font.pixelSize: 10
                    font.bold: true
                    color: "#4cc9f0"
                }
            }
        }
    }

    // Bottom Footer info
    Text {
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottomMargin: 30
        text: "Your system is running the latest features and security patches."
        color: "#44ffffff"
        font.pixelSize: 12
    }
}
