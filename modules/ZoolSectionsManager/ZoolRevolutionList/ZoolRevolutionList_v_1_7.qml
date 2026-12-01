import QtQuick
import QtQuick.Controls
import QtCore
import "../../../comps" as Comps

import ZoolButton 1.2
import ZoolText 1.4
import ZoolTextInput 1.1

Rectangle {
    id: r
    objectName: 'ZoolRevolutionList'
    width: parent.width
    height: parent.height
    color: apps.backgroundColor
    border.width: 2
    border.color: apps.fontColor
    property string folderImgs: '../../../imgs/'+app.folderImgsName
    property alias currentIndex: lv.currentIndex
    property alias listModel: lm
    property int edadMaxima: 0
    property string jsonFull: ''
    property int svIndex: zsm.currentIndex
    property int itemIndex: -1

    property int currentAnioSelected: -1
    property int currentNumKarma: -1


    property bool loadingCoords: false

    property real lat:-100.00
    property real lon:-100.00

    property real ulat:-100.00
    property real ulon:-100.00

    property bool loading: false

    visible: zsm.aPanelsIds.indexOf(app.j.qmltypeof(r))===zsm.currentIndex
    onSvIndexChanged: {
        //        if(svIndex===itemIndex){
        //            if(edadMaxima<=0)xTit.showTi=true
        //            tF.restart()
        //        }else{
        //            tF.stop()
        //            tiEdad.focus=false
        //        }
    }
    onVisibleChanged: {
        //if(visible)zoolVoicePlayer.stop()
        //if(visible)zoolVoicePlayer.speak('Sección para crear revoluciones solares.', true)
    }
    onLoadingCoordsChanged: {
        txtLoadingCoords.text='Buscando coordenadas de '+tiCiudad.t.text
    }
    Item{id:xuqp}
    Settings{
        id: settings
        location: 'file://'+(u.getPath(4)+'/zoolv6_zoolRevolutionList.cfg')
        //property bool showModuleVersion: false
        property bool inputCoords: false
    }
    Timer{
        id: tF
        running: svIndex===itemIndex
        repeat: false
        interval: 1500
        onTriggered: {
            //tiEdad.focus=true
        }
    }
    Behavior on x{enabled: apps.enableFullAnimation;NumberAnimation{duration: app.msDesDuration}}
    Behavior on height{enabled: apps.enableFullAnimation;NumberAnimation{duration: app.msDesDuration}}
    Flickable{
        id: flk
        width: r.width
        height: r.height
        contentWidth: r.width
        contentHeight: colCentral.height+app.fs*2
        Column{
            id: colCentral
            anchors.horizontalCenter: parent.horizontalCenter
            Rectangle{
                id: xRetSolar
                width: r.width-app.fs
                height: colRetSolar.height+app.fs
                anchors.horizontalCenter: parent.horizontalCenter
                color: 'transparent'
                border.width: 1
                border.color: apps.fontColor
                radius: app.fs*0.25
                Column{
                    id: colRetSolar
                    width: parent.width
                    anchors.centerIn: parent
                    spacing: app.fs*0.25
                    Row{
                        spacing: app.fs*0.25
                        anchors.horizontalCenter: parent.horizontalCenter
                        Text{
                            id: txtLabelRetSolar
                            text: 'Recibir retorno solar en otro sitio'
                            color: apps.fontColor
                            font.pixelSize: app.fs*0.5
                            //t.width: app.fs*5
                            wrapMode: Text.WordWrap
                            anchors.verticalCenter: parent.verticalCenter
                        }
                        CheckBox{
                            id: checkBoxRetSolar
                            anchors.verticalCenter: parent.verticalCenter
                        }
                    }
                    Column{
                        id: col
                        anchors.horizontalCenter: parent.horizontalCenter
                        spacing: app.fs
                        visible: checkBoxRetSolar.checked
                        Text{
                            text: '<b>¿Donde se esperará el retorno solar?</b>'//+height
                            width: r.width-app.fs*2
                            font.pixelSize: app.fs*0.65
                            color: apps.fontColor
                            wrapMode: Text.WordWrap
                            anchors.horizontalCenter: parent.horizontalCenter
                        }
                        Row{
                            spacing: app.fs*0.25
                            anchors.horizontalCenter: parent.horizontalCenter
                            ZoolTextInput{
                                id: tiCiudad
                                //text: 'Ingresa un lugar aquí'
                                width: xRetSolar.width-botSearchCoords.width-app.fs
                                t.parent.width: xRetSolar.width-botSearchCoords.width-app.fs
                                t.font.pixelSize: app.fs*0.65;
                                t.opacity: t.text==='Ingresa un lugar aquí'?0.5:1.0
                                t.focus:false
                                onFocusChanged:{
                                    if(focus && t.text==='Ingresa un lugar aquí'){
                                        t.selectAll()
                                    }
                                }
                                labelText: 'Lugar, ciudad, provincia,\nregión y/o país de nacimiento'

                                KeyNavigation.tab: settings.inputCoords?tiLat.t:(botCrear.visible&&botCrear.opacity===1.0?botCrear:botClear)
                                t.maximumLength: 70
                                borderWidth: 2
                                borderColor: apps.fontColor
                                borderRadius: app.fs*0.1
                                //anchors.horizontalCenter: parent.horizontalCenter
                                anchors.verticalCenter: parent.verticalCenter
                                onTextChanged: {
                                    if(text==='Ingresa un lugar aquí'){
                                        selectAll()
                                        t.color='gray'
                                        return
                                    }
                                    tSearch.restart()
                                    t.color='white'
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
                        Row{
                            anchors.horizontalCenter: parent.horizontalCenter
                            spacing: app.fs*0.5
                            ZoolTextInput{
                                id: tiGMT
                                w: app.fs*2
                                t.font.pixelSize: app.fs*0.65;
                                labelText: 'GMT'

                                //KeyNavigation.tab: settings.inputCoords?tiLat.t:(botCrear.visible&&botCrear.opacity===1.0?botCrear:botClear)
                                t.maximumLength: 4
                                borderWidth: 2
                                borderColor: apps.fontColor
                                borderRadius: app.fs*0.1
                                anchors.verticalCenter: parent.verticalCenter
                                onTextChanged: {
                                    //tSearch.restart()
                                    //t.color='white'
                                }
                            }
                            ZoolTextInput{
                                id: tiAnio
                                w: app.fs*2
                                t.font.pixelSize: app.fs*0.65;
                                labelText: 'Año'

                                //KeyNavigation.tab: settings.inputCoords?tiLat.t:(botCrear.visible&&botCrear.opacity===1.0?botCrear:botClear)
                                t.maximumLength: 4
                                borderWidth: 2
                                borderColor: apps.fontColor
                                borderRadius: app.fs*0.1
                                anchors.verticalCenter: parent.verticalCenter
                                onTextChanged: {
                                    //tSearch.restart()
                                    //t.color='white'
                                }
                            }
                        }
                        Row{
                            spacing: app.fs*0.5
                            anchors.horizontalCenter: parent.horizontalCenter
                            Text{
                                text: 'Ingresar coordenadas\nmanualmente'
                                font.pixelSize: app.fs*0.5
                                color: apps.fontColor
                                anchors.verticalCenter: parent.verticalCenter
                            }
                            CheckBox{
                                id: checkBoxInsertarCoordMan
                                checked: settings.inputCoords
                                anchors.verticalCenter: parent.verticalCenter
                                onCheckedChanged: settings.inputCoords=checked
                            }
                        }
                        Column{
                            id: colTiLonLat
                            anchors.horizontalCenter: parent.horizontalCenter
                            visible: settings.inputCoords

                            Row{
                                spacing: app.fs*0.5
                                anchors.horizontalCenter: parent.horizontalCenter
                                Comps.XTextInput{
                                    id: tiLat
                                    width: r.width*0.5-app.fs*0.5
                                    t.font.pixelSize: app.fs*0.65
                                    anchors.verticalCenter: parent.verticalCenter
                                    KeyNavigation.tab: tiLon.t
                                    t.maximumLength: 10
                                    t.validator: RegularExpressionValidator {
                                        regularExpression: /^(\+|\-)?0*(?:(?!999\.9\d*$)\d{0,3}(?:\.\d*)?|999\.0*)$/
                                    }
                                    property bool valid: false
                                    Timer{
                                        running: r.visible && settings.inputCoords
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
                                    onPressed: {
                                        //controlTimeFecha.focus=true
                                        //controlTimeFecha.cFocus=0
                                    }
                                    Text {
                                        text: 'Latitud'
                                        font.pixelSize: app.fs*0.5
                                        color: 'white'
                                        //anchors.horizontalCenter: parent.horizontalCenter
                                        anchors.bottom: parent.top
                                    }
                                }
                                Comps.XTextInput{
                                    id: tiLon
                                    width: r.width*0.5-app.fs*0.5
                                    t.font.pixelSize: app.fs*0.65
                                    anchors.verticalCenter: parent.verticalCenter
                                    KeyNavigation.tab: botCrear.visible&&botCrear.opacity===1.0?botCrear:botClear
                                    t.maximumLength: 10
                                    t.validator: RegularExpressionValidator {
                                        regularExpression: /^(\+|\-)?0*(?:(?!999\.9\d*$)\d{0,3}(?:\.\d*)?|999\.0*)$/
                                    }
                                    property bool valid: false
                                    Timer{
                                        running: r.visible && settings.inputCoords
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
                                    onPressed: {
                                        //controlTimeFecha.focus=true
                                        //controlTimeFecha.cFocus=0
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
                            Item{width: 1; height: app.fs*0.5;visible: settings.inputCoords}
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
                                visible: settings.inputCoords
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
                                color: apps.fontColor
                                opacity: r.lat!==-100.00?1.0:0.0
                            }
                            Text{
                                text: 'Lon:'+r.lon
                                font.pixelSize: app.fs*0.5
                                color: apps.fontColor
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
                                color: apps.fontColor
                                visible: r.ulat===-1&&r.ulon===-1
                            }
                            Text{
                                text: 'Lat:'+r.ulat
                                font.pixelSize: app.fs*0.5
                                color: apps.fontColor
                                opacity: r.ulat!==-100.00?1.0:0.0
                            }
                            Text{
                                text: 'Lon:'+r.ulon
                                font.pixelSize: app.fs*0.5
                                color: apps.fontColor
                                opacity: r.ulon!==-100.00?1.0:0.0
                            }
                        }
                        Row{
                            anchors.horizontalCenter: parent.horizontalCenter
                            spacing: app.fs*0.25
                            Button{
                                id: botClear
                                text: 'Limpiar'
                                font.pixelSize: app.fs*0.5
                                opacity:  r.lat!==-100.00||r.lon!==-100.00||tiCiudad.text!==''?1.0:0.0
                                enabled: opacity===1.0
                                onClicked: {
                                    clear()
                                }
                            }
                            Button{
                                id: botCrear
                                text: 'Crear'
                                font.pixelSize: app.fs*0.5
                                KeyNavigation.tab: tiCiudad.t
                                visible: r.ulat!==-1&&r.ulon!==-1&&tiCiudad.text!==''
                                onClicked: {
                                    if(!settings.inputCoords){
                                        //searchGeoLoc(true)
                                    }else{
                                        r.lat=parseFloat(tiLat.t.text)
                                        r.lon=parseFloat(tiLon.t.text)
                                        r.ulat=r.lat
                                        r.ulon=r.lon

                                        //setNewJsonFileData()
                                    }
                                    let p=zfdm.getJsonAbsParams(false)
                                    let a=parseInt(tiAnio.t.text)
                                    let m=p.m
                                    let d=p.d
                                    let gmt=parseInt(tiGMT.t.text)
                                    let ar = swe.getSolarReturn(zm.currentJson.pc.c0.gdec, a, m, d, gmt)
                                    let nd=new Date(ar[0], ar[1]-1, ar[2], ar[3], ar[4])
                                    loadRsFromOtherPlace(tiCiudad.t.text, nd, gmt, r.lat, r.lon, 0)
                                }

                                //                            Timer{
                                //                                running: r.state==='show'
                                //                                repeat: true
                                //                                interval: 1000
                                //                                onTriggered: {
                                //                                    let nom=tiNombre.t.text.replace(/ /g, '_')
                                //                                    let fileName=apps.workSpace+'/'+nom+'.json'
                                //                                    if(u.fileExist(fileName)){
                                //                                        r.uFileNameLoaded=tiNombre.text
                                //                                        let jsonFileData=u.getFile(fileName)
                                //                                        let j=JSON.parse(jsonFileData)
                                //                                        let dia=''+j.params.d
                                //                                        if(parseInt(dia)<=9){
                                //                                            dia='0'+dia
                                //                                        }
                                //                                        let mes=''+j.params.m
                                //                                        if(parseInt(mes)<=9){
                                //                                            mes='0'+mes
                                //                                        }
                                //                                        let hora=''+j.params.h
                                //                                        if(parseInt(hora)<=9){
                                //                                            hora='0'+hora
                                //                                        }
                                //                                        let minuto=''+j.params.min
                                //                                        if(parseInt(minuto)<=9){
                                //                                            minuto='0'+minuto
                                //                                        }
                                //                                        let nt=new Date(parseInt(j.params.a), parseInt(mes - 1), parseInt(dia), parseInt(hora), parseInt(minuto))
                                //                                        controlTimeFecha.currentDate=nt
                                //                                        controlTimeFecha.gmt=j.params.gmt
                                //                                        if(tiCiudad.text.replace(/ /g, '')===''){
                                //                                            tiCiudad.text=j.params.c
                                //                                        }
                                //                                        r.lat=j.params.lat
                                //                                        r.lon=j.params.lon
                                //                                        r.ulat=j.params.lat
                                //                                        r.ulon=j.params.lon
                                //                                        let vd=parseInt(tiFecha1.t.text)
                                //                                        let vm=parseInt(tiFecha2.t.text)
                                //                                        let vh=parseInt(tiHora1.t.text)
                                //                                        let vmin=parseInt(tiHora2.t.text)
                                //                                        let vgmt=controlTimeFecha.gmt//tiGMT.t.text
                                //                                        let vCiudad=tiCiudad.t.text.replace(/_/g, ' ')
                                //                                        if(j.params.d!==vd||j.params.m!==vm||j.params.a!==va||j.params.h!==vh||j.params.min!==vmin||r.lat!==r.ulat||r.lon!==r.ulon){
                                //                                            botCrear.text='Modificar'
                                //                                        }else{
                                //                                            botCrear.text='[Crear]'
                                //                                        }
                                //                                    }else{
                                //                                        botCrear.text='Crear'
                                //                                    }
                                //                                }
                                //                            }

                            }
                        }
                    }
                }
            }
            Rectangle{
                id:xTit
                width: lv.width
                height: app.fs*1.5
                color: apps.fontColor
                border.width: 2
                border.color: 'white'//txtLabelTit.focus?'red':'white'
                anchors.horizontalCenter: parent.horizontalCenter
                property bool showTit: false
                property bool showTi: false
                //visible: !checkBoxRetSolar.checked
                onShowTiChanged: {
                    if(showTi){
                        tiEdad.focus=true
                        tiEdad.text=r.edadMaxima
                        tiEdad.selectAll()
                    }
                }
                MouseArea{
                    anchors.fill: parent
                    hoverEnabled: true
                    onEntered: {
                        xTit.showTit=false
                        //tShowXTit.start()
                    }
                    onExited: {
                        //xTit.showTit=false
                        //tShowXTit.start()
                    }
                    //onClicked: xTit.showTi=true
                }

                Rectangle{
                    color: parent.color
                    anchors.fill: parent
                    border.width: xTit.border.width
                    border.color: xTit.border.color
                    //visible: xTit.showTi
                    Row{
                        anchors.centerIn: parent
                        spacing: app.fs*0.5
                        Text{
                            id: label
                            text:!checkBoxRetSolar.checked?'<b>Edad:</b>':'<b>Año:</b>'
                            anchors.verticalCenter: parent.verticalCenter
                            color: apps.backgroundColor
                            font.pixelSize: app.fs*0.5
                        }
                        Rectangle{
                            width: app.fs*1.5
                            height: app.fs*0.7
                            anchors.verticalCenter: parent.verticalCenter
                            color: apps.fontColor
                            border.width: 1
                            border.color: apps.backgroundColor
                            TextInput{
                                id: tiEdad
                                color: apps.backgroundColor
                                font.pixelSize: app.fs*0.5
                                width: parent.width*0.8
                                height: parent.height
                                anchors.centerIn: parent
                                validator: IntValidator {bottom: 1; top: 150}
                                onTextChanged: {
                                    if(focus)apps.zFocus='xLatIzq'
                                }
                                Keys.onReturnPressed: {
                                    r.toEnter(false)
                                }
                                Keys.onEnterPressed: {
                                    r.toEnter(false)
                                }
                            }
                        }

                        Comps.ButtonIcon{
                            text: '\uf002'
                            width: app.fs
                            height: width
                            anchors.verticalCenter: parent.verticalCenter
                            onClicked: {
                                toEnter(false)
                            }
                        }
                    }
                }

                //                Text{
                //                    id: txtLabelTit
                //                    //text: parent.showTit?'Revoluciones Solares hasta los '+r.edadMaxima+' años':'Click para cargar'
                //                    text: 'Revoluciones Solares hasta los '+r.edadMaxima+' años'
                //                    font.pixelSize: app.fs*0.5
                //                    width: parent.width-app.fs
                //                    wrapMode: Text.WordWrap
                //                    color: apps.backgroundColor
                //                    //focus: true
                //                    anchors.centerIn: parent
                //                    visible: !xTit.showTi
                //                }

                //                Timer{
                //                    id: tShowXTit
                //                    running: false
                //                    repeat: false
                //                    interval: 3000
                //                    onTriggered: parent.showTit=true
                //                }

            }
            //        Item{
            //            id: xCtrls
            //            width: r.width
            //            height: app.fs
            //            visible: lv.count>0
            Row{
                id: xCtrls
                spacing: app.fs*0.25
                height: btnLoad.height+app.fs*0.2
                //anchors.centerIn: parent
                anchors.horizontalCenter: parent.horizontalCenter
                visible: lv.count>0
                ZoolButton{
                    text:'\uf060'
                    anchors.verticalCenter: parent.verticalCenter
                    onClicked:{
                        if(lv.currentIndex>0)lv.currentIndex--
                    }
                }
                Text{
                    text: parseInt(lv.currentIndex + 1)+' de '+lv.count
                    //height:fs
                    color: apps.fontColor
                    font.pixelSize: app.fs*0.5
                    anchors.verticalCenter: parent.verticalCenter
                }
                ZoolButton{
                    text:'\uf061'
                    anchors.verticalCenter: parent.verticalCenter
                    onClicked:{
                        if(lv.currentIndex<lv.count-1)lv.currentIndex++
                    }
                }
                Text{
                    text: r.currentAnioSelected//lv.currentIndex
                    color: apps.fontColor
                    font.pixelSize: app.fs*0.5
                    anchors.verticalCenter: parent.verticalCenter
                }
                ZoolButton{
                    id: btnLoad
                    text:'Cargar'
                    //height: app.fs*0.5
                    anchors.verticalCenter: parent.verticalCenter
                    onClicked:{
                        r.prepareLoad()
                    }
                }
            }
            //}
            ListView{
                id: lv
                width: r.width
                height: r.height-xTit.height-xCtrls.height-xRetSolar.height
                anchors.horizontalCenter: parent.horizontalCenter
                delegate: compItemList
                model: lm
                cacheBuffer: 150
                displayMarginBeginning: cacheBuffer*app.fs*3
                clip: true
                Behavior on contentY{NumberAnimation{duration: app.msDesDuration}}
                onCurrentIndexChanged: {
                    if(currentIndex>=0){
                        contentY=lv.itemAtIndex(currentIndex).y+lv.itemAtIndex(currentIndex).height-r.height*0.5
                    }
                }
            }
        }
    }
    ListModel{
        id: lm
        function addItem(vJson){
            return {
                json: vJson
            }
        }
    }
    Component{
        id: compItemList
        Rectangle{
            id: itemRS
            width: lv.width-r.border.width*2
            //height: index!==lv.currentIndex?app.fs*1.5:app.fs*3.5+app.fs
            height: index===lv.currentIndex?colDatos.height+app.fs*2:app.fs*3
            color: 'transparent'//apps.backgroundColor
            border.width: 0
            border.color: apps.fontColor
            anchors.horizontalCenter: parent.horizontalCenter
            opacity: lv.currentIndex===index?1.0:0.65//selected?1.0:0.85
            property int is: -1
            property var rsDate
            property bool selected: lv.currentIndex===index
            onSelectedChanged: {
                if(selected){
                    let j=json//JSON.parse(json)
                    let params=j['ph']['params']
                    let sdgmt=params.sdgmt
                    let m0=sdgmt.split(' ')//20/6/1984 06:40
                    let m1=m0[0].split('/')
                    r.currentAnioSelected=parseInt(m1[2])
                    //itemRS.rsDate=new Date(m1[2],parseInt(m1[1]-1),m1[0],m2[0],m2[1])
                }
            }
            onIsChanged:{
                iconoSigno.source=r.folderImgs+'/signs/'+is+'.svg'
            }
            //Behavior on height{enabled: apps.enableFullAnimation;NumberAnimation{duration: app.msDesDuration}}
            Behavior on opacity{enabled: apps.enableFullAnimation;NumberAnimation{duration: app.msDesDuration}}
            Timer{
                running: false//bg.color==='black' || bg.color==='#000000'
                repeat: true
                interval: 1000
                onTriggered: {
                    //console.log('IS:'+itemRS.is+' Color:'+bg.color)
                    //return
                    /*let c='#00ff88'
                    if(itemRS.is===0||itemRS.is===4||itemRS.is===8){
                        c=app.signColors[0]
                    }
                    if(itemRS.is===1||itemRS.is===5||itemRS.is===9){
                        c=app.signColors[1]
                    }
                    if(itemRS.is===2||itemRS.is===6||itemRS.is===10){
                        c=app.signColors[2]
                    }
                    if(itemRS.is===3||itemRS.is===7||itemRS.is===11){
                        c=app.signColors[3]
                    }*/
                    bg.color=app.signColors[itemRS.is]
                }
            }
            MouseArea{
                anchors.fill: parent
                onClicked: lv.currentIndex=index
                onDoubleClicked: {
                    r.prepareLoad()
                }
            }
            Rectangle{
                id: bg
                width: parent.width
                height: index!==lv.currentIndex?itemRS.height:itemRS.height-app.fs
                anchors.centerIn: parent
                color: app.signColors[itemRS.is]
                border.width: index===lv.currentIndex?4:0
                border.color: 'red'
                SequentialAnimation on border.color {
                    running: index===lv.currentIndex
                    loops: Animation.Infinite
                    ColorAnimation { from: apps.pointerLineColor; to: apps.fontColor; duration: 200 }
                    ColorAnimation { from: apps.fontColor; to: apps.pointerLineColor; duration: 200 }
                    ColorAnimation { from: apps.pointerLineColor; to: apps.backgroundColor; duration: 200 }
                    ColorAnimation { from: apps.backgroundColor; to: apps.pointerLineColor; duration: 200 }
                }
            }
            Column{
                id: colDatos
                anchors.centerIn: parent
                Row{
                    spacing: app.fs*0.25
                    Column{
                        id: row
                        spacing: app.fs*0.1
                        anchors.verticalCenter: parent.verticalCenter
                        Rectangle{
                            id: labelEdad
                            width: lv.width*0.8-app.fs*0.5
                            height: txtEdad.contentHeight+app.fs*0.25
                            color: 'black'
                            border.width: 1
                            border.color: 'white'
                            radius: app.fs*0.1
                            anchors.horizontalCenter: parent.horizontalCenter
                            Text {
                                id: txtEdad
                                width: parent.width-app.fs*0.5 //app.fs*3.5
                                text: 'Desde <b>'+parseInt(index)+'</b> años<br>hasta <b>'+parseInt(index +1)+'</b>\n años'
                                color: 'white'
                                font.pixelSize: index!==lv.currentIndex?app.fs*0.35:app.fs*0.6
                                wrapMode: Text.WordWrap
                                textFormat: Text.RichText
                                horizontalAlignment: Text.AlignHCenter
                                anchors.centerIn: parent
                            }
                        }
                        Rectangle{
                            id: labelFecha
                            width: lv.width*0.8-app.fs*0.5
                            height: txtData.contentHeight+app.fs*0.25
                            color: 'black'
                            border.width: 1
                            border.color: 'white'
                            radius: app.fs*0.1
                            anchors.horizontalCenter: parent.horizontalCenter
                            Text {
                                id: txtData
                                font.pixelSize: index!==lv.currentIndex?app.fs*0.35:app.fs*0.5
                                width: parent.width
                                wrapMode: Text.WordWrap
                                textFormat: Text.RichText
                                horizontalAlignment: Text.AlignHCenter
                                color: 'white'
                                anchors.centerIn: parent
                            }
                        }
                    }
                    Column{
                        spacing: app.fs*0.5
                        anchors.verticalCenter: parent.verticalCenter
                        Rectangle{
                            width: itemRS.selected?itemRS.width*0.2:itemRS.width*0.1
                            height: width
                            border.width: 2
                            radius: width*0.5
                            anchors.horizontalCenter: parent.horizontalCenter
                            Image {
                                id: iconoSigno
                                width: parent.width*0.8
                                height: width
                                anchors.centerIn: parent
                            }
                        }
                        Rectangle{
                            width: itemRS.selected?itemRS.width*0.2:itemRS.width*0.1
                            height: width
                            radius: width*0.5
                            color: apps.backgroundColor
                            border.width: app.fs*0.1
                            border.color: apps.fontColor
                            anchors.horizontalCenter: parent.horizontalCenter
                            Text{
                                id: labelAnioPersonal
                                text: '?'
                                color: apps.fontColor
                                font.pixelSize: parent.width*0.5
                                anchors.centerIn: parent
                            }
                            Rectangle{
                                width: parent.width*0.45
                                height: width
                                radius: width*0.5
                                color: apps.backgroundColor
                                border.width: app.fs*0.1
                                border.color: apps.fontColor
                                anchors.verticalCenter: parent.top
                                //visible: itemRS.selected
                                Text{
                                    id: labelNumKarma
                                    text: '?'
                                    color: apps.fontColor
                                    font.pixelSize: parent.width*0.5
                                    anchors.centerIn: parent
                                }
                            }
                            Rectangle{
                                width: parent.width*0.45
                                height: width
                                radius: width*0.5
                                color: apps.backgroundColor
                                border.width: app.fs*0.1
                                border.color: apps.fontColor
                                anchors.verticalCenter: parent.top
                                anchors.right: parent.right
                                //visible: itemRS.selected
                                Text{
                                    id: labelAnioMundial
                                    text: '?'
                                    color: apps.fontColor
                                    font.pixelSize: parent.width*0.5
                                    anchors.centerIn: parent
                                }
                            }
                        }
                    }
                }
            }
            function loadRs(gmt, lat, lon, alt){
                if(apps.dev)log.lv('itemRs.loadRs()... gmt: '+gmt+' lat:'+lat+' lon: '+lon+' alt: '+alt)
                r.loadRs(itemRS.rsDate, index, gmt, lat, lon, alt)
            }
            Component.onCompleted: {
                let p=zfdm.getJsonAbsParams(false)
                //log.lv('RS params:::'+JSON.stringify(p, null, 2))
                //log.lv('RS Grado Sol:::'+zm.currentJson.pc.c0.gdec)
                //log.lv('RS:::'+JSON.stringify(json))
                let ar = swe.getSolarReturn(zm.currentJson.pc.c0.gdec, json.a, p.m, p.d, p.gmt)
                //log.lv('RS Array:::'+ar)

                let jsonHouses=JSON.parse(swe.getHousesPos(ar[0], ar[1], ar[2], ar[3], ar[4], p.gmt, p.lat, p.lon, p.alt, p.hsys))
                //log.lv('RS ASC:::'+JSON.stringify(jsonHouses.ph.h1, null, 2))
                //log.lv('RS h1.gdec:::'+jsonHouses.ph.h1.gdec)
                //log.lv('RS h1.is:::'+zm.getIndexSign(jsonHouses.ph.h1.gdec))
                itemRS.is=zm.getIndexSign(jsonHouses.ph.h1.gdec)
                txtData.text='<b>Fecha:</b> '+ar[0]+'/'+ar[1]+'/'+ar[2]+' <b>Hora: </b>'+ar[3]+':'+ar[4]+'hs <b>GMT</b> '+p.gmt
                itemRS.rsDate=new Date(ar[0],ar[1]-1,ar[2],ar[3],ar[4])
                let f = ar[2] + '/' + ar[1] + '/' + ar[0]
                let aGetNums=app.j.getNums(f)
                labelAnioPersonal.text=aGetNums[0]
                f = p.d + '/' + p.m + '/' + p.a
                aGetNums=app.j.getNums(f)
                labelNumKarma.text=aGetNums[0]
                f = '1/1/' + parseInt(ar[0]-2)
                aGetNums=app.j.getNums(f)
                labelAnioMundial.text=aGetNums[0]
                return

                let params=j['ph']['params']
                let sd=params.sd
                let sdgmt=params.sdgmt
                itemRS.is=j['ph']['h1']['is']



                let m0=sd.split(' ')//20/6/1984 06:40
                let m1=m0[0].split('/')
                let m2=m0[1].split(':')
                itemRS.rsDate=new Date(m1[2],parseInt(m1[1]-1),m1[0],m2[0],m2[1])

                m0=sdgmt.split(' ')//20/6/1984 06:40
                m1=m0[0].split('/')
                m2=m0[1].split(':')
                let itemRsGMT =new Date(m1[2],parseInt(m1[1]-1),m1[0],m2[0],m2[1])

                let d = itemRsGMT.getDate()
                let m = itemRsGMT.getMonth() + 1
                let a = itemRsGMT.getFullYear()

                //txtData.text+='<br />N° Karma: '+r.currentNumKarma+' Año Personal: '+aGetNums[0]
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
    Timer{
        id: tSetGui
        running: r.visible
        repeat: true
        interval: 500
        onTriggered: {
            //            if(lv.count<1){
            //                xTit.showTit=true
            //                xTit.showTi=true
            //            }else{
            //                xTit.showTit=false
            //                xTit.showTi=false
            //            }
        }
    }

    Component.onCompleted: {
        //Runik/TV: zsm.aPanelsIds es una lista fija
        //zsm.aPanelesTits.push('Revolución Solar')
    }
    Timer{
        id: tSearch
        running: false
        repeat: false
        interval: 10000
        onTriggered: searchGeoLoc(false)
    }
    function clear(){
        r.edadMaxima=-1
        lm.clear()
        r.state='hide'
    }
    function prepareLoad(){
        //tiEdad.focus=false
        if(!checkBoxRetSolar){
            r.ulat=zm.currentLat
            r.ulon=zm.currentLon
            if(apps.dev){
                log.lv('r.ulat: '+r.ulat)
                log.lv('r.ulon: '+r.ulon)
            }
            //lv.itemAtIndex(lv.currentIndex).loadRs(0, app.currentLat, app.currentLon, app.currentAlt)
            //log.lv('prepareLoad() zm.currentGmt:'+zm.currentGmt)
            let p=zfdm.getJsonAbsParams(false)
            lv.itemAtIndex(lv.currentIndex).loadRs(p.gmt, p.lat, p.lon, p.alt)
            //lv.itemAtIndex(lv.currentIndex).loadRs(zm.currentGmt, zm.currentLat, zm.currentLon, zm.currentAlt)
        }else{
            r.ulat=zm.currentLat
            r.ulon=zm.currentLon
            if(apps.dev){
                log.lv('r.ulat: '+r.ulat)
                log.lv('r.ulon: '+r.ulon)
            }
            //log.lv('prepareLoad() zm.currentGmt:'+zm.currentGmt)
            let p=zfdm.getJsonAbsParams(false)
            lv.itemAtIndex(lv.currentIndex).loadRs(p.gmt, p.lat, p.lon, p.alt)
            //lv.itemAtIndex(lv.currentIndex).loadRs(zm.currentGmt, app.currentLat, app.currentLon, app.currentAlt)
        }
    }
    function loadRs(date, index, gmt, lat, lon, alt){
        r.alCargarRs()
        //if(apps.dev)log.lv('1 loadRs()... gmt: '+gmt)
        //log.lv('loadRs(date: '+date.toString()+', index: '+index+', gmt:'+gmt+', lat:'+lat+', lon:'+lon+', alt:'+alt+')')
        let d = new Date(date)
        let ms=new Date(Date.now()).getTime()

        let vd=d.getDate()
        let vm=d.getMonth()+1
        let va=d.getFullYear()
        let vh=d.getHours()
        let vmin=d.getMinutes()

        let nom='Rev.Solar '+va

        let strEdad='Edad: '+index+' años'
        let ubicacion=zm.currentLugar
        let aR=[]
        aR.push(''+va+'/'+vm+'/'+vd)
        aR.push(''+vh+':'+vmin)
        aR.push(ubicacion)
        aR.push('<b>GMT:</b>'+gmt)
        aR.push('<b>Lat:</b>'+lat)
        aR.push('<b>Lon:</b>'+lon)
        aR.push('<b>Alt:</b>'+alt)
        zm.loadBackFromArgs(nom, vd, vm, va, vh, vmin, gmt, lat, lon, alt, ubicacion, strEdad, 'rs', apps.currentHsys, -1, aR)
        //app.j.loadBack(nom, vd, vm, va, vh, vmin, gmt, lat, lon, alt, ubicacion, strEdad, 'rs', apps.currentHsys, -1, aR)
        /*let js='{"params":{"t":"'+tipo+'","ms":'+ms+',"n":"'+nom+'","d":'+vd+',"m":'+vm+',"a":'+va+',"h":'+vh+',"min":'+vmin+',"gmt":'+vgmt+',"lat":'+vlat+',"lon":'+vlon+',"alt":'+valt+',"c":"'+vCiudad+'", "hsys":"'+hsys+'", "extId":"'+extId+'"}}'*/
    }
    function loadRsFromOtherPlace(from, date, gmt, lat, lon, alt){
        r.alCargarRs()
        //if(apps.dev)log.lv('1 loadRs()... gmt: '+gmt)
        let d = new Date(date)
        let ms=new Date(Date.now()).getTime()

        let vd=d.getDate()
        let vm=d.getMonth()+1
        let va=d.getFullYear()
        let vh=d.getHours()
        let vmin=d.getMinutes()

        let nom='RS '+from+' '+va

        let p=zfdm.getJsonAbsParams(false)
        let edad=va-p.a
        let strEdad='Edad: '+edad+' años'
        let ubicacion=zm.currentLugar
        let aR=[]
        aR.push(''+va+'/'+vm+'/'+vd)
        aR.push(''+vh+':'+vmin)
        aR.push(ubicacion)
        aR.push('<b>GMT:</b>'+gmt)
        aR.push('<b>Lat:</b>'+lat)
        aR.push('<b>Lon:</b>'+lon)
        aR.push('<b>Alt:</b>'+alt)
        zm.loadBackFromArgs(nom, vd, vm, va, vh, vmin, gmt, lat, lon, alt, ubicacion, strEdad, 'rs', apps.currentHsys, -1, aR)
        //app.j.loadBack(nom, vd, vm, va, vh, vmin, gmt, lat, lon, alt, ubicacion, strEdad, 'rs', apps.currentHsys, -1, aR)
        /*let js='{"params":{"t":"'+tipo+'","ms":'+ms+',"n":"'+nom+'","d":'+vd+',"m":'+vm+',"a":'+va+',"h":'+vh+',"min":'+vmin+',"gmt":'+vgmt+',"lat":'+vlat+',"lon":'+vlon+',"alt":'+valt+',"c":"'+vCiudad+'", "hsys":"'+hsys+'", "extId":"'+extId+'"}}'*/
    }
    //Runik/TV: al cargar una Revolución Solar se quita el foco del campo Edad
    //y se oculta el panel derecho para dejar a la vista la carta.
    function alCargarRs(){
        tiEdad.focus=false
        apps.showLatDer=false
        if(apps.zFocus==='xLatDer')apps.zFocus='xMed'
    }
    function loadJson(json){
        lm.clear()
        for(var i=0;i<Object.keys(json).length;i++){
            let j=json['rs'+i]
            lm.append(lm.addItem(JSON.stringify(j)))
        }
        r.loading=false
    }
    function insert(){
        tiEdad.focus=true
    }
    function up(){
        if(lv.currentIndex>0)lv.currentIndex--
    }
    function down(){
        if(lv.currentIndex<lv.count)lv.currentIndex++
    }
    function desactivar(){
        tiEdad.focus=false
    }
    function searchGeoLoc(crear){
        r.loadingCoords=true
        const lugarABuscar = tiCiudad.t.text
        obtenerCoordenadas(lugarABuscar)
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

                        res = "Lat: " + lat + "\nLon: " + lon + "\nAlt: " + alt + " m";
                    } else {
                        res = "El sistema de búsqueda de coordenadas GeoNames NO encontró el lugar "+lugar+".";
                        zpn.logTemp(res, 10000)

                        rLoadingError.visible=true
                        r.loadingCoords=false

                    }
                    //log.lv('Res: '+res)
                } else {
                    zpn.logTemp("Error en la petición: " + xhr.status, 10000);
                    r.loadingCoords=false
                    rLoadingError.visible=true
                }
            }
        }

        xhr.open("GET", url);
        xhr.send();
    }

    //-->Teclado
    function toEnter(ctrl){
        let anioInicio=0
        if(ctrl){
            lm.clear()
            let p=zfdm.getJsonAbsParams(false)
            anioInicio=p.a
            let d = new Date(Date.now())
            let ca=d.getFullYear()
            let edad=ca-anioInicio
            for(var i=0;i<edad+5;i++){
                let j={}
                j.a=anioInicio
                lm.append(lm.addItem(j))
                anioInicio++
            }
            /*if(lv.currentIndex<=0 && lv.count<1){
                //log.lv('0 ZoolRevolutionList enter()...')
                txtLoading.text='Cargando lista de '+tiEdad.text+' Revoluciones Solares..'
                r.loading=true
                return
            }else{
                //log.lv('1 ZoolRevolutionList enter()...')
                //r.prepareLoad()
            }*/
        }else{
            if(lv.currentIndex>=0 && lv.count>=1){
                prepareLoad()
            }else{
                lm.clear()
                let p=zfdm.getJsonAbsParams(false)
                anioInicio=p.a
                for(var i=0;i<parseInt(tiEdad.text)+1;i++){
                    let j={}
                    j.a=anioInicio
                    lm.append(lm.addItem(j))
                    anioInicio++
                }
            }
        }
    }
    function toUp(){
        tiEdad.focus=false
        if(lv.currentIndex>0){
            lv.currentIndex--
        }else{
            lv.currentIndex=lm.count-1
        }
    }
    function toDown(){
        tiEdad.focus=false
        if(lv.currentIndex<lm.count-1){
            lv.currentIndex++
        }else{
            lv.currentIndex=0
        }
    }
    function toTab(ctrl){
        if(!tiEdad.focus){
            tiEdad.focus=true
            return
        }
    }
    function toEscape(){
        //zpn.logTemp('Escape Rs 0')
        if(lv.currentIndex>=0 && !tiEdad.focus){
            zpn.logTemp('Escape Rs 1')
            lv.currentIndex=-1
            tiEdad.focus=true
            return
        }

        if(tiEdad.focus){
            tiEdad.focus=false
            return
        }
    }
    function isFocus(){
        return tiEdad.focus || lv.currentIndex>=1
    }
    property bool hasUnUsedFunction: true
    function unUsed(){
        //log.lv(app.j.qmltypeof(r)+'.unUsed()...')
    }
    function loadRsExt(sj, gmt, lat, lon, alt){
        r.alCargarRs()
        let j=JSON.parse(sj)
        let d = new Date(j.a, parseInt(j.m-1), j.d, j.h, j.min)
        let ms=new Date(Date.now()).getTime()

        let vd=d.getDate()
        let vm=d.getMonth()+1
        let va=d.getFullYear()
        let vh=d.getHours()
        let vmin=d.getMinutes()

        let nom='Rev.Solar '+va

        let strEdad='Edad: '+tiEdad.text+' años'
        let ubicacion=zm.currentLugar
        let aR=[]
        aR.push(''+va+'/'+vm+'/'+vd)
        aR.push(''+vh+':'+vmin)
        aR.push(ubicacion)
        aR.push('<b>GMT:</b>'+gmt)
        aR.push('<b>Lat:</b>'+lat)
        aR.push('<b>Lon:</b>'+lon)
        aR.push('<b>Alt:</b>'+alt)
        zm.loadBackFromArgs(nom, vd, vm, va, vh, vmin, gmt, lat, lon, alt, ubicacion, strEdad, 'rs', zm.currentHsys, -1, aR)
    }
    //-->Funciones de Control Focus y Teclado
    //<--Teclado
}
