import QtQuick

// Cuadro de diálogo de Zool v6 para usar con teclado físico (y también táctil).
// Tema oscuro: fondo negro, texto blanco grande y en negrita.
//   abrir(titulo, opciones, seleccionInicial, alElegir(indice), alCancelar())
// Izquierda/Derecha eligen la opción, INTRO acepta, ESC cancela.
// Las teclas las reenvía ZoolMainWindow (los Shortcut globales tienen prioridad).
Rectangle {
    id: r
    anchors.fill: parent
    color: '#d0000000'
    visible: false
    z: 100000

    property string titulo: ''
    property var opciones: []
    property int sel: 0
    property var alElegir: null
    property var alCancelar: null
    property real fs: typeof app !== 'undefined' ? app.fs : 32

    //Bloquea clics y toques a lo que está detrás
    MouseArea {
        anchors.fill: parent
        hoverEnabled: true
        onClicked: {}
        onWheel: (wheel) => { wheel.accepted = true }
    }

    Rectangle {
        id: caja
        width: Math.min(r.width * 0.9, Math.max(col.implicitWidth, filaOpciones.width) + r.fs * 2)
        height: col.height + r.fs * 1.5
        anchors.centerIn: parent
        color: 'black'
        border.width: 2
        border.color: 'white'
        radius: r.fs * 0.2

        Column {
            id: col
            spacing: r.fs * 0.6
            anchors.centerIn: parent
            Text {
                id: txtTitulo
                text: r.titulo
                color: 'white'
                font.pixelSize: r.fs
                font.bold: true
                width: Math.min(implicitWidth, r.width * 0.9 - r.fs * 2)
                wrapMode: Text.WordWrap
                horizontalAlignment: Text.AlignHCenter
                anchors.horizontalCenter: parent.horizontalCenter
            }
            Row {
                id: filaOpciones
                spacing: r.fs * 0.5
                anchors.horizontalCenter: parent.horizontalCenter
                Repeater {
                    model: r.opciones
                    Rectangle {
                        width: txtOp.implicitWidth + r.fs
                        height: txtOp.implicitHeight + r.fs * 0.6
                        color: index === r.sel ? 'white' : 'black'
                        border.width: 2
                        border.color: 'white'
                        radius: r.fs * 0.15
                        Text {
                            id: txtOp
                            text: modelData
                            color: index === r.sel ? 'black' : 'white'
                            font.pixelSize: r.fs * 0.9
                            font.bold: true
                            anchors.centerIn: parent
                        }
                        MouseArea {
                            anchors.fill: parent
                            onClicked: { r.sel = index; r.aceptar() }
                        }
                    }
                }
            }
            Text {
                text: '← → elegir     INTRO aceptar     ESC cancelar'
                color: 'white'
                font.pixelSize: r.fs * 0.5
                font.bold: true
                anchors.horizontalCenter: parent.horizontalCenter
            }
        }
    }

    function abrir(t, ops, seleccion, fElegir, fCancelar) {
        r.titulo = t
        r.opciones = ops
        r.sel = (seleccion >= 0 && seleccion < ops.length) ? seleccion : 0
        r.alElegir = fElegir ? fElegir : null
        r.alCancelar = fCancelar ? fCancelar : null
        r.visible = true
    }
    function cerrar() {
        r.visible = false
        r.alElegir = null
        r.alCancelar = null
    }
    function toLeft() {
        if (r.opciones.length > 0) r.sel = r.sel > 0 ? r.sel - 1 : r.opciones.length - 1
    }
    function toRight() {
        if (r.opciones.length > 0) r.sel = r.sel < r.opciones.length - 1 ? r.sel + 1 : 0
    }
    function aceptar() {
        let f = r.alElegir
        let i = r.sel
        cerrar()
        if (f) f(i)
    }
    function cancelar() {
        let f = r.alCancelar
        cerrar()
        if (f) f()
    }
}
