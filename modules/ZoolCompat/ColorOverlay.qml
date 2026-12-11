import QtQuick

// Reemplazo de ColorOverlay (QtGraphicalEffects no está en Qt 6 ni en Runik).
// Pinta la imagen de "source" (un Image) con el color "color" usando Canvas:
// dibuja la imagen y después rellena con el color solo donde hay píxeles (source-in).
//
// Nitidez con zoom: el mapa se agranda hasta 6 veces con un Scale. Si el Canvas
// se dibuja al tamaño del ítem, al hacer zoom se ven los píxeles (borroso).
// Por eso el Canvas interno se dibuja "quality" veces más grande y se achica con
// scale: en pantalla ocupa lo mismo, pero tiene resolución para el zoom.
// Los glifos son SVG de 600 px, así que hay detalle de sobra para dibujarlos grandes.
Item {
    id: r
    property var source: null
    property color color: 'white'
    property bool cached: false
    property string imgUrl: source && source.source !== undefined ? ('' + source.source) : ''
    property int fillMode: source && source.fillMode !== undefined ? source.fillMode : Image.Stretch
    //Resolución interna: hasta 6x (el zoom máximo del mapa), sin pasar de 1024 px por lado
    property real quality: {
        let m = Math.max(width, height)
        if (m <= 0) return 1
        return Math.max(1, Math.min(6, 1024 / m))
    }
    function requestPaint() { cv.requestPaint() }
    onImgUrlChanged: cv.cargar()
    onColorChanged: cv.requestPaint()
    onVisibleChanged: if (visible) cv.requestPaint()

    Canvas {
        id: cv
        width: Math.ceil(r.width * r.quality)
        height: Math.ceil(r.height * r.quality)
        scale: 1 / r.quality
        transformOrigin: Item.TopLeft
        smooth: true
        antialiasing: true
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
            if (r.imgUrl === '' || !isImageLoaded(r.imgUrl) || width <= 0 || height <= 0) return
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
