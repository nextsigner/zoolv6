import QtQuick
import QtQuick.Controls
import Qt.labs.folderlistmodel

// Runik/Qt6: reemplazo de FileDialog de QtQuick.Dialogs 1.x (no está en Runik).
// Diálogo propio para la pantalla del TV: navega carpetas con FolderListModel.
// Misma interfaz básica: title, folder, selectFolder, selectExisting, nameFilters,
// fileUrl, fileUrls, accepted(), rejected(), visible / open().
Popup {
    id: r
    modal: true
    focus: true
    closePolicy: Popup.CloseOnEscape
    parent: Overlay.overlay
    x: parent ? (parent.width - width) / 2 : 0
    y: parent ? (parent.height - height) / 2 : 0
    width: parent ? parent.width * 0.6 : 800
    height: parent ? parent.height * 0.8 : 600
    property string title: 'Seleccionar archivo'
    property url folder: 'file://' + u.zoolFolder()
    property bool selectFolder: false
    property bool selectExisting: true
    property bool selectMultiple: false
    property var nameFilters: []
    property var modality
    property url fileUrl
    property var fileUrls: []
    property real fs: typeof app !== 'undefined' ? app.fs * 0.6 : 20
    signal accepted()
    signal rejected()

    function ruta(u0) { return ('' + u0).replace(/^file:\/\//, '') }
    function filtros() {
        let a = []
        for (let i = 0; i < r.nameFilters.length; i++) {
            let m = ('' + r.nameFilters[i]).match(/\(([^)]*)\)/)
            let s = m ? m[1] : ('' + r.nameFilters[i])
            let p = s.split(' ')
            for (let j = 0; j < p.length; j++) if (p[j] !== '') a.push(p[j])
        }
        return a.length > 0 ? a : ['*']
    }
    function aceptar(path) {
        r.fileUrl = 'file://' + path
        r.fileUrls = [r.fileUrl]
        r.close()
        r.accepted()
    }
    onOpened: {
        fl.folder = r.folder
        tiNombre.text = ''
        lv.forceActiveFocus()
    }

    background: Rectangle {
        color: typeof apps !== 'undefined' ? apps.backgroundColor : 'black'
        border.width: 2
        border.color: typeof apps !== 'undefined' ? apps.fontColor : 'white'
        radius: r.fs * 0.3
    }
    contentItem: Item {
        Column {
            id: col
            anchors.fill: parent
            anchors.margins: r.fs * 0.5
            spacing: r.fs * 0.4
            Text {
                text: '<b>' + r.title + '</b>'
                color: typeof apps !== 'undefined' ? apps.fontColor : 'white'
                font.pixelSize: r.fs
                width: parent.width
                wrapMode: Text.WordWrap
            }
            Row {
                spacing: r.fs * 0.4
                width: parent.width
                Button {
                    text: '⬆ Subir'
                    font.pixelSize: r.fs * 0.8
                    onClicked: if (('' + fl.parentFolder) !== '') fl.folder = fl.parentFolder
                }
                Button {
                    text: 'Zool'
                    font.pixelSize: r.fs * 0.8
                    onClicked: fl.folder = 'file://' + u.zoolFolder()
                }
                Text {
                    text: r.ruta(fl.folder)
                    color: typeof apps !== 'undefined' ? apps.fontColor : 'white'
                    font.pixelSize: r.fs * 0.7
                    elide: Text.ElideLeft
                    width: col.width * 0.6
                    anchors.verticalCenter: parent.verticalCenter
                }
            }
            Rectangle {
                width: parent.width
                height: col.height - y - pie.height - col.spacing
                color: 'transparent'
                border.width: 1
                border.color: typeof apps !== 'undefined' ? apps.fontColor : 'white'
                clip: true
                ListView {
                    id: lv
                    anchors.fill: parent
                    anchors.margins: 2
                    model: FolderListModel {
                        id: fl
                        showDirs: true
                        showDirsFirst: true
                        showFiles: !r.selectFolder
                        showDotAndDotDot: false
                        nameFilters: r.filtros()
                        sortField: FolderListModel.Name
                    }
                    highlight: Rectangle { color: typeof apps !== 'undefined' ? apps.fontColor : 'white'; opacity: 0.3 }
                    keyNavigationEnabled: true
                    delegate: Rectangle {
                        width: lv.width
                        height: r.fs * 1.6
                        color: 'transparent'
                        Text {
                            text: (fileIsDir ? '📁 ' : '📄 ') + fileName
                            color: typeof apps !== 'undefined' ? apps.fontColor : 'white'
                            font.pixelSize: r.fs * 0.8
                            anchors.verticalCenter: parent.verticalCenter
                            x: r.fs * 0.3
                        }
                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                lv.currentIndex = index
                                if (!fileIsDir && !r.selectExisting) tiNombre.text = fileName
                            }
                            onDoubleClicked: {
                                if (fileIsDir) fl.folder = fileUrl
                                else if (r.selectExisting) r.aceptar(filePath)
                            }
                        }
                    }
                    Keys.onReturnPressed: {
                        if (currentIndex < 0) return
                        if (fl.isFolder(currentIndex)) fl.folder = fl.get(currentIndex, 'fileUrl')
                        else if (r.selectExisting) r.aceptar(fl.get(currentIndex, 'filePath'))
                    }
                }
            }
            Row {
                id: pie
                spacing: r.fs * 0.4
                TextField {
                    id: tiNombre
                    visible: !r.selectExisting && !r.selectFolder
                    width: col.width * 0.5
                    font.pixelSize: r.fs * 0.8
                    placeholderText: 'Nombre del archivo'
                }
                Button {
                    text: 'Aceptar'
                    font.pixelSize: r.fs * 0.8
                    onClicked: {
                        let carpeta = r.ruta(fl.folder)
                        if (r.selectFolder) {
                            if (lv.currentIndex >= 0 && fl.isFolder(lv.currentIndex)) r.aceptar(fl.get(lv.currentIndex, 'filePath'))
                            else r.aceptar(carpeta)
                        } else if (!r.selectExisting) {
                            if (tiNombre.text !== '') r.aceptar(carpeta + '/' + tiNombre.text)
                        } else if (lv.currentIndex >= 0 && !fl.isFolder(lv.currentIndex)) {
                            r.aceptar(fl.get(lv.currentIndex, 'filePath'))
                        }
                    }
                }
                Button {
                    text: 'Cancelar'
                    font.pixelSize: r.fs * 0.8
                    onClicked: { r.close(); r.rejected() }
                }
            }
        }
    }
}
