import QtQuick

// Reemplazo de ColorOverlay (QtGraphicalEffects no está en Qt 6 ni en Runik).
// Pinta la imagen de "source" (un Image) con el color "color" usando Canvas:
// dibuja la imagen y después rellena con el color solo donde hay píxeles (source-in).
Canvas {
    id: r
    property var source: null
    property color color: 'white'
    property bool cached: false
    property string imgUrl: source && source.source !== undefined ? ('' + source.source) : ''
    property int fillMode: source && source.fillMode !== undefined ? source.fillMode : Image.Stretch
    renderStrategy: Canvas.Immediate
    onImgUrlChanged: cargar()
    onColorChanged: requestPaint()
    onWidthChanged: requestPaint()
    onHeightChanged: requestPaint()
    onVisibleChanged: if (visible) requestPaint()
    onImageLoaded: requestPaint()
    function cargar() {
        if (imgUrl === '') { requestPaint(); return }
        if (isImageLoaded(imgUrl)) requestPaint()
        else loadImage(imgUrl)
    }
    onPaint: {
        let ctx = getContext('2d')
        ctx.reset()
        if (imgUrl === '' || !isImageLoaded(imgUrl) || width <= 0 || height <= 0) return
        let dx = 0, dy = 0, dw = width, dh = height
        let sw = source && source.implicitWidth > 0 ? source.implicitWidth : width
        let sh = source && source.implicitHeight > 0 ? source.implicitHeight : height
        if (fillMode === Image.PreserveAspectFit && sw > 0 && sh > 0) {
            let k = Math.min(width / sw, height / sh)
            dw = sw * k; dh = sh * k
            dx = (width - dw) / 2; dy = (height - dh) / 2
        }
        ctx.globalCompositeOperation = 'source-over'
        ctx.drawImage(imgUrl, dx, dy, dw, dh)
        ctx.globalCompositeOperation = 'source-in'
        ctx.fillStyle = r.color
        ctx.fillRect(0, 0, width, height)
        ctx.globalCompositeOperation = 'source-over'
    }
    Component.onCompleted: cargar()
}
