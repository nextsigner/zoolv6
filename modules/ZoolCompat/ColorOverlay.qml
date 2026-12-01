import QtQuick

// Reemplazo de ColorOverlay (QtGraphicalEffects no está en Qt 6 ni en Runik).
// Pinta la imagen de "source" (un Image) con el color "color" usando Canvas:
// dibuja la imagen y después rellena con el color solo donde hay píxeles (source-in).
// Para que los glifos se vean nítidos al hacer zoom, el Canvas dibuja a "calidad"
// veces la resolución y se achica. La imagen se carga por url con Canvas.loadImage
// (los svg de glifos y signos miden 500-600 px, alcanza para el zoom).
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
    onImgUrlChanged: cv.cargar()

    Canvas {
        id: cv
        width: r.cw
        height: r.ch
        scale: Math.min(r.width / Math.max(1, r.cw), r.height / Math.max(1, r.ch))
        transformOrigin: Item.TopLeft
        renderStrategy: Canvas.Immediate
        onWidthChanged: requestPaint()
        onHeightChanged: requestPaint()
        onImageLoaded: requestPaint()
        function cargar() {
            if (r.imgUrl === '') { requestPaint(); return }
            if (isImageLoaded(r.imgUrl)) requestPaint()
            else loadImage(r.imgUrl)
        }
        onPaint: {
            let ctx = getContext('2d')
            ctx.reset()
            if (r.imgUrl === '' || !isImageLoaded(r.imgUrl) || width <= 1 || height <= 1) return
            let dx = 0, dy = 0, dw = width, dh = height
            let sw = r.source && r.source.implicitWidth > 0 ? r.source.implicitWidth : width
            let sh = r.source && r.source.implicitHeight > 0 ? r.source.implicitHeight : height
            if (r.fillMode === Image.PreserveAspectFit && sw > 0 && sh > 0) {
                let k = Math.min(width / sw, height / sh)
                dw = sw * k; dh = sh * k
                dx = (width - dw) / 2; dy = (height - dh) / 2
            }
            ctx.globalCompositeOperation = 'source-over'
            ctx.drawImage(r.imgUrl, dx, dy, dw, dh)
            ctx.globalCompositeOperation = 'source-in'
            ctx.fillStyle = r.color
            ctx.fillRect(0, 0, width, height)
            ctx.globalCompositeOperation = 'source-over'
        }
        Component.onCompleted: cargar()
    }
}
