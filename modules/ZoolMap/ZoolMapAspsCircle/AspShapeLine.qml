import QtQuick

Rectangle{
    id: r
    width: parent.width
    height: parent.width
    color: 'transparent'
    radius: width*0.5

    property bool isBack: false
    property int n: 0
    //Runik/Qt6: sin QtQuick.Shapes, las líneas se dibujan con Canvas
    property real sx: 0
    property real sy: 0
    property real px: 0
    property real py: 0
    property bool isExt: false
    onSxChanged: {shapeBg.requestPaint(); shape.requestPaint()}
    onSyChanged: {shapeBg.requestPaint(); shape.requestPaint()}
    onPxChanged: {shapeBg.requestPaint(); shape.requestPaint()}
    onPyChanged: {shapeBg.requestPaint(); shape.requestPaint()}
    onCChanged: shape.requestPaint()
    property color c: 'red'
    Timer{
        running:  !r.isBack?(aspsCircle.currentAspSelected===r.n):(aspsCircleBack.currentAspSelected===r.n)
        //running:  aspsCircle.currentAspSelected===r.n
        repeat: true
        interval: 400
        onRunningChanged: {
            shapeBg.opacity=0.0
            r.z=0
            if(!r.isExt){
                zm.aspShowSelectedInt=false
            }else{
                zm.aspShowSelectedExt=false
            }
        }
        onTriggered: {
            if(shapeBg.opacity===1.0){
                shapeBg.opacity=0.0
                r.z=0
                if(!r.isExt){
                    zm.aspShowSelectedInt=false
                }else{
                    zm.aspShowSelectedExt=false
                }
                //zm.anv.n=''
            }else{
                shapeBg.opacity=1.0
                if(!r.isExt){
                    zm.aspShowSelectedInt=true
                }else{
                    zm.aspShowSelectedExt=true
                }
                r.z=r.parent.children.length+1
                //zm.anv.n=zm.objZoolAspectsView.uAspShowed
                //zm.anv.z=zm.anv.z+1000
            }
        }
    }

    Canvas {
        id: shapeBg
        opacity: 0.0
        width: parent.width-apps.aspLineWidth
        height: width
        anchors.centerIn: parent
        property real lw: apps.aspLineWidth*2
        property color sc: apps.fontColor
        onLwChanged: requestPaint()
        onScChanged: requestPaint()
        onWidthChanged: requestPaint()
        onPaint: {
            let ctx=getContext('2d')
            ctx.reset()
            ctx.strokeStyle=sc
            ctx.lineWidth=lw
            ctx.lineCap='round'
            ctx.lineJoin='round'
            ctx.beginPath()
            ctx.moveTo(r.sx, r.sy)
            ctx.lineTo(r.px, r.py)
            ctx.stroke()
        }
    }
    Canvas {
        id: shape
        width: parent.width-apps.aspLineWidth//*1.8
        height: width
        anchors.centerIn: parent
        property real lw: apps.aspLineWidth
        onLwChanged: requestPaint()
        onWidthChanged: requestPaint()
        onPaint: {
            let ctx=getContext('2d')
            ctx.reset()
            ctx.strokeStyle=r.c
            ctx.lineWidth=lw
            ctx.lineCap='round'
            ctx.lineJoin='round'
            if(r.isBack)ctx.setLineDash([lw*3, lw*2])
            ctx.beginPath()
            ctx.moveTo(r.sx, r.sy)
            ctx.lineTo(r.px, r.py)
            ctx.stroke()
        }
    }
}
