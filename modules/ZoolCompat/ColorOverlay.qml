import QtQuick

// Reemplazo de ColorOverlay (QtGraphicalEffects no está en Qt 6 ni en Runik).
//
// Zool v6 usa solo el tema oscuro: los glifos SVG ya son blancos en el archivo,
// así que un SVG se muestra directo como Image, rasterizado a 6 veces su tamaño
// (el zoom máximo del mapa) para que se vea nítido al acercar. "color" se ignora.
//
// Para imágenes que no son SVG (PNG) se mantiene el Canvas original: dibuja la
// imagen y la rellena con "color" solo donde hay píxeles (source-in).
Item {
    id: r
    property var source: null
    property color color: 'white'
    property bool cached: false
    //Qt 6: Image.source devuelve la ruta tal como se escribió (ej. '../../../imgs/x.svg'),
    //relativa al archivo QML del Image de origen. Hay que resolverla con ese contexto;
    //si no, se buscaba relativa a modules/ZoolCompat y no se encontraba (glifos invisibles).
    property string imgUrl: {
        if (!source || source.source === undefined) return ''
        let u = '' + source.source
        if (u === '') return ''
        try { return '' + Qt.resolvedUrl(u, source) } catch (e) { return u }
    }
    property int fillMode: source && source.fillMode !== undefined ? source.fillMode : Image.Stretch
    readonly property bool esSvg: imgUrl.toLowerCase().indexOf('.svg') >= 0
    function requestPaint() { if (!esSvg) cv.requestPaint() }

    Image {
        id: img
        anchors.fill: parent
        visible: r.esSvg
        source: r.esSvg ? r.imgUrl : ''
        fillMode: r.fillMode === Image.PreserveAspectFit ? Image.PreserveAspectFit : Image.Stretch
        sourceSize: Qt.size(Math.min(1024, r.width * 4), Math.min(1024, r.height * 4))
        smooth: true
        onStatusChanged: if (status === Image.Error) console.warn('ColorOverlay: no se pudo cargar ' + source)
    }

    Canvas {
        id: cv
        anchors.fill: parent
        visible: !r.esSvg
        renderStrategy: Canvas.Immediate
        property string url: r.esSvg ? '' : r.imgUrl
        onUrlChanged: cargar()
        onWidthChanged: requestPaint()
        onHeightChanged: requestPaint()
        onVisibleChanged: if (visible) requestPaint()
        onImageLoaded: requestPaint()
        Connections {
            target: r
            function onColorChanged() { cv.requestPaint() }
        }
        function cargar() {
            if (url === '') { requestPaint(); return }
            if (isImageLoaded(url)) requestPaint()
            else loadImage(url)
        }
        onPaint: {
            let ctx = getContext('2d')
            ctx.reset()
            if (url === '' || !isImageLoaded(url) || width <= 0 || height <= 0) return
            let dx = 0, dy = 0, dw = width, dh = height
            let sw = r.source && r.source.implicitWidth > 0 ? r.source.implicitWidth : width
            let sh = r.source && r.source.implicitHeight > 0 ? r.source.implicitHeight : height
            if (r.fillMode === Image.PreserveAspectFit && sw > 0 && sh > 0) {
                let k = Math.min(width / sw, height / sh)
                dw = sw * k; dh = sh * k
                dx = (width - dw) / 2; dy = (height - dh) / 2
            }
            ctx.globalCompositeOperation = 'source-over'
            ctx.drawImage(url, dx, dy, dw, dh)
            ctx.globalCompositeOperation = 'source-in'
            ctx.fillStyle = r.color
            ctx.fillRect(0, 0, width, height)
            ctx.globalCompositeOperation = 'source-over'
        }
        Component.onCompleted: cargar()
    }
}
