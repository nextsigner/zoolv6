import QtQuick
import QtQuick.Controls

// Runik/TV: ComboBox con colores de Zool. Con el estilo de Android (Material)
// el texto salía oscuro sobre el fondo negro del panel y no se veía.
ComboBox {
    id: cb
    property color fgColor: typeof apps !== 'undefined' ? apps.fontColor : 'white'
    property color bgColor: typeof apps !== 'undefined' ? apps.backgroundColor : 'black'
    implicitHeight: Math.max(font.pixelSize * 2.2, 24)
    contentItem: Text {
        leftPadding: cb.font.pixelSize * 0.5
        rightPadding: cb.indicator ? cb.indicator.width + cb.spacing : 0
        text: cb.displayText
        font: cb.font
        color: cb.fgColor
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
    }
    indicator: Text {
        x: cb.width - width - cb.font.pixelSize * 0.4
        y: (cb.height - height) / 2
        text: '▾'
        color: cb.fgColor
        font.pixelSize: cb.font.pixelSize
    }
    background: Rectangle {
        color: cb.bgColor
        border.width: cb.visualFocus || cb.down ? 3 : 2
        border.color: cb.fgColor
        radius: cb.font.pixelSize * 0.2
    }
    delegate: ItemDelegate {
        width: cb.width
        highlighted: cb.highlightedIndex === index
        contentItem: Text {
            text: cb.textRole ? ('' + model[cb.textRole]) : ('' + modelData)
            font: cb.font
            color: highlighted ? cb.bgColor : cb.fgColor
            verticalAlignment: Text.AlignVCenter
            elide: Text.ElideRight
        }
        background: Rectangle { color: highlighted ? cb.fgColor : cb.bgColor }
    }
    popup.background: Rectangle {
        color: cb.bgColor
        border.width: 2
        border.color: cb.fgColor
    }
}
