import QtQuick
import ZoolCompat 1.0
import QtQuick.Controls
import QtCore
import ZoolControlsTime 1.1
import ZoolTextInput 1.1
import "../../../../comps" as Comps
//import "../../comps" as Comps
//import "../../js/Funcs.js" as JS

import ZoolText 1.4
import ZoolButton 1.2
import comps.FocusSen 1.0

Rectangle {
    id: r
    width: xLatIzq.width
    height: zsm.getPanel('ZoolFileManager')?zsm.getPanel('ZoolFileManager').hp:0
    visible: false
    color: apps.backgroundColor
    border.width: 2
    border.color: apps.fontColor

    //property alias xCfgItem: colXConfig

    property bool loadingCoords: false

    property alias tiN: tiNombre.t
    property alias tiC: tiCiudad.t

    property real lat:-100.00
    property real lon:-100.00
    property int alt:0

    property real ulat:-100.00
    property real ulon:-100.00
    property real ualt:0

    property string uFileNameLoaded: ''

    property alias cbp: cbPreview
    property bool modoTurbo: false

    onVisibleChanged: {
        //if(visible)zoolVoicePlayer.stop()
        //if(visible)zoolVoicePlayer.speak('Sección para crear archivos.', true)
    }
    onLoadingCoordsChanged: {
        txtLoadingCoords.text='Buscando coordenadas de '+tiCiudad.t.text
    }
    MouseArea{
        anchors.fill: parent
        onDoubleClicked: colXConfig.visible=!xCtrlJsonsFolderTemp.visible
    }

    Settings{
        id: settings
        location: 'file://'+(u.getPath(4)+'/zoolv6_zoolFileMaker.cfg')
        property bool showModuleVersion: false
        property bool inputCoords: false
    }
    //    Text{
    //        text: 'ZoolFileMaker v1.0'
    //        font.pixelSize: app.fs*0.5
    //        color: apps.fontColor
    //        anchors.left: parent.left
    //        anchors.leftMargin: app.fs*0.1
    //        anchors.top: parent.top
    //        anchors.topMargin: app.fs*0.1
    //        opacity: settings.showModuleVersion?1.0:0.0
    //        MouseArea{
    //            anchors.fill: parent
    //            onClicked: settings.showModuleVersion=!settings.showModuleVersion
    //        }
    //    }
    //    ZoolButton{
    //        text:'\uf013'
    //        anchors.right: parent.right
    //        anchors.rightMargin: app.fs*0.25
    //        anchors.top: parent.top
    //        anchors.topMargin: app.fs*0.25
    //        z: col.z+1
    //        onClicked:{
    //            zsm.getPanel('ZoolFileManager').s.showConfig=!zsm.getPanel('ZoolFileManager').s.showConfig
    //        }
    //    }
    Flickable{
        id: flk
        width: r.width
        height: r.height
        contentWidth: r.width
        contentHeight: col.height+app.fs*3
        clip: true
        anchors.horizontalCenter: parent.horizontalCenter
        Column{
            id: col
            spacing: app.fs*0.75
            anchors.horizontalCenter: parent.horizontalCenter
            Item{width: 1; height: 1;}
            Item{
                id: xth1
                width: r.width
                height: th1.contentHeight//+app.fs*0.5
                ZoolText{
                    id: th1
                    text: 'Para ver la Ayuda presiona F1'
                    font.pixelSize: app.fs*0.35
                    t.wrapMode: Text.Normal
                    anchors.centerIn: parent
                }
            }
            //            Item{width: 1; height: app.fs; visible: colXConfig.visible}
            //            Column{
            //                id: colXConfig
            //                anchors.horizontalCenter: parent.horizontalCenter
            //            }
            Column{
                spacing: app.fs*0.1
                anchors.horizontalCenter: parent.horizontalCenter
                ZoolText{
                    text: '<b>Crear una nueva carta</b>'
                    font.pixelSize: app.fs*0.65
                    w: r.width
                    t.horizontalAlignment: Text.AlignHCenter
                    anchors.horizontalCenter: parent.horizontalCenter
                }
            }
            Item{width: 1; height: 1;}
            ZoolTextInput{
                id: tiNombre
                width: r.width-app.fs*0.5
                t.font.pixelSize: app.fs*0.65
                t.parent.width: r.width-app.fs*0.5
                anchors.horizontalCenter: parent.horizontalCenter
                KeyNavigation.tab: cbGenero//controlTimeFecha
                t.maximumLength: 30
                borderColor:apps.fontColor
                borderRadius: app.fs*0.25
                padding: app.fs*0.25
                t.horizontalAlignment: TextInput.AlignLeft
                onTextChanged: if(cbPreview.checked)loadTemp()
                onEnterPressed: {
                    cbGenero.forceActiveFocus()
                    //controlTimeFecha.forceActiveFocus()
                    //controlTimeFecha.cFocus=0
                }
                FocusSen{
                    width: parent.rx.width
                    height: parent.rx.height
                    radius: parent.rx.radius
                    border.width:2
                    anchors.centerIn: parent
                    visible: parent.t.focus
                }
                Text {
                    text: 'Nombre'
                    font.pixelSize: app.fs*0.5
                    color: 'white'
                    //anchors.horizontalCenter: parent.horizontalCenter
                    anchors.bottom: parent.top
                }
            }
            Row{
                spacing: app.fs*0.5
                anchors.horizontalCenter: parent.horizontalCenter
                ZoolText{
                    id: labelGenero
                    text: 'Género: '
                    w: app.fs*2.5
                    font.pixelSize: app.fs*0.5
                    anchors.verticalCenter: parent.verticalCenter
                }
                ZoolComboBox{
                    id: cbGenero
                    model: ['No Binario', 'Femenino', 'Masculino']
                    width: r.width-labelGenero.w-app.fs-parent.spacing
                    font.pixelSize: app.fs*0.5
                    anchors.verticalCenter: parent.verticalCenter
                    Rectangle{
                        width: parent.width+8
                        height: parent.height+8
                        color: 'transparent'
                        border.width: 4
                        anchors.centerIn: parent
                        visible: cbGenero.focus
                        SequentialAnimation on border.color{
                            running: parent.visible
                            loops: Animation.Infinite
                            ColorAnimation {
                                from: "red"
                                to: "yellow"
                                duration: 300
                            }
                            ColorAnimation {
                                from: "yellow"
                                to: "red"
                                duration: 300
                            }
                        }
                    }
                }
            }
            Row{
                spacing: app.fs*0.1
                anchors.horizontalCenter: parent.horizontalCenter
                ZoolControlsTime{
                    id: controlTimeFecha
                    gmt: 0
                    fs: r.width*0.07
                    //Runik: fecha propia, no enlazada a la fecha de la carta que se está viendo
                    Component.onCompleted: currentDate=new Date(currentDate?currentDate.getTime():Date.now())
                    restartCFocusFromZero: false
                    KeyNavigation.tab: tiCiudad.t
                    setAppTime: false
                    onCFocusChanged:{
                        if(cFocus===-1){
                            tiCiudad.t.forceActiveFocus()
                        }
                    }
                    //Vista previa: se espera a que se termine de cargar la fecha (Tab/Intro
                    //pasan por varias celdas) en vez de recalcular en cada celda.
                    onGmtChanged:{
                        if(cbPreview.checked)tPreview.restart()
                    }
                    onCurrentDateChanged: {
                        if(cbPreview.checked)tPreview.restart()
                        //log.l('PanelVN CurrenDate: '+currentDate.toString())
                        //log.visible=true
                        //log.x=xApp.width*0.2
                    }
                    Text {
                        text: 'Fecha'
                        font.pixelSize: app.fs*0.5
                        color: 'white'
                        anchors.bottom: parent.top
                    }
                }
            }
            Item{width: 1;height: app.fs*0.25}
            Row{
                spacing: 0
                anchors.horizontalCenter: parent.horizontalCenter
                ZoolTextInput{
                    id: tiCiudad
                    width: tiNombre.width-botSearchCoords.width//*2-parent.spacing
                    t.parent.width: r.width-botSearchCoords.width-app.fs//*0.5
                    anchors.verticalCenter: parent.verticalCenter
                    //anchors.horizontalCenter: parent.horizontalCenter
                    w: width
                    t.font.pixelSize: app.fs*0.65;
                    KeyNavigation.tab: cbInputCoords.checked?tiLat.t:tiAlt.t
                    t.maximumLength: 50
                    borderColor:apps.fontColor
                    borderRadius: app.fs*0.25
                    padding: app.fs*0.25
                    t.horizontalAlignment: TextInput.AlignLeft
                    onTextChanged: {
                        r.modoTurbo=false
                        if(text==='Ingresa un lugar aquí'){
                            selectAll()
                            return
                        }
                        settings.inputCoords=false
                        tSearch.restart()
                        t.color='white'
                    }
                    /*FocusSen{
                        width: parent.rx.width
                        height: parent.rx.height
                        radius: parent.rx.radius
                        border.width:2
                        anchors.centerIn: parent
                        visible: parent.t.focus
                    }*/
                    FocusSen{
                        width: parent.rx.width
                        height: parent.rx.height
                        radius: parent.rx.radius
                        border.width:2
                        //anchors.centerIn: parent
                        visible: parent.t.focus
                    }
                    Text {
                        text: 'Lugar, ciudad, provincia,\nregión y/o país de nacimiento'
                        font.pixelSize: app.fs*0.5
                        color: 'white'
                        anchors.bottom: parent.top
                    }
                }

                Comps.ButtonIcon{
                    id: botSearchCoords
                    text: '\uf002'
                    width: app.fs
                    height: width
                    //anchors.centerIn: parent
                    anchors.verticalCenter: parent.verticalCenter
                    onClicked: {
                        tSearch.stop()
                        searchGeoLoc(false)
                    }
                }
            }
            Column{
                id: colTiLonLat
                anchors.horizontalCenter: parent.horizontalCenter
                visible: cbInputCoords.checked

                Row{
                    spacing: app.fs
                    anchors.horizontalCenter: parent.horizontalCenter
                    ZoolTextInput{
                        id: tiLat
                        //width: r.width*0.5-app.fs*0.5
                        //width: r.width*0.15-app.fs*0.5
                        w: r.width*0.4-app.fs*0.5
                        t.font.pixelSize: app.fs*0.65
                        anchors.verticalCenter: parent.verticalCenter
                        KeyNavigation.tab: tiLon.t
                        t.maximumLength: 10
                        t.validator: RegularExpressionValidator {
                            regularExpression: /^(\+|\-)?0*(?:(?!999\.9\d*$)\d{0,3}(?:\.\d*)?|999\.0*)$/
                        }
                        t.onTextChanged:{
                            r.ulat=parseFloat(t.text)
                            r.lat=parseFloat(t.text)
                        }
                        borderColor:apps.fontColor
                        borderRadius: app.fs*0.25
                        padding: app.fs*0.25
                        t.horizontalAlignment: TextInput.AlignLeft
                        property bool valid: false
                        Timer{
                            running: r.visible && cbInputCoords.checked
                            repeat: true
                            interval: 100
                            onTriggered: {
                                parent.valid=parent.t.text===''?false:(parseFloat(parent.t.text)>=-180.00 && parseFloat(parent.t.text)<=180.00)
                                if(parent.valid){
                                    r.ulat=parseFloat(parent.t.text)
                                }else{
                                    r.ulat=-1
                                }
                            }
                        }
                        Rectangle{
                            width: parent.width+border.width*2
                            height: parent.height+border.width*2
                            anchors.centerIn: parent
                            color: 'transparent'
                            border.width: 4
                            border.color: 'red'
                            visible: parent.t.text===''?false:!parent.valid
                        }
                        onEnterPressed: {
                            //controlTimeFecha.forceActiveFocus()
                            //controlTimeFecha.cFocus=0
                        }
                        FocusSen{
                            width: parent.rx.width
                            height: parent.rx.height
                            radius: parent.rx.radius
                            border.width:2
                            anchors.centerIn: parent
                            visible: parent.t.focus
                        }
                        Text {
                            text: 'Latitud'
                            font.pixelSize: app.fs*0.5
                            color: 'white'
                            //anchors.horizontalCenter: parent.horizontalCenter
                            anchors.bottom: parent.top
                        }
                    }
                    ZoolTextInput{
                        id: tiLon
                        //width: r.width*0.15-app.fs*0.5
                        w: r.width*0.4-app.fs*0.5
                        t.font.pixelSize: app.fs*0.65
                        anchors.verticalCenter: parent.verticalCenter
                        KeyNavigation.tab: botCrear.visible&&botCrear.opacity===1.0?botCrear:botClear
                        t.maximumLength: 10
                        t.validator: RegularExpressionValidator {
                            regularExpression: /^(\+|\-)?0*(?:(?!999\.9\d*$)\d{0,3}(?:\.\d*)?|999\.0*)$/
                        }
                        t.onTextChanged:{
                            r.ulon=parseFloat(t.text)
                            r.lon=parseFloat(t.text)
                        }
                        borderColor:apps.fontColor
                        borderRadius: app.fs*0.25
                        padding: app.fs*0.25
                        t.horizontalAlignment: TextInput.AlignLeft
                        property bool valid: false
                        Timer{
                            running: r.visible && cbInputCoords.checked
                            repeat: true
                            interval: 100
                            onTriggered: {
                                parent.valid=parent.t.text===''?false:(parseFloat(parent.t.text)>=-180.00 && parseFloat(parent.t.text)<=180.00)
                                if(parent.valid){
                                    r.ulon=parseFloat(parent.t.text)
                                }else{
                                    r.ulon=-1
                                }
                            }
                        }
                        Rectangle{
                            width: parent.width+border.width*2
                            height: parent.height+border.width*2
                            anchors.centerIn: parent
                            color: 'transparent'
                            border.width: 4
                            border.color: 'red'
                            visible: parent.t.text===''?false:!parent.valid
                        }
                        //onPressed: {
                        onEnterPressed: {
                            //controlTimeFecha.forceActiveFocus()
                            //controlTimeFecha.cFocus=0
                        }
                        FocusSen{
                            width: parent.rx.width
                            height: parent.rx.height
                            radius: parent.rx.radius
                            border.width:2
                            anchors.centerIn: parent
                            visible: parent.t.focus
                        }
                        Text {
                            text: 'Longitud'
                            font.pixelSize: app.fs*0.5
                            color: 'white'
                            //anchors.horizontalCenter: parent.horizontalCenter
                            anchors.bottom: parent.top
                        }
                    }
                }
                Item{width: 1; height: app.fs*0.5;visible: cbInputCoords.checked}
                Text{
                    text: tiLat.t.text===''&&tiLon.t.text===''?'Escribir las coordenadas geográficas.':
                                                                (
                                                                    tiLat.valid && tiLon.valid?
                                                                        'Estas coordenadas son válidas.':
                                                                        'Las coordenadas no son correctas'
                                                                    )
                    font.pixelSize: app.fs*0.5
                    color: apps.fontColor
                    anchors.horizontalCenter: parent.horizontalCenter
                    visible: cbInputCoords.checked
                }
            }
            Column{
                id: colLatLon
                anchors.horizontalCenter: parent.horizontalCenter
                visible: r.lat===r.ulat&&r.lon===r.ulon
                //height: !visible?0:app.fs*3
                Text{
                    text: 'Lat:'+r.lat
                    font.pixelSize: app.fs*0.5
                    color: 'white'
                    opacity: r.lat!==-100.00?1.0:0.0
                }
                Text{
                    text: 'Lon:'+r.lon
                    font.pixelSize: app.fs*0.5
                    color: 'white'
                    opacity: r.lon!==-100.00?1.0:0.0
                }
            }
            Column{
                visible: !colLatLon.visible
                //height: !visible?0:app.fs*3
                anchors.horizontalCenter: parent.horizontalCenter
                Text{
                    text: 'Error: Corregir el nombre de ubicación'
                    font.pixelSize: app.fs*0.25
                    color: 'white'
                    visible: r.ulat===-1&&r.ulon===-1
                }
                Text{
                    text: 'Lat:'+r.ulat
                    font.pixelSize: app.fs*0.5
                    color: 'white'
                    opacity: r.ulat!==-100.00?1.0:0.0
                }
                Text{
                    text: 'Lon:'+r.ulon
                    font.pixelSize: app.fs*0.5
                    color: 'white'
                    opacity: r.ulon!==-100.00?1.0:0.0
                }
            }
            Row{
                spacing: app.fs*0.5
                anchors.horizontalCenter: parent.horizontalCenter
                Item{
                    id: xAlt
                    width: app.fs*3
                    height: app.fs*3
                    anchors.verticalCenter: parent.verticalCenter
                    //anchors.horizontalCenter: parent.horizontalCenter
                    ZoolTextInput{
                        id: tiAlt
                        text: r.ualt
                        w: parent.width
                        //width: app.fs*3
                        t.font.pixelSize: app.fs*0.65
                        anchors.centerIn: parent
                        //anchors.horizontalCenter: parent.horizontalCenter
                        KeyNavigation.tab: botCrear.visible&&botCrear.opacity===1.0?botCrear:botClear

                        t.maximumLength: 4
                        borderColor:apps.fontColor
                        borderRadius: app.fs*0.25
                        padding: app.fs*0.25
                        t.horizontalAlignment: TextInput.AlignLeft
                        property int uNum: 0
                        onTextChanged:{
                            let t=text
                            t = t.replace(/[^\d]/g, '');
                            let num = parseInt(t);
                            if (isNaN(num) || num < 0 || num > 20000) {
                                r.ualt=0
                                r.alt=0
                            } else {
                                r.ualt=num
                                r.alt=num
                            }
                            t=''+num
                            if(t.indexOf('0')===0 && t.length>1){
                                t = t.substring(1, text.length-1)
                            }
                            text=isNaN(t)?'0':t
                            tiAlt.uNum=num
                        }
                        onEnterPressed: {
                            //controlTimeFecha.forceActiveFocus()
                            //controlTimeFecha.cFocus=0
                        }
                        FocusSen{
                            width: parent.rx.width
                            height: parent.rx.height
                            radius: parent.rx.radius
                            border.width:2
                            anchors.centerIn: parent
                            visible: parent.t.focus
                        }
                        Text {
                            text: 'Altura'
                            font.pixelSize: app.fs*0.5
                            color: 'white'
                            //anchors.horizontalCenter: parent.horizontalCenter
                            anchors.bottom: parent.top
                        }
                    }
                }
                Row{
                    spacing: app.fs*0.5
                    //anchors.horizontalCenter: parent.horizontalCenter
                    anchors.verticalCenter: parent.verticalCenter
                    Text{
                        text: 'Ingresar\ncoordenadas\nmanualmente'
                        font.pixelSize: app.fs*0.5
                        color: apps.fontColor
                        anchors.verticalCenter: parent.verticalCenter
                    }
                    CheckBox{
                        id: cbInputCoords
                        checked: settings.inputCoords
                        anchors.verticalCenter: parent.verticalCenter
                        onCheckedChanged: settings.inputCoords=checked
                        FocusSen{
                            width: parent.width+4
                            height: parent.height+4
                            border.width:2
                            anchors.centerIn: parent
                            visible: parent.focus
                        }
                    }
                }
            }
            Column{
                id: colInforme
                anchors.horizontalCenter: parent.horizontalCenter
                Text{
                    text: 'Informe'
                    font.pixelSize: app.fs*0.5
                    color: apps.fontColor
                    anchors.horizontalCenter: parent.horizontalCenter
                }
                Rectangle{
                    id: xInforme
                    width: r.width-app.fs*0.5
                    height: app.fs*6
                    color: apps.backgroundColor
                    border.width: 1
                    border.color: apps.fontColor
                    radius: app.fs*0.1
                    clip: true
                    FocusSen{
                        width: parent.width
                        height: parent.height
                        border.width:2
                        anchors.centerIn: parent
                        visible: taInforme.focus
                    }
                    Flickable{
                        contentWidth: xInforme.width
                        contentHeight: taInforme.contentHeight+app.fs
                        anchors.fill: parent
                        ScrollBar.vertical: ScrollBar{}
                        TextArea{
                            id: taInforme
                            width: xInforme.width-app.fs*0.5
                            height: parent.parent.height
                            font.pixelSize: app.fs*0.5
                            color: apps.fontColor
                            wrapMode: TextArea.WordWrap
                            Keys.onTabPressed: {
                                botCrear.forceActiveFocus()
                            }
                        }
                    }
                }
            }
            Row{
                spacing: app.fs*0.5
                anchors.horizontalCenter: parent.horizontalCenter
                ZoolText{
                    fs: app.fs*0.5
                    text: 'Vista Previa'
                    w:t.contentWidth
                    t.wrapMode: Text.Normal
                    anchors.verticalCenter: parent.verticalCenter
                }
                CheckBox{
                    id: cbPreview
                    width: app.fs
                    checked: zm.previewEnabled
                    anchors.verticalCenter: parent.verticalCenter
                    onCheckedChanged: {
                        if(checked && tiCiudad.t.text===''){
                            tiCiudad.t.text='United Kingdom'
                            searchGeoLoc(false)
                        }
                        zm.previewEnabled=checked
                    }
                }
            }
            Row{
                anchors.horizontalCenter: parent.horizontalCenter
                spacing: app.fs*0.25
                visible: false
                ZoolText{
                    text: 'Compartir con la\ncomunidad Zool'
                    fs: app.fs*0.5
                    tf:Text.Normal
                    w: r.width-cbShared.width-app.fs
                    anchors.verticalCenter: parent.verticalCenter
                }
                CheckBox{
                    id: cbShared
                    checked: false
                    anchors.verticalCenter: parent.verticalCenter
                }
            }
            Row{
                anchors.horizontalCenter: parent.horizontalCenter
                spacing: app.fs*0.25
                Button{
                    id: botClear
                    text: 'Limpiar'
                    font.pixelSize: app.fs*0.5
                    opacity:  r.lat!==-100.00||r.lon!==-100.00||tiNombre.text!==''||tiCiudad.text!==''?1.0:0.0
                    enabled: opacity===1.0
                    onClicked: {
                        clear()
                    }
                    Keys.onReturnPressed: clear()
                    Keys.onEnterPressed: clear()
                }
                Button{
                    id: botCrear
                    text: 'Crear'
                    font.pixelSize: app.fs*0.5
                    KeyNavigation.tab: tiNombre.t
                    visible: r.ulat!==-1&&r.ulon!==-1&&tiNombre.text!==''&&tiCiudad.text!==''
                    onFocusChanged: {
                    }
                    onClicked: {
                        forceActiveFocus()
                        r.crearOModificar()
                    }
                    //INTRO sobre el botón ejecuta Crear o Modificar
                    Keys.onReturnPressed: r.crearOModificar()
                    Keys.onEnterPressed: r.crearOModificar()
                    //
                    Timer{
                        running: r.visible
                        repeat: true
                        interval: 3000
                        onTriggered: {
                            let p=zfdm.getJsonAbs().params
                            let cNom=p.n.replace(/_/g, ' ')
                            let nom=tiNombre.t.text.replace(/_/g, ' ')
                            //log.lv('p.n: '+p.n)
                            //log.lv('nom: '+nom)
                            if(cNom===nom){
                                botCrear.text='Modificar'
                            }else{
                                botCrear.text='Crear'
                            }
                        }
                    }

                    //                    Timer{
                    //                        running: false//r.visible
                    //                        repeat: true
                    //                        interval: 1000
                    //                        onTriggered: {
                    //                            let nom=tiNombre.t.text.replace(/ /g, '_')
                    //                            let fileName=apps.workSpace+'/'+nom+'.json'
                    //                            if(u.fileExist(fileName)){
                    //                                r.uFileNameLoaded=tiNombre.text
                    //                                let jsonFileData=u.getFile(fileName)
                    //                                let j=JSON.parse(jsonFileData)
                    //                                let dia=''+j.params.d
                    //                                if(parseInt(dia)<=9){
                    //                                    dia='0'+dia
                    //                                }
                    //                                let mes=''+j.params.m
                    //                                if(parseInt(mes)<=9){
                    //                                    mes='0'+mes
                    //                                }
                    //                                let hora=''+j.params.h
                    //                                if(parseInt(hora)<=9){
                    //                                    hora='0'+hora
                    //                                }
                    //                                let minuto=''+j.params.min
                    //                                if(parseInt(minuto)<=9){
                    //                                    minuto='0'+minuto
                    //                                }
                    //                                let nt=new Date(parseInt(j.params.a), parseInt(mes - 1), parseInt(dia), parseInt(hora), parseInt(minuto))
                    //                                controlTimeFecha.currentDate=nt
                    //                                controlTimeFecha.gmt=j.params.gmt
                    //                                if(tiCiudad.text.replace(/ /g, '')===''){
                    //                                    tiCiudad.text=j.params.c
                    //                                }
                    //                                r.lat=j.params.lat
                    //                                r.lon=j.params.lon
                    //                                r.ulat=j.params.lat
                    //                                r.ulon=j.params.lon
                    //                                let vd=parseInt(tiFecha1.t.text)
                    //                                let vm=parseInt(tiFecha2.t.text)
                    //                                let vh=parseInt(tiHora1.t.text)
                    //                                let vmin=parseInt(tiHora2.t.text)
                    //                                let vgmt=controlTimeFecha.gmt//tiGMT.t.text
                    //                                let vCiudad=tiCiudad.t.text.replace(/_/g, ' ')
                    //                                if(j.params.d!==vd||j.params.m!==vm||j.params.a!==va||j.params.h!==vh||j.params.min!==vmin||r.lat!==r.ulat||r.lon!==r.ulon){
                    //                                    botCrear.text='Modificar'
                    //                                }else{
                    //                                    botCrear.text='[Crear]'
                    //                                }
                    //                            }else{
                    //                                botCrear.text='Crear'
                    //                            }
                    //                        }
                    //                    }

                    FocusSen{
                        width: parent.width+4
                        height: parent.height+4
                        border.width:2
                        anchors.centerIn: parent
                        visible: parent.focus
                    }
                }
            }
        }
    }
    Rectangle{
        id: rLoading
        color: apps.backgroundColor
        anchors.fill: parent
        visible: r.loadingCoords
        MouseArea{
            anchors.fill: parent
            onClicked: r.loadingCoords=false
        }
        Column{
            spacing: app.fs*0.5
            anchors.centerIn: parent
            Text{
                id: txtLoadingCoords
                color: apps.fontColor
                font.pixelSize: app.fs*0.5
                width: r.width-app.fs*2
                wrapMode: Text.WordWrap
            }
            Button{
                text: 'Cancelar'
                font.pixelSize: app.fs*0.5
                anchors.horizontalCenter: parent.horizontalCenter
                onClicked: {
                    r.loadingCoords=false
                }
            }
        }
    }
    Rectangle{
        id: rLoadingError
        color: apps.backgroundColor
        anchors.fill: parent
        visible: r.loadingCoords
        MouseArea{
            anchors.fill: parent
            onClicked: r.loadingCoords=false
        }
        Column{
            spacing: app.fs*0.5
            anchors.centerIn: parent
            Text{
                text: 'Ha ocurrido un problema para encontrar las coordenadas de ['+tiCiudad.t.text+'].<br><br>Esto se debe posiblemente a que el nombre del lugar está mal escrito o una falla en la conexión a internet.<br>'
                color: apps.fontColor
                font.pixelSize: app.fs*0.5
                width: r.width-app.fs*2
                wrapMode: Text.WordWrap
                textFormat: Text.RichText
                horizontalAlignment: Text.AlignHCenter
            }
            Text{
                text: 'En este formulario tienes la opción de cargar las coordenadas geográifcas de modo manual. <br><br>¿Quieres cargar las coordenadas geográficas manualmente?'
                color: apps.fontColor
                font.pixelSize: app.fs*0.5
                width: r.width-app.fs*2
                wrapMode: Text.WordWrap
                textFormat: Text.RichText
                horizontalAlignment: Text.AlignHCenter
            }
            Button{
                text: 'Cargar Manualmente'
                font.pixelSize: app.fs*0.5
                anchors.horizontalCenter: parent.horizontalCenter
                onClicked: {
                    rLoadingError.visible=false
                    cbInputCoords.checked=true
                    loadingCoords=false
                }
            }
            Button{
                text: 'Entendido'
                font.pixelSize: app.fs*0.5
                anchors.horizontalCenter: parent.horizontalCenter
                onClicked: {
                    rLoadingError.visible=false
                    loadingCoords=false
                }
            }
        }
    }
    Item{
        id: xuqp
    }
    //-->Scroll según el foco
    //Nombre, género, fecha y hora: el formulario arriba del todo (contentY=0).
    //Lugar, coordenadas, altura, informe y botones: ese campo queda arriba de la vista.
    //El movimiento es animado (elástico, lento y suave).
    NumberAnimation{
        id: animScroll
        target: flk
        property: 'contentY'
        duration: 1200
        easing.type: Easing.OutElastic
        easing.amplitude: 1.0
        easing.period: 0.9
    }
    function scrollA(y){
        let max=Math.max(0, flk.contentHeight-flk.height)
        y=Math.max(0, Math.min(max, y))
        if(Math.abs(flk.contentY-y)<2)return
        animScroll.stop()
        animScroll.from=flk.contentY
        animScroll.to=y
        animScroll.start()
    }
    function esDentroDe(it, cont){
        while(it){
            if(it===cont)return true
            it=it.parent
        }
        return false
    }
    function ajustarScroll(){
        Qt.callLater(r.ajustarScrollAhora)
    }
    function ajustarScrollAhora(){
        if(!r.visible)return
        let w=r.ventanaFM
        let it=w?w.activeFocusItem:null
        if(!it || !esDentroDe(it, col))return
        if(esDentroDe(it, tiNombre) || esDentroDe(it, cbGenero) || esDentroDe(it, controlTimeFecha)){
            scrollA(0)
            return
        }
        //Altura e Informe: se muestra desde el campo Lugar (con su título) en la parte superior
        if(esDentroDe(it, tiAlt) || esDentroDe(it, xInforme)){
            let pl=tiCiudad.mapToItem(col, 0, 0)
            scrollA(pl.y-app.fs*1.2)
            return
        }
        //El campo (con su título, que está arriba) queda en la parte superior
        let p=it.mapToItem(col, 0, 0)
        scrollA(p.y-app.fs*1.2)
    }
    property var ventanaFM: Window.window
    Connections{
        target: r.ventanaFM
        ignoreUnknownSignals: true
        function onActiveFocusItemChanged(){ r.ajustarScroll() }
    }
    //<--Scroll según el foco
    Timer{
        id: tPreview
        interval: 1200
        onTriggered: if(cbPreview.checked)loadTemp()
    }
    //Lugar cuyas coordenadas ya se buscaron: si no cambió, no se vuelve a buscar
    //(la búsqueda muestra un panel que tapa todo el módulo y lo hacía parpadear).
    property string uLugarBuscado: ''
    Timer{
        id: tSearch
        running: false
        repeat: false
        interval: 10000
        onTriggered: searchGeoLoc(false)
    }
    //    Timer{
    //        id: tLoadTemp
    //        running: false
    //        repeat: false
    //        interval: 2000
    //        onTriggered: {

    //        }
    //    }


    function searchGeoLoc(crear){
        r.loadingCoords=true
        const lugarABuscar = tiCiudad.t.text
        obtenerCoordenadas(lugarABuscar)
    }


    function setNewJsonFileData(){
        let p=zfdm.getJsonAbs().params
        let vtipo='vn' //Esto luego lo programaré para EVENTOS tipo='even'

        let d = new Date(Date.now())
        let ms=d.getTime()
        let nom=tiNombre.t.text.replace(/ /g, '_')

        let vd=controlTimeFecha.dia
        let vm=controlTimeFecha.mes
        let va=controlTimeFecha.anio
        let vh=controlTimeFecha.hora
        let vmin=controlTimeFecha.minuto

        let vgmt=controlTimeFecha.gmt//tiGMT.t.text
        let vlon=r.lon
        let vlat=r.lat
        let valt=r.alt
        let vCiudad=tiCiudad.t.text.replace(/_/g, ' ')

        let vhsys=apps.currentHsys

        let extId='id'
        extId+='_'+vd
        extId+='_'+vm
        extId+='_'+va
        extId+='_'+vh
        extId+='_'+vmin
        extId+='_'+vgmt
        extId+='_'+vlat
        extId+='_'+vlon
        extId+='_'+valt
        extId+='_'+vtipo
        extId+='_'+vhsys

        let json={}
        json.params={}
        json.params.t=vtipo
        json.params.ms=ms
        json.params.n=nom
        json.params.g='n'
        if(cbGenero.currentIndex===1)json.params.g='f'
        if(cbGenero.currentIndex===2)json.params.g='m'
        json.params.f=false
        if(botCrear.text==='Modificar'){
            json.params.f=p.f
        }
        json.params.data=taInforme.text

        if(cbPreview.checked){
            if(nom==='')nom='Sin Nombre'
            json.params.n='Vista Previa - '+nom
        }
        json.params.d=vd
        json.params.m=vm
        json.params.a=va
        json.params.h=vh
        json.params.min=vmin
        json.params.gmt=vgmt
        json.params.lat=vlat
        json.params.lon=vlon
        json.params.alt=valt
        json.params.c=vCiudad
        json.params.hsys=vhsys
        if(apps.enableShareInServer && cbShared.checked){
            json.params.shared=true
        }else{
            json.params.shared=false
        }
        json.params.extId=extId

        let currentExts=zfdm.getJsonAbs().exts
        if(currentExts){
            json.exts=currentExts
        }else{
            json.exts=[]
        }

        //let json=JSON.parse(j)
        let asTemp=true
        if(!cbPreview.checked || botCrear.text==='Modificar'){
            asTemp=false
        }
        zfdm.setJsonAbsParams(json, false)
        if(zfdm.mkFileAndLoad(json, asTemp)){
            if(apps.dev)log.lv('Archivo creado: '+json.params.n)
        }else{
            if(apps.dev)log.lv('Archivo NO creado: '+json.params.n)
        }
    }
    function setNewJsonFileDataFromArgs(vtipo, nom, vd, vm, va, vh, vmin, vgmt, vlat, vlon, valt, vCiudad, vhsys, gen, vdata, vpreview){
        let d = new Date(Date.now())
        let ms=d.getTime()

        let json={}
        json.params={}
        json.params.t=vtipo
        json.params.ms=ms
        json.params.n=nom
        json.params.g='n'
        if(gen==='f' || gen==='m'){
            json.params.g=gen
        }
        json.params.f=false
        json.params.data=vdata

        if(vpreview){
            if(nom==='')nom='Sin Nombre'
            json.params.n='Vista Previa - '+nom
        }
        json.params.d=vd
        json.params.m=vm
        json.params.a=va
        json.params.h=vh
        json.params.min=vmin
        json.params.gmt=vgmt
        json.params.lat=vlat
        json.params.lon=vlon
        json.params.alt=valt
        json.params.c=vCiudad
        json.params.hsys=vhsys
        if(apps.enableShareInServer && cbShared.checked){
            json.params.shared=true
        }else{
            json.params.shared=false
        }
        //json.params.extId=extId

        let currentExts=zfdm.getJsonAbs().exts
        if(currentExts){
            json.exts=currentExts
        }else{
            json.exts=[]
        }
        //let json=JSON.parse(j)
        let asTemp=true
        if(!cbPreview.checked || botCrear.text==='Modificar'){
            asTemp=false
        }
        zfdm.setJsonAbsParams(json, false)
        if(zfdm.mkFileAndLoad(json, asTemp)){
            if(apps.dev)log.lv('Archivo creado: '+json.params.n)
        }else{
            if(apps.dev)log.lv('Archivo NO creado: '+json.params.n)
        }
    }
    function enter(){
        if(botCrear.focus&&tiNombre.text!==''&&tiFecha1.text!==''&&tiFecha2.text!==''&&tiFecha3.text!==''&&tiHora1.text!==''&&tiHora2.text!==''&&tiGMT.text!==''&&tiCiudad.text!==''){
            searchGeoLoc(true)
        }
    }
    function clear(){
        r.ulat=-100
        r.ulon=-100
        r.ualt=0
        r.lat=-100
        r.lon=-100
        r.alt=0
        tiNombre.t.text=''
        tiCiudad.t.text=''
        tiAlt.t.text='0'
        cbShared.checked=false
        cbPreview.checked=false
        controlTimeFecha.gmt=0
        controlTimeFecha.cancelEdit()
        //Se cambia currentDate (no solo anio/mes/...) para que la fecha quede sincronizada
        controlTimeFecha.currentDate=new Date(Date.now())

        tiNombre.t.forceActiveFocus()

    }
    //-->Crear / Modificar (botón, clic o INTRO)
    //Se crea el archivo real (no la vista previa temporal). Si faltan las coordenadas del
    //lugar, primero se buscan y se crea al encontrarlas.
    property bool crearPendiente: false
    property bool previewAntesDeCrear: false
    function crearOModificar(){
        if(tiNombre.t.text===''){
            zpn.logTemp('Falta el nombre.', 5000)
            tiNombre.t.forceActiveFocus()
            r.ajustarScroll()
            return
        }
        if(tiCiudad.t.text===''){
            zpn.logTemp('Falta el lugar de nacimiento.', 5000)
            tiCiudad.t.forceActiveFocus()
            return
        }
        controlTimeFecha.setEditData()
        r.previewAntesDeCrear=cbPreview.checked
        tPreview.stop()
        cbPreview.checked=false
        if(cbInputCoords.checked){
            r.lat=parseFloat(tiLat.t.text)
            r.lon=parseFloat(tiLon.t.text)
            r.ulat=r.lat
            r.ulon=r.lon
            hacerCrear()
            return
        }
        let faltan=(r.lat===-100.00 || r.lon===-100.00 || tiCiudad.t.text!==r.uLugarBuscado)
        if(faltan){
            r.crearPendiente=true
            searchGeoLoc(true)
            return
        }
        hacerCrear()
    }
    function hacerCrear(){
        r.crearPendiente=false
        let modificar=botCrear.text==='Modificar'
        setNewJsonFileData()
        zpn.logTemp((modificar?'Carta modificada: ':'Carta creada: ')+tiNombre.t.text, 5000)
        if(r.previewAntesDeCrear)cbPreview.checked=true
    }
    //<--Crear / Modificar
    function mk(){
        tiNombre.t.focus=false
        cbGenero.focus=false
        tiCiudad.t.focus=false
        tiLat.t.focus=false
        tiLon.t.focus=false
        tiAlt.t.focus=false
        cbPreview.checked=false
        botCrear.focus=false
        botClear.focus=false
        if(!cbInputCoords.checked && !r.modoTurbo){
            //log.lv('1 Creando....')
            searchGeoLoc(true)
        }else{
            //log.lv('2 Creando....')
            r.lat=parseFloat(tiLat.t.text)
            r.lon=parseFloat(tiLon.t.text)
            r.ulat=r.lat
            r.ulon=r.lon

            setNewJsonFileData()
        }
    }
    //-->Teclado
    function toEnter(){
        if(tiNombre.t.text===''){
            controlTimeFecha.cFocus=-1
            tiNombre.t.forceActiveFocus()
            r.ajustarScroll()
        }else if(tiNombre.t.activeFocus){
            controlTimeFecha.cFocus=-1
            cbGenero.forceActiveFocus()
        }else if(cbGenero.activeFocus){
            cbGenero.focus=false
            controlTimeFecha.cFocus=0
        }else if(controlTimeFecha.cFocus<5 && controlTimeFecha.cFocus!==-1){
            cbGenero.focus=false
            if(controlTimeFecha.cFocus>=0)controlTimeFecha.setEditData()
            controlTimeFecha.cFocus++
            //zpn.log('controlTimeFecha.cFocus: '+controlTimeFecha.cFocus)
        }else if(controlTimeFecha.cFocus===5){
            if(controlTimeFecha.cFocus===5)controlTimeFecha.setEditData()
            cbGenero.focus=false
            controlTimeFecha.cFocus=-1
            controlTimeFecha.setEditData()
            tiCiudad.t.forceActiveFocus()
        }else if(tiCiudad.t.activeFocus){
            cbGenero.focus=false
            controlTimeFecha.cFocus=-1
            tiCiudad.t.focus=false
            if(tiNombre.t.text===''){
                zpn.logTemp('Aún no se ha complatado el campo para el nombre.', 10000)
                tiNombre.t.forceActiveFocus()
                r.ajustarScroll()
                return

            }
            if(tiCiudad.t.text===''){
                controlTimeFecha.cFocus=-1
                tiCiudad.t.text='Ingresa un lugar aquí'
                return
            }else{
                tiCiudad.t.focus=false
            }
            if(cbInputCoords.checked && !tiAlt.t.activeFocus){
                tiCiudad.t.focus=false
                if(tiLat.t.activeFocus){
                    tiLon.t.forceActiveFocus()
                }else if(tiLon.t.activeFocus){
                    tiAlt.t.forceActiveFocus()
                    return
                }else if(tiAlt.t.activeFocus){
                    cbInputCoords.forceActiveFocus()
                    return
                }else{
                    tiLat.t.forceActiveFocus()
                }
                r.ajustarScroll()
            }else{
                tiCiudad.t.focus=false
                if(tiAlt.t.activeFocus){
                    tiAlt.t.focus=false
                    cbInputCoords.forceActiveFocus()
                }else{
                    cbInputCoords.focus=false
                    tiAlt.t.forceActiveFocus()
                }
                r.ajustarScroll()
                return
            }
            if(cbInputCoords.activeFocus){
                cbInputCoords.focus=false
                botCrear.forceActiveFocus()
            }
        }else{
            //log.lv('Entrando a tiNombre...')
            if(tiAlt.t.activeFocus){
                tiAlt.t.focus=false
                cbInputCoords.forceActiveFocus()
            }else if(cbInputCoords.activeFocus){
                cbInputCoords.focus=false
                taInforme.forceActiveFocus()
            }else if(taInforme.activeFocus){
                cbInputCoords.focus=false
                botCrear.forceActiveFocus()
            }else if(botCrear.activeFocus){
                r.crearOModificar()
            }else{
                cbInputCoords.focus=false
                tiNombre.t.forceActiveFocus()
                r.ajustarScroll()
            }
        }
        /*if(tiNombre.t.text===''){
            tiNombre.t.forceActiveFocus()
        }else if(cbGenero.currentText==='No Binario'){
            cbGenero.forceActiveFocus()
        }else if(cbGenero.activeFocus){
            controlTimeFecha.cFocus=0
        }else if(controlTimeFecha.cFocus<5 && controlTimeFecha.cFocus!==-1){
            controlTimeFecha.setEditData()
            controlTimeFecha.cFocus++
        }else if(controlTimeFecha.cFocus>=4){
            tiCiudad.t.forceActiveFocus()
        }else if(tiCiudad.t.text===''){
            controlTimeFecha.setEditData()
            controlTimeFecha.cFocus=-1
            tiCiudad.t.forceActiveFocus()
        }else if(tiCiudad.t.activeFocus){
            //tiNombre.t.forceActiveFocus()
            botCrear.forceActiveFocus()
        }else if(botCrear.activeFocus){
            mk()
        }else if(tiNombre.t.activeFocus){
            cbGenero.forceActiveFocus()
        }else{
            tiNombre.t.forceActiveFocus()
            r.ajustarScroll()
        }*/
    }
    function toRight(){
        if(controlTimeFecha.isFocus()){
            controlTimeFecha.toRight()
        }
    }
    function toLeft(){
        if(controlTimeFecha.isFocus()){
            controlTimeFecha.toLeft()
        }
    }
    function toUp(){
        if(controlTimeFecha.isFocus()){
            controlTimeFecha.toUp()
            return
        }
        if(cbGenero.activeFocus){
            if(cbGenero.currentIndex>0){
                cbGenero.currentIndex--
            }else{
                cbGenero.currentIndex=cbGenero.model.length-1
            }
        }
    }
    function toDown(){
        if(controlTimeFecha.isFocus()){
            controlTimeFecha.toDown()
            return
        }
        if(cbGenero.activeFocus){
            if(cbGenero.currentIndex<cbGenero.model.length-1){
                cbGenero.currentIndex++
            }else{
                cbGenero.currentIndex=0
            }
        }
    }
    function toTab(){
        //log.lv('controlTimeFecha.cFocus: '+controlTimeFecha.cFocus)
        if(tiNombre.t.text===''){
            controlTimeFecha.cFocus=-1
            tiNombre.t.forceActiveFocus()
            r.ajustarScroll()
        }else if(tiNombre.t.activeFocus){
            controlTimeFecha.cFocus=-1
            cbGenero.forceActiveFocus()
        }else if(cbGenero.activeFocus){
            cbGenero.focus=false
            controlTimeFecha.cFocus=0
        }else if(controlTimeFecha.cFocus<5 && controlTimeFecha.cFocus!==-1){
            cbGenero.focus=false
            controlTimeFecha.setEditData()
            controlTimeFecha.cFocus++
        }else if(controlTimeFecha.cFocus===5){
            cbGenero.focus=false
            controlTimeFecha.cFocus=-1
            controlTimeFecha.setEditData()
            tiCiudad.t.forceActiveFocus()
        }else if(tiCiudad.t.activeFocus){
            cbGenero.focus=false
            controlTimeFecha.cFocus=-1
            tiCiudad.t.focus=false
            if(tiNombre.t.text===''){
                zpn.logTemp('Aún no se ha complatado el campo para el nombre.', 10000)
                tiNombre.t.forceActiveFocus()
                r.ajustarScroll()
                return

            }
            if(tiCiudad.t.text===''){
                controlTimeFecha.cFocus=-1
                tiCiudad.t.text='Ingresa un lugar aquí'
                return
            }else{
                tiCiudad.t.focus=false
            }
            if(cbInputCoords.checked && !tiAlt.t.activeFocus){
                tiCiudad.t.focus=false
                if(tiLat.t.activeFocus){
                    tiLon.t.forceActiveFocus()
                }else if(tiLon.t.activeFocus){
                    tiAlt.t.forceActiveFocus()
                    return
                }else if(tiAlt.t.activeFocus){
                    cbInputCoords.forceActiveFocus()
                    return
                }else{
                    tiLat.t.forceActiveFocus()
                }
                r.ajustarScroll()
            }else{
                tiCiudad.t.focus=false
                if(tiAlt.t.activeFocus){
                    tiAlt.t.focus=false
                    cbInputCoords.forceActiveFocus()
                }else{
                    cbInputCoords.focus=false
                    tiAlt.t.forceActiveFocus()
                }
                r.ajustarScroll()
                return
            }
            if(cbInputCoords.activeFocus){
                cbInputCoords.focus=false
                botCrear.forceActiveFocus()
            }
        }else{
            //log.lv('Entrando a tiNombre...')
            if(tiAlt.t.activeFocus){
                //Tab en Altura pasa al Informe
                tiAlt.t.focus=false
                taInforme.forceActiveFocus()
            }else if(cbInputCoords.activeFocus){
                cbInputCoords.focus=false
                taInforme.forceActiveFocus()
            }else if(taInforme.activeFocus){
                cbInputCoords.focus=false
                botCrear.forceActiveFocus()
            }else{
                cbInputCoords.focus=false
                tiNombre.t.forceActiveFocus()
                r.ajustarScroll()
            }
        }
    }
    function toEscape(){
        tiNombre.t.focus=false
        cbGenero.focus=false
        controlTimeFecha.cancelEdit()
        controlTimeFecha.focus=false
        tiCiudad.t.focus=false
        tiLat.t.focus=false
        tiLon.t.focus=false
        tiAlt.t.focus=false
        botClear.focus=false
        botCrear.focus=false
        cbInputCoords.checked=false
        cbInputCoords.focus=false

    }
    function isFocus(){
        if(controlTimeFecha.isFocus())return true
        return false
    }
    function toHelp(){
        let itemHelpExist=zsm.cleanOneDinamicItems("ItemHelp_"+app.j.qmltypeof(r))
        if(!itemHelpExist){
            let text='<h2>Ayuda para Crear Mapa o Carta</h2><br><br><b>Presionar TAB: </b>Para saltar de un campo de introducción de datos a otro.<br><br><b>Presionar CTRL+ENTER: </b>Se graba o define el dato y se salta hacia el otro campo de introducción de datos.<br><br><b>En la fecha: </b>escribir el número y presionar ENTER o TAB para pasar a la celda siguiente. Con ARRIBA/ABAJO se suma o resta 1. ESC descarta lo escrito.<br><br><b>CTRL y + / CTRL y -: </b>Agrandar o achicar las letras de toda la aplicación.<br><br><b>Presionar F1: </b>Para ver u ocultar esta ayuda.'

            let c='import comps.ItemHelp 1.0\n'
            c+='ItemHelp{\n'
            c+='    text:"'+text+'"\n'
            c+='    ctx: "'+zsm.cPanelName+'"\n'
            c+='    objectName: "ItemHelp_'+app.j.qmltypeof(r)+'"\n'
            c+='}\n'
            let comp=Qt.createQmlObject(c, zsm, 'itemhelpcode')
        }
    }
    //<--Teclado

    function setInitFocus(){
        tiNombre.t.selectAll()
        tiNombre.t.forceActiveFocus()
    }
    function loadTemp(){
        if(!cbInputCoords.checked){
            if(tiCiudad.t.text!=='' && tiCiudad.t.text===r.uLugarBuscado && r.lat!==-100.00 && r.lon!==-100.00)return
            searchGeoLoc(true)
        }else{
            if(r.ulat===-1&&r.ulon===-1){
                r.lat=0.0
                r.lon=0.0
                r.ulat=0.0
                r.ulon=0.0
            }else{
                r.lat=parseFloat(tiLat.t.text)
                r.lon=parseFloat(tiLon.t.text)
                r.ulat=r.lat
                r.ulon=r.lon
            }
            setNewJsonFileData()
        }
    }
    function setForEdit(){
        zsm.currentIndex=0
        let panel=zsm.getPanel('ZoolFileManager')
        panel.showSection('ZoolFileMaker')
        let p=zfdm.getJsonAbs().params
        tiNombre.t.text=p.n.replace(/_/g,' ')
        controlTimeFecha.cancelEdit()
        controlTimeFecha.gmt=p.gmt
        let nCtDate= new Date(2000, p.m-1, p.d, p.h, p.min)
        nCtDate.setFullYear(p.a)
        controlTimeFecha.currentDate=nCtDate
        tiCiudad.t.text=p.c
        cbInputCoords.checked=true
        r.ulat=p.lat
        r.ulon=p.lon
        if(p.alt){
            r.ualt=p.alt
        }else{
            r.ualt=0
        }
        r.lat=p.lat
        r.lon=p.lon
        if(p.alt){
            r.alt=p.alt
        }else{
            r.alt=0
        }
        tiLat.t.text=parseFloat(r.lat).toFixed(2)
        tiLon.t.text=parseFloat(r.lon).toFixed(2)
        tiAlt.t.text=''+r.alt

        if(p.g){
            if(p.g==='n'){
                cbGenero.currentIndex=0
            }
            if(p.g==='f'){
                cbGenero.currentIndex=1
            }
            if(p.g==='m'){
                cbGenero.currentIndex=2
            }
        }else{
            cbGenero.currentIndex=0
        }
        taInforme.text=p.data
        //log.lv('p:'+JSON.stringify(p, null, 2))
    }

    //openstreetmap
    function obtenerCoordenadas(lugar) {
        return new Promise((resolve, reject) => {
                               const xhr = new XMLHttpRequest();
                               const url = `https://nominatim.openstreetmap.org/search?q=${encodeURIComponent(lugar)}&format=json`;


                               xhr.open('GET', url);

                               xhr.onload = function() {
                                   if (xhr.status >= 200 && xhr.status < 300) {
                                       try {
                                           //log.lv('obtenerCoordenadas('+lugar+'): '+xhr.responseText)
                                           const respuesta = JSON.parse(xhr.responseText);
                                           if(respuesta && respuesta.length > 0) {
                                               //if(false) {
                                               const latitud = parseFloat(respuesta[0].lat);
                                               const longitud = parseFloat(respuesta[0].lon);
                                               //zpn.logTemp('Latitud: '+latitud, 10000)
                                               //zpn.logTemp('Longitud: '+longitud, 10000)
                                               if(!r.loadingCoords)return
                                               r.lat=parseFloat(latitud)
                                               r.ulat=r.lat
                                               r.lon=parseFloat(longitud)
                                               r.ulon=r.lon
                                               r.loadingCoords=false
                                               rLoadingError.visible=false
                                               r.uLugarBuscado=lugar
                                               if(r.crearPendiente)r.hacerCrear()
                                           }else{
                                               //reject('No se encontraron coordenadas para el lugar especificado.');
                                               //log.clear()
                                               zpn.logTemp('OpenStreet.ort NO se encontraron las coordenadas de geolocalización de '+tiCiudad.text+'\nBuscando con el sistema GeoNames...', 10000)
                                               r.loadingCoords=true
                                               obtenerCoordenadasGeoNames(lugar)
                                               /*if(Qt.platform.os==='linux' && u.folderExist('/home/ns')){
                                                   //if(Qt.platform.os==='linux'){
                                                   searchCoordsTurbo()
                                               }*/
                                           }
                                       } catch (error) {
                                           //reject('Error al parsear la respuesta JSON.');
                                           //log.clear()
                                           zpn.logTemp('Busqueda de coordenadas con OpenStreet: Hay un error de red en estos momentos. Error al solicitar las coordenadas de geolocalización de '+tiCiudad.text, 10000)
                                           obtenerCoordenadasGeoNames(lugar)
                                           //                                           if(Qt.platform.os==='linux' && u.folderExist('/home/ns')){
                                           //                                               //if(Qt.platform.os==='linux'){
                                           //                                               searchCoordsTurbo()
                                           //                                           }
                                       }
                                   }else{
                                       //reject(`Error en la petición: Código de estado ${xhr.status}`);
                                       //log.clear()
                                       zpn.logTemp('Busqueda de coordenadas con OpenStreet: Hay un error de red en estos momentos. Error al solicitar las coordenadas de geolocalización de '+tiCiudad.text, 10000)
                                       obtenerCoordenadasGeoNames(lugar)
                                   }
                               };

                               xhr.onerror = function() {
                                   //reject('Error de red al realizar la petición.');
                                   //log.clear()
                                   zpn.logTemp('Busqueda de coordenadas con OpenStreet: Hay un error de red en estos momentos. Error al solicitar las coordenadas de geolocalización de '+tiCiudad.text, 10000)
                                   obtenerCoordenadasGeoNames(lugar)
                               };

                               xhr.send();
                           });
    }
    //GeoNames
    function obtenerCoordenadasGeoNames(lugar) {
        if (lugar === "") return;

        var xhr = new XMLHttpRequest();
        // Endpoint: searchJSON
        // maxRows=1 para obtener solo el mejor resultado
        // style=FULL para obtener la altitud (elevation)
        var url = "http://api.geonames.org/searchJSON?q=" + encodeURIComponent(lugar)
                + "&maxRows=1&username=" + 'qtpizarro' + "&style=FULL";

        xhr.onreadystatechange = function() {
            if (xhr.readyState === XMLHttpRequest.DONE) {
                if (xhr.status === 200) {
                    var response = JSON.parse(xhr.responseText);

                    let res='Sin datos!'

                    if (response.geonames && response.geonames.length > 0) {
                        var data = response.geonames[0];
                        var lat = data.lat;
                        var lon = data.lng;
                        var alt = parseInt(data.elevation) || 0;

                        r.lat=parseFloat(lat)
                        r.ulat=r.lat
                        r.lon=parseFloat(lon)
                        r.ulon=r.lon
                        r.loadingCoords=false
                        rLoadingError.visible=false
                        r.uLugarBuscado=lugar
                        if(r.crearPendiente)r.hacerCrear()

                        res = "Lat: " + lat + "\nLon: " + lon + "\nAlt: " + alt + " m";
                    } else {
                        res = "El sistema de búsqueda de coordenadas GeoNames NO encontró el lugar "+lugar+".";
                        zpn.logTemp(res, 10000)

                        rLoadingError.visible=true
                        r.crearPendiente=false
                        r.loadingCoords=false

                    }
                    //log.lv('Res: '+res)
                } else {
                    zpn.logTemp("Error en la petición: " + xhr.status, 10000);
                    r.loadingCoords=false
                    rLoadingError.visible=true
                    r.crearPendiente=false
                }
            }
        }

        xhr.open("GET", url);
        xhr.send();
    }
    function setFormData(n, g, d, m, a, h, min, gmt, c){
        tiNombre.t.text=n
        if(g==='f'){
            cbGenero.currentIndex=1
        }else if(g==='m'){
            cbGenero.currentIndex=2
        }else{
            cbGenero.currentIndex=0
        }
        let nd=new Date(2000, m-1, d, h, min)
        nd.setFullYear(a)
        controlTimeFecha.currentDate=nd
        controlTimeFecha.gmt=gmt
        tiCiudad.t.text=c
    }

    //-->Funciones de Control Focus y Teclado
    property bool hasUnUsedFunction: true
    function unUsed(){
        //log.lv(app.j.qmltypeof(r)+'.unUsed()...')
    }
    //-->Funciones de Control Focus y Teclado

    function procResCoords(text){
        if(!r.loadingCoords)return
        const resp = JSON.parse(text.replace('```json', '').replace('```', ''));
        r.lat=resp.coords['lat']
        r.ulat=r.lat
        r.lon=resp.coords['lon']
        r.ulon=r.lon
        r.alt=resp.coords['alt']
        r.ualt=r.alt
        tiAlt.t.text=resp.coords['alt']
        r.loadingCoords=false
    }

    function getIAConsCoords(lugar){
        let ret=''
        ret+='Genera un archivo JSON con las coordenadas geográficas de '+lugar+' en el siguiente formato exacto, sin añadir comentarios antes o después del JSON:\n'

        ret+='{\n'
        ret+='  "coords": {\n'
        ret+='    "lat": <latirud en con 4 decimales>,\n'
        ret+='    "lon": <longitud en con 4 decimales>,\n'
        ret+='    "alt": <altitud>\n'
        ret+='  }\n'
        ret+='}\n'
        return "\""+ret+"\"" //.replace(/\n/g,'\\n')
        //return "\""+ret.replace(/\n/g,'\\n')+"\""
    }

    function searchCoordsTurbo(){
        if(!r.loadingCoords)return
        txtLoadingCoords.text='Buscando coordenadas de '+tiCiudad.t.text+' en modo TURBO...'
        r.modoTurbo=true
        let cmd='python3 /home/ns/gd/scripts/ds/ds.py /home/ns/gd/scripts/ds '+getIAConsCoords(tiCiudad.text)+'"\n'
        let onLogDataCode='zsm.getPanel(\'ZoolFileManager\').getSection(\'ZoolFileMaker\').procResCoords(logData)'
        let onFinishedCode='//Nada\n'
        let onCompleteCode='//Nada\n'
        app.j.runUqp(xuqp, 'searchCoordsDS', cmd, onLogDataCode, onFinishedCode, onCompleteCode)
    }

    // Ejemplo de uso:
    /*const lugarABuscar = "Malargue, Mendoza";
    obtenerCoordenadas(lugarABuscar)
      .then(coordenadas => {
        console.log(`Las coordenadas de ${lugarABuscar} son:`);
        console.log(`Latitud: ${coordenadas.latitud}`);
        console.log(`Longitud: ${coordenadas.longitud}`);
      })
      .catch(error => {
        console.error('Ocurrió un error:', error);
      });*/

}
