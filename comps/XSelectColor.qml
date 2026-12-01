import QtQuick
import ZoolCompat 1.0

// Runik/Qt6: ColorDialog reemplazado por ZoolColorDialog (Popup propio)
ZoolColorDialog {
    id: colorDialog
    title: "Seleccionar Color"

    property string c: ''
    property color uColor
    onVisibleChanged: {
        if(visible && c!==''){
            currentColor=apps[c]
            uColor=currentColor
        }
    }
    onCurrentColorChanged: {
        if(visible && c!=='')apps[c]=currentColor
    }
    onAccepted: {
        if(c!=='')apps[c]=colorDialog.color
    }
    onRejected: {
        if(c!=='')apps[c]=uColor
    }
}
