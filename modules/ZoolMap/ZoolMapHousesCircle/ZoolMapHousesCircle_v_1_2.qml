import QtQuick
import ZoolText 1.4
import ZoolMap.ZoolMapPointerHouse 1.0

Item {
    id: r
    width: app.fs*10//!isExt?signCircle.width+app.fs:(sweg.parent.height*apps.sweMargin)+extraWidth//((sweg.parent.height*(apps.sweMargin))+app.fs)
    height: width
    anchors.centerIn: parent//signCircle
    visible: isExt?zm.ev:true
    rotation: !isExt?0:0-zm.dirPrimRot
    property var aHousesActivated: []
    property var aHousesActivatedExt: []
    property bool isExt: false
    property int extraWidth: 0
    property int currentHouse: !isExt?zm.objHousesCircle.currentHouse:zm.objHousesCircleBack.currentHouse
    property int houseShowSelectadIndex: -1
    property int w: zm.fs//*3
    property int wb: 1//sweg.fs*0.15
    property int f: 0
    property bool v: false
    property var arrayWg: []
    property string extraObjectName: ''
    property var swegParent//: value
    property int widthAspCircle: 10
    property var aWs: []
    property int c: 0
    property int wbgc: 300
    property int cardLabelMargin: app.fs*0.25
    property var aTipoEjes: ['Eje de<br><b>ENCUENTRO</b>', 'Eje de<br><b>POSESIONES</b>', 'Eje de<br><b>PENSAMIENTO</b>', 'Eje de la<br><b>INDIVIDUACIÓN</b>', 'Eje de<br><b>RELACIONES</b>', 'Eje de<br><b>EXISTENCIA</b>','Eje de<br><b>ENCUENTRO</b>', 'Eje de<br><b>POSESIONES</b>', 'Eje de<br><b>PENSAMIENTO</b>', 'Eje de la<br><b>INDIVIDUACIÓN</b>', 'Eje de<br><b>RELACIONES</b>', 'Eje de<br><b>EXISTENCIA</b>']
    property var aTipoEjesCasas:['Entre Casas<br>1 y 7', 'Entre Casas<br>2 y 8', 'Entre Casas<br>3 y 9', 'Entre Casas<br>4 y 10', 'Entre Casas<br>5 y 11', 'Entre Casas<br>6 y 12', 'Entre Casas<br>1 y 7', 'Entre Casas<br>2 y 8', 'Entre Casas<br>3 y 9', 'Entre Casas<br>4 y 10', 'Entre Casas<br>5 y 11', 'Entre Casas<br>6 y 12']
    //    onAHousesActivatedChanged: {
    //        log.lv('aHousesActivated: '+aHousesActivated.toString())
    //    }
    Rectangle{
        anchors.fill: parent
        color: 'green'
        border.width: 2
        border.color: 'white'
        radius: width*0.5
        visible: false//r.isExt
    }
    Rectangle{
        width: r.width-(zm.housesNumWidth*2)-(zm.housesNumMargin*2)
        height: width
        color: 'transparent'
        border.width: 1//apps.houseLineWidth
        border.color: zm.houseLineColorBack
        radius: width*0.5
        visible: r.isExt
        anchors.centerIn: parent
    }
    Rectangle{
        id: vacioDeCentro
        width: zm.objAspsCircle.width
        height: width
        color: 'transparent'
        border.width: 1
        border.color: apps.fontColor
        radius: width*0.5
        anchors.centerIn: parent
    }
    Item{id: centro; width: 1; height: 1; anchors.centerIn: parent}
    Item{
        id: dha//xDinamicHouserArcs
        anchors.fill: r
        property real fr: 0.00 //FakeRotation
    }

    Component{
        id: compArc
        Rectangle{
            id: item
            width: r.width-zm.housesNumWidth*2
            height: 10
            color: 'transparent'
            border.width: 0
            border.color: 'white'
            anchors.centerIn: parent
            property int ih: -1
            property real wg: 0.000
            property string ejeTipoText: 'Eje Tipo Text Indefinido.'
            property bool selected:
                !r.isExt?
                    (
                        item.ih===zm.currentHouseIndex && zm.currentPlanetIndex<0)
                  :
                    (
                        item.ih===zm.currentHouseIndexBack && zm.currentPlanetIndexBack<0
                     )//item.ih===r.currentHouse//false
            property int is: -1
            property int rsdeg: -1
            property int gdec: -1
            property int gdeg: -1
            property int mdeg: -1
            property int sdeg: -1
            onSelectedChanged: {
                //log.lv('house '+item.ih+': '+item.selected)
                //if(selected){

                //setCurrentHouseIndex(item)
                //}
            }
            Repeater{
                model: !r.isExt?(r.aHousesActivated.indexOf(item.ih)>=0?wg:0):(r.aHousesActivatedExt.indexOf(item.ih)>=0?wg:0)

                //model: 10
                Rectangle{
                    width: !r.isExt?parent.width-(r.w*2):parent.width
                    height: 5
                    color: 'transparent'
                    rotation: 0-(0+index)
                    anchors.centerIn: parent
                    LinePoints{
                        width: parent.width-centro.width//*0.5+app.fs*2
                        height: parent.height
                        c: !r.isExt?apps.houseColor:apps.houseColorBack
                    }
                }
            }
            Rectangle{
                id: xLineHouse
                width: (parent.width*0.5)-vacioDeCentro.width*0.5
                height: apps.houseLineWidth
                //color: app.t==='dirprim'?'transparent':(!isExt?zm.houseLineColor:zm.houseLineColorBack)//apps.fontColor
                color: 'transparent'
                border.width: app.t==='dirprim'?1:0
                border.color: !isExt?zm.houseLineColor:zm.houseLineColorBack
                anchors.verticalCenter: parent.verticalCenter
                Item{
                    anchors.fill: parent
                    Rectangle{
                        id: ejeSegmentadoP1
                        width: parent.width-zm.housesNumMargin-zm.objSignsCircle.w
                        height: parent.height
                        anchors.verticalCenter: parent.verticalCenter
                        color: app.t==='dirprim'?'transparent':(!isExt?zm.houseLineColor:zm.houseLineColorBack)//apps.fontColor
                        border.width: 1
                        border.color: 'yellow'
                        anchors.right: parent.right
                        visible: !r.isExt
                        antialiasing: true
                        Rectangle{
                            id: ejeSegmentadoP2
                            width: zm.objSignsCircle.w
                            height: !r.isExt?1:parent.height//*0.5
                            anchors.verticalCenter: parent.verticalCenter
                            color: parent.color
                            border.width: 1
                            border.color: 'yellow'
                            anchors.right: parent.left
                            //anchors.left: parent.left
                            //visible: false
                        }
                        Rectangle{
                            id: ejeSegmentadoP3
                            width: ejeSegmentadoP1.parent.width-ejeSegmentadoP1.width-ejeSegmentadoP2.width
                            height: parent.height
                            anchors.verticalCenter: parent.verticalCenter
                            color: parent.color
                            border.width: 1
                            border.color: 'yellow'
                            anchors.right: ejeSegmentadoP2.left
                            //anchors.left: parent.left
                            //visible: false
                        }
                    }
                    Rectangle{
                        id: ejeSegmentadoP1Ext
                        //width: parent.width-zm.housesNumMargin-zm.objSignsCircle.w
                        width: parent.width-zm.housesNumMargin-2
                        height: 1//parent.height
                        anchors.verticalCenter: parent.verticalCenter
                        color: zm.houseLineColorBack//app.t==='dirprim' || app.t==='trans'?'transparent':zm.houseLineColorBack
                        //color: 'red'
                        //border.width: 1
                        //border.color: 'yellow'
                        anchors.right: parent.right
                        antialiasing: true
                        visible: r.isExt
                        Rectangle{
                            id: ejeSegmentadoP2Ext
                            width: zm.housesNumMargin+2
                            //height: !r.isExt?1:parent.height//*0.5
                            //height: parent.height
                            height: xLineHouse.height
                            anchors.verticalCenter: parent.verticalCenter
                            color: parent.color
                            //color: 'red'
                            //border.width: 1
                            //border.color: 'yellow'
                            anchors.right: parent.left
                            //anchors.left: parent.left
                            //visible: false
                        }
                        /*Rectangle{
                            id: ejeSegmentadoP3Ext
                            width: ejeSegmentadoP1.parent.width-ejeSegmentadoP1.width-ejeSegmentadoP2.width
                            height: parent.height
                            anchors.verticalCenter: parent.verticalCenter
                            color: parent.color
                            border.width: 1
                            border.color: 'yellow'
                            anchors.right: ejeSegmentadoP2.left
                            //anchors.left: parent.left
                            //visible: false
                        }*/
                    }
                }
                Rectangle{
                    //width: !app.ev?app.fs*1.5:app.fs
                    width: zm.housesNumWidth//!app.ev?app.fs*1.5:app.fs
                    height: width
                    radius: width*0.5
                    color: r.isExt?zm.bodieBgColor:zm.bodieBgColorBack//'transparent'
                    border.width: 1//apps.houseLineWidth
                    border.color: !isExt?zm.houseLineColor:zm.houseLineColorBack//apps.fontColor
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.right: parent.left
                    anchors.rightMargin: 0//app.fs*14
                    rotation: 360-parent.parent.rotation+(!r.isExt?0:zm.dirPrimRot)
                    Text{
                        text: '<b>'+item.ih+'</b>'
                        font.pixelSize: parent.width*0.6//!app.ev?app.fs*0.8:app.fs*0.75
                        color: !isExt?zm.houseLineColor:zm.houseLineColorBack//apps.fontColor
                        anchors.centerIn: parent
                    }
                    Text{
                        text: '<b>Asc</b>'
                        font.pixelSize: parent.width*0.4
                        color: !isExt?zm.houseLineColor:zm.houseLineColorBack//apps.fontColor
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.bottom: parent.top
                        anchors.bottomMargin: r.cardLabelMargin
                        visible: item.ih===1
                        Rectangle{
                            width: parent.width+app.fs*0.2
                            height: parent.height+app.fs*0.2
                            color: apps.backgroundColor
                            opacity: 0.5
                            border.width: 1
                            border.color: apps.fontColor
                            z: parent.z-1
                            radius: app.fs*0.1
                            anchors.centerIn: parent
                        }
                    }
                    Text{
                        id: tAsc1
                        text: '<b>'+zm.aSigns[item.is]+'</b>'
                        font.pixelSize: parent.width*0.4
                        color: !isExt?zm.houseLineColor:zm.houseLineColorBack//apps.fontColor
                        anchors.right: parent.right
                        anchors.top: parent.bottom
                        anchors.topMargin: r.cardLabelMargin
                        visible: item.ih===1
                        Rectangle{
                            width: parent.width+app.fs*0.2
                            height: parent.height+app.fs*0.2
                            color: apps.backgroundColor
                            opacity: 0.5
                            border.width: 1
                            border.color: apps.fontColor
                            z: parent.z-1
                            radius: app.fs*0.1
                            anchors.centerIn: parent
                        }
                    }
                    Text{
                        id: tAsc2
                        text: '<b>°'+parseInt(item.gdeg-(30*item.is))+' \''+item.mdeg+'</b>'
                        font.pixelSize: parent.width*0.4
                        color: !isExt?zm.houseLineColor:zm.houseLineColorBack//apps.fontColor
                        anchors.right: parent.right
                        anchors.top: tAsc1.bottom
                        anchors.topMargin: r.cardLabelMargin
                        visible: item.ih===1
                        Rectangle{
                            width: parent.width+app.fs*0.2
                            height: parent.height+app.fs*0.2
                            color: apps.backgroundColor
                            opacity: 0.5
                            border.width: 1
                            border.color: apps.fontColor
                            z: parent.z-1
                            radius: app.fs*0.1
                            anchors.centerIn: parent
                        }
                    }
                    Text{
                        text: '<b>Desc</b>'
                        font.pixelSize: parent.width*0.4
                        color: !isExt?zm.houseLineColor:zm.houseLineColorBack//apps.fontColor
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.bottom: parent.top
                        anchors.bottomMargin: r.cardLabelMargin
                        visible: item.ih===7
                        Rectangle{
                            width: parent.width+app.fs*0.2
                            height: parent.height+app.fs*0.2
                            color: apps.backgroundColor
                            opacity: 0.5
                            border.width: 1
                            border.color: apps.fontColor
                            z: parent.z-1
                            radius: app.fs*0.1
                            anchors.centerIn: parent
                        }
                    }
                    Text{
                        id: tDesc1
                        text: '<b>'+zm.aSigns[item.is]+'</b>'
                        font.pixelSize: parent.width*0.4
                        color: !isExt?zm.houseLineColor:zm.houseLineColorBack//apps.fontColor
                        anchors.left: parent.left
                        anchors.top: parent.bottom
                        anchors.topMargin: r.cardLabelMargin
                        visible: item.ih===7
                        Rectangle{
                            width: parent.width+app.fs*0.2
                            height: parent.height+app.fs*0.2
                            color: apps.backgroundColor
                            opacity: 0.5
                            border.width: 1
                            border.color: apps.fontColor
                            z: parent.z-1
                            radius: app.fs*0.1
                            anchors.centerIn: parent
                        }
                    }
                    Text{
                        id: tDesc2
                        text: '<b>°'+parseInt(item.gdeg-(30*item.is))+' \''+item.mdeg+'</b>'
                        font.pixelSize: parent.width*0.4
                        color: !isExt?zm.houseLineColor:zm.houseLineColorBack//apps.fontColor
                        anchors.left: parent.left
                        anchors.top: tDesc1.bottom
                        anchors.topMargin: r.cardLabelMargin
                        horizontalAlignment: Text.AlignRight
                        visible: item.ih===7
                        Rectangle{
                            width: parent.width+app.fs*0.2
                            height: parent.height+app.fs*0.2
                            color: apps.backgroundColor
                            opacity: 0.5
                            border.width: 1
                            border.color: apps.fontColor
                            z: parent.z-1
                            radius: app.fs*0.1
                            anchors.centerIn: parent
                        }
                    }
                    Text{
                        text: '<b>Fc</b>'
                        font.pixelSize: parent.width*0.4
                        color: !isExt?zm.houseLineColor:zm.houseLineColorBack//apps.fontColor
                        anchors.right: parent.left
                        anchors.rightMargin: parent.width*0.2
                        anchors.verticalCenter: parent.verticalCenter
                        visible: item.ih===4
                        Rectangle{
                            width: parent.width+app.fs*0.2
                            height: parent.height+app.fs*0.2
                            color: apps.backgroundColor
                            opacity: 0.5
                            border.width: 1
                            border.color: apps.fontColor
                            z: parent.z-1
                            radius: app.fs*0.1
                            anchors.centerIn: parent
                        }
                    }
                    Item{
                        width: col101.width+app.fs*0.2
                        height: col101.height+app.fs*0.2
                        anchors.left: parent.right
                        anchors.leftMargin: parent.width*0.2
                        anchors.verticalCenter: parent.verticalCenter
                        visible: item.ih===4
                        Rectangle{
                            anchors.fill: parent
                            color: apps.backgroundColor
                            opacity: 0.5
                            border.width: 1
                            border.color: apps.fontColor
                            radius: app.fs*0.1
                        }
                        Column{
                            id: col101
                            spacing: app.fs*0.25
                            anchors.centerIn: parent
                            Text{
                                id: tFc1
                                text: '<b>'+zm.aSigns[item.is]+'</b>'
                                font.pixelSize: parent.parent.parent.width*0.4
                                color: !isExt?zm.houseLineColor:zm.houseLineColorBack
                            }
                            Text{
                                id: tFc2
                                text: '<b>°'+parseInt(item.gdeg-(30*item.is))+' \''+item.mdeg+'</b>'
                                font.pixelSize: parent.parent.parent.width*0.4
                                color: !isExt?zm.houseLineColor:zm.houseLineColorBack
                            }
                        }
                    }
                    Text{
                        text: '<b>Mc</b>'
                        font.pixelSize: parent.width*0.4
                        color: !isExt?zm.houseLineColor:zm.houseLineColorBack//apps.fontColor
                        anchors.right: parent.left
                        anchors.rightMargin: parent.width*0.2
                        anchors.verticalCenter: parent.verticalCenter
                        visible: item.ih===10
                        Rectangle{
                            width: parent.width+app.fs*0.2
                            height: parent.height+app.fs*0.2
                            color: apps.backgroundColor
                            opacity: 0.5
                            border.width: 1
                            border.color: apps.fontColor
                            z: parent.z-1
                            radius: app.fs*0.1
                            anchors.centerIn: parent
                        }
                    }

                    Item{
                        width: col100.width+app.fs*0.2
                        height: col100.height+app.fs*0.2
                        anchors.left: parent.right
                        anchors.leftMargin: parent.width*0.2
                        anchors.verticalCenter: parent.verticalCenter
                        visible: item.ih===10
                        Rectangle{
                            anchors.fill: parent
                            color: apps.backgroundColor
                            opacity: 0.5
                            border.width: 1
                            border.color: apps.fontColor
                            radius: app.fs*0.1
                        }
                        Column{
                            id: col100
                            anchors.centerIn: parent
                            Text{
                                id: tMc1
                                text: '<b>'+zm.aSigns[item.is]+'</b>'
                                font.pixelSize: parent.parent.parent.width*0.4
                                color: !isExt?zm.houseLineColor:zm.houseLineColorBack
                            }
                            Text{
                                id: tMc2
                                text: '<b>°'+parseInt(item.gdeg-(30*item.is))+' \''+item.mdeg+'</b>'
                                font.pixelSize: parent.parent.parent.width*0.4
                                color: !isExt?zm.houseLineColor:zm.houseLineColorBack
                            }
                        }
                    }

                    ZoolMapPointerHouse{
                        id: pointerHouse
                        is: item.is
                        gdeg: item.gdeg
                        mdeg: item.mdeg
                        rsgdeg:item.gdeg-(30*is)
                        ih:item.ih
                        isBack: r.isExt
                        pointerRot: 0-parent.rotation//(360-item.gdeg)-(360-parent.parent.parent.rotation)//+90
                        //pointerRot: 360-item.gdeg-
                        //visible: item.selected || (zm.currentPlanetIndex>=20 && zm.currentPlanetIndex===item.ih-20)
                        //visible: item.selected && !zm.isMultiCapturingPlanets
                        //visible: zm.aHouseShowed.indexOf(item.ih)>=0
                        visible: r.aHousesActivated.indexOf(item.ih)>=0
                        onVisibleChanged:{
                            if(item.ih===1){
                                //pointerRot=90
                            }
                            if(item.ih===2){
                                //pointerRot=pointerRot-180
                            }
                        }
                        /*Timer{
                            running: false//item.ih===1
                            repeat: true
                            interval: 2000
                            onTriggered: {
                                let v=zm.aHouseShowed.indexOf(item.ih)>=0
                                log.lv('ih: '+item.ih+' v: '+v)
                                parent.visible=v
                            }
                        }*/
                    }
                    MouseArea{
                        anchors.fill: parent
                        acceptedButtons: Qt.AllButtons;
                        onWheel: {
                            //apps.enableFullAnimation=false
                            if (wheel.modifiers & Qt.ControlModifier) {
                                if(wheel.angleDelta.y>=0){
                                    pointerHouse.pointerRot+=5
                                }else{
                                    pointerHouse.pointerRot-=5
                                }
                            }else{
                                if(wheel.angleDelta.y>=0){
                                    pointerHouse.pointerRot+=45
                                }else{
                                    pointerHouse.pointerRot-=45
                                }
                            }
                            //reSizeAppsFs.restart()
                        }
                        onClicked: {
                            //log.lv('Click en '+item.ih)
                            if(mouse.button === Qt.LeftButton && mouse.modifiers & Qt.ControlModifier) {
                                //log.lv('item.ih: '+item.ih)
                                zm.setHousesPointerShow(item.ih, false)
                                item.selected=!item.selected
                                setCurrentHouseIndex(item)

                            }else if(mouse.button === Qt.RightButton){
                                //log.lv('House Botón Derecho house: '+item.ih)
                                menuCtxHouses.isExt=r.isExt
                                menuCtxHouses.currentIndexHouse=item.ih
                                menuCtxHouses.popup()
                            }else{
                                item.selected=!item.selected
                                setCurrentHouseIndex(item)
                                if(item.selected){
                                    var obj
                                    if(!r.isExt){
                                        obj=zm.objHousesCircle
                                    }else{
                                        obj=zm.objHousesCircleBack
                                    }
                                    let pos=obj.getPosOfHouse(item.ih-1)
                                    zm.panTo(pos.x, pos.y)
                                    //zm.setHousesPointerShow(item.ih, true)
                                }
                                //setCurrentHouseIndex(item)
                                //log.lv('House Botón Derecho.')
                            }
                            //log.lv('r.currentHouse: '+r.currentHouse)
                        }
                        //                        onDoubleClicked: {
                        //                            log.lv('House: '+item.ih)
                        //                            //saveZoomAndPosHouse(house)
                        //                        }
                        /*Rectangle{
                            anchors.fill: parent
                            color: 'red'
                            visible: parent.enabled
                        }*/
                    }
                }

                Text{
                    text:'<b>'+item.wg+'</b>'
                    font.pixelSize: 20
                    color: 'red'
                    anchors.top: parent.top
                    anchors.topMargin: 30
                    visible: false
                }
            }
            Rectangle{
                id: centro
                width: zm.objAspsCircle.width
                height: width
                color: '#333'
                radius: width*0.5
                border.width: 1
                border.color: apps.fontColor
                anchors.centerIn: parent
                opacity: 0.0
            }
            Rectangle{
                id: ec
                width: r.width+app.fs//*2
                height: xEjeTipo1.visible?3:0
                color: apps.fontColor//'yellow'//'transparent'
                //anchors.centerIn: r
                rotation: 0-item.wg/2
                //visible:c>5
                visible:zm.ejeTipoCurrentIndex!==-2 && (zm.ejeTipoCurrentIndex===item.ih-1 || zm.ejeTipoCurrentIndex===item.ih-1-6 || zm.ejeTipoCurrentIndex===-1)
                //visible:item.ih===1
                anchors.centerIn: parent

                property int fs: app.fs*0.75
                property color c1: toogleColor?apps.fontColor:apps.backgroundColor
                property color c2: !toogleColor?apps.fontColor:apps.backgroundColor
                property bool selected: false
                property bool toogleColor: false
                Timer{
                    running: parent.visible && zm.ejeTipoCurrentIndex>=-1 && ec.selected
                    repeat: true
                    interval: 500
                    onTriggered: {
                        ec.toogleColor=!ec.toogleColor
                    }
                }
                Rectangle{
                    id: xEjeTipo1
                    //width: txtTipoEje1.contentWidth+app.fs//*0.5
                    width: txtTipoEje1.rotation===0?txtTipoEje1.contentWidth+app.fs:txtTipoEje11.contentWidth+app.fs//*0.5
                    height: colTxt1.height+app.fs*0.25
                    color: parent.c1
                    border.color: apps.fontColor
                    border.width: 3
                    radius: app.fs*0.25
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.left: parent.left
                    anchors.leftMargin: 0-width//-app.fs
                    clip: true
                    MouseArea{
                        anchors.fill: parent
                        onClicked: {
                            ec.selected=!ec.selected
                            ec.toogleColor=false
                        }
                    }
                    Column{
                        id: colTxt1
                        spacing: app.fs*0.1
                        anchors.centerIn: parent
                        rotation: item.ih>3 && item.ih<10?180:0
                        Text{
                            id: txtTipoEje1
                            text: rotation===0?r.aTipoEjes[item.ih - 1]:r.aTipoEjesCasas[item.ih - 1]
                            //text: item.ih<=6?r.aTipoEjes[item.ih - 1]:'Casas '+parseInt(item.ih - 1)+' y '+parseInt(item.ih + 6)
                            color: ec.c2
                            font.pixelSize: ec.fs
                            horizontalAlignment: Text.AlignHCenter
                            //rotation: item.ih===4 || item.ih===3 || item.ih===2?180:0
                            anchors.horizontalCenter: parent.horizontalCenter
                        }
                        Text{
                            id: txtTipoEje11
                            //text: 'Casas '+parseInt(r.c + 1)+' y '+parseInt(r.c + 7)
                            text: rotation===180?r.aTipoEjes[item.ih - 1]:r.aTipoEjesCasas[item.ih - 1]
                            color: ec.c2
                            font.pixelSize: ec.fs;
                            horizontalAlignment: Text.AlignHCenter
                            textFormat: Text.RichText
                            //rotation: item.ih===4 || item.ih===3 || item.ih===2?180:0
                            anchors.horizontalCenter: parent.horizontalCenter
                        }
                    }
                }



                Rectangle{
                    visible: false
                    width: zm.fs
                    height: width
                    //x:(r.w-width)/2
                    border.width: 2
                    border.color: 'white'
                    radius: width*0.5
                    color: 'red'//r.colors[r.c]
                    anchors.verticalCenter: parent.verticalCenter
                    rotation: 90-r.rotation-parent.rotation
                    antialiasing: true
                    ZoolText {
                        text: '<b>'+parseFloat(r.wg).toFixed(2)+'</b>'
                        font.pixelSize: parent.width*0.3
                        anchors.centerIn: parent
                        rotation: 270+ec.rotation
                    }
                }
            }
        }
    }
    //Probando/Visualizando rotación
    //    Rectangle{
    //        width: r.width
    //        height: 2
    //        anchors.centerIn: parent
    //        color: '#ff8833'
    //    }



    Text{
        text: 'RHC:'+r.rotation
        font.pixelSize: 40
        color: 'blue'
        //x: 300
        visible: false
    }
    function loadHouses(jsonData) {
        var i=0
        //xArcsBack.rotation=360-jsonData.ph.h1.gdec+signCircle.rot//+1
        //log.lv('jsonData.ph.h1: '+JSON.stringify(jsonData.ph.h1))
        dha.rotation=0
        for(i=0;i<dha.children.length;i++){
            dha.children[i].destroy(0)
        }
        for(i=0;i<12;i++){
            if(i===0){
                zm.uAscDegreeTotal=jsonData.ph.h1.gdec
            }
            let wg=0.05
            let g1=0
            let g2=0
            if(i!==11){
                g1=360-jsonData.ph['h'+parseInt(i + 1)].gdec
                g2=360-jsonData.ph['h'+parseInt(i + 2)].gdec
                wg=g1-g2
            }else{
                g1=360-jsonData.ph['h'+parseInt(i + 1)].gdec
                g2=360-jsonData.ph['h'+parseInt(0 + 1)].gdec
                wg=g1-g2
            }
            if(wg<0){
                wg=wg+360
            }
            let comp=compArc.createObject(dha, {rotation: 360-jsonData.ph['h'+parseInt(i + 1)].gdec+zm.objSignsCircle.rot, ih: i+1, wg: wg, is: jsonData.ph['h'+parseInt(i + 1)].is, rsdeg:jsonData.ph['h'+parseInt(i + 1)].rsdeg, gdec:jsonData.ph['h'+parseInt(i + 1)].gdec, gdeg:jsonData.ph['h'+parseInt(i + 1)].gdeg, mdeg: jsonData.ph['h'+parseInt(i + 1)].mdeg, sdeg: jsonData.ph['h'+parseInt(i + 1)].sdeg, z:100+i})
        }
        if(app.t==='dirprim'){
            //xArcsBack.rotation-=sweg.dirPrimRot
            dha.rotation-=zm.dirPrimRot
        }
    }

    function getHousePos(g, rot, ip, defaultRet){
        let rotDiff=360-rot
        let initdeg=0-rotDiff
        var findeg
        if(initdeg+180<g){
            initdeg+=360
        }
        for(var i=0;i<12;i++){
            findeg=initdeg+housesCircle.aWs[i]//-rotDiff
            if(g>initdeg&&g<findeg){
                return i + 1
            }
            initdeg+=housesCircle.aWs[i]
        }
        initdeg=0-rotDiff
        for(i=0;i<12;i++){
            findeg=initdeg+housesCircle.aWs[i]
            if(g>initdeg&&g<findeg){
                return i + 1
            }
            initdeg+=housesCircle.aWs[i]
        }
        return defaultRet
    }
    function getPlanetIndexHouse(deg, jsonPH) {
        // 1. Asegurar que el grado esté en el rango [0, 360) (Normalización).
        let housesDegs=[]
        for (var i = 1; i < 13; i++) {
            housesDegs.push(jsonPH['h'+i].gdec)
        }
        let normalizedDeg = deg % 360;
        if (normalizedDeg < 0) {
            normalizedDeg += 360;
        }

        // El array housesDegs debe tener 12 elementos.
        const numHouses = housesDegs.length;
        if (numHouses !== 12) {
            // Manejo de error si el array no es correcto.
            console.error("El array de cúspides debe contener exactamente 12 grados.");
            return -1;
        }

        // 2. Determinar la casa buscando la cúspide siguiente.
        // La Casa 1 (índice 0) comienza en housesDegs[0] y termina justo antes de housesDegs[1].
        // La Casa 12 (índice 11) comienza en housesDegs[11] y termina justo antes de housesDegs[0] (el inicio).

        // Recorremos las cúspides (i representa la cúspide de la casa i+1)
        for (i = 0; i < numHouses; i++) {
            const currentCusp = housesDegs[i];

            // La cúspide de la casa siguiente es el límite superior.
            // Usamos el operador módulo para que el índice 11 apunte de vuelta al índice 0.
            const nextCusp = housesDegs[(i + 1) % numHouses];

            // Caso A: La casa no cruza el punto 0/360 (límite superior > límite inferior)
            if (currentCusp < nextCusp) {
                if (normalizedDeg >= currentCusp && normalizedDeg < nextCusp) {
                    // El índice i es el índice de la casa que comienza en currentCusp
                    return i;
                }
            }
            // Caso B: La casa cruza el punto 0/360 (e.g., de 330 a 30 grados).
            else {
                if (normalizedDeg >= currentCusp || normalizedDeg < nextCusp) {
                    // Está entre currentCusp (incluido) y 360 (o 0), O
                    // está entre 0 (o 360) y nextCusp (excluido).
                    return i;
                }
            }
        }

        // Si por algún motivo no se encuentra (lo cual es muy improbable si el array está bien),
        // devolvemos un valor de error.
        return -1;
    }
    function reloadHousesColors() {
        for(i=0;i<12;i++){
            let h=dha.children[i]
            h.colors=['red','red','red','red','red','red','red','red','red','red','red','red']
        }
    }
    function setCurrentHouseIndex(item){
        //log.lv('item.ih: '+item.ih)
        var i
        var existe
        var a
        if(!r.isExt){
            existe=r.aHousesActivated.indexOf(item.ih)>=0
            a=[]
            if(existe){
                for(i=0;i<r.aHousesActivated.length;i++){
                    if(r.aHousesActivated[i]!==item.ih){
                        a.push(r.aHousesActivated[i])
                    }
                }
            }else{
                a=r.aHousesActivated
                a.push(item.ih)
            }
            r.aHousesActivated=a
            r.currentHouse=item.ih
        }else{
            existe=r.aHousesActivatedExt.indexOf(item.ih)>=0
            a=[]
            if(existe){
                for(i=0;i<r.aHousesActivatedExt.length;i++){
                    if(r.aHousesActivatedExt[i]!==item.ih){
                        a.push(r.aHousesActivatedExt[i])
                    }
                }
            }else{
                a=r.aHousesActivatedExt
                a.push(item.ih)
            }
            r.aHousesActivatedExt=a
            r.currentHouseBack=item.ih
            //log.lv('r.aHousesActivatedExt: '+r.aHousesActivatedExt)
        }
    }
    function getPosOfHouse(ih){
        var item1=zm.xzm
        var item2=dha.children[ih]
        var absolutePosition = item2.mapToItem(item1, 0, 0);
        return {x: absolutePosition.x, y:absolutePosition.y}
    }
    function getItemOfHouse(ih){
        return dha.children[ih-1]
    }
    function clearHousesActivated(){
        r.aHousesActivated=[]
    }
    Timer{
        id: tZmToCenter
        running: false
        repeat: false
        interval: 500
        onTriggered: {
            zm.centerZoomAndPos()
        }
    }
    function selectAscDescFcMc(ih, selected){
        let item=getItemOfHouse(ih)
        //log.lv('item.ih: '+item.ih)
        zm.setHousesPointerShow(item.ih, selected)
        item.selected=selected
        setCurrentHouseIndex(item)
        var item1
        var item2
        if(selected){
            item1=zm.xzm
            item2=item
        }else{
            item1=zm.xzm
            item2=zm.oc
        }
        var absolutePosition = item2.mapToItem(item1, 0, 0);
        zm.panTo(absolutePosition.x, absolutePosition.y)
    }
}
