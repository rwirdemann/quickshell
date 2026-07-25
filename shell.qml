import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland

ShellRoot {
    PanelWindow {
        anchors {
            top: true
            left: true
            right: true
        }
        implicitHeight: 30
        color: "#1e1e2e"

        RowLayout {
            anchors.centerIn: parent
            spacing: 6

            Repeater {
                model: 5

                delegate: Rectangle {
                    required property int index
                    property int wsId: index + 1
                    property bool active: Hyprland.focusedMonitor
                        && Hyprland.focusedMonitor.activeWorkspace
                        && Hyprland.focusedMonitor.activeWorkspace.id === wsId

                    width: 28
                    height: 22
                    radius: 4
                    color: active ? "#89b4fa" : "#313244"

                    Text {
                        anchors.centerIn: parent
                        text: wsId
                        color: active ? "#1e1e2e" : "#cdd6f4"
                        font.bold: active
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: Hyprland.dispatch("workspace " + wsId)
                    }
                }
            }
        }
    }
}
