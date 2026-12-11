import QtQuick

// Zool v6 para Runik (Qt 6.11) - lanzador mínimo (solo QtQuick, para que nunca falle).
// Carga Zool.qml (la aplicación). Si la carga falla, Runik no se cierra:
// el error de QML se muestra acá y se puede copiar.
// Pensado para la pantalla grande del TV (Smart Connect, modo PC, apaisado).

Window {
    id: w
    visible: true
    width: Qt.platform.os === 'android' ? Screen.width : 1280
    height: Qt.platform.os === 'android' ? Screen.height : 720
    color: "black"
    title: "Zool"

    property string errorCarga: ""
    property bool verLog: false
    property bool cargando: true
    property real fs: Math.max(12, Math.min(width, height) * 0.03)
    property var zool: null
    property string version: {
        try { return ('' + unik.getFile('version')).replace(/\n/g, '') } catch (e) { return '' }
    }

    function mensajes() {
        try {
            let m = qmlErrorLogger.messages
            let L = []
            for (let i = Math.max(0, m.length - 80); i < m.length; i++) {
                let t = String(m[i])
                if (t.indexOf("Failed to start frame") < 0) L.push(t)
            }
            return L.join("\n")
        } catch (e) { return "(no hay registro de mensajes disponible)" }
    }

    function cargar() {
        errorCarga = ""
        cargando = true
        if (zool) { try { zool.destroy() } catch (e) {} ; zool = null }
        let tc = Date.now()
        let c = Qt.createComponent("Zool.qml")
        if (c.status === Component.Error) {
            cargando = false
            errorCarga = "Error al compilar Zool.qml:\n\n" + c.errorString()
            return
        }
        if (c.status !== Component.Ready) {
            cargando = false
            errorCarga = "Zool.qml no quedó lista (estado " + c.status + ")"
            return
        }
        let o = c.createObject(null)
        if (!o) {
            cargando = false
            errorCarga = "Error al crear Zool.qml:\n\n" + c.errorString() + "\n\nMensajes:\n" + mensajes()
            return
        }
        cargando = false
        zool = o
        try { if (o.proc) o.proc('main.qml: Zool.qml compilado y creado en ' + (Date.now() - tc) + ' ms') } catch (e) {}
        //Zool cancela el cierre (close.accepted=false) para preguntar antes de salir:
        //solo se cierra si Zool lo aceptó.
        o.closing.connect(function (close) { if (!close || close.accepted) Qt.quit() })
        //En Android la ventana del lanzador quedaba encima hasta tocar la pantalla:
        //se pasa Zool al frente y se oculta el lanzador.
        o.raise()
        o.requestActivate()
        tOcultar.start()
    }
    Timer {
        id: tOcultar
        interval: 200
        onTriggered: {
            w.lower()
            w.visible = false
            if (w.zool) { w.zool.raise(); w.zool.requestActivate() }
        }
    }

    Timer { id: tCargar; interval: 300; onTriggered: w.cargar() }
    Component.onCompleted: tCargar.start()

    Column {
        anchors.centerIn: parent
        visible: w.cargando
        spacing: w.fs * 0.5
        Text {
            text: "<b>Zool</b>"
            color: "white"
            font.pixelSize: w.fs * 3
            anchors.horizontalCenter: parent.horizontalCenter
        }
        Text {
            text: "Aplicación de Astrología\nCreada por Ricardo Martín Pizarro"
            color: "white"
            font.pixelSize: w.fs
            horizontalAlignment: Text.AlignHCenter
            anchors.horizontalCenter: parent.horizontalCenter
        }
        Text {
            text: "<b>Versión:</b> " + w.version
            color: "white"
            font.pixelSize: w.fs
            anchors.horizontalCenter: parent.horizontalCenter
        }
        Item { width: 1; height: w.fs }
        Text {
            text: "Cargando Zool..."
            color: "white"
            font.pixelSize: w.fs * 1.5
            anchors.horizontalCenter: parent.horizontalCenter
        }
    }

    // ---------- Panel de error / registro ----------
    Rectangle {
        visible: w.errorCarga !== "" || w.verLog
        anchors.fill: parent
        anchors.margins: w.fs
        z: 1000
        color: "#f0181010"
        border.color: w.errorCarga !== "" ? "#ff6060" : "#6080ff"
        border.width: 2
        radius: w.fs * 0.5

        Column {
            id: cabErr
            x: w.fs; y: w.fs
            width: parent.width - w.fs * 2
            spacing: w.fs * 0.5
            Text {
                width: parent.width
                wrapMode: Text.WordWrap
                text: w.errorCarga !== "" ? "⚠ Zool no pudo cargar. Copiá este texto y pasáselo a Claude:" : "Registro de mensajes de QML"
                color: "white"
                font.pixelSize: w.fs * 0.9
                font.bold: true
            }
            Row {
                spacing: w.fs * 0.5
                Boton { fs: w.fs; texto: "Copiar"; onClick: { try { clipboard.setText(txtErr.text) } catch (e) {} ; txtErr.selectAll(); txtErr.copy() } }
                Boton { fs: w.fs; texto: "Reintentar"; onClick: { w.verLog = false; w.cargar() } }
                Boton { fs: w.fs; texto: "Salir"; onClick: Qt.quit() }
            }
        }
        Flickable {
            anchors.top: cabErr.bottom
            anchors.topMargin: w.fs * 0.5
            anchors.bottom: parent.bottom
            anchors.bottomMargin: w.fs
            x: w.fs
            width: parent.width - w.fs * 2
            contentHeight: txtErr.paintedHeight
            clip: true
            TextEdit {
                id: txtErr
                width: parent.width
                readOnly: true
                selectByMouse: true
                wrapMode: TextEdit.Wrap
                color: "#ffd0d0"
                font.pixelSize: w.fs * 0.7
                text: w.errorCarga !== "" ? w.errorCarga : (w.verLog ? w.mensajes() : "")
            }
        }
    }

    component Boton: Rectangle {
        id: b
        property string texto: ""
        property real fs: 14
        signal click()
        width: t.implicitWidth + fs * 1.4
        height: fs * 2.2
        radius: height / 2
        color: ma.pressed ? "#3a4060" : "#2a3050"
        border.color: "#6070a0"
        Text { id: t; anchors.centerIn: parent; text: b.texto; color: "white"; font.pixelSize: b.fs * 0.8 }
        MouseArea { id: ma; anchors.fill: parent; onClicked: b.click() }
    }
}
