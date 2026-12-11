import QtQuick
import QtQuick.Controls
import Qt.labs.folderlistmodel

import gui.ZoolDataBodies.ZoolBodiesSelView 1.0
import gui.ZoolDataBodies.ZoolDataBodiesItem 1.1

Rectangle {
    id: r
    width: parent.width
    height: parent.height
    anchors.bottom: parent.bottom
    color: apps.backgroundColor
    border.width: 1
    border.color: apps.fontColor
    //state: 'show'
    //property alias objZbsv: zbsv
    property alias xbe: xBodiesExt
    property var uJson
    property int latFocus: 0
    property int currentIndex: -1
    property int currentIndexBack: -1
    //Behavior on x{NumberAnimation{duration: app.msDesDuration}}
    /*Column{
        Row{
            visible: false
            ZoolBodiesSelView{
                id: zbsv
                width: !zm.ev?r.width:r.width*0.5
            }
            ZoolBodiesSelView{
                id: zbsvExt
                width: r.width*0.5
                isExt: true
                visible: zm.ev
            }
        }

    }*/
    Row{
        width: parent.width-r.border.width*2
        anchors.horizontalCenter: parent.horizontalCenter
        ZoolDataBodiesItem{id: xBodiesInt; isBack: false; hZBSL: 0 /*zbsv.height*/;isLatFocus: r.latFocus===0}
        ZoolDataBodiesItem{id: xBodiesExt; isBack: true; hZBSL: 0 /*zbsv.height*/; isLatFocus: r.latFocus===1}
    }
    Rectangle{
        width: labelCargando.contentWidth+app.fs*0.25
        height: labelCargando.contentHeight+app.fs*0.25
        radius: app.fs*0.25
        border.width: 2
        border.color: apps.fontColor
        color: apps.backgroundColor
        //opacity: !zm.ev?(xBodiesInt.opacity===1.0?0.0:1.0):(xBodiesInt.opacity===1.0&&xBodiesExt.opacity===1.0?0.0:1.0)
        anchors.centerIn: parent
        visible: false
        Text{
            id: labelCargando
            text: 'Cargando'
            font.pixelSize: app.fs
            color: apps.fontColor
            anchors.centerIn: parent
        }
    }

    function loadJson(json){
        r.latFocus=0
        xBodiesInt.loadJson(json)
        //zoolMediaLive.loadJson(json)
    }
    function loadJsonBack(json){
        xBodiesExt.loadJson(json)
    }

    //--Teclado
    //Arriba/Abajo solo mueven el cursor por la lista (no activan nada).
    //Intro activa en el mapa el cuerpo, punto o casa del ítem elegido.
    //Ítems: 0-19 cuerpos, 20-23 Asc/FC/Desc/MC, 24-35 casas 1 a 12.
    function maxIndex(){
        let o=r.latFocus===0?xBodiesInt:xBodiesExt
        return o.count>0?o.count-1:35
    }
    function toUp(ctrl){
        let m=maxIndex()
        if(r.latFocus===0){
            currentIndex=currentIndex>0?currentIndex-1:m
        }else{
            currentIndexBack=currentIndexBack>0?currentIndexBack-1:m
        }
    }
    function toDown(ctrl){
        let m=maxIndex()
        if(r.latFocus===0){
            currentIndex=(currentIndex<m && currentIndex>=-1)?currentIndex+1:0
        }else{
            currentIndexBack=(currentIndexBack<m && currentIndexBack>=-1)?currentIndexBack+1:0
        }
    }
    function toLeft(ctrl){
        r.latFocus=0
    }
    function toRight(ctrl){
        if(zm.ev)r.latFocus=1
    }
    property int uIhEntered: -1
    function toEnter(){
        let isBack=r.latFocus!==0
        let ci=!isBack?r.currentIndex:r.currentIndexBack
        if(ci<0)return
        let hc=!isBack?zm.objHousesCircle:zm.objHousesCircleBack
        if(ci>=24){
            //Casas 1 a 12
            let casa=ci-23
            if(!isBack)zm.currentPlanetIndex=-1
            else zm.currentPlanetIndexBack=-1
            hc.currentHouse=hc.currentHouse===casa?-1:casa
        }else if(ci>=20){
            //Asc (casa 1), FC (4), Desc (7), MC (10)
            let ih=[1, 4, 7, 10][ci-20]
            let i=ci-19
            if(i!==r.uIhEntered){
                hc.selectAscDescFcMc(ih, true)
                r.uIhEntered=i
            }else{
                if(!isBack)zm.currentPlanetIndex=-1
                else zm.currentPlanetIndexBack=-1
                hc.currentHouse=-1
                hc.selectAscDescFcMc(ih, false)
                r.uIhEntered=-1
            }
        }else{
            //Cuerpos
            if(!isBack){
                if(zm.currentPlanetIndex!==ci){
                    zm.currentPlanetIndex=ci
                }else{
                    zm.currentPlanetIndex=-1
                    hc.currentHouse=-1
                    zm.centerZoomAndPos()
                }
            }else{
                if(zm.currentPlanetIndexBack!==ci){
                    zm.currentPlanetIndexBack=ci
                }else{
                    zm.currentPlanetIndexBack=-1
                    hc.currentHouse=-1
                }
            }
        }
        //Activar/desactivar en el mapa cambia currentIndex: el cursor queda donde estaba
        if(!isBack)r.currentIndex=ci
        else r.currentIndexBack=ci
    }
    //<--Teclado
}
