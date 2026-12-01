import QtQuick
import unik.UnikQProcess 1.0

Rectangle{
    id: r
    width: parent.width
    height: parent.height
    color: apps.backgroundColor
    border.width: 2
    border.color: apps.fontColor
    property alias c: col
    property int svIndex: zsm.currentIndex
    property int itemIndex: -1
    visible: zsm.aPanelsIds.indexOf(app.j.qmltypeof(r))===zsm.currentIndex
    onSvIndexChanged: {
        if(svIndex===itemIndex){
            //tF.restart()
        }else{
            //tF.stop()
        }
    }
    onVisibleChanged: {
        //if(visible)zoolVoicePlayer.stop()
      //if(visible)zoolVoicePlayer.speak('Sección de gestión de modulos.', true)
    }
    Flickable{
        id: flk
        width: r.width
        height: r.height
        contentWidth: r.width
        contentHeight:col.height+app.fs*2
        Column{
            id: col
            spacing: app.fs*0.25
            anchors.horizontalCenter: parent.horizontalCenter
        }
    }

    Component.onCompleted: {
        //Runik/TV: zsm.aPanelsIds es una lista fija
        //zsm.aPanelesTits.push('Administrar Módulos')
    }
}
