import QtQuick
import QtQuick.Controls
import comps.MouseAreaView 1.0

import ZoolMap.ZoolMapSignCircle 1.1
import ZoolMap.ZoolMapHousesCircle 1.2
import ZoolMap.ZoolMapPlanetsCircle 1.1
import ZoolMap.XIndic 1.0


import ZoolMap.ZoolMapAspsCircle 1.2
import ZoolMap.ZoolMapAspsView 1.0
import ZoolMap.ZoolMapAspsViewBack 1.0
import ZoolMap.ZoolMapAsInfoView 1.0
import ZoolElementsView 1.0
import ZoolMap.NumberLines 2.0

//import ZoolMap.ZoolMap3D 1.0

import ZoolMap.ZoolMapNakshatraView 1.0

import ZoolMap.ZoolMultiCap 2.0


Rectangle{
    id: r
    //Cuadrado que entra completo en el área disponible (alto o ancho, el menor)
    height: Math.min(parent.height, parent.width)-app.fs*0.25
    width: height
    anchors.centerIn: parent
    border.width: xZoolMap.showDevLines?50:0
    border.color: xZoolMap.showDevLines?'#8833ff':'transparent'
    color: xZoolMap.showDevLines?'#8f8faa':'transparent'
    //opacity: tapa.opacity
    //anchors.horizontalCenterOffset: 0-r.width*0.5
    //anchors.verticalCenterOffset: 0-r.width*0.5
    //clip: true
    /*MouseAreaView{
        width: xMed.width//*0.5
        height: xMed.height//*0.75
        v:2
        bw:30
        anchors.centerIn: parent
        anchors.horizontalCenterOffset: r.width*0.5
        anchors.verticalCenterOffset: r.width*0.5
    }*/

    property bool previewEnabled: false

    property int draconiana: 0
    property real draconianaRot: 0.00
    property var jsonNoDracBackup

    property string lastAspShowed: 'int'

    property alias xzm: xSweg
    property alias zoom: pinchArea.m_zoom1

    property alias cm: capaMods
    //property alias anv: aspNameView
    property alias oc: centro
    property alias objTapa: tapa
    //property alias objTRAC: tResizeAspCircle
    property alias objSignsCircle: signCircle
    property alias objHousesCircle: housesCircle
    property alias objHousesCircleBack: housesCircleBack
    property alias objPlanetsCircle: planetsCircle
    property alias objPlanetsCircleBack: planetsCircleBack
    property alias objXII: xIndicInt
    property alias objXIE: xIndicExt
    property alias objAE: ae
    property alias objCA: ca
    property alias objAI: ai
    property alias objAspsCircle: aspsCircle
    property alias objAspsCircleBack: aspsCircleBack
    property alias objZoolAspectsView: panelAspects
    property alias objZoolAspectsViewBack: panelAspectsBack
    property alias objAsInfoView: zoolMapAsInfoView

    property int minCaWidth: app.fs*4
    property int currentMinPlanetsWidth: 0

    property alias zev: zoolElementsView
    property alias zmc: zoolMultiCap


    property bool showZonas: true

    property bool isDataDiff: false
    property bool ev: false
    property bool lockEv: false
    property int zodiacBandWidth: (!r.ev?app.fs:app.fs*0.75)*0.455 //Runik/TV: más fina (0.7 y luego -35%)
    property int housesNumWidth: !r.ev?app.fs:app.fs*0.75
    property int housesNumMargin: app.fs*0.25
    property int fs: app.fs
    property var aSigns: ['Aries', 'Tauro', 'Géminis', 'Cáncer', 'Leo', 'Virgo', 'Libra', 'Escorpio', 'Sagitario', 'Capricornio', 'Acuario', 'Piscis']
    property var aSignsEnergy: ['Ariana', 'Taurina', 'Geminiana', 'Canceriana', 'Leonina', 'Virginiana', 'Libriana', 'Escorpiana', 'Sagitariana', 'Capricorniana', 'Acuariana', 'Pisciana']
    property var aSignsLowerStyle: ['aries', 'tauro', 'geminis', 'cancer', 'leo', 'virgo', 'libra', 'escorpio', 'sagitario', 'capricornio', 'acuario', 'piscis']
    property var aBodies: ['Sol', 'Luna', 'Mercurio', 'Venus', 'Marte', 'Júpiter', 'Saturno', 'Urano', 'Neptuno', 'Plutón', 'N.Sur', 'N.Norte', 'Quirón', 'Selena', 'Lilith', 'Pholus', 'Ceres', 'Pallas', 'Juno', 'Vesta']
    property var aBodiesFiles: ['sol', 'luna', 'mercurio', 'venus', 'marte', 'jupiter', 'saturno', 'urano', 'neptuno', 'pluton', 'nodo_sur', 'nodo_norte', 'quiron', 'selena', 'lilith', 'pholus', 'ceres', 'pallas', 'juno', 'vesta']
    property var objSignsNames: ['ari', 'tau', 'gem', 'cnc', 'leo', 'vir', 'lib', 'sco', 'sgr', 'cap', 'aqr', 'psc']
    property var  aIndexSweBodies: [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 11, 11, 15, 57, 12, 16, 17, 18, 19, 20]

    property int planetSizeInt: (!r.ev?app.fs*1.5:app.fs)*0.546 //Runik/TV: tamaño TV (0.7, -35%, +20%)
    property int planetSizeExt: app.fs*0.546 //Runik/TV: tamaño TV (0.7, -35%, +20%)
    property int posMaxInt: 1
    property int posMaxExt: 1
    property var aGdecsInt: []
    property var aGdecsExt: []
    //property var aGdecsPosInt: ({})
    //property var aGdecsPosExt: ({})
    property real planetsSep: 1.25
    property int planetsPadding: app.fs*8
    property int planetsMargin: app.fs*0.15
    property int aspsCircleWidth: 100
    property int planetsBackBandWidth: 100

    property int planetsAreaWidth: 100
    property int planetsAreaWidthBack: 100
    property string folderImg: u.getPath(5)+'/modules/ZoolBodies/ZoolAs/imgs_v1'

    property color backgroundColor: enableBackgroundColor?apps.backgroundColor:'transparent'
    property bool enableBackgroundColor: apps.enableBackgroundColor
    property int currentPlanetIndex: -1
    property int currentPlanetIndexBack: -1

    property int currentHouseIndex: 0
    property int currentHouseIndexBack: 0

    property var aHouseShowed: []

    property int currentSignIndex: 0

    property int uAscDegreeTotal: -1
    property int uAscDegree: -1
    property int uMcDegree: -1

    property bool loadingJsonInt: false
    property bool loadingJsonExt: false
    property string fileData: ''
    property string fileDataBack: ''
    property string currentData: ''
    property string currentDataBack: ''
    property var currentJson
    property var currentJsonBack

    property date currentDate
    property date currentDateBack
    property string currentNom: ''
    property string currentNomBack: ''
    property string currentGenero: 'n'
    property string currentGeneroBack: 'n'
    property string currentFecha: ''
    property string currentFechaBack: ''
    property string currentLugar: ''
    property string currentLugarBack: ''
    property int currentAbsolutoGradoSolar: -1
    property int currentAbsolutoGradoSolarBack: -1
    property int currentGradoSolar: -1
    property int currentGradoSolarBack: -1
    property int currentRotationxAsSol: -1
    property int currentRotationxAsSolBack: -1
    property int currentMinutoSolar: -1
    property int currentMinutoSolarBack: -1
    property int currentSegundoSolar: -1
    property int currentSegundoSolarBack: -1
    property real currentGmt: 0
    property real currentGmtBack: 0
    property real currentLon
    property real currentLonBack
    property real currentLat
    property real currentLatBack
    property real currentAlt: 0
    property real currentAltBack: 0

    property int currentIndexSign: -1
    property int currentIndexSignBack: -1
    property string currentNakshatra: ''
    property string currentNakshatraBack: ''
    property string currentHsys: apps.currentHsys

    property string uAspShow: 'int_red'
    property bool aspShowSelectedInt: false
    property bool aspShowSelectedExt: false

    property string uSon: ''
    property string uSonFCMB: ''
    property string uSonBack: ''

    property string uCuerpoAsp: ''

    property bool enableAnZoomAndPos: true
    property bool isMultiCapturing: false
    property bool isMultiCapturingPlanets: false
    property bool capturing: false

    property var listCotasShowing: []
    property var listCotasShowingBack: []

    property bool enableLoad: true
    property bool enableLoadBack: true

    property int maxAbsPosInt: 1
    property int maxAbsPosExt: 1
    property real dirPrimRot: 0.00

    property int ejeTipoCurrentIndex: -2
    property bool automatic: false
    property bool safeTapa: false
    property bool pointerRotToCenter: false

    //-->ZoomAndPan
    property bool zoomAndPosCentered: pinchArea.m_x1===0 && pinchArea.m_y1===0 && pinchArea.m_y2===0 && pinchArea.m_x2===0 && pinchArea.m_zoom1===0.5 && pinchArea.m_zoom2===0.5 && pinchArea.m_max===6 && pinchArea.m_min===0.5
    property real xs: scaler.xScale
    property real z1: pinchArea.m_zoom1
    property var uZp
    property real uMouseX: 0.0
    property real uMouseY: 0.0
    //<--ZoomAndPan

    //-->Theme
    property string themeName: 'Oscuro'
    property var aSignsColors: ['red', '#FBE103', '#09F4E2', '#0D9FD6','red', '#FBE103', '#09F4E2', '#0D9FD6','red', '#FBE103', '#09F4E2', '#0D9FD6']
    property color bodieColor: '#ffffff'
    property color bodieColorBack: '#ffffff'
    property color bodieBgColor: 'transparent'
    property color bodieBgColorBack: 'transparent'
    property int bodieBgBorderWidth: 0
    property int bodieBgBorderWidthBack: 0
    property color bodieBgBorderColor: "white"
    property color bodieBgBorderColorBack: "white"
    property real bodieBgOpacity: 1.0
    property real bodieBgOpacityExt: 1.0
    property color houseLineColor: 'white'
    property color houseLineColorBack: '#ffffff'
    property bool showSignsCircleColors: true
    property color iconSignColor: "white"
    property color borderSignColor: "white"
    property int borderSignCircleWidth: 2
    property color pointerBgColor:"#000000"
    property color pointerFontColor:"#ffffff"
    property int pointerBorderWidth:3
    property color pointerBorderColor:"#ffffff"
    //<--Theme

    property var aTexts: []
    property alias rectXBackItems: xBackItems
    onVisibleChanged: {
        if(visible){
            centerZoomAndPos()
            //return
            let filePath='/home/ns/gd/Zool/Natalia_S._Pintos.json'
            loadFromFile(filePath, 'sin', true)
        }
    }
    onPosMaxIntChanged: {
        if(posMaxInt===-1)return
        setAreasWidth(true)
    }
    onPosMaxExtChanged: {
        if(posMaxExt===-1)return
        setAreasWidth(false)
    }
    onDraconianaChanged: {
        if(draconiana===1){
            loadDracJson()
            return
        }
        if(draconiana===0){
            draconianaRot=0.00
            signCircle.rot=parseFloat(zm.currentJson.ph.h1.gdec).toFixed(2)
            r.currentJson=r.jsonNoDracBackup
            loadSweJson(JSON.stringify(zm.currentJson, null, 2))
            return
        }
    }
    onEvChanged: {
        //log.lv('EV Cambia!')
        //log.lv('Cuando EV cambia show3D='+app.show3D)
    }
    function setCtxToInit(){
        zm.ev=false
        aspsCircleBack.clear()
        zoolDataView.clearExtData()
        ai.width=r.width
        //ai.d=r.width
        zm.objTapa.opacity=0.0
        aspsCircle.opacity=1.0
        aspsCircle.visible=true
        aspsCircleBack.opacity=0.0
        panelAspectsBack.opacity=0.0

        //zm.t='vn'
        app.t='vn'
        posMaxInt=-1
        posMaxExt=-1
        currentPlanetIndex=-1
        currentPlanetIndexBack=-1
        centerZoomAndPos()
    }
    function setAreasWidth(forInt){
        if(forInt){
            r.objHousesCircleBack.width=ae.width//*0.25
        }else{
            ai.d=ae.d-(zm.planetSizeExt*(posMaxExt)*2)-(zm.planetSizeExt*2)
            r.objHousesCircleBack.width=ae.width//*0.25
        }
        Qt.callLater(r.ajustarCa)
    }
    //Ejecuta una etapa de la carga midiendo el tiempo; si falla, lo anota y sigue
    function etapa(nombre, f){
        let t0=Date.now()
        try{
            f()
            app.proc(nombre+' ('+(Date.now()-t0)+' ms)')
        }catch(e){
            app.proc('ERROR en '+nombre+': '+e+(e.stack?' | '+e.stack:''))
        }
    }
    //-->Círculo de aspectos (ca)
    //Su diámetro lo define el cuerpo más cercano al centro (interior y, con ev, también el
    //exterior): llega justo hasta el borde interno de ese cuerpo, sin taparlo.
    //Cada cuerpo (ZoolMapAs) es un ítem del ancho de su órbita con el glifo pegado al borde,
    //así que el borde interno del glifo está a (ancho/2 - tamaño del cuerpo) del centro.
    function caDiametroIdeal(){
        let minR=-1
        let revisar=function(pc, ps){
            if(!pc)return
            for(let i=0;i<pc.children.length;i++){
                let o=pc.children[i]
                if(!o || o.numAstro===undefined || !o.visible || o.width<=0)continue
                let ri=o.width*0.5-ps
                if(minR<0 || ri<minR)minR=ri
            }
        }
        revisar(planetsCircle, r.planetSizeInt)
        if(r.ev)revisar(planetsCircleBack, r.planetSizeExt)
        if(minR<=0)return -1
        return Math.floor(minR*2-r.planetSizeInt*0.3) //pequeño margen
    }
    function ajustarCa(){
        let d=caDiametroIdeal()
        if(d<=0)return
        //Solo si cambia de verdad: cada cambio de tamaño redibuja las líneas de aspectos
        if(Math.abs(ca.d-d)>2)ca.d=d
    }
    //Al cambiar app.fs (Ctrl++ / Ctrl+-) se recalculan los tamaños de los cuerpos y el círculo
    onFsChanged: {
        r.planetSizeInt=(!r.ev?r.fs*1.5:r.fs)*0.546
        r.planetSizeExt=r.fs*0.546
        tAjustarCa.restart()
    }
    onPlanetSizeIntChanged: tAjustarCa.restart()
    onPlanetSizeExtChanged: tAjustarCa.restart()
    Timer{
        id: tAjustarCa
        interval: 150
        onTriggered: r.ajustarCa()
    }
    //<--Círculo de aspectos (ca)
    onAutomaticChanged: {
        if(automatic){
            tAutoMaticPlanets.currentJsonData=zm.currentData
        }else{
            centerZoomAndPos()
        }
    }
    onCurrentPlanetIndexChanged: {
        zoolDataBodies.currentIndex=currentPlanetIndex
        if(currentPlanetIndex>=0){
            zm.currentPlanetIndexBack=-1
            zm.currentHouseIndexBack=-1
        }
        /*if(sspEnabled){
            if(currentPlanetIndex>=-1&&currentPlanetIndex<10){
                app.ip.opacity=1.0
                app.ip.children[0].ssp.setPlanet(currentPlanetIndex)
            }else{
                app.ip.opacity=0.0
            }
        }*/
        //zoolDataBodies.currentIndex=currentPlanetIndex
        if(currentPlanetIndex>14){
            /*if(currentPlanetIndex===20){
                sweg.objHousesCircle.currentHouse=1
                swegz.sweg.objHousesCircle.currentHouse=1
            }
            if(currentPlanetIndex===16){
                sweg.objHousesCircle.currentHouse=10
                swegz.sweg.objHousesCircle.currentHouse=10
            }*/
        }
    }
    onCurrentPlanetIndexBackChanged: {
        zoolDataBodies.currentIndexBack=currentPlanetIndexBack
        /*if(currentPlanetIndexBack>=0){
            zm.currentPlanetIndex=-1
            zm.currentHouseIndex=-1
        }*/
    }
    onCurrentGmtChanged: {
        //if(zm.currentData===''||app.setFromFile)return
        //xDataBar.currentGmtText=''+currentGmt
        //tReload.restart()
    }
    /*onCurrentGmtBackChanged: {
        //if(app.currentData===''||app.setFromFile)return
        //xDataBar.currentGmtText=''+currentGmtBack
        tReloadBack.restart()
    }*/
    onCurrentDateChanged: {
        //controlsTime.setTime(currentDate)
        //if(app.currentData===''||app.setFromFile)return
        //xDataBar.state='show'
        let a=currentDate.getFullYear()
        let m=currentDate.getMonth()
        let d=currentDate.getDate()
        let h=currentDate.getHours()
        let min=currentDate.getMinutes()
        //xDataBar.currentDateText=d+'/'+parseInt(m + 1)+'/'+a+' '+h+':'+min
        //xDataBar.currentGmtText=''+currentGmt
        tReload.restart()
    }
    //    onCurrentDateBackChanged: {
    //        controlsTimeBack.setTime(currentDateBack)
    //        if(app.t==='trans'){
    //            app.j.loadTransFromTime(app.currentDateBack)
    //        }
    //        //xDataBar.state='show'
    //        let a=currentDateBack.getFullYear()
    //        let m=currentDateBack.getMonth()
    //        let d=currentDateBack.getDate()
    //        let h=currentDateBack.getHours()
    //        let min=currentDateBack.getMinutes()
    //        tReloadBack.restart()
    //    }
    onDirPrimRotChanged: {
        planetsCircleBack.rotation=planetsCircle.rotation-dirPrimRot
        housesCircleBack.rotation=360-dirPrimRot
        zm.objPlanetsCircleBack.setAsOffSetData()
        zoolDataBodies.xbe.loadJsonFromDirPrim(zm.currentJson)
        if(zm.currentPlanetIndexBack >= 0 && app.t==='dirprim' || app.t==='trans'){
            let as=zm.objPlanetsCircleBack.getAs(zm.currentPlanetIndexBack)
            zm.objXIE.setPosAndRot(as.rotation-dirPrimRot, as.width)
        }
        /*if(app.t==='dirprim'){
            planetsCircleBack.rotation=planetsCircle.rotation-dirPrimRot
            housesCircleBack.rotation=360-dirPrimRot
        }
        if(dirPrimRot===0){
            //planetsCircleBack.rotation=0-signCircle.rot//planetsCircle.rotation
            //housesCircleBack.rotation=0//360-signCircle.rot
        }*/
    }
    onEnableAnZoomAndPosChanged: {
        tEnableAnZoomAndPos.restart()
    }
    Behavior on opacity{NumberAnimation{duration: 1500}}
    //    Rectangle{
    //        anchors.fill: parent
    //        color: 'yellow'
    //    }
    Item{id:xuqp}
    MouseAreaView{
        id: dragAreaBack
        hoverEnabled: true
        drag.target: rect
        drag.filterChildren: true
        width: xMed.width*2//*0.5
        height: xMed.height*2//*0.75
        v:0
        bw:30
        acceptedButtons: Qt.AllButtons;
        anchors.centerIn: parent
        //anchors.horizontalCenterOffset: r.width*0.5
        //anchors.verticalCenterOffset: r.width*0.5
        onClicked: {
            click(mouse)
        }
        onDoubleClicked: {
            doubleClick(mouse)
        }
    }
    function click(mouse){
        apps.zFocus='xMed'

        if (mouse.button === Qt.LeftButton   && (mouse.modifiers & Qt.ControlModifier)) {
            apps.xAsShowIcon=!apps.xAsShowIcon
        }else{
            if (mouse.button === Qt.RightButton) {

                //menuRuedaZodiacal.uX=mouseX
                //menuRuedaZodiacal.uY=mouseY
                //menuRuedaZodiacal.isBack=false
                menuRuedaZodiacal.popup()
            }else{
                //apps.xAsShowIcon=!apps.xAsShowIcon
            }
        }
    }
    function doubleClick(mouse){
        centerZoomAndPos()
    }
    Item{
        id: xBackItems
        width: 100
        height: 100
        anchors.centerIn: parent
        anchors.horizontalCenterOffset: r.width*0.5
        anchors.verticalCenterOffset: r.height*0.5
        //visible: false
        ZoolMapAspsView{
            id: panelAspects
            //Runik/TV: abajo a la izquierda de la ventana; si el panel izquierdo está
            //abierto se corre a su derecha para no taparlo. Se muestra cuando la carta ya cargó.
            anchors.bottom: parent.bottom
            anchors.left: parent.left
            anchors.leftMargin: xLatIzq.visible?xLatIzq.width:0
            parent: capa101
            z: 1000
            //Se oculta con opacity (no con visible): load() no carga aspectos si visible es false
            property bool mostrar: r.currentJson!==undefined && r.currentJson!==null && !tapa.visible
            opacity: mostrar?1.0:0.0
            enabled: mostrar
            //visible: false
            //visible: r.objectName==='sweg'
        }
        ZoolMapAspsViewBack{
            id: panelAspectsBack
            anchors.top: parent.top
            anchors.topMargin: !apps.showAspPanelBack?0:height*0.5-(app.fs)
            parent: xMed
            anchors.left: parent.left
            anchors.leftMargin: width
            transform: Scale{ xScale: -1 }
            rotation: 180
            //z: panelAspects.z+1
            visible: planetsCircleBack.visible
        }
    }
    //    Flickable{
    //        id: flick
    //        anchors.fill: parent
    Item{
        id: container
        width: parent.width
        height: parent.height
        anchors.centerIn: parent
        anchors.horizontalCenterOffset: 0-parent.width*0.5
        anchors.verticalCenterOffset: 0-parent.height*0.5
        Rectangle {
            id: rect
            border.width: 0
            width: r.width*2
            height: width
            border.color: '#ff8833'
            color: 'transparent'
            antialiasing: true
            //x:(parent.width-width)/2
            transform: Scale {
                id: scaler
                origin.x: pinchArea.m_x2
                origin.y: pinchArea.m_y2
                xScale: pinchArea.m_zoom2
                yScale: pinchArea.m_zoom2
                Behavior on origin.x{enabled: !r.isMultiCapturing; NumberAnimation{duration: r.enableAnZoomAndPos?2500:1}}
                Behavior on origin.y{enabled: !r.isMultiCapturing; NumberAnimation{duration: r.enableAnZoomAndPos?2500:1}}
                Behavior on xScale{enabled: !r.isMultiCapturing; NumberAnimation{duration: r.enableAnZoomAndPos?2500:1}}
                Behavior on yScale{enabled: !r.isMultiCapturing; NumberAnimation{duration: r.enableAnZoomAndPos?2500:1}}
            }
            Behavior on x{enabled: !r.isMultiCapturing; NumberAnimation{duration: r.enableAnZoomAndPos?2500:1}}
            Behavior on y{enabled: !r.isMultiCapturing; NumberAnimation{duration: r.enableAnZoomAndPos?2500:1}}
            Timer{
                id: tReload
                running: false
                repeat: false
                interval: 100
                onTriggered: {
                    let j=getCurrentParamsWithNewTime(zm.currentDate)
                    j.params.gmt=r.currentGmt
                    r.safeTapa=true
                    r.load(j)
                }
            }
            Timer{
                id: tReloadBack
                running: false
                repeat: false
                interval: 100
                onTriggered: {
                    app.j.setNewTimeJsonFileDataBack(zm.currentDateBack)
                    app.j.runJsonTempBack()
                }
            }
            Timer{
                id: tUpdateGUI
                running: true
                repeat: true
                interval: 1000
                onTriggered: {
                    zm.updateGui()
                }
            }
            PinchArea {
                id: pinchArea
                anchors.fill: parent

                property real m_x1: 0
                property real m_y1: 0
                property real m_y2: 0
                property real m_x2: 0
                property real m_zoom1: 1.0//0.5
                property real m_zoom2: 1.0//0.5
                property real m_max: 6
                property real m_min: 0.75//1.0//0.5

                onPinchStarted: {
                    console.log("Pinch Started")
                    m_x1 = scaler.origin.x
                    m_y1 = scaler.origin.y
                    m_x2 = pinch.startCenter.x
                    m_y2 = pinch.startCenter.y
                    rect.x = rect.x + (pinchArea.m_x1-pinchArea.m_x2)*(1-pinchArea.m_zoom1)
                    rect.y = rect.y + (pinchArea.m_y1-pinchArea.m_y2)*(1-pinchArea.m_zoom1)
                }
                onPinchUpdated: {
                    console.log("Pinch Updated")
                    m_zoom1 = scaler.xScale
                    var dz = pinch.scale-pinch.previousScale
                    var newZoom = m_zoom1+dz
                    if (newZoom <= m_max && newZoom >= m_min) {
                        m_zoom2 = newZoom
                    }
                }
                Timer{
                    id: tEnableAnZoomAndPos
                    running: false
                    repeat: false
                    interval: 1500
                    onTriggered: r.enableAnZoomAndPos=true
                }
                MouseAreaView{
                    id: dragArea
                    hoverEnabled: true
                    anchors.fill: parent
                    drag.target: rect
                    drag.filterChildren: true
                    v: xZoolMap.showDevLines?2:0
                    bw: xZoolMap.showDevLines?10:0
                    bc: xZoolMap.showDevLin?'blue':'transparent'
                    bgc: '#ff8833'
                    onWheel: {
                        let sent=wheel.angleDelta.y > 0
                        //Pasos según el giro (una muesca = 120); el zoom es multiplicativo
                        let pasos=Math.max(1, Math.abs(wheel.angleDelta.y)/120)
                        setZoom(sent, mouseX, mouseY, pasos)
                        let jsonNot={}
                        jsonNot.id='onWheel'
                        jsonNot.text='mouseX: '+mouseX+' xLatIzq.width: '+xLatIzq.width
                        //zpn.addNot(jsonNot, true, 20000)
                        r.uMouseX=mouseX
                        r.uMouseY=mouseY
                        /*return
                        r.enableAnZoomAndPos=false
                        pinchArea.m_x1 = scaler.origin.x
                        pinchArea.m_y1 = scaler.origin.y
                        pinchArea.m_zoom1 = scaler.xScale
                        pinchArea.m_x2 = mouseX
                        pinchArea.m_y2 = mouseY

                        var newZoom
                        if (wheel.angleDelta.y > 0) {
                            newZoom = pinchArea.m_zoom1+0.1
                            if (newZoom <= pinchArea.m_max) {
                                pinchArea.m_zoom2 = newZoom
                            } else {
                                pinchArea.m_zoom2 = pinchArea.m_max
                            }
                        } else {
                            newZoom = pinchArea.m_zoom1-0.1
                            if (newZoom >= pinchArea.m_min) {
                                pinchArea.m_zoom2 = newZoom
                            } else {
                                pinchArea.m_zoom2 = pinchArea.m_min
                            }
                        }
                        rect.x = rect.x + (pinchArea.m_x1-pinchArea.m_x2)*(1-pinchArea.m_zoom1)
                        rect.y = rect.y + (pinchArea.m_y1-pinchArea.m_y2)*(1-pinchArea.m_zoom1)
                        //console.debug(rect.width+" -- "+rect.height+"--"+rect.scale)
                        */
                    }
                    acceptedButtons: Qt.AllButtons;
                    onClicked: {
                        click(mouse)
                    }
                    onDoubleClicked: {
                        doubleClick(mouse)
                    }
                    Rectangle{
                        width: 4
                        height: parent.height*4
                        color: 'blue'
                        anchors.centerIn: parent
                        visible: xZoolMap.showDevLines
                        Rectangle{
                            width: parent.parent.width*4
                            height: 4
                            color: 'blue'
                            anchors.centerIn: parent
                        }
                    }
                    //                    MouseAreaView{
                    //                        anchors.fill: parent
                    //                        acceptedButtons: Qt.AllButtons;
                    //                        bgc: 'green'
                    //                        //z:parent.z-1
                    //                        onClicked: {
                    //                            apps.zFocus='xMed'
                    //                            if (mouse.button === Qt.RightButton) {

                    //                                //menuRuedaZodiacal.uX=mouseX
                    //                                //menuRuedaZodiacal.uY=mouseY
                    //                                //menuRuedaZodiacal.isBack=false
                    //                                menuRuedaZodiacal.popup()
                    //                            }
                    //                        }
                    //                        onDoubleClicked: {
                    //                            centerZoomAndPos()
                    //                        }
                    //                    }

                }
            }
            Item{
                id: xSweg
                width: r.width//*0.25
                height: width
                anchors.centerIn: parent
                //anchors.horizontalCenterOffset: 0-parent.width*0.25
                //anchors.verticalCenterOffset: 0-r.height//*0.15
                Rectangle{
                    id: bg
                    width: parent.width*10
                    height: width
                    color: backgroundColor
                    //visible: signCircle.v
                }
                //BackgroundImages{id: backgroundImages}
                ZoolMapAspsCircle{
                    id: aspsCircleBack
                    z: r.lastAspShowed==='ext'?aspsCircle.z+1:aspsCircle.z-1
                    isExt: true
                    width:ca.width
                    rotation: signCircle.rot - 90
                    opacity: r.lastAspShowed==='ext'?1.0:0.25
                }
                ZoolMapAspsCircle{
                    id: aspsCircle
                    width:ca.width
                    rotation: signCircle.rot - 90
                    opacity: r.lastAspShowed==='int'?1.0:0.25
                }
                Rectangle{
                    id: xz
                    anchors.fill: parent
                    color: 'transparent'
                    visible: false
                    Circle{
                        id: cc
                        d: zm.objAspsCircle.width
                        c: '#FF8833' //Esto se vera únicamente si el item de id:xz es visible.
                    }
                    Circle{
                        id: ae
                        d: r.width//r.ev?r.width:0
                        c: 'transparent'
                        property int w: 100
                    }
                    Circle{
                        id: ai
                        //d: !r.ev?r.width:ae.width-ae.w*2
                        d: !r.ev?r.width:r.width-(zm.planetSizeInt*(r.maxAbsPosExt+1)*2)-zm.planetSizeInt*2
                        c: 'transparent'
                        //opacity: 0.5
                        property int w: 10
                        onDChanged: {
                            if(d>ae.d){
                                ai.d=ae.d
                            }
                        }
                        onWidthChanged: {
                            if(width>ae.width){
                                ai.width=ae.width
                            }
                        }
                        Circle{
                            id:bgAi
                            anchors.fill: parent
                            color: r.bodieBgColor
                        }
                        Circle{
                            id: ca
                            d: 0//signCircle.width-(signCircle.w*2)-(zm.planetSizeInt*(r.maxAbsPosInt+1)*2)//signCircle.width-(signCircle.w*2)-parent.w
                            color: 'transparent'//apps.backgroundColor
                            property bool spsInt: false
                            onDChanged: {
                                if(d<app.fs*2){
                                    if(!ca.spsInt){
                                        ca.spsInt=true
                                        //zpn.log('Set planet size Int.')
                                        zm.setPlanetsSize(false, 0)
                                    }else{
                                        ca.spsInt=false
                                        //zpn.log('Set planet size Ext.')
                                        zm.setPlanetsSize(true, 0)
                                    }
                                    //ca.spsInt=!ca.spsInt

                                }
                            }
                        }
                    }

                    /*
                    Circle{
                        id: c100
                        d: signCircle.width-(signCircle.w*2)-(zm.planetSizeInt*(r.maxAbsPosInt+1)*2)
                        c: 'red'
                        bc: 'yellow'
                        bw: 10
                        parent: signCircle
                        z: signCircle.z+1
                        SequentialAnimation on opacity{
                            running: true
                            loops: Animation.Infinite
                            ScriptAction{
                                script: c100.visible=true
                            }
                            PauseAnimation {
                                duration: 500
                            }
                            ScriptAction{
                                script: c100.visible=false
                            }
                            PauseAnimation {
                                duration: 500
                            }
                        }
                        Text{
                            text: ''+r.maxAbsPosInt
                            color: 'white'
                            font.pixelSize: app.fs*4
                            anchors.centerIn: parent
                        }
                    }
                    */

                    /*
                    Circle{
                        id: c101
                        d: r.width//signCircle.width-(signCircle.w*2)-(zm.planetSizeInt*(r.maxAbsPosInt+1)*2)
                        c: 'red'
                        bc: 'yellow'
                        bw: 10
                        parent: signCircle
                        z: signCircle.z+1
                        SequentialAnimation on opacity{
                            running: true
                            loops: Animation.Infinite
                            ScriptAction{
                                script: c101.visible=true
                            }
                            PauseAnimation {
                                duration: 500
                            }
                            ScriptAction{
                                script: c101.visible=false
                            }
                            PauseAnimation {
                                duration: 500
                            }
                        }
                        Text{
                            text: ''+r.maxAbsPosInt
                            color: 'white'
                            font.pixelSize: app.fs*4
                            anchors.centerIn: parent
                        }
                    }
                    */
                }

                //ZoolMapHousesCircle{id: housesCircle; width: ai.width; z:ai.z+1}

                ZoolMapHousesCircle{id: housesCircleBack; width: ai.width; isExt: true}
                ZoolMapSignCircle{
                    id: signCircle
                    width: ai.width-r.housesNumWidth*2-r.housesNumMargin*2
                    onWidthChanged:{
                        //aspsCircle.visible=false
                        //tSetAspsCircleWidth.restart()
                    }
                    Timer{
                        id: tSetAspsCircleWidth
                        running: false
                        repeat: false
                        interval: 1000
                        onTriggered: {
                            //zm.resizeAspsCircle(r.isBack)
                            //zm.objTRAC.restart()

                            /*r.maxAbsPosInt=planetsCircle.getMaxAsAbsPos()
                            aspsCircle.visible=true
                            ca.d=signCircle.width-(signCircle.w*2)-(zm.planetSizeInt*(r.maxAbsPosInt+1)*2)
                            zm.objTapa.opacity=1.0
                            zm.hideTapa()*/
                        }
                    }
                }

                //Container Grados
                Item{
                    id: xNL1
                    width: zm.objSignsCircle.width-(zm.zodiacBandWidth*2)
                    height: width
                    anchors.centerIn: parent
                    NumberLines{parent: apps.numberLinesMode===0?xNL1:xNL2; visible: apps.showNumberLines}
                }
                Rectangle{
                    id:bgPCB
                    width: planetsCircleBack.width
                    height: width
                    color: 'transparent'//r.bodieBgColorBack
                    radius: width*0.5
                    anchors.centerIn: parent
                    ZoolMapPlanetsCircle{id: planetsCircleBack; width: ae.width-r.housesNumWidth*2-r.housesNumMargin*2; z:ai.z+5; isBack: true; visible: r.ev}
                }
                Rectangle{
                    id:bgPC
                    width: signCircle.width
                    height: width
                    color: 'transparent'//r.bodieBgColor
                    radius: width*0.5
                    anchors.centerIn: parent
                    ZoolMapHousesCircle{id: housesCircle; width: ai.width; wbgc: ca.d}
                    ZoolMapPlanetsCircle{id: planetsCircle; width: signCircle.width-signCircle.w*2; z: ai.z+4;}
                }

                Item{
                    id: xNL2
                    width: zm.objSignsCircle.width-(zm.zodiacBandWidth*2)
                    height: width
                    anchors.centerIn: parent
                }
                ZoolMapNakshatraView{id: nakshatraView; width: ca.width; z: aspsCircle.z+1}
                Rectangle{
                    id: capaFront
                    width: parent.width
                    height: width
                    color: 'transparent'
                    border.width: 10
                    border.color: 'red'
                    visible: false
                    Rectangle{
                        id: ejeAbstractBodie
                        width: parent.width
                        height: 1
                        anchors.centerIn: parent
                        rotation: -30
                        Rectangle{
                            width: r.planetSizeInt
                            height: width
                            radius: width*0.5
                            color: 'blue'
                            anchors.verticalCenter: parent.verticalCenter
                            MouseArea{
                                anchors.fill: parent
                                onClicked: {
                                    //var globalCoordinates = parent.mapToGlobal(parent.x-parent.width*0.5, parent.y-parent.height*0.5)
                                    //var mouseP = Qt.point();
                                    //var mapped =
                                    var globalCoordinates = parent.mapToItem(capaFront, parent.x, parent.y);
                                    let s="X: " + globalCoordinates.x + " y: " + globalCoordinates.y
                                    let nx= globalCoordinates.x+25
                                    let ny= globalCoordinates.y-25
                                    s+='\nnx:'+nx+'\nny:'+ny
                                    zm.objAsInfoView.text=s
                                    zm.setPos(nx, ny, ejeAbstractBodie.rotation)
                                }
                            }
                        }
                    }
                }
                /*Rectangle{
                    id: aspNameView
                    width: aspNameText.contentWidth+app.fs*0.25
                    height: aspNameText.contentHeight+app.fs*0.25
                    color: apps.backgroundColor
                    border.width: 1
                    border.color: apps.fontColor
                    radius: app.fs*0.1
                    anchors.centerIn: parent
                    property string n: ''
                    opacity: n===''?0.0:1.0
                    Text{
                        id: aspNameText
                        text:'<b>'+parent.n+'</b>'
                        font.pixelSize: app.fs*0.5
                        color: apps.fontColor
                        anchors.centerIn: parent
                    }
                }*/
                XIndic{id: xIndicExt; isExt: true}
                XIndic{id: xIndicInt}
                Item{
                    id: capaMods
                    anchors.fill: parent
                }
                /*
                EclipseCircle{
                    id: eclipseCircle
                    width: housesCircle.width
                    height: width
                }
                Rectangle{
                    width: 3
                    height: r.height*2
                    color: apps.fontColor
                    anchors.centerIn: parent
                    visible: app.showCenterLine
                }
                Rectangle{
                    width: r.height*2
                    height: 3
                    color: apps.fontColor
                    anchors.centerIn: parent
                    visible: app.showCenterLine
                }
                ZoolAutoPanZoom{id:zoolAutoPanZoom}
                */
            }

            Rectangle{
                id: centro
                width: 1
                height: width
                anchors.centerIn: parent
            }

        }

        /*ZoolMap3D{
            id: z3d
            width: r.width
            height: r.height
            anchors.centerIn: parent
            parent: capa101
        }*/
    }
    Rectangle{
        id: xFrontItems
        //anchors.fill: xBackItems
        border.width: xZoolMap.showDevLines?50:0
        color: xZoolMap.showDevLines?'white':'transparent'
        border.color: 'red'
        width: xMed.width
        height: r.height
        anchors.centerIn: parent
        Rectangle{
            anchors.fill: parent
            color: 'black'
            visible: zev.zoom===5.0
        }
        Text{
            text: 'xFrontItems'
            font.pixelSize: app.fs*4
            anchors.centerIn: parent
            visible: xZoolMap.showDevLines
        }
        ZoolElementsView{id: zoolElementsView}
    }
    ZoolMapAsInfoView{
        id: zoolMapAsInfoView
        width: xLatDer.width
        anchors.bottom: parent.bottom
        parent: xLatDer
    }
    ZoolMultiCap{id: zoolMultiCap}
    Rectangle{
        width: txtMod.contentWidth+app.fs
        height: txtMod.contentHeight+app.fs
        color: apps.fontColor
        anchors.centerIn: parent
        anchors.verticalCenterOffset: app.fs*3
        visible: apps.dev
        Text{
            id: txtMod
            text: app.t+r.ejeTipoCurrentIndex
            font.pixelSize: app.fs
            color: apps.backgroundColor
            anchors.centerIn: parent
        }
    }

    //IMPORTANTE. No es visible. No eliminar.
    Rectangle{
        id: aiPlanets
        width: zm.objSignsCircle.width-(zm.objSignsCircle.w*2)-(zm.planetSizeInt*r.posMaxInt*2)//currentMinPlanetsWidth
        height: width
        color: 'transparent'
        border.width: 10
        border.color: 'yellow'
        radius: width*0.5
        opacity: 0.0
        anchors.centerIn: parent
        Rectangle{
            radius: width*0.5
            anchors.fill: parent
            color: 'red'
            opacity: 0.5
        }
    }
    Rectangle{
        id: tapa
        width: r.width*4
        height: width
        color: apps.backgroundColor
        anchors.centerIn: parent
        visible: false
        onOpacityChanged:{
            if(opacity===0.0){
                visible=false
                //opacity=1.0
            }
        }
        Behavior on opacity{NumberAnimation{duration: 250}}
        Timer{
            running: (tapa.visible && tapa.opacity>0.0) || tapa.opacity>0.0
            repeat: true
            interval: 5000
            onTriggered: {
                //log.lv('Ocultando tapa: opacity: '+tapa.opacity+' visible: '+tapa.visible)
                tapa.opacity=0.0
                tapa.visible=false
                r.opacity=1.0
            }
        }
        MouseArea{
            anchors.fill: parent
            onClicked: tapa.visible=false
        }
        Row{
            anchors.centerIn: parent
            Text{
                text: '<b>Cargando</b>'
                font.pixelSize: app.fs
                color: apps.fontColor

            }
            Item{
                width: app.fs*2
                height: txtTapa.contentHeight
                anchors.bottom: parent.bottom
                Text{
                    id: txtTapa
                    text: '<b>.</b>'
                    font.pixelSize: app.fs
                    color: apps.fontColor
                    anchors.bottom: parent.bottom
                    SequentialAnimation{
                        running: tapa.visible
                        loops: Animation.Infinite
                        ScriptAction{
                            script: txtTapa.text='<b>.</b>'
                        }
                        PauseAnimation {
                            duration: 500
                        }
                        ScriptAction{
                            script: txtTapa.text='<b>..</b>'
                        }
                        PauseAnimation {
                            duration: 500
                        }
                        ScriptAction{
                            script: txtTapa.text='<b>...</b>'
                        }
                        PauseAnimation {
                            duration: 500
                        }
                        ScriptAction{
                            script: txtTapa.text='<b></b>'
                        }
                        PauseAnimation {
                            duration: 500
                        }
                    }
                }

            }
        }
    }
    Timer{
        id: tAutoMaticPlanets
        running: r.automatic
        repeat: true
        interval: 10000
        property string currentJsonData: ''
        onTriggered: {
            //            if(tAutoMaticPlanets.currentJsonData!==zm.currentData){
            //                //tAutoMaticPlanets.stop()
            //                //return
            //            }
            if(zm.currentPlanetIndex<21){
                zm.currentPlanetIndex++
            }else{
                zm.currentPlanetIndex=-1
                zm.currentHouseIndex=-1
            }
        }
    }
    /*Timer {
        id: tResizeAspCircle
        interval: 3000
        running: false
        repeat: false
        onTriggered: {
            resizeAspCircle()
        }
    }*/
    Component.onCompleted: {
        if(!apps)return
        setTheme(apps.zmCurrenThemeIndex)
    }
    //Zool v6: tema oscuro fijo. No hay más temas ni colores para elegir.
    function nextTheme(){}
    function setTheme(i){
        r.bodieColor='#ffffff'
        r.bodieColorBack='#ffffff'
        r.bodieBgColor='transparent'
        r.bodieBgColorBack='transparent'
        r.bodieBgBorderWidth=0
        r.bodieBgBorderWidthBack=0
        r.bodieBgOpacity=1.0
        r.bodieBgOpacityExt=1.0
        r.bodieBgBorderColor='#ffffff'
        r.bodieBgBorderColorBack='#ffffff'
        r.houseLineColor='#ffffff'
        r.houseLineColorBack='#ffffff'
        r.showSignsCircleColors=true //colores de los signos de la rueda
        r.iconSignColor='#ffffff'
        r.borderSignColor='#ffffff'
        r.borderSignCircleWidth=1
        r.pointerBgColor='#000000'
        r.pointerFontColor='#ffffff'
        r.pointerBorderWidth=1
        r.pointerBorderColor='#ffffff'
        r.themeName='Oscuro'
    }

    //-->Load Data
    function load(j){
        let panelZFEM=zsm.getPanelSiExiste('ZoolFileExtDataManager')
        if(panelZFEM)panelZFEM.clear()
        if(r.loadingJsonInt)return
        //console.log('Ejecutando ZoolMap.load()...')
        r.dirPrimRot=0
        r.draconiana=-1
        r.planetSizeInt=(!r.ev?app.fs*1.5:app.fs)*0.546

        for(var i=0;i<xuqp.children.length;i++){
            xuqp.children[i].destroy(0)
        }
        let vd=j.params.d
        let vm=j.params.m
        let va=j.params.a
        let vh=j.params.h
        let vmin=j.params.min
        let vgmt=j.params.gmt
        let vlon=j.params.lon
        let vlat=j.params.lat
        let valt=0.0
        if(j.params.alt){
            valt=j.params.alt
        }
        let d = new Date(Date.now())
        let ms=d.getTime()
        let hsys=j.params.hsys?j.params.hsys:apps.currentHsys
        if(j.params.hsys)hsys=j.params.hsys
        r.fileData=JSON.stringify(j)
        let nswej=getSweJson(va, vm, vd, vh, vmin, vgmt, vlon, vlat, valt, hsys)
        r.jsonNoDracBackup=nswej
        loadSweJson(JSON.stringify(nswej))
        r.loadingJsonInt=false
        app.t=j.params.t
    }
    function loadBack(j){
        //console.log('Ejecutando SweGraphic.load()...')
        zm.ev=true
        r.dirPrimRot=0
        r.planetSizeExt=app.fs*0.546
        for(var i=0;i<xuqp.children.length;i++){
            xuqp.children[i].destroy(0)
        }
        let params
        params=j.params

        let vd=params.d
        let vm=params.m
        let va=params.a
        let vh=params.h
        let vmin=params.min
        let vgmt=params.gmt
        let vlon=params.lon
        let vlat=params.lat
        let valt=0.0
        if(params.alt){
            valt=params.alt
        }
        let d = new Date(Date.now())
        let ms=d.getTime()
        let hsys=apps.currentHsys
        r.currentFechaBack=vd+'/'+vm+'/'+va
        if(params.hsys)hsys=params.hsys
        r.fileDataBack=JSON.stringify(j)
        let nswej=getSweJson(va, vm, vd, vh, vmin, vgmt, vlon, vlat, valt, hsys)
        loadSweJsonBack(JSON.stringify(nswej))
        r.loadingJsonExt=false
        app.t=j.params.t
    }
    function loadBackFromArgs(nom, vd, vm, va, vh, vmin, vgmt, vlat, vlon, valt, vCiudad, edad, tipo, hsys, ms, vAtRigth) {
        r.dirPrimRot=0
        if(!r.lockEv){
            r.ev=false
        }
        r.lockEv=false
        let d=new Date(Date.now())
        let numEdad=getEdad(parseInt(va), parseInt(vm), parseInt(vd), parseInt(vh),
                            parseInt(vmin))
        let stringEdad=(''+edad).indexOf('NaN')<0?edad:''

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
        extId+='_'+tipo
        extId+='_'+hsys

        let js='{"params":{"t":"'+tipo+'","ms":'+ms+',"n":"'+nom+'","d":'+vd+',"m":'+vm+',"a":'+va+',"h":'+vh+',"min":'+vmin+',"gmt":'+vgmt+',"lat":'+vlat+',"lon":'+vlon+',"alt":'+valt+',"c":"'+vCiudad+'", "hsys":"'+hsys+'", "extId":"'+extId+'"}}'
        //if(true)log.lv('Json loadBackFromArg(): '+JSON.stringify(JSON.parse(js)))
        //if(apps.dev)log.lv('Json fallado: loadBack( '+nom+',  '+vd+',  '+vm+',  '+va+',  '+vh+',  '+vmin+',  '+vgmt+',  '+vlat+',  '+vlon+',  '+valt+',  '+vCiudad+',  '+edad+',  '+tipo+',  '+hsys+',  '+ms+',  '+vAtRigth+')')

        //if(apps.dev)log.lv('Json fallado: loadBack(...) json: '+js)

        //log.lv('1029 js: '+js)
        let json=JSON.parse(js)

        /*let extIdExist=zfdm.isExtId(extId)
        if(apps.dev && extIdExist)log.lv('ExtId ya existe. extIdExist='+extIdExist)
        let isExtIdInAExtsIds=app.aExtsIds.indexOf(extId)>=0?true:false
        if(apps.dev && isExtIdInAExtsIds)log.lv('ExtId ya estan en aExtsIds. isExtIdInAExtsIds='+isExtIdInAExtsIds)
        if(!extIdExist && !isExtIdInAExtsIds){
            //zfdm.addExtData(json)
            zm.loadBack(json)
        }else{
            if(apps.dev)log.lv('ExtId ya existe.')
            let extJson={}
            extJson.params=zfdm.getExtData(extId)
            if(apps.dev)log.lv('Cargando ExtData...\n'+JSON.stringify(extJson, null, 2))
            zm.loadBack(extJson)
        }*/
        zm.loadBack(json)
        let aL=zoolDataView.atLeft
        let aR=vAtRigth
        //if(vAtRigth===[]){
        if(tipo==='sin'){
            aR.push('<b>'+nom+'</b>')
            aL.reverse()
        }
        if(tipo==='rs')aR.push(edad)
        aR.push(''+vd+'/'+vm+'/'+va)
        aR.push(''+vh+':'+vmin+'hs')
        aR.push('<b>GMT:</b> '+vgmt)
        aR.push('<b>Ubicación:</b> '+vCiudad)
        aR.push('<b>Lat:</b> '+parseFloat(vlat).toFixed(2))
        aR.push('<b>Lon:</b> '+parseFloat(vlon).toFixed(2))
        aR.push('<b>Alt:</b> '+valt)
        //}
        let strSep=''
        if(tipo==='sin'){
            strSep='Sinastría'
        }
        if(tipo==='rs')strSep='Rev. Solar '+va
        if(tipo==='trans')strSep='Tránsitos'
        if(tipo==='dirprim')strSep='Dir. Primarias'
        zoolDataView.setDataView(strSep, aL, aR)
        //zoolDataView.uExtIdLoaded=extId
        if(!r.lockEv){
            r.ev=true
        }
        r.lockEv=false
    }
    function getSweJson(a0, m0, d0, h0, min0, gmt0, lon, lat, alt, hsys){
        //Runik: efemérides en AppData/ephe
        swe.setSwePath(app.sweFolder)
        //Hora local -> UT, así se aceptan GMT con fracciones (ej. 5.5). A Swe se le pasa gmt 0.
        let ut=new Date(Date.UTC(a0, m0-1, d0, h0, min0)-parseFloat(gmt0)*3600000)
        let a=ut.getUTCFullYear(), m=ut.getUTCMonth()+1, d=ut.getUTCDate(), h=ut.getUTCHours(), min=ut.getUTCMinutes()
        let gmt=0
        let jNN={}
        //Runik: getHousesPos(..., lat, lon, ...)
        let j=JSON.parse(swe.getHousesPos(a, m, d, h, min, gmt, lat, lon, alt, hsys))
        //j.ph=
        j.pc={}
        //Runik: Swe devuelve rsgdeg (no rsdeg) en las casas
        for(var ih=1;ih<=12;ih++){
            if(j.ph['h'+ih] && j.ph['h'+ih].rsdeg===undefined)j.ph['h'+ih].rsdeg=j.ph['h'+ih].rsgdeg
        }
        let aHousesPos=getJsonPhToArray(j.ph)
        //log.lv('aHousesPos: '+aHousesPos)
        for(var i=0;i<r.aIndexSweBodies.length;i++){
            let jb=JSON.parse(swe.getBodiePosJson(r.aIndexSweBodies[i], a, m, d, h, min, gmt, lon, lat, alt))
            jb['nom']=r.aBodies[i]
            //Runik: Swe devuelve isRetro (bool); Zool usa retro===0 para retrógrado
            if(jb.retro===undefined)jb.retro=jb.isRetro?0:1
            jb.ih=getHouseIndexFromArrayDegs(jb.gdec-j.ph.h1.gdec, aHousesPos)
            //jb['ih']=1
            jb.dh=jb.ih

            if(i===11){
                jNN=jb
            }
            j.pc['c'+i]=jb
        }
        j.pc.c10.gdec=j.pc.c11.gdec+180.00
        if(j.pc.c10.gdec>=360.00){
            j.pc.c10.gdec=j.pc.c10.gdec-360.00
        }
        j.pc.c10.gdeg=j.pc.c10.gdec
        j.pc.c10.ih=j.pc.c11.ih-6
        if(j.pc.c10.ih<=0){
            j.pc.c10.ih=j.pc.c10.ih+12
        }
        j.pc.c10.is=getIndexSign(j.pc.c10.gdec)
        j.params={}
        j.params.sd=''+d0+'/'+m0+'/'+a0+' '+h0+':'+min0
        j.params.d=d0
        j.params.m=m0
        j.params.a=a0
        j.params.h=h0
        j.params.min=min0
        j.params.gmt=gmt0
        j.params.lat=lat
        j.params.lon=lon
        j.params.alt=alt
        j.params.hsys=hsys
        //log.lv('json: '+JSON.stringify(j, null, 2))
        console.log('apps.url: '+apps.url)
        return j
    }
    function loadSweJson(json){
        r.dirPrimRot=0
        if(!r.safeTapa){
            tapa.visible=true
            tapa.opacity=1.0
        }
        var scorrJson=json.replace(/\n/g, '')
        aspsCircle.clear()
        //zsm.getPanel('ZoolRevolutionList').clear()
        //zsm.getPanel('ZoolRevolutionList').clear()
        //planetsCircleBack.visible=false
        if(!r.lockEv){
            r.ev=false
        }
        r.lockEv=false
        apps.urlBack=''
        //panelAspectsBack.visible=false
        r.currentPlanetIndex=-1
        r.currentPlanetIndexBack=-1
        r.currentHouseIndex=-1
        r.currentHouseIndexBack=-1
        r.currentPlanetIndex=-1
        r.currentHouseIndex=-1

        var j=JSON.parse(scorrJson)
        j=zm.json(j)
        //if(zoolMap3D)zoolMap3D.zm3d.loadData(j)
        if(zoolMap3D)zoolMap3D=null

        let nATexts=[]
        for(var i=0;i<Object.keys(j.pc).length;i++){
            nATexts.push('')
        }
        r.aTexts=nATexts
        r.currentJson=j

        //-->ZoolMap
        //Cada etapa se mide y, si falla, se anota en el informe (F12) y se sigue con la próxima:
        //antes un error en una etapa cortaba la carga y no se mostraban, por ejemplo, los datos de arriba.
        r.etapa('Rueda: signos', function(){ signCircle.rot=parseFloat(j.ph.h1.gdec).toFixed(2) })
        r.etapa('Rueda: casas', function(){ housesCircle.loadHouses(j) })
        r.etapa('Rueda: cuerpos', function(){ planetsCircle.loadJson(j) })
        r.etapa('Rueda: aspectos', function(){ aspsCircle.load(j) })
        r.etapa('Lista derecha', function(){ zoolDataBodies.loadJson(j) })
        r.etapa('Elementos', function(){ zoolElementsView.load(j, false) })
        r.etapa('Panel de aspectos', function(){
            let jsonAsps=aspsCircle.getAsps(j)
            panelAspects.load(jsonAsps)
        })
        r.etapa('Nakshatra', function(){ r.currentNakshatra=nakshatraView.getNakshatraName(nakshatraView.getIndexNakshatra(j.pc.c1.gdec)) })

        r.etapa('Posición y Asc', function(){
            zm.setPos(0, 0, 0)
            let o1=j.ph['h1']
            zm.uAscDegree=parseInt(o1.rsgdeg)
        })

        //Antes se abría el panel de Numerología (más de 3000 líneas) en cada carga solo para
        //pasarle la fecha; ahora solo si ya está abierto. Al abrirse toma la fecha del mapa.
        r.etapa('Numerología', function(){
            let panel=zsm.getPanelSiExiste('ZoolNumPit')
            let date= new Date(j.params.a, j.params.m-1, j.params.d, j.params.h, j.params.min)
            if(panel)panel.setCurrentDate(date)
        })


        //log.lv('Dato: '+panel.objectName)
        //<--ZoolMap

        //ascMcCircle.loadJson(j)


        //dinHousesCircle.loadHouses(j)





        //eclipseCircle.arrayWg=housesCircle.arrayWg
        //eclipseCircle.isEclipse=-1
        //r.v=true
        /*let sabianos=zsm.getPanel('ZoolSabianos')
        sabianos.numSign=app.currentJson.ph.h1.is
        sabianos.numDegree=parseInt(app.currentJson.ph.h1.rsgdeg - 1)
        sabianos.loadData()
        if(apps.sabianosAutoShow){
            //zsm.getPanel('ZoolSabianos').state='show'
            zsm.currentIndex=1
        }*/
        zm.updateGui()
    }
    function loadSweJsonBack(json){
        zm.dirPrimRot=0
        if(!app.t==='dirprim' || !app.t==='progsec' || r.safeTapa){
            tapa.visible=true
            tapa.opacity=1.0
        }

        //zpn.log('loadSweJsonBack()...')

        zm.currentJsonBack=JSON.parse(json)


        //log.lv('zm.currentJsonBack='+JSON.stringify(zm.currentJsonBack, null, 2))
        //        if(apps.dev)
        //            log.lv('ZoolBodies.loadSweJsonBack(json): '+json)
        //            log.lv('ZoolBodies.loadSweJsonBack(json) app.currentJsonBack: '+app.currentJsonBack)
        let scorrJson=json.replace(/\n/g, '')
        //console.log('json: '+json)
        let j=JSON.parse(scorrJson)
        j=zm.json(j)
        if(app.t==='rs'){
            //zpn.log('Cargando Revolución Solar: zm.dirPrimRot:'+zm.dirPrimRot)
        }else{
            //zpn.log('NO Cargando Revolución Solar: zm.dirPrimRot:'+zm.dirPrimRot)
        }
        //zpn.log('2 Cargando: '+JSON.stringify(j, null, 2))
        //signCircle.rot=parseInt(j.ph.h1.gdec)
        //planetsCircleBack.rotation=parseFloat(j.ph.h1.gdec).toFixed(2)
        /*if(r.objectName==='sweg'){
            panelAspectsBack.visible=true
        }
        panelAspectsBack.load(j)
        aspsCircle.add(j)
        if(app.t!=='rs'){
            //panelElementsBack.load(j)
            zoolElementsView.load(j, true)
            //panelElementsBack.visible=true
            //Qt.quit()
        }else{
            //panelElementsBack.visible=false
        }*/

        //-->ZoolMap
        housesCircleBack.loadHouses(j)
        planetsCircleBack.loadJson(j)
        //r.maxAbsPosExt=planetsCircleBack.getMaxAsAbsPos()
        //zpn.log('r.maxAbsPosExt: '+r.maxAbsPosExt)
        aspsCircleBack.load(j)
        housesCircleBack.width=ae.width
        //housesCircleBack.wbgc=app.fs*6
        //c101.width=r.width-app.fs
        //ai.width=r.width-(zm.planetSizeInt*r.maxAbsPosExt*2)
        //ai.width=app.fs*10
        //c101.d=ai.width
        //ai.width=planetsCircleBack.getMinAsWidth()-r.planetSizeInt*2
        //signCircle.width=ai.width
        //planetsCircle.width=ai.width
        //ca.d=planetsCircle.getMinAsWidth()-r.planetSizeInt*2
        //ai.width=app.fs*r.width-(r.width-zm.planetSizeInt*r.maxAbsPosExt*2)
        zoolDataBodies.loadJsonBack(j)
        zoolElementsView.load(j, true)
        let jsonAsps=aspsCircleBack.getAsps(j)
        panelAspectsBack.load(jsonAsps)
        panelAspectsBack.visible=true
        r.currentNakshatraBack=nakshatraView.getNakshatraName(nakshatraView.getIndexNakshatra(j.pc.c1.gdec))
        //resizeAspsCircle()
        //<--ZoolMap

        //dinHousesCircleBack.loadHouses(j)

        //if(app.t==='dirprim')housesCircleBack.rotation-=360-housesCircle.rotation
        //if(JSON.parse(app))

        //        if(app.t==='dirprim'){
        //            log.lv('is dirprim')
        //        }

        //panelDataBodiesV2.loadJson(j)

        //app.backIsSaved=isSaved
        //if(apps.dev)log.lv('sweg.loadSweJsonBack() isSaved: '+isSaved)
        if(!r.lockEv){
            r.ev=true
        }
        r.lockEv=false
        if(app.t!=='dirprim'&&app.t!=='progsec'&&app.t!=='trans')centerZoomAndPos()
        zm.updateGui()
    }
    function loadFromFile(filePath, tipo, isBack){
        r.dirPrimRot=0
        //zpn.log('loadFromFile( '+filePath+' )...')
        //if(isBack)zm.ev=true
        tapa.visible=true
        tapa.opacity=1.0
        let jsonFileData=u.getFile(filePath)
        let j=JSON.parse(jsonFileData).params
        let t=tipo
        let hsys=j.hsys?j.hsys:apps.currentHsys
        let nom=j.n
        let d=j.d
        let m=j.m
        let a=j.a
        let h=j.h
        let min=j.min
        let gmt=j.gmt
        let lat=j.lat
        let lon=j.lon
        let alt=j.alt?j.alt:0
        let c=j.c
        let e='1000'
        let aR=[]
        app.t=tipo
        j.t=t
        let ms
        if(!j.ms){
            let date=new Date(Date.now())
            ms=date.getTime()
        }
        let msmod
        if(!j.msmod){
            msmod=ms
        }else{
            msmod=j.msmod
        }
        let p=zm.getParamsFromArgs(nom, d, m, a, h, min, gmt, lat, lon, alt, c, t, hsys, ms, msmod)
        if(j.exts){
            p.exts=j.exts
        }else{
            p.exts=[]
        }
        if(!isBack){
            r.load(p)
        }else{
            //zpn.log('r.loadBack()...')
            //zpn.log('r.loadBack()->p= '+JSON.stringify(p, null, 2))
            r.loadBack(p)
        }
        //r.loadBackFromArgs(nom, d, m, a, h, min, gmt, lat, lon, alt, ciudad, e, t, hsys, -1, aR)
    }
    function loadJsonFromFilePath(filePath, isExt){
        r.dirPrimRot=0
        //zpn.log('loadJsonFromFilePath()...')
        let fileLoaded=zfdm.loadFile(filePath)
        let fileNameMat0=filePath.split('/')
        let fileName=fileNameMat0[fileNameMat0.length-1].replace(/_/g, ' ').replace('.json', '')
        if(!fileLoaded){
            if(apps.dev)log.lv('Error app.j.loadFile('+filePath+') fileLoaded: '+fileLoaded)
            return
        }
        zm.fileData=JSON.stringify(zfdm.getJsonAbsParams(false))
        //Global Vars Reset
        zm.resetGlobalVars()

        let jsonData=zfdm.getJsonAbs()
        let p=zfdm.getJsonAbsParams(false)
        //sweg.load(jsonData)
        app.proc('Cargando archivo: '+filePath)
        r.etapa('Cálculo y dibujo del mapa', function(){ zm.load(jsonData) })
        let nom=p.n.replace(/_/g, ' ')
        let vd=p.d
        let vm=p.m
        let va=p.a
        let vh=p.h
        let vmin=p.min
        let vgmt=p.gmt
        let vlon=p.lon
        let vlat=p.lat
        let valt=p.alt?p.alt:0
        let vCiudad=p.c.replace(/_/g, ' ')
        let edad=zm.getEdad(vd, vm, va, vh, vmin)
        let numEdad=zm.getEdad(parseInt(va), parseInt(vm), parseInt(vd), parseInt(vh), parseInt(vmin))
        let stringEdad='<b>Edad:</b> '
        if(edad===1){
            stringEdad+=edad+' año'
        }else{
            stringEdad+=edad+' años'
        }

        let dateNow=new Date(Date.now())
        let dateFN=new Date(va, vm-1, vd, vh, vmin)

        let a=[]
        a.push('<b>'+nom+'</b>')
        a.push(''+vd+'/'+vm+'/'+va)
        a.push(stringEdad)
        a.push(''+vh+':'+vmin+'hs')
        a.push('<b>GMT:</b> '+vgmt)
        a.push('<b>Ubicación:</b> '+vCiudad)
        a.push('<b>Lat:</b> '+parseFloat(vlat).toFixed(2))
        a.push('<b>Lon:</b> '+parseFloat(vlon).toFixed(2))
        a.push('<b>Alt:</b> '+valt)

        zoolDataView.setDataView(nom, a, [])

        //Seteando datos globales de mapa energético
        apps.url=filePath
        zm.currentNom=nom
        zm.currentGenero='n'
        if(p.g)zm.currentGenero=p.g
        zm.currentFecha=vd+'/'+vm+'/'+va
        zm.currentLugar=vCiudad
        zm.currentGmt=vgmt
        zm.currentLon=vlon
        zm.currentLat=vlat
        zm.currentAlt=valt
        zm.currentDate= new Date(parseInt(va), parseInt(vm) - 1, parseInt(vd), parseInt(vh), parseInt(vmin))

        zm.centerZoomAndPos()
    }
    function loadIntOrExt(fileName, isExt){
        r.dirPrimRot=0
        r.draconiana=-1
        let existe=u.fileExist(fileName)
        if(!existe)return
        r.lockEv=true
        let jsonData=u.getFile(fileName)
        let p=JSON.parse(jsonData).params

        if(!isExt){
            zm.fileData=JSON.stringify(p)
        }else{
            zm.fileDataBack=JSON.stringify(p)
        }
        //Global Vars Reset
        zm.resetGlobalVars()

        //let jsonData=zfdm.getJsonAbs()
        //let p=zfdm.getJsonAbsParams(false)
        //sweg.load(jsonData)
        if(!isExt){
            r.etapa('Cálculo y dibujo del mapa', function(){ zm.load(p) })
        }else{
            r.etapa('Cálculo y dibujo del mapa exterior', function(){ zm.loadBack(p) })
        }
        let nom=p.n.replace(/_/g, ' ')
        let vd=p.d
        let vm=p.m
        let va=p.a
        let vh=p.h
        let vmin=p.min
        let vgmt=p.gmt
        let vlon=p.lon
        let vlat=p.lat
        let valt=p.alt?p.alt:0
        let vCiudad=p.c.replace(/_/g, ' ')
        let edad=zm.getEdad(vd, vm, va, vh, vmin)
        let numEdad=zm.getEdad(parseInt(va), parseInt(vm), parseInt(vd), parseInt(vh), parseInt(vmin))
        let stringEdad='<b>Edad:</b> '
        if(edad===1){
            stringEdad+=edad+' año'
        }else{
            stringEdad+=edad+' años'
        }

        let dateNow=new Date(Date.now())
        let dateFN=new Date(va, vm-1, vd, vh, vmin)

        let aL=zoolDataView.atLeft
        let aR=zoolDataView.aRigth
        if(!isExt){
            aL=[]
            aL.push('<b>'+nom+'</b>')
            aL.push(''+vd+'/'+vm+'/'+va)
            aL.push(stringEdad)
            aL.push(''+vh+':'+vmin+'hs')
            aL.push('<b>GMT:</b> '+vgmt)
            aL.push('<b>Ubicación:</b> '+vCiudad)
            aL.push('<b>Lat:</b> '+parseFloat(vlat).toFixed(2))
            aL.push('<b>Lon:</b> '+parseFloat(vlon).toFixed(2))
            aL.push('<b>Alt:</b> '+valt)

            zoolDataView.setDataView(nom, aL, aR)

            //Seteando datos globales de mapa energético
            apps.url=filePath
            zm.currentNom=nom
            zm.currentGenero='n'
            if(p.g)zm.currentGenero=p.g
            zm.currentFecha=vd+'/'+vm+'/'+va
            zm.currentLugar=vCiudad
            zm.currentGmt=vgmt
            zm.currentLon=vlon
            zm.currentLat=vlat
            zm.currentAlt=valt
            zm.currentDate= new Date(parseInt(va), parseInt(vm) - 1, parseInt(vd), parseInt(vh), parseInt(vmin))
        }else{
            aR=[]
            aR.push('<b>'+nom+'</b>')
            aR.push(''+vd+'/'+vm+'/'+va)
            aR.push(stringEdad)
            aR.push(''+vh+':'+vmin+'hs')
            aR.push('<b>GMT:</b> '+vgmt)
            aR.push('<b>Ubicación:</b> '+vCiudad)
            aR.push('<b>Lat:</b> '+parseFloat(vlat).toFixed(2))
            aR.push('<b>Lon:</b> '+parseFloat(vlon).toFixed(2))
            aR.push('<b>Alt:</b> '+valt)

            zoolDataView.setDataView(nom, aL, aR)

            //Seteando datos globales de mapa energético
            apps.urlBack=filePath
            zm.currentNomBack=nom
            zm.currentGenero='n'
            if(p.g)zm.currentGenero=p.g
            zm.currentFechaBack=vd+'/'+vm+'/'+va
            zm.currentLugarBack=vCiudad
            zm.currentGmtBack=vgmt
            zm.currentLonBack=vlon
            zm.currentLatBack=vlat
            zm.currentAltBack=valt
            zm.currentDateBack= new Date(parseInt(va), parseInt(vm) - 1, parseInt(vd), parseInt(vh), parseInt(vmin))
        }

        if(!isExt&&app.t!=='dirprim'&&app.t!=='progsec')zm.centerZoomAndPos()
    }

    //-->Draconiana
    function toogleDrac(){
        if(zm.draconiana!==0 && zm.draconiana!==-1){
            zm.draconiana=0
        }else{
            zm.draconiana=1
        }
    }
    function loadDracJson(){
        r.dirPrimRot=0
        aspsCircle.clear()
        r.currentPlanetIndex=-1
        r.currentPlanetIndexBack=-1
        r.currentHouseIndex=-1
        r.currentHouseIndexBack=-1
        r.currentPlanetIndex=-1
        r.currentHouseIndex=-1

        var j=zm.currentJson
        let nATexts=[]
        for(var i=0;i<Object.keys(j.pc).length;i++){
            nATexts.push('')
        }
        r.aTexts=nATexts

        //-->ZoolMap
        //clipboard.setText(JSON.stringify(zm.currentJson, null, 2))
        draconianaRot=zm.currentJson.pc.c11.gdec
        signCircle.rot-=parseFloat(draconianaRot).toFixed(2)
        r.jsonNoDracBackup=j
        j=getDraconicChart(j)
        housesCircle.loadHouses(j)
        planetsCircle.loadJson(j)
        aspsCircle.load(j)
        zoolDataBodies.loadJson(j)
        zoolElementsView.load(j, false)
        let jsonAsps=aspsCircle.getAsps(j)
        panelAspects.load(jsonAsps)
        r.currentNakshatra=nakshatraView.getNakshatraName(nakshatraView.getIndexNakshatra(j.pc.c1.gdec))

        zm.setPos(0, 0, 0)
        let o1=j.ph['h1']
        zm.uAscDegree=parseInt(o1.rsgdeg)
        o1=j.ph['h10']

        zsm.showPanel('ZoolNumPit')
        let panel=zsm.getPanel('ZoolNumPit')
        let date= new Date(j.params.a, j.params.m-1, j.params.d, j.params.h, j.params.min)
        panel.setCurrentDate(date)


        //log.lv('Dato: '+panel.objectName)
        //<--ZoolMap

        //ascMcCircle.loadJson(j)


        //dinHousesCircle.loadHouses(j)





        //eclipseCircle.arrayWg=housesCircle.arrayWg
        //eclipseCircle.isEclipse=-1
        //r.v=true
        /*let sabianos=zsm.getPanel('ZoolSabianos')
        sabianos.numSign=app.currentJson.ph.h1.is
        sabianos.numDegree=parseInt(app.currentJson.ph.h1.rsgdeg - 1)
        sabianos.loadData()
        if(apps.sabianosAutoShow){
            //zsm.getPanel('ZoolSabianos').state='show'
            zsm.currentIndex=1
        }*/
        zm.updateGui()
    }
    function getDraconicChart(radixJson) {
        // 1. Obtenemos la posición del Nodo Norte (c11) como punto de referencia
        var nodeNorthPos = radixJson.pc.c11.gdec;

        // Clonamos el objeto para no modificar el original
        var draconic = JSON.parse(JSON.stringify(radixJson));

        // Función auxiliar para normalizar grados entre 0 y 360
        function normalize(deg) {
            var n = deg % 360;
            return n < 0 ? n + 360 : n;
        }

        // Función para recalcular los datos de un objeto de posición (grados, minutos, signo)
        function updatePositionData(obj) {
            if (obj.hasOwnProperty("gdec")) {
                // Rotación dracónica: Posición - Nodo Norte
                obj.gdec = normalize(obj.gdec - nodeNorthPos);

                // Actualizamos los campos derivados
                obj.gdeg = Math.floor(obj.gdec);
                obj.is = Math.floor(obj.gdec / 30); // Índice del signo (0=Aries)
                obj.rsgdeg = Math.floor(obj.gdec % 30); // Grado dentro del signo

                // Cálculo de minutos y segundos decimales
                var totalSeconds = obj.gdec * 3600;
                var remainingSeconds = totalSeconds % 3600;
                obj.mdeg = Math.floor(remainingSeconds / 60);
                obj.sdeg = Math.floor(remainingSeconds % 60);
            }
            return obj;
        }

        // 2. Rotar Ascendente, MC y Vertex
        draconic.asc = normalize(draconic.asc - nodeNorthPos);
        draconic.mc = normalize(draconic.mc - nodeNorthPos);
        draconic.vertex = normalize(draconic.vertex - nodeNorthPos);

        // 3. Rotar Casas (ph)
        for (var hKey in draconic.ph) {
            draconic.ph[hKey] = updatePositionData(draconic.ph[hKey]);
        }

        // 4. Rotar Cuerpos (pc)
        for (var cKey in draconic.pc) {
            draconic.pc[cKey] = updatePositionData(draconic.pc[cKey]);
        }

        return draconic;
    }
    //<--Draconiana

    function loadNow(isExt){
        r.dirPrimRot=0
        let d=new Date(Date.now())
        let currentUserHours=d.getHours()
        let diffHours=d.getUTCHours()
        let currentGmtUser=0
        //        if(currentUserHours>diffHours){
        //            currentGmtUser=parseFloat(currentUserHours-diffHours)
        //        }else{
        //            currentGmtUser=parseFloat(0-(diffHours+currentUserHours)).toFixed(1)
        //        }
        //log.ls('currentGmtUser: '+currentGmtUser, 0, xLatIzq.width)
        let dia=d.getDate()
        let mes=d.getMonth()+1
        let anio=d.getFullYear()
        let hora=d.getHours()
        let minutos=d.getMinutes()
        let nom="Tránsitos de "+dia+'/'+mes+'/'+anio+' '+hora+':'+minutos
        let ciudad="United Kingdom"
        let lat=0.0
        let lon=0.0
        let alt=6

        if(!isExt){
            zm.currentNom=nom
            zm.currentGenero='n'
            zm.currentFecha=dia+'/'+mes+'/'+anio
            zm.currentLugar=ciudad
            zm.currentGmt=currentGmtUser
            zm.currentLon=lon
            zm.currentLat=lat
            zm.currentAlt=alt
            zm.currentDate= new Date(parseInt(anio), parseInt(mes) - 1, parseInt(dia), parseInt(hora), parseInt(minutos))
        }else{
            zm.currentNomBack=nom
            zm.currentGeneroBack='n'
            zm.currentFechaBack=dia+'/'+mes+'/'+anio
            zm.currentLugarBack=ciudad
            zm.currentGmtBack=currentGmtUser
            zm.currentLonBack=lon
            zm.currentLatBack=lat
            zm.currentAltBack=alt
            zm.currentDateBack= new Date(parseInt(anio), parseInt(mes) - 1, parseInt(dia), parseInt(hora), parseInt(minutos))
        }
        //loadFromArgs(d.getDate(), parseInt(d.getMonth() +1),d.getFullYear(), d.getHours(), d.getMinutes(), currentGmtUser,lat,lon, alt, nom, ciudad, "trans", isExt)
        let json={}
        json.params={}
        json.params.n=nom
        json.params.d=d.getDate()
        json.params.m=d.getMonth() + 1
        json.params.a=d.getFullYear()
        json.params.h=d.getHours()
        json.params.min=d.getMinutes()
        json.params.gmt=currentGmtUser
        json.params.lat=lat
        json.params.lon=lon
        json.params.alt=alt
        json.params.c=ciudad
        json.params.t='trans'
        json.params.g='n'

        zfdm.mkFileAndLoad(json, true)
    }
    function loadTransFromCurrentMap(){
        let nd = new Date(Date.now())
        let p=zfdm.getJsonAbsParams(false)
        let t='trans'
        let hsys=apps.currentHsys
        let d=nd.getDate()
        let m=nd.getMonth()+1
        let a=nd.getFullYear()
        let h=nd.getHours()
        let min=nd.getMinutes()

        let gmt=p.gmt

        let lat=p.lat
        let lon=p.lon
        let alt=p.alt
        //log.lv('loadTransFromCurrentMap()...\nlat: '+lat+' lon:'+lon)
        //return
        let vCiudad=p.c.replace(/_/g, ' ')

        let nom='Tránsito '+d+'.'+m+'.'+a+' '+h+'.'+min+' GMT.'+gmt+' '+p.c

        let strEdad='Edad: '+zm.getEdad(d, m, a, h, min)+' años'
        let aR=[]
        zm.loadBackFromArgs(nom, d, m, a, h, min, gmt, lat, lon, alt, vCiudad, strEdad, t, hsys, -1, aR)
        zpn.logTemp('Transito: '+d+'/'+m+'/'+a+' '+h+':'+min+'hs', 10000)
    }
    function loadFromArgs(d, m, a, h, min, gmt, lat, lon, alt, nom, ciudad, data, tipo, isExt){
        //zpn.log('loadFromArgs()...')
        r.dirPrimRot=0
        let dataMs=new Date(Date.now())
        let j='{"params":{"n":"Tránsitos", "t":"'+tipo+'","ms":'+dataMs.getTime()+',"n":"'+nom+'","d":'+d+',"m":'+m+',"a":'+a+',"h":'+h+',"min":'+min+',"gmt":'+gmt+',"lat":'+lat+',"lon":'+lon+',"alt":'+alt+',"c":"'+ciudad+'", "data": "'+data+'"}}'
        //log.lv('loadFromArgs(...): '+JSON.stringify(JSON.parse(j), null, 2))
        let json=JSON.parse(j)
        if(!isExt){
            zfdm.setJsonAbsParams(json.params, false)
            load(json)
        }else{
            zfdm.setJsonAbsParams(json.params, true)
            loadBack(json)
            //r.ev=true
        }
        let sep='Sinastría'
        if(tipo==='progsec')sep='Prog. Sec.'
        if(tipo==='trans')sep='Tránsitos'
        let aL=[]
        let aR=[]
        if(!isExt){
            //aL.push('Trásitos')
            aL.push(nom)
            aL.push(''+d+'/'+m+'/'+a)
            aL.push(''+h+':'+min+'hs')
            aL.push('<b>GMT:</b> '+gmt)
            aL.push('<b>Ubicación:</b> '+ciudad)
            aL.push('<b>Lat.:</b> '+lat)
            aL.push('<b>Lon.:</b> '+lon)
            aL.push('<b>Alt.:</b> '+alt)
        }else{
            aL=zoolDataView.atLeft
            aR.push(nom)
            aR.push(''+d+'/'+m+'/'+a)
            aR.push(''+h+':'+min+'hs')
            aR.push('<b>GMT:</b> '+gmt)
            aR.push('<b>Ubicación:</b> '+ciudad)
            aR.push('<b>Lat.:</b> '+lat)
            aR.push('<b>Lon.:</b> '+lon)
            aR.push('<b>Alt.:</b> '+alt)
        }
        zoolDataView.setDataView(sep, aL, aR)
        if(!r.lockEv){
            r.ev=isExt
        }
        r.lockEv=false
        //zm.ev=isExt
    }
    function loadFromJson(j, isExt, save){
        r.dirPrimRot=0
        //zpn.log('loadFromJson()...')
        if(save){
            let mf=zfdm.mkFileAndLoad(JSON.parse(j))
            return
        }
        if(!isExt){
            load(JSON.parse(j))
        }else{
            loadBack(JSON.parse(j))
        }
    }
    function getParamsFromArgs(n, d, m, a, h, min, gmt, lat, lon, alt, c, t, s, ms, msmod, f, g){
        let j={}
        j.params={}
        j.params.n=n
        j.params.d=d
        j.params.m=m
        j.params.a=a
        j.params.h=h
        j.params.min=min
        j.params.gmt=gmt
        j.params.lat=lat
        j.params.lon=lon
        j.params.alt=alt
        j.params.c=c
        j.params.t=t
        j.params.s=s
        j.params.ms=ms
        j.params.msmod=msmod
        j.params.f=f
        j.params.g=g
        //log.lv('getParamsFromArgs() j.params.c: '+j.params.c)
        //log.lv('getParamsFromArgs(): '+JSON.stringify(j))
        return j
    }
    function getCurrentParamsWithNewTime(date){
        let jsonFromAbs=zfdm.getJsonAbs()
        let d=new Date(date)
        let j={}
        j.params={}
        j.params.n=jsonFromAbs.params.n
        j.params.d=d.getDate()
        j.params.m=d.getMonth() + 1
        j.params.a=d.getFullYear()
        j.params.h=d.getHours()
        j.params.min=d.getMinutes()
        j.params.gmt=jsonFromAbs.params.gmt
        j.params.lat=jsonFromAbs.params.lat
        j.params.lon=jsonFromAbs.params.lon
        j.params.alt=jsonFromAbs.params.alt
        j.params.c=jsonFromAbs.params.c
        j.params.t=jsonFromAbs.params.t
        j.params.s=jsonFromAbs.params.s
        return j
    }
    function getData(file, bodie, sign, house){
        let jd=u.getFile(file)
        let j=JSON.parse(jd)
        let item=(''+bodie+'_en_'+sign).toLowerCase()
        let s=''
        let tit='<h2>'+zdm.cfl(bodie)+' en '+zdm.cfl(sign)+'</h2>'
        s+=tit+'<br>'
        s+='<h3>Manifestaciones</h3><br>'
        let keys=Object.keys(j[item].manifestaciones)
        for(var i=0;i<keys.length;i++){
            let itemName=keys[i]
            s+='<p><b>'+zdm.cfl(itemName).replace(/_/g, ' ')+': </b>'
            s+=''+j[item].manifestaciones[itemName]+'</p><br>'
        }
        item=(''+bodie+'_en_'+house).toLowerCase()
        tit='<h2>'+zdm.cfl(bodie)+' en '+zdm.cfl(house).replace(/_/g, ' ')+'</h2>'
        s+=tit+'<br>'
        s+='<h3>Manifestaciones Negativas</h3><br>'
        keys=Object.keys(j[item].manifestaciones_negativas)
        for(i=0;i<keys.length;i++){
            let itemName=keys[i]
            s+='<p><b>'+zdm.cfl(itemName).replace(/_/g, ' ')+': </b>'
            s+=''+j[item].manifestaciones_negativas[itemName]+'</p><br>'
        }
        //log.lv('S:'+s)
        return s
    }
    function showInfoData(bodieIndex, signIndex, houseIndex){
        let b=zm.aBodiesFiles[bodieIndex]
        let s=zm.aSignsLowerStyle[signIndex]
        let h=parseInt(houseIndex)
        let data = getData('modules/ZoolMap/ZoolMapData/'+b+'.json', b, s, 'casa_'+h)
        let t='<h1>'+b+' en '+s+' en Casa '+h+'</h1>'
        zm.mkWindowDataView(t, data, app.width*0.5-app.fs*10, app.height*0.5-xApp.height*0.25, app.fs*20, xApp.height*0.5, app, app.fs*0.75)
        return
        //        let b=zm.aBodiesFiles[bodieIndex]
        //        let s=zm.aSignsLowerStyle[signIndex]
        //        let h=parseInt(houseIndex)
        let c=''
        c+='import QtQuick\n'
        c+='import unik.UnikQProcess 1.0\n'
        c+='import QtQuick.Window\n'
        //c+='Item{\n'
        c+='UnikQProcess{\n'
        c+='    onLogDataChanged:{\n'
        //c+='        log.lv("D:"+logData)\n'
        c+='        let t=(""+(""+logData).split("</h1>")[0]).replace("<h1>", "")\n'
        c+='        zm.mkWindowDataView(t, logData, Screen.width*0.5-app.fs*10, Screen.height*0.5-xApp.height*0.25, app.fs*20, xApp.height*0.5, app, app.fs*0.75)\n'
        c+='        destroy()\n'
        c+='    }\n'
        c+='    Component.onCompleted:{\n'
        c+='        let b=("'+b+'").toLowerCase()\n'
        c+='        let s="'+s+'"\n'
        c+='        let h="casa_'+h+'"\n'
        c+='        let ss=b+"_en_"+s\n'
        c+='        if(apps.dev)log.lv("Buscando datos de:"+b+" en "+s+" "+ss)\n'
        c+='        let cmd="/home/ns/nsp/zool-release/modules/ZoolMap/ZoolMapData/getData.sh /home/ns/nsp/zool-release/modules/ZoolMap/ZoolMapData/"+b+".json "+b+" "+s+" "+h+""\n'
        c+='        if(apps.dev)log.lv("CMD:"+cmd)\n'
        c+='        console.log("CMD:"+cmd)\n'
        c+='        run(cmd)\n'
        c+='    }\n'
        c+='}\n'
        //c+='}\n'
        let obj=Qt.createQmlObject(c, xuqps, 'nioqmlcode')
    }
    function getZiDataNum(num, gen, show){
        let bashScriptPath=u.getPath(5)+'/modules/ZoolMap/ZoolMapData/getDataNum.sh'
        let jsonFilePath=u.getPath(5)+'/modules/ZoolMap/ZoolMapData/numerologia_segunda_persona_masc.json'
        if(gen==='fem')jsonFilePath=u.getPath(5)+'/modules/ZoolMap/ZoolMapData/numerologia_segunda_persona_fem.json'
        let c=''
        c+='import QtQuick\n'
        c+='import unik.UnikQProcess 1.0\n'
        c+='import QtQuick.Window\n'
        //c+='Item{\n'
        c+='UnikQProcess{\n'
        c+='    onLogDataChanged:{\n'
        //c+='        log.lv("D:"+logData)\n'
        c+='        let t=(""+(""+logData).split("</h1>")[0]).replace("<h1>", "")\n'
        if(show){
            c+='        zm.mkWindowDataView(t, logData, Screen.width*0.5-app.fs*10, Screen.height*0.5-xApp.height*0.25, app.fs*20, xApp.height*0.5, app, app.fs*0.75)\n'
        }else{
            c+='        zm.mkItemDataView(logData, 0, 0, xLatDer.width, xLatDer.height, xLatDer, app.fs*0.75)\n'
        }
        c+='        destroy()\n'
        c+='    }\n'
        c+='    Component.onCompleted:{\n'
        c+='        if(apps.dev)log.lv("Buscando datos de:'+num+'")\n'
        c+='        let cmd="'+bashScriptPath+' '+jsonFilePath+' '+num+'"\n'
        c+='        if(apps.dev)log.lv("CMD:"+cmd)\n'
        c+='        console.log("CMD:"+cmd)\n'
        c+='        run(cmd)\n'
        c+='    }\n'
        c+='}\n'
        //c+='}\n'
        let obj=Qt.createQmlObject(c, xuqps, 'nioqmlcode')
        ///getDataNum.sh /home/ns/nsp/zool-release/modules/ZoolMap/ZoolMapData/numerologia_segunda_persona_fem.json 1

    }
    function json(json){
        /*let objNN=json.pc['c10']
        let objNS=json.pc['c11']
        json.pc['c10']=objNS
        json.pc['c11']=objNN*/
        return json
    }
    //<--Load Data

    //-->Funciones de Control
    function updateGui(){
        revIsDataDiff()
        if(zm.ev){
            if(zm.ev && ae.width===ai.width){
                ai.width=ae.width-(r.planetSizeExt*r.posMaxExt*2)-zm.housesNumWidth*2
            }
        }
        //Diámetro del círculo de aspectos según el cuerpo más cercano al centro
        r.ajustarCa()
        if(ca.d>0 && ca.d<r.minCaWidth && r.planetSizeInt>app.fs*0.3){
            //Si quedó muy chico, se achican un poco los cuerpos
            zm.setPlanetsSize(false, 0)
        }
        if(app.t==='dirprim')housesCircleBack.width=ae.width
    }
    //<--Funciones de Control

    //-->Teclado
    property real panStepSize: app.fs
    Timer{
        id: tImcToFalse // Resetea isMultiCapturing
        interval: 1000
        onTriggered: {
            r.isMultiCapturing=false
        }
    }
    function toUp(ctrl){
        r.isMultiCapturing=true
        let a=getZoomAndPos()
        a[1]=parseFloat(a[1] - panStepSize)
        a[3]=parseFloat(a[3] - panStepSize)
        a[7]=parseFloat(a[7] - panStepSize)
        setZoomAndPos(a)
        tImcToFalse.restart()
    }
    function toDown(ctrl){
        r.isMultiCapturing=true
        let a=getZoomAndPos()
        a[1]=parseFloat(a[1] + panStepSize)
        a[3]=parseFloat(a[3] + panStepSize)
        a[7]=parseFloat(a[7] + panStepSize)
        setZoomAndPos(a)
        tImcToFalse.restart()
    }
    function toLeft(ctrl){
        r.isMultiCapturing=true
        let a=getZoomAndPos()
        a[0]=parseFloat(a[0] - panStepSize)
        a[2]=parseFloat(a[2] - panStepSize)
        a[6]=parseFloat(a[6] - panStepSize)
        setZoomAndPos(a)
        tImcToFalse.restart()
    }
    function toRight(ctrl){
        r.isMultiCapturing=true
        let a=getZoomAndPos()
        a[0]=parseFloat(a[0] + panStepSize)
        a[2]=parseFloat(a[2] + panStepSize)
        a[6]=parseFloat(a[6] + panStepSize)
        setZoomAndPos(a)
        tImcToFalse.restart()
    }
    function toSpace(ctrl){
        if(ctrl){
            apps.xAsShowIcon=!apps.xAsShowIcon
        }else{
            centerZoomAndPos()
        }

    }
    //<--Teclado

    //-->Make Dinamically
    function mkWindowDataView(title, data, x, y, width, height, parent, fs){
        let c=''
        c+='import QtQuick\n'
        c+='import comps.WindowDataView 1.0\n'
        c+='WindowDataView{\n'
        c+='    id: w\n'
        c+='    Component.onCompleted:{\n'
        c+='        let d="'+data+'"\n'
        c+='        w.title="'+title+'"\n'
        c+='        w.x="'+x+'"\n'
        c+='        w.y="'+y+'"\n'
        c+='        w.width="'+width+'"\n'
        c+='        w.height="'+height+'"\n'
        c+='        w.fs="'+fs+'"\n'
        c+='        w.text=d\n'
        c+='    }\n'
        c+='}\n'
        let comp=Qt.createQmlObject(c, parent, 'mkWindowDataViewCode')
    }
    function mkItemDataView(data, x, y, width, height, parent, fs){
        let c=''
        c+='import QtQuick\n'
        c+='import comps.ItemDataView 1.0\n'
        c+='ItemDataView{\n'
        c+='    id: w\n'
        c+='    Component.onCompleted:{\n'
        c+='        let d="'+data+'"\n'
        c+='        w.x="'+x+'"\n'
        c+='        w.y="'+y+'"\n'
        c+='        w.width="'+width+'"\n'
        c+='        w.height="'+height+'"\n'
        c+='        w.fs="'+fs+'"\n'
        c+='        w.text=d\n'
        c+='    }\n'
        c+='}\n'
        let comp=Qt.createQmlObject(c, parent, 'mkItemDataViewCode')
    }
    //<--Make Dinamically

    /*function resizeAspsCircle(isBack){
        if(!isBack){
            if(apps.showDec){
                //log.lv('1 resizeAspsCircle('+isBack+') apps.showDec: '+apps.showDec)
                ca.d=planetsCircle.getMinAsWidth()-r.planetSizeInt//*2
            }else{
                //log.lv('2 resizeAspsCircle('+isBack+') apps.showDec: '+apps.showDec)
                ca.d=planetsCircle.getMinAsWidth()-r.planetSizeInt-r.objSignsCircle.w*2
            }
        }
        if(isBack && r.ev){
            ai.width=planetsCircleBack.getMinAsWidth()-r.planetSizeInt*2
            ca.d=planetsCircle.getMinAsWidth()-r.planetSizeInt*2
        }
    }*/
    function resizeAspCircle(){
        /*if(r.ev){
            ai.width=planetsCircleBack.getMinAsWidth()-r.planetSizeInt*2
            ca.d=planetsCircle.getMinAsWidth()-r.planetSizeInt*2
            //aspsCircle.width=300
        }else{
            ai.width=r.width
            ca.d=planetsCircle.getMinAsWidth()-r.planetSizeInt*2
        }
        hideTapa()*/
    }
    function hideTapa(){
        tapa.opacity=0.0
        r.safeTapa=false
    }
    function revIsDataDiff(){
        let j0=zfdm.getJsonAbsParams()
        //log.lv('j0:'+JSON.stringify(j0, null, 2))
        if(!zm.currentJson)return false;
        let j1=zm.currentJson.params
        let sj1='s_'+j1.d+'_'+j1.m+'_'+j1.a+'_'+j1.h+'_'+j1.min+'_'+j1.gmt+'_'+j1.lat+'_'+j1.lon+'_'+j1.alt
        let sj0='s_'+j0.d+'_'+j0.m+'_'+j0.a+'_'+j0.h+'_'+j0.min+'_'+j0.gmt+'_'+j0.lat+'_'+j0.lon+'_'+j0.alt
        r.isDataDiff=sj0!==sj1
        return r.isDataDiff
    }
    function getRevIsDataDiff(){
        let s=''

        let j0=zfdm.getJsonAbsParams()

        s+='Datos del Archivo'+'\n'
        s+='Fecha: '+j0.d+'/'+j0.m+'/'+j0.a+'\n'
        s+='Hora: '+j0.h+':'+j0.min+'hs GMT:'+j0.gmt+'\n'
        s+='\n'

        let j1=zm.currentJson.params

        s+='Datos modificados'+'\n'
        s+='Fecha: '+j1.d+'/'+j1.m+'/'+j1.a+'\n'
        s+='Hora: '+j1.h+':'+j1.min+'hs GMT:'+j1.gmt+'\n'
        s+='\n'

        let sj1='s_'+j1.d+'_'+j1.m+'_'+j1.a+'_'+j1.h+'_'+j1.min+'_'+j1.gmt+'_'+j1.lat+'_'+j1.lon+'_'+j1.alt
        let sj0='s_'+j0.d+'_'+j0.m+'_'+j0.a+'_'+j0.h+'_'+j0.min+'_'+j0.gmt+'_'+j0.lat+'_'+j0.lon+'_'+j0.alt
        s+='['+sj1+']\n'
        s+='['+sj0+']\n'
        //r.isDataDiff=sj0!==sj1
        return s
    }

    //-->ZoomAndPan
    function setZoom(sent, mouseX, mouseY, pasos){
        if(pasos===undefined)pasos=1
        r.enableAnZoomAndPos=false
        pinchArea.m_x1 = scaler.origin.x
        pinchArea.m_y1 = scaler.origin.y
        pinchArea.m_zoom1 = scaler.xScale
        pinchArea.m_x2 = mouseX
        pinchArea.m_y2 = mouseY

        //Zoom multiplicativo: cada muesca de la rueda acerca o aleja un 25%.
        //Antes sumaba 0.1 por muesca: de 1x a 6x hacían falta 50 muescas (lento).
        var f = Math.pow(1.25, pasos)
        var newZoom
        if (sent) {
            newZoom = pinchArea.m_zoom1*f
            if (newZoom <= pinchArea.m_max) {
                pinchArea.m_zoom2 = newZoom
            } else {
                pinchArea.m_zoom2 = pinchArea.m_max
            }
        } else {
            newZoom = pinchArea.m_zoom1/f
            if (newZoom >= pinchArea.m_min) {
                pinchArea.m_zoom2 = newZoom
            } else {
                pinchArea.m_zoom2 = pinchArea.m_min
            }
        }
        rect.x = rect.x + (pinchArea.m_x1-pinchArea.m_x2)*(1-pinchArea.m_zoom1)
        rect.y = rect.y + (pinchArea.m_y1-pinchArea.m_y2)*(1-pinchArea.m_zoom1)
    }
    function centrarZooMap(){
        var item1=zm.xzm
        var item2=centro
        var absolutePosition = item2.mapToItem(item1, 0, 0);
        //return {x: absolutePosition.x, y:absolutePosition.y}

        /*
          //Probando
        pinchArea.m_zoom1=0.75
        pinchArea.m_zoom2=0.75
        pinchArea.m_x1=rect.width*0.5
        pinchArea.m_x2=pinchArea.m_x1
        pinchArea.m_y1=rect.height*0.5
        pinchArea.m_y2=pinchArea.m_y1
        */


        zm.panTo(absolutePosition.x, absolutePosition.y)


    }
    function centerZoomAndPos(){
        pinchArea.m_x1 = 0
        pinchArea.m_y1 = 0
        pinchArea.m_x2 = 0
        pinchArea.m_y2 = 0
        pinchArea.m_zoom1 = 1.0
        pinchArea.m_zoom2 = 1.0
        rect.x = 0
        rect.y = 0
    }
    /*function zoomTo(z){
        centerZoomAndPos()
        pinchArea.m_zoom1 = z
        pinchArea.m_zoom2 = z
    }*/
    function zoomTo(z, centering){
        if(centering)centerZoomAndPos()
        pinchArea.m_zoom1 = z
        pinchArea.m_zoom2 = z
    }
    function setZoomAndPos(zp){
        r.uZp=zp
        pinchArea.m_x1 = zp[0]
        pinchArea.m_y1 = zp[1]//1
        pinchArea.m_x2 = zp[2]
        pinchArea.m_y2 = zp[3]//3
        pinchArea.m_zoom1 = zp[4]
        pinchArea.m_zoom2 = zp[5]
        rect.x = zp[6]
        rect.y = zp[7]//7
        if(zp[8]){
            app.currentXAs.objPointerPlanet.pointerRot=zp[8]
        }
    }
    function getZoomAndPos(){
        let a = []
        a.push(parseFloat(pinchArea.m_x1).toFixed(2))
        a.push(parseFloat(pinchArea.m_y1).toFixed(2))
        a.push(parseFloat(pinchArea.m_x2).toFixed(2))
        a.push(parseFloat(pinchArea.m_y2).toFixed(2))
        a.push(parseFloat(pinchArea.m_zoom1).toFixed(2))
        a.push(parseFloat(pinchArea.m_zoom2).toFixed(2))
        a.push(parseInt(rect.x))
        a.push(parseInt(rect.y))
        if(zm.currentXAs){
            a.push(parseInt(zm.currentXAs.uRot))
        }else{
            a.push(0)
        }
        return a
    }
    function setPos(x, y, angle){
        var originalX = x;
        var originalY = y;

        // Ángulo de rotación del rectángulo contenedor
        var rotationAngle = angle//parent.rotation;

        // Calcular las coordenadas del punto después de la rotación
        var rotatedPoint = getCoordsRotatedPoint(originalX, originalY, rotationAngle);

        //console.log('Coordenadas rotadas:', rotatedPoint.x+' '+rotatedPoint.y);
        mr(rotatedPoint.x, rotatedPoint.y);
    }
    function panTo(newX, newY) {
        //log.lv('panTo('+newX+', '+newY+')')
        //rectXAnim.to = newX-rect.width*0.5//-xLatIzq.width//*0.5//-rect.width*0.25;
        rect.x = 0-rect.width*0.25+r.width*0.5-((0-newX+r.width*0.5)-(0-newX+r.width*0.5)-(0-newX+r.width*0.5))
        //rectYAnim.to = newY*0.25//+rect.height*0.25;
        rect.y = 0-rect.height*0.25+r.height*0.5-((0-newY+r.height*0.5)-(0-newY+r.height*0.5)-(0-newY+r.height*0.5))
        //rectXAnim.start();
        //rectYAnim.start();
    }
    function setPlanetsSize(isExt, downOrUp){
        if(!isExt){
            if(downOrUp===0){
                if(zm.planetSizeInt>app.fs*0.25 && zm.objCA.width<app.fs*15){
                    zm.planetSizeInt-=app.fs*0.1
                }
            }else{
                if(!zm.ev){
                    if(zm.planetSizeInt<app.fs*2 && zm.objCA.width>zm.minCaWidth){
                        zm.planetSizeInt+=app.fs*0.1
                    }
                }else{
                    if(zm.planetSizeInt<app.fs*2 && zm.objCA.width>app.fs*4 && ai.d<ae.d-(zm.planetSizeExt*r.posMaxExt)-(zm.planetSizeExt*2)){
                        zm.planetSizeInt+=app.fs*0.1
                    }
                }            }
        }else{
            if(downOrUp===0){
                if(zm.planetSizeExt>app.fs*0.25 && zm.objCA.width<app.fs*15){
                    zm.planetSizeExt-=app.fs*0.1
                }
            }else{
                if(zm.planetSizeExt<app.fs*2 && zm.objCA.width>app.fs*4){
                    zm.planetSizeExt+=app.fs*0.1
                }
            }
        }
        zm.setAreasWidth(!isExt)
    }
    function getCoordsRotatedPoint(x, y, angle) {
        // Convertir el ángulo a radianes
        var radians = angle * Math.PI / 180;

        // Calcular las coordenadas rotadas
        var rotatedX = x * Math.cos(radians) - y * Math.sin(radians);
        var rotatedY = x * Math.sin(radians) + y * Math.cos(radians);

        return { x: rotatedX, y: rotatedY };
    }
    function saveZoomAndPosHouse(house, isExt){
        let json=zfdm.getJsonAbs()
        if(!json[app.stringRes+'zoompos']){
            json[app.stringRes+'zoompos']={}
        }
        let sNomItem=''+app.stringRes+'zoompos'
        if(isExt)sNomItem+='Back'
        json[sNomItem]['h'+house]=r.getZoomAndPos()
        if(u.fileExist(apps.url.replace('file://', ''))){
            let dataModNow=new Date(Date.now())
            json.params.msmod=dataModNow.getTime()
        }
        let njson=JSON.stringify(json, null, 2)
        log.lv('json: '+njson)
        //zm.fileData=njson
        //zm.currentData=njson
        u.setFile(apps.url.replace('file://', ''), njson)
    }
    //Función para el desarrollo de el posicionamiento automático.
    function mr(x, y) {
        let c='import QtQuick\n'
        c+='Rectangle {\n'
        c+='    color: "red"\n'
        c+='    Timer{\n'
        c+='        running:true; repeat:false;interval:5000\n'
        c+='        onTriggered: parent.destroy()\n'
        c+='    }\n'
        c+='}\n'
        var d = Qt.createQmlObject(c, capaFront);
        d.width=50
        d.height=50
        d.border.width=4
        d.border.color='yellow'
        d.x = x-25;
        d.y = y-25;
    }
    //<--ZoomAndPan

    //-->Funciones Varias
    function unloadExt(t){
        app.t=t

        zm.ev=false
        //aspsCircle.clear()
        aspsCircleBack.clear()
        zoolDataView.clearExtData()
        ae.width=r.width
        ae.d=r.width
        ai.width=r.width
        zm.objTapa.opacity=0.0
        aspsCircle.opacity=1.0
        aspsCircle.visible=true
        aspsCircleBack.opacity=0.0
        //aspsCircle.visible=false
        panelAspectsBack.opacity=0.0
        loadFromFile(apps.url, t, false)
    }
    function resetGlobalVars(){
        if(!r.lockEv){
            r.ev=false
        }
        r.lockEv=false
        r.currentPlanetIndex=-1
        r.currentPlanetIndexBack=-1
        r.currentHouseIndex=-1
        r.currentHouseIndexBack=-1
        r.currentSignIndex= 0
        r.currentNom= ''
        r.currentNomBack= ''
        r.currentFecha= ''
        r.currentFechaBack= ''
        r.currentGradoSolar= -1
        r.currentGradoSolarBack= -1
        r.currentMinutoSolar= -1
        r.currentMinutoSolarBack= -1
        r.currentSegundoSolar= -1
        r.currentSegundoSolarBack= -1
        r.currentGmt= 0.0
        r.currentGmtBack= 0.0
        r.currentLon= 0.0
        r.currentLonBack= 0.0
        r.currentLat= 0.0
        r.currentLatBack= 0.0
        r.uSon=''
        r.uSonBack=''
        apps.showAspPanelBack=false
        apps.urlBack=''
        apps.showAspPanelBack=false
        apps.showAspCircleBack=false
    }
    function getEdad(d, m, a, h, min) {
        let hoy = new Date(Date.now())
        let fechaNacimiento = new Date(a, m, d, h, min)
        fechaNacimiento=fechaNacimiento.setMonth(fechaNacimiento.getMonth() - 1)
        let fechaNacimiento2 = new Date(fechaNacimiento)
        let edad = hoy.getFullYear() - fechaNacimiento2.getFullYear()
        let diferenciaMeses = hoy.getMonth() - fechaNacimiento2.getMonth()
        if(diferenciaMeses < 0 ||(diferenciaMeses === 0 && hoy.getDate() < fechaNacimiento2.getDate())){
            edad--
        }
        return edad
    }
    function getEdadRS(d, m, a, h, min) {
        let hoy = zm.currentDate//new Date(Date.now())
        let fechaNacimiento = new Date(a, m, d, h, min)
        fechaNacimiento=fechaNacimiento.setMonth(fechaNacimiento.getMonth() - 1)
        let fechaNacimiento2 = new Date(fechaNacimiento)
        let edad = hoy.getFullYear() - fechaNacimiento2.getFullYear()
        let diferenciaMeses = hoy.getMonth() - fechaNacimiento2.getMonth()
        if(diferenciaMeses < 0 ||(diferenciaMeses === 0 && hoy.getDate() < fechaNacimiento2.getDate())){
            edad--
        }
        return edad
    }
    function getAgeFromTwoDates(fechaNacimiento, fechaActual) {
        var edad = fechaActual.getFullYear() - fechaNacimiento.getFullYear();
        var mes = fechaActual.getMonth() - fechaNacimiento.getMonth();

        if (mes < 0 || (mes === 0 && fechaActual.getDate() < fechaNacimiento.getDate())) {
            edad--;
        }

        return edad;
    }
    function getAPD(isBack){
        return !isBack?planetsCircle.getAPD():planetsCircleBack.getAPD()
    }
    function getIndexSign(gdec){
        let index=0
        let g=0.0
        for(var i=0;i<12+5;i++){
            g = g + 30.00
            if (g > parseFloat(gdec)){
                break
            }
            index = index + 1
        }
        return index
    }
    function getIndexHouse(gdec, isBack){
        let json=!isBack?zm.currentJson:zm.currentJsonBack
        let index=0
        let g=0.0
        for(var i=0;i<12;i++){
            let iseg=json.ph['h'+parseInt(i+1)].gdec
            let fseg
            if(i!==11){
                fseg=json.ph['h'+parseInt(i+2)].gdec
            }else{
                fseg=json.ph['h1'].gdec
            }
            if(fseg<iseg)fseg=fseg+360
            if(gdec>=iseg && gdec<=fseg){
                index=i
                break
            }
        }
        return index
    }
    /**
     * @fileoverview Funciones de utilidad para cálculos astrológicos en QML.
     * * NOTA: Para usar esto en QML, puedes definir un componente como:
     * import "astrology_utils.js" as Astrologia
     * Y luego llamar a la función: Astrologia.obtenerCasaAstrologica(miGrado)
     */



    function getJsonPhToArray(jsonPh){
        let a=[]
        for(var i=1;i<13;i++){
            //log.lv('--->:'+JSON.stringify(jsonPh['h'+i], null, 2))
            a.push(jsonPh['h'+i].gdec)
        }
        return a
    }
    function getHouseIndexFromArrayDegs(planetDegree, cusps_degrees) {
        const numCusps = cusps_degrees.length;

        // Aseguramos que el grado esté normalizado en el rango [0, 360)
        let degree = planetDegree % 360;
        if (degree < 0) {
            degree += 360;
        }

        // Iteramos a través de las 12 casas (el índice i representa la Casa i+1)
        for (let i = 0; i < numCusps; i++) {
            // La cúspide de inicio de la casa actual (Casa i+1)
            const startCusp = cusps_degrees[i];

            // La cúspide de fin de la casa actual, que es la cúspide de la siguiente casa (C i+2).
            // Usamos el operador % para envolver de C12 a C1.
            const endCusp = cusps_degrees[(i + 1) % numCusps];

            // La casa actual es el rango [startCusp, endCusp)

            if (startCusp <= endCusp) {
                // Caso 1: Rango normal que no cruza el punto 0/360.
                // Ej: C3 (19.74°) a C4 (52.47°)
                if (degree >= startCusp && degree < endCusp) {
                    return i;
                }
            } else {
                // Caso 2: Rango que cruza el punto 0/360 (envoltura).
                // Ej: C2 (351.03°) a C3 (19.74°).
                // Esto incluye grados mayores que C2 O menores que C3.
                if (degree >= startCusp || degree < endCusp) {
                    return i;
                }
            }
        }

        // En teoría, este código nunca debería ser alcanzado si las cúspides cubren 360 grados.
        // Devolvemos 0 como un valor predeterminado para el índice de la Casa 1.
        return 0;
    }

    // Hacemos la función y el array de cúspides accesibles desde QML.
    // En QML, puedes importar este archivo y acceder a las funciones y variables exportadas.
    //var obtenerCasaAstrologica = obtenerCasaAstrologica;
    //var CUSPS_DEGREES = CUSPS_DEGREES;
    function getSignOfDeg(deg){
        let is=-1
        if(deg===1 || deg===13 || deg===25)is=0//Aries
        if(deg===2 || deg===14 || deg===26)is=1//Tauro
        if(deg===3 || deg===15 || deg===27)is=2//Géminis
        if(deg===4 || deg===16 || deg===28)is=3//Cáncer
        if(deg===5 || deg===17 || deg===29)is=4//Leo
        if(deg===6 || deg===18)is=5//Virgo
        if(deg===7 || deg===19)is=6//Libra
        if(deg===8 || deg===20)is=7//Escorpio
        if(deg===9 || deg===21)is=8//Sagitario
        if(deg===10 || deg===22)is=9//Capricornio
        if(deg===11 || deg===23)is=10//Acuario
        if(deg===12 || deg===24)is=11//Piscis

        return is
    }
    function convertDDToDMS(D, lng) {
        return {
            dir: D < 0 ? (lng ? "W" : "S") : lng ? "E" : "N",
            deg: 0 | (D < 0 ? (D = -D) : D),
            min: 0 | (((D += 1e-9) % 1) * 60),
            sec: (0 | (((D * 60) % 1) * 6000)) / 100,
        };
    }
    function getDDToDMS(D) {
        return {
            deg: 0 | (D < 0 ? (D = -D) : D),
            min: 0 | (((D += 1e-9) % 1) * 60),
            sec: (0 | (((D * 60) % 1) * 6000)) / 100,
        };
    }
    function getAspType(g1, g2, showLog, index, indexb, pInt, pExt){
        let ret=-1

        //Prepare Grado de Margen de Conjunción
        let gmcon1=parseFloat(g2 - 0.25)
        let gmcon2=parseFloat(g2 + 0.25)
        //Conjunción
        if(g1 >= gmcon1 && g1 <= gmcon2 ){
            ret=0
            return ret
        }

        //Prepare Grado de Oposición
        let gop=parseFloat( parseFloat(g1) + 180.00)
        if(gop>=360.00)gop=parseFloat(360.00-gop)
        if(gop<0)gop=Math.abs(gop)
        //if(showLog)log.lv('g1:'+g1+'\ngop: '+gop)
        //Oposición
        if(g1 >= gop-0.25 && g1 <= gop+0.25 ){
            ret=1
            return ret
        }

        //Prepare Grado de Cuadratura
        let gcu=parseFloat( parseFloat(g1) + 90.00)
        if(gcu>=360.00)gcu=parseFloat(360.00-gcu)
        if(gcu<0)gcu=Math.abs(gcu)
        let gmcua1=parseFloat(gcu - 0.25)
        let gmcua2=parseFloat(gcu + 0.25)

        let gcu2=parseFloat( parseFloat(g1) - 90.00)
        if(gcu2>=360.00)gcu2=parseFloat(360.00-gcu2)
        if(gcu2<0)gcu2=Math.abs(gcu2)
        let gmcua3=parseFloat(gcu2 - 0.25)
        let gmcua4=parseFloat(gcu2 + 0.25)
        //if(showLog && indexb === 6 && pInt==='Sol')log.lv('pInt '+pInt+':'+g1+'\npExt '+pExt+': g2:'+g2+' gcu: '+gcu+'\ngmcua1: '+gmcua1+'\ngmcua2: '+gmcua2)
        //Cuadratura
        if((g2 >= gmcua1 && g2 <= gmcua2) || (g2 >= gmcua3 && g2 <= gmcua4)){
            ret=2
            return ret
        }
        return ret
    }
    function setHousesPointerShow(ih, only){
        if(!only){
            let i=r.aHouseShowed.indexOf(ih)
            if(i>=0){
                aHouseShowed.splice(i, 1);
            }else{
                aHouseShowed.push(ih)
            }
        }else{
            r.aHouseShowed=[]
            r.aHouseShowed.push(ih)
        }
        //log.lv('r.aHouseShowed: '+r.aHouseShowed)

    }
    //<--Funciones Varias

    //-->Data
    function getParams(){
        return zfdm.getJsonAbsParams()
    }
    function getBodieStatus(bodie, sign) {
        // Definimos las tablas de exaltación, caída y domicilio para cada cuerpo celeste
        const exaltation = {
            'Sol': 'aries',
            'Luna': 'tauro',
            'Mercurio': 'virgo',
            'Venus': 'piscis',
            'Marte': 'capricornio',
            'Júpiter': 'cancer',
            'Saturno': 'libra',
            'Urano': 'escorpio',
            'Neptuno': 'leo',
            'Plutón': 'aries',
            'N.Norte': 'geminis',
            'N.Sur': 'sagitario',
            'Quirón': 'aries',
            'Selena': 'tauro',
            'Lilith': 'escorpio',
            'Pholus': 'sagitario',
            'Ceres': 'cancer',
            'Pallas': 'libra',
            'Juno': 'leo',
            'Vesta': 'virgo'
        };

        const fall = {
            'Sol': 'libra',
            'Luna': 'escorpio',
            'Mercurio': 'piscis',
            'Venus': 'virgo',
            'Marte': 'cancer',
            'Júpiter': 'capricornio',
            'Saturno': 'aries',
            'Urano': 'tauro',
            'Neptuno': 'capricornio',
            'Plutón': 'libra',
            'N.Norte': 'sagitario',
            'N.Sur': 'geminis',
            'Quirón': 'libra',
            'Selena': 'escorpio',
            'Lilith': 'tauro',
            'Pholus': 'geminis',
            'Ceres': 'capricornio',
            'Pallas': 'aries',
            'Juno': 'acuario',
            'Vesta': 'piscis'
        };

        const domicile = {
            'Sol': 'leo',
            'Luna': 'cancer',
            'Mercurio': 'geminis',
            'Venus': 'tauro',
            'Marte': 'aries',
            'Júpiter': 'sagitario',
            'Saturno': 'capricornio',
            'Urano': 'acuario',
            'Neptuno': 'piscis',
            'Plutón': 'escorpio',
            'N.Norte': 'geminis',
            'N.Sur': 'sagitario',
            'Quirón': 'aries',
            'Selena': 'tauro',
            'Lilith': 'escorpio',
            'Pholus': 'sagitario',
            'Ceres': 'cancer',
            'Pallas': 'libra',
            'Juno': 'leo',
            'Vesta': 'virgo'
        };

        // Verificamos el estado del cuerpo celeste
        if (exaltation[bodie] === sign) {
            return 'exaltación';
        } else if (fall[bodie] === sign) {
            return 'caída';
        } else if (domicile[bodie] === sign) {
            return 'domicilio';
        } else {
            return 'normal';
        }
    }
    //<--Data
}
