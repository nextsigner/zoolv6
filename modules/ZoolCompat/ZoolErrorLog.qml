import QtQuick

// Zool v6: Informe de procesos y errores.
// Botón "informe" en la esquina inferior izquierda (o tecla F12).
// Junta en un solo texto, para copiar y pasárselo a Claude:
//  - datos de la app (versión, pantalla, app.fs, archivo cargado, etc.)
//  - los procesos que va ejecutando Zool, con la hora y cuánto tardaron (app.proc())
//  - los mensajes que Runik informa con qmlErrorLogger (errores y avisos de QML),
//    recibidos con Connections al momento en que llegan.
Item {
    id: r
    anchors.fill: parent
    z: 100000
    property bool abierto: false
    property bool soloErrores: false
    property real fs: Math.max(16, Math.min(width, height) * 0.03)
    property real tInicio: Date.now()
    property var procesos: []
    property int cantErrores: 0

    function hora() {
        let d = new Date()
        let p = function (n, c) { let s = '' + n; while (s.length < c) s = '0' + s; return s }
        return p(d.getHours(), 2) + ':' + p(d.getMinutes(), 2) + ':' + p(d.getSeconds(), 2) + '.' + p(d.getMilliseconds(), 3)
    }
    //Anota un proceso: "hh:mm:ss.mmm (+ms desde el inicio) texto"
    function proc(t) {
        let L = r.procesos
        L.push(hora() + ' (+' + (Date.now() - r.tInicio) + ' ms) ' + t)
        if (L.length > 600) L.splice(0, L.length - 600)
        r.procesos = L
        if (('' + t).indexOf('ERROR') === 0) r.cantErrores++
        if (r.abierto) txt.text = r.texto()
    }
    //Mensajes de Runik (qmlErrorLogger) a medida que llegan
    Connections {
        target: typeof qmlErrorLogger !== 'undefined' ? qmlErrorLogger : null
        ignoreUnknownSignals: true
        function onMessagesChanged() {
            try {
                let m = qmlErrorLogger.messages
                let t = String(m[m.length - 1])
                if (t.indexOf('Failed to start frame') >= 0) return
                let tl = t.toLowerCase()
                if (tl.indexOf('error') >= 0 || tl.indexOf('warning') >= 0 || tl.indexOf('cannot') >= 0
                        || tl.indexOf('unable') >= 0 || tl.indexOf('undefined') >= 0 || tl.indexOf('null') >= 0)
                    r.cantErrores++
                r.proc('[QML] ' + t)
            } catch (e) {}
        }
    }

    function datos() {
        let L = []
        try {
            L.push('Zool ' + (typeof app !== 'undefined' ? app.version : '') + ' - ' + new Date().toString())
            L.push('Plataforma: ' + Qt.platform.os + '  Pantalla: ' + Screen.width + 'x' + Screen.height
                   + ' (dpr ' + Screen.devicePixelRatio + ')  Ventana: ' + (typeof app !== 'undefined' ? app.width + 'x' + app.height : ''))
            if (typeof app !== 'undefined') L.push('app.fs: ' + app.fs + ' (mínimo ' + app.fsMin + ')  apps.fs: ' + apps.fs)
            if (typeof apps !== 'undefined') L.push('Archivo: ' + apps.url + '  zFocus: ' + apps.zFocus
                                                    + '  Panel izq: ' + apps.showLatIzq + '  Panel der: ' + apps.showLatDer)
            if (typeof zm !== 'undefined') L.push('Mapa: t=' + app.t + '  ev=' + zm.ev + '  zoom=' + zm.zoom
                                                  + '  cuerpos int=' + zm.planetSizeInt + ' ext=' + zm.planetSizeExt
                                                  + '  círculo aspectos=' + zm.objCA.width)
            L.push('Tiempo desde el inicio: ' + (Date.now() - r.tInicio) + ' ms')
        } catch (e) { L.push('(error al juntar datos: ' + e + ')') }
        return L.join('\n')
    }
    function mensajesQml() {
        let L = []
        try {
            let m = qmlErrorLogger.messages
            for (let i = 0; i < m.length; i++) {
                let t = String(m[i])
                if (t.indexOf('Failed to start frame') >= 0) continue
                L.push(t)
            }
        } catch (e) { return '(no hay registro de mensajes de QML disponible)' }
        return L.slice(Math.max(0, L.length - 300)).join('\n')
    }
    function texto() {
        let p = r.procesos
        if (r.soloErrores) p = p.filter(function (t) { return t.indexOf('ERROR') >= 0 || t.indexOf('[QML]') >= 0 })
        return '=== DATOS ===\n' + datos()
                + '\n\n=== PROCESOS (' + p.length + ') ===\n' + p.join('\n')
                + '\n\n=== MENSAJES DE QML (qmlErrorLogger) ===\n' + mensajesQml()
    }

    Shortcut { sequence: 'F12'; context: Qt.ApplicationShortcut; onActivated: r.abierto = !r.abierto }

    Rectangle {
        visible: !r.abierto
        width: tb.implicitWidth + r.fs; height: r.fs * 1.4; radius: height / 2
        anchors.left: parent.left
        anchors.bottom: parent.bottom
        anchors.margins: r.fs * 0.2
        color: 'black'
        border.color: r.cantErrores > 0 ? 'red' : 'white'
        border.width: 2
        Text { id: tb; anchors.centerIn: parent; text: '<b>informe</b>' + (r.cantErrores > 0 ? ' (' + r.cantErrores + ')' : ''); color: 'white'; font.pixelSize: r.fs * 0.6 }
        MouseArea { anchors.fill: parent; onClicked: r.abierto = true }
    }

    Rectangle {
        visible: r.abierto
        anchors.fill: parent
        anchors.margins: r.fs * 0.5
        color: 'black'
        border.color: 'white'
        border.width: 2
        radius: r.fs * 0.3
        onVisibleChanged: if (visible) txt.text = r.texto()
        MouseArea { anchors.fill: parent }
        Column {
            id: cab
            x: r.fs; y: r.fs * 0.5
            width: parent.width - r.fs * 2
            spacing: r.fs * 0.4
            Text {
                text: '<b>Informe de Zool</b> - Copiá el informe y pasáselo a Claude.'
                color: 'white'; font.pixelSize: r.fs
                width: parent.width; wrapMode: Text.WordWrap
            }
            Row {
                spacing: r.fs * 0.5
                Boton { texto: 'Copiar informe'; onClick: { txt.text = r.texto(); try { clipboard.setText(txt.text) } catch (e) {} ; txt.selectAll(); txt.copy(); txt.deselect(); if (typeof zpn !== 'undefined') zpn.logTemp('Informe copiado', 3000) } }
                Boton { texto: 'Actualizar'; onClick: txt.text = r.texto() }
                Boton { texto: r.soloErrores ? 'Ver todo' : 'Solo errores'; onClick: { r.soloErrores = !r.soloErrores; txt.text = r.texto() } }
                Boton { texto: 'Cerrar'; onClick: r.abierto = false }
            }
        }
        Flickable {
            id: flk
            anchors.top: cab.bottom
            anchors.topMargin: r.fs * 0.4
            anchors.bottom: parent.bottom
            anchors.bottomMargin: r.fs * 0.5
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
                color: 'white'
                font.pixelSize: r.fs * 0.6
                font.bold: true
                onTextChanged: flk.contentY = Math.max(0, paintedHeight - flk.height)
            }
        }
    }

    component Boton: Rectangle {
        id: b
        property string texto: ''
        signal click()
        width: t.implicitWidth + r.fs
        height: r.fs * 1.6
        radius: r.fs * 0.2
        color: ma.pressed ? 'white' : 'black'
        border.color: 'white'
        border.width: 2
        Text { id: t; anchors.centerIn: parent; text: '<b>' + b.texto + '</b>'; color: ma.pressed ? 'black' : 'white'; font.pixelSize: r.fs * 0.7 }
        MouseArea { id: ma; anchors.fill: parent; onClicked: b.click() }
    }
}
