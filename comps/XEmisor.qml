import QtQuick

// Runik/Qt6: QtQuick.Particles no está incluido en Runik.
// Versión liviana: un destello de la imagen que late, con las mismas propiedades.
Item {
    id: root
    width: parent.width
    height: parent.height
    property url img1: '../imgs/planetas/moon.svg'
    property int emitRate1: 300
    property int lifeSpan1: 200
    property int lifeSpanVariation1: 0
    property real size1: app.fs*0.15
    property real sizeVariation1: app.fs*0.25
    property real pda1X: 0
    property real pda1Y: 0
    property real pda1Vx: 100
    property real pda1Vy: 100
    property bool paused: false
    property int uER: emitRate1
    property int w1: 300
    Image {
        id: blip
        source: root.img1
        width: Math.max(4, Math.min(root.width, app.fs*0.4))
        height: width
        fillMode: Image.PreserveAspectFit
        anchors.centerIn: parent
        opacity: 0.0
        SequentialAnimation on opacity {
            running: !root.paused && root.visible && root.emitRate1>0
            loops: Animation.Infinite
            NumberAnimation { to: 0.9; duration: Math.max(100, root.lifeSpan1) }
            NumberAnimation { to: 0.0; duration: Math.max(100, root.lifeSpan1) }
        }
    }
}
