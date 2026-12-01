import QtQuick
import QtQuick.Controls

// Runik/Qt6: reemplazo de ColorDialog (QtQuick.Dialogs no está en Runik).
Popup {
    id: r
    modal: true
    focus: true
    parent: Overlay.overlay
    x: parent ? (parent.width - width) / 2 : 0
    y: parent ? (parent.height - height) / 2 : 0
    width: Math.min(parent ? parent.width * 0.5 : 600, fs * 22)
    height: col.height + fs * 1.5
    property string title: 'Seleccionar Color'
    property color currentColor: 'white'
    property color color: currentColor
    property real fs: typeof app !== 'undefined' ? app.fs * 0.6 : 20
    property var colores: ['#000000', '#333333', '#666666', '#999999', '#cccccc', '#ffffff',
        '#ff0000', '#ff8800', '#ffff00', '#88ff00', '#00ff00', '#00ff88',
        '#00ffff', '#0088ff', '#0000ff', '#8800ff', '#ff00ff', '#ff0088',
        '#800000', '#804000', '#808000', '#008000', '#008080', '#000080',
        '#FBE103', '#09F4E2', '#0D9FD6', '#62DA06', '#ff3388', '#ffaa66']
    signal accepted()
    signal rejected()
    onOpened: tiHex.text = '' + r.currentColor
    background: Rectangle {
        color: typeof apps !== 'undefined' ? apps.backgroundColor : 'black'
        border.width: 2
        border.color: typeof apps !== 'undefined' ? apps.fontColor : 'white'
        radius: r.fs * 0.3
    }
    contentItem: Item {
        Column {
            id: col
            width: parent.width
            spacing: r.fs * 0.5
            Text {
                text: '<b>' + r.title + '</b>'
                color: typeof apps !== 'undefined' ? apps.fontColor : 'white'
                font.pixelSize: r.fs
            }
            Grid {
                columns: 6
                spacing: r.fs * 0.25
                Repeater {
                    model: r.colores
                    Rectangle {
                        width: (col.width - r.fs * 1.25) / 6
                        height: r.fs * 1.5
                        color: modelData
                        border.width: Qt.colorEqual(r.currentColor, modelData) ? 4 : 1
                        border.color: 'gray'
                        MouseArea {
                            anchors.fill: parent
                            onClicked: { r.currentColor = modelData; tiHex.text = modelData }
                        }
                    }
                }
            }
            Row {
                spacing: r.fs * 0.4
                Rectangle { width: r.fs * 2; height: r.fs * 1.5; color: r.currentColor; border.width: 1; border.color: 'gray' }
                TextField {
                    id: tiHex
                    width: r.fs * 7
                    font.pixelSize: r.fs * 0.8
                    onAccepted: r.currentColor = text
                }
            }
            Row {
                spacing: r.fs * 0.4
                Button { text: 'Aceptar'; font.pixelSize: r.fs * 0.8; onClicked: { r.color = r.currentColor; r.close(); r.accepted() } }
                Button { text: 'Cancelar'; font.pixelSize: r.fs * 0.8; onClicked: { r.close(); r.rejected() } }
            }
        }
    }
}
