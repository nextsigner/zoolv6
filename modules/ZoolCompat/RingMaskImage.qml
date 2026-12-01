import QtQuick

// Reemplazo de OpacityMask para el caso de Zool: muestra la imagen "imgUrl"
// recortada a un anillo (corona circular) de grosor "ringWidth".
Canvas {
    id: r
    property string imgUrl: ''
    property real ringWidth: 10
    renderStrategy: Canvas.Immediate
    onImgUrlChanged: if (imgUrl !== '') { if (isImageLoaded(imgUrl)) requestPaint(); else loadImage(imgUrl) }
    onRingWidthChanged: requestPaint()
    onWidthChanged: requestPaint()
    onHeightChanged: requestPaint()
    onVisibleChanged: if (visible) requestPaint()
    onImageLoaded: requestPaint()
    onPaint: {
        let ctx = getContext('2d')
        ctx.reset()
        if (imgUrl === '' || !isImageLoaded(imgUrl) || width <= 0) return
        let cx = width / 2, cy = height / 2
        let ro = Math.min(width, height) / 2
        let ri = Math.max(0, ro - ringWidth)
        ctx.save()
        ctx.beginPath()
        ctx.arc(cx, cy, ro, 0, Math.PI * 2, false)
        ctx.arc(cx, cy, ri, 0, Math.PI * 2, true)
        ctx.closePath()
        ctx.clip()
        ctx.drawImage(imgUrl, 0, 0, width, height)
        ctx.restore()
    }
    Component.onCompleted: if (imgUrl !== '') loadImage(imgUrl)
}
