import QtQuick

// Runik: registro de mensajes y errores de QML en tiempo de ejecución.
// Botón chico "log" en la esquina inferior izquierda (o tecla F12).
// Permite copiar el texto para pasárselo a Claude.
Item {
    id: r
    anchors.fill: parent
    z: 100000
    property bool abierto: false
    property bool soloErrores: true
    property real fs: Math.max(12, Math.min(width, height) * 0.022)
    property int cant: 0

    function texto() {
        let L = []
        try {
            let m = qmlErrorLogger.messages
            for (let i = 0; i < m.length; i++) {
                let t = String(m[i])
                if (t.indexOf('Failed to start frame') >= 0) continue
                if (r.soloErrores) {
                    let tl = t.toLowerCase()
                    if (tl.indexOf('error') < 0 && tl.indexOf('qml') < 0 && tl.indexOf('.js') < 0
                            && tl.indexOf('undefined') < 0 && tl.indexOf('null') < 0
                            && tl.indexOf('warning') < 0 && tl.indexOf('unable') < 0
                            && tl.indexOf('cannot') < 0) continue
                }
                L.push(t)
            }
        } catch (e) { return '(no hay registro de mensajes disponible)' }
        r.cant = L.length
        return L.slice(Math.max(0, L.length - 200)).join('\n')
    }

    Shortcut { sequence: 'F12'; onActivated: r.abierto = !r.abierto }

    Rectangle {
        visible: !r.abierto
        width: r.fs * 2.4; height: r.fs * 1.4; radius: height / 2
        anchors.left: parent.left
        anchors.bottom: parent.bottom
        anchors.margins: r.fs * 0.2
        color: '#c0202840'
        border.color: '#6070a0'
        Text { anchors.centerIn: parent; text: 'log'; color: '#c0d0f0'; font.pixelSize: r.fs * 0.7 }
        MouseArea { anchors.fill: parent; onClicked: { txt.text = r.texto(); r.abierto = true } }
    }

    Rectangle {
        visible: r.abierto
        anchors.fill: parent
        anchors.margins: r.fs
        color: '#f0101018'
        border.color: '#6080ff'
        border.width: 2
        radius: r.fs * 0.4
        onVisibleChanged: if (visible) txt.text = r.texto()
        MouseArea { anchors.fill: parent }
        Column {
            id: cab
            x: r.fs; y: r.fs
            width: parent.width - r.fs * 2
            spacing: r.fs * 0.5
            Text {
                text: 'Registro de Zool (' + r.cant + ' mensajes). Copiá el texto y pasáselo a Claude.'
                color: 'white'; font.pixelSize: r.fs; font.bold: true
                width: parent.width; wrapMode: Text.WordWrap
            }
            Row {
                spacing: r.fs * 0.5
                Boton { texto: 'Copiar'; onClick: { try { clipboard.setText(txt.text) } catch (e) {} ; txt.selectAll(); txt.copy() } }
                Boton { texto: 'Actualizar'; onClick: txt.text = r.texto() }
                Boton { texto: r.soloErrores ? 'Ver todo' : 'Solo errores'; onClick: { r.soloErrores = !r.soloErrores; txt.text = r.texto() } }
                Boton { texto: 'Cerrar'; onClick: r.abierto = false }
            }
        }
        Flickable {
            id: flk
            anchors.top: cab.bottom
            anchors.topMargin: r.fs * 0.5
            anchors.bottom: parent.bottom
            anchors.bottomMargin: r.fs
            x: r.fs
            width: parent.width - r.fs * 2
            contentHeight: txt.paintedHeight
            clip: true
            TextEdit {
                id: txt
                width: parent.width
                readOnly: true
                selectByMouse: true
                wrapMode: TextEdit.Wrap
                color: '#ffd8d8'
                font.pixelSize: r.fs * 0.75
                onTextChanged: flk.contentY = Math.max(0, paintedHeight - flk.height)
            }
        }
    }

    component Boton: Rectangle {
        id: b
        property string texto: ''
        signal click()
        width: t.implicitWidth + r.fs * 1.4
        height: r.fs * 2
        radius: height / 2
        color: ma.pressed ? '#3a4060' : '#2a3050'
        border.color: '#6070a0'
        Text { id: t; anchors.centerIn: parent; text: b.texto; color: 'white'; font.pixelSize: r.fs * 0.8 }
        MouseArea { id: ma; anchors.fill: parent; onClicked: b.click() }
    }
}
