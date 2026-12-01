import QtQuick

// Reemplazo de ColorOverlay (QtGraphicalEffects no está en Qt 6 ni en Runik).
// Pinta la imagen de "source" (un Image) con el color "color" usando Canvas:
// dibuja la imagen y después rellena con el color solo donde hay píxeles (source-in).
// Para que los glifos se vean nítidos al hacer zoom en la carta, se dibuja a
// "calidad" veces la resolución y se achica; la imagen (svg) se rasteriza a ese tamaño.
Item {
    id: r
    property var source: null
    property color color: 'white'
    property bool cached: false
    property real calidad: 4
    property string imgUrl: source && source.source !== undefined ? ('' + source.source) : ''
    property int fillMode: source && source.fillMode !== undefined ? source.fillMode : Image.Stretch
    readonly property int cw: Math.max(1, Math.min(1024, Math.ceil(width * calidad)))
    readonly property int ch: Math.max(1, Math.min(1024, Math.ceil(height * calidad)))
    onColorChanged: cv.requestPaint()
    onVisibleChanged: if (visible) cv.requestPaint()

    Image {
        id: hi
        source: r.imgUrl
        sourceSize: Qt.size(r.cw, r.ch)
        fillMode: Image.PreserveAspectFit
        visible: false
        asynchronous: false
        onStatusChanged: if (status === Image.Ready) cv.requestPaint()
    }
    Canvas {
        id: cv
        width: r.cw
        height: r.ch
        scale: Math.min(r.width / Math.max(1, r.cw), r.height / Math.max(1, r.ch))
        transformOrigin: Item.TopLeft
        renderStrategy: Canvas.Immediate
        onWidthChanged: requestPaint()
        onHeightChanged: requestPaint()
        onPaint: {
            let ctx = getContext('2d')
            ctx.reset()
            if (r.imgUrl === '' || hi.status !== Image.Ready || width <= 1 || height <= 1) return
            let dx = 0, dy = 0, dw = width, dh = height
            let sw = hi.implicitWidth > 0 ? hi.implicitWidth : width
            let sh = hi.implicitHeight > 0 ? hi.implicitHeight : height
            if (r.fillMode === Image.PreserveAspectFit && sw > 0 && sh > 0) {
                let k = Math.min(width / sw, height / sh)
                dw = sw * k; dh = sh * k
                dx = (width - dw) / 2; dy = (height - dh) / 2
            }
            ctx.globalCompositeOperation = 'source-over'
            ctx.drawImage(hi, dx, dy, dw, dh)
            ctx.globalCompositeOperation = 'source-in'
            ctx.fillStyle = r.color
            ctx.fillRect(0, 0, width, height)
            ctx.globalCompositeOperation = 'source-over'
        }
    }
}
