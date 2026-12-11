import QtQuick
import QtQuick.Controls
import QtQuick.Window
import Qt.labs.folderlistmodel

import unik.UnikQProcess 1.0


import "./js/Funcs_v2.js" as JS
import "./js/Capture.js" as CAP
import "./comps" as Comps

//Default Modules
import comps.ZoolAppSettings 1.0
import comps.FocusSen 1.0
import ZoolNewsAndUpdates 3.4
import ZoolMainWindow 1.0

import ZoolText 1.4
import ZoolDataView 1.2
import ZoolEvolutionView 1.0
import ZoolLogView 1.0

import ZoolFileDataManager 1.0
import ZoolDataSheet 1.0
import web.ZoolServerFileDataManager 1.0

//import ZoolBodies 1.10
import ZoolMap 7.0
import ZoolBodiesGuiTools 1.0

//-->Menus
import ZoolMenus.ZoolTopMenuBar 1.1
import ZoolMenus.ZoolMenuCtxAs 1.0
import ZoolMenus.ZoolMapMenuCtx 1.0
import ZoolMenuCtxPlanetsAsc 1.0
import ZoolMenuCtxHouses 1.0
//<--Menus


import ZoolControlsTime 1.0

import ZoolSectionsManager 1.2

import gui.ZoolDataBodies 3.3

import comps.ZoolPanelNotifications 1.1
import web.ZoolWebStatusManager 1.0
//import MinymaClient 1.0

import ZoolDataManager 1.0
import ZoolDataEditor 1.0
import ZoolInfoDataView 1.0
import ZoolBottomBar 1.0


import ZoolRemoteDataManager 1.0

import comps.PushOver 1.0


import swe 1.0




import ZoolUnik 1.0
import ZoolCompat 1.0

ZoolMainWindow{
    id: app
    visible: true
    //Runik: solo pantalla grande de TV (Smart Connect, modo PC), apaisada.
    visibility: Qt.platform.os==='android'?Window.FullScreen:Window.Maximized
    width: Screen.width
    height: Screen.height
    color: 'black' //Zool v6: tema oscuro fijo
    title: 'Zool '+version
    property bool dev: Qt.application.arguments.indexOf('-dev')>=0
    //property var qmlListErrors: qmlErrorLogger.messages
    property string version: '0.0.-1'
    property string folderImgsName: 'imgs_v2'
    //property string sweBodiesPythonFile: Qt.platform.os==='linux'?'astrologica_swe_v4.py':'astrologica_swe.py'


    property bool sweFromCpp: true
    //Python
    //Runik copia las efemérides de Swiss Ephemeris a AppData/ephe
    property string sweFolder: u.getPath(4)+'/ephe'
    property string sweBodiesPythonFile: Qt.platform.os==='windows'?'astrologica_swe_v4.py':'zool_swe_portable_2.10.3.2_v2.py'
    property string pythonLocation: !sweFromCpp?(Qt.platform.os==='windows'?'"'+u.getPath(1).replace(/\"/g, '')+'/Python/python.exe"':'python3'):''

    property var j: JS
    //property var c: CAP

    property string mainLocation: ''
    //property string pythonLocation: Qt.platform.os==='linux'?'python3':pythonLocationSeted?'"'+pythonLocationSeted+'"':'"'+u.getPath(4)+'/Python/python.exe'+'"'

    //property string pythonLocation: Qt.platform.os==='linux'?'python3':'python'

    //Tamaño base de letra. Nunca menor al 2.5% del ancho total de la pantalla.
    //Ctrl++ / Ctrl+- lo agrandan o achican (se guarda en apps.fs).
    property int fsMin: Math.ceil((Screen.width>0?Screen.width:width)*0.025)
    property int fsMax: Math.round((Screen.width>0?Screen.width:width)*0.08)
    property int fs: Math.max(fsMin, apps.fs)
    function cambiarFs(sentido){
        let paso=Math.max(1, Math.round(app.fs*0.08))
        let n=app.fs+(sentido>0?paso:-paso)
        if(n<app.fsMin)n=app.fsMin
        if(n>app.fsMax)n=app.fsMax
        apps.fs=n
        if(typeof zpn!=='undefined' && zpn.logTemp){
            let txt='Tamaño de letra: '+n
            if(n===app.fsMin)txt+=' (mínimo)'
            if(n===app.fsMax)txt+=' (máximo)'
            zpn.logTemp(txt, 2000)
        }
    }
    property string stringRes: 'Screen'+Screen.width+'x'+Screen.height
    property string url
    property string t: 'vn'

    property bool backIsSaved: false

    property var objInFullWin
    //property bool capturing: false

    property bool showCenterLine: false
    property bool enableAn: false
    property int msDesDuration: 500

    property var minymaClient2
    property var objZoolFileExtDataManager
    property var aExtsIds: []

    //    property string fileData: ''
    //    property string fileDataBack: ''
    //    property string currentData: ''
    //    property string currentDataBack: ''
    //    property var currentJson
    //    property var currentJsonBack
    property bool setFromFile: false

    //Para analizar signos y ascendentes por región
    property int currentIndexSignData: 0
    property var currentJsonSignData: ''


    property date currentDateBack
    property string currentNomBack: ''
    property string currentFechaBack: ''
    property string currentLugarBack: ''
    property int currentAbsolutoGradoSolarBack: -1
    property int currentGradoSolarBack: -1
    property int currentMinutoSolarBack: -1
    property int currentSegundoSolarBack: -1
    property real currentGmtBack: 0
    property real currentLonBack: 0.0
    property real currentLatBack: 0.0


    property bool lock: false


    property var signos: ['Aries', 'Tauro', 'Géminis', 'Cáncer', 'Leo', 'Virgo', 'Libra', 'Escorpio', 'Sagitario', 'Capricornio', 'Acuario', 'Piscis']
    property var planetas: ['Sol', 'Luna', 'Mercurio', 'Venus', 'Marte', 'Júpiter', 'Saturno', 'Urano', 'Neptuno', 'Plutón', 'N.Sur', 'N.Norte', 'Quirón', 'Selena', 'Lilith', 'Pholus', 'Ceres', 'Pallas', 'Juno', 'Vesta']
    property var planetasArchivos: ['sol', 'luna', 'mercurio', 'venus', 'marte', 'jupiter', 'saturno', 'urano', 'neptuno', 'pluton', 'nodo_norte', 'nodo_sur', 'quiron', 'selena', 'lilith', 'pholus', 'ceres', 'pallas', 'juno', 'vesta', 'asc', 'mc']
    property var planetasReferencia: ['el sol', 'la luna', 'el planeta mercurio', 'el planeta venus', 'el planeta marte', 'el planeta jupiter', 'el planeta saturno', 'el planeta urano', 'el planeta neptuno', 'pluton', 'el nodo sur', 'el nodo norte', 'el asteroide quiron', 'la luna blanca selena', 'la luna negra lilith', 'el ascendente', 'el medio cielo']
    property var planetasRes: ['sun', 'moon', 'mercury', 'venus', 'mars', 'jupiter', 'saturn', 'uranus', 'neptune', 'pluto', 's', 'n', 'hiron', 'selena', 'lilith', 'pholus', 'ceres', 'pallas', 'juno', 'vesta']
    property var objSignsNames: ['ari', 'tau', 'gem', 'cnc', 'leo', 'vir', 'lib', 'sco', 'sgr', 'cap', 'aqr', 'psc']
    property var signColors: ['red', '#FBE103', '#09F4E2', '#0D9FD6','red', '#FBE103', '#09F4E2', '#0D9FD6','red', '#FBE103', '#09F4E2', '#0D9FD6']
    property var meses: ['enero', 'febrero', 'marzo', 'abril', 'mayo', 'junio', 'julio', 'agosto', 'septiembre', 'octubre', 'noviembre', 'diciembre']

    //Asp Astrolog Search
    property var planetasAS: ['Sol', 'Luna', 'Mercurio', 'Venus', 'Marte', 'Júpiter', 'Saturno', 'Urano', 'Neptuno', 'Plutón', 'N.Sur']
    //property var planetasResAS: ['sun', 'moon', 'mercury', 'venus', 'mars', 'jupiter', 'saturn', 'uranus', 'neptune', 'pluto', 'North Node']

    property var arbolGenealogico: ['Raíz', 'Portal', 'Ala', 'Integrador']

    //property var ahys: ['P', 'K', 'O', 'R', 'C', 'A', 'V', 'X', 'H', 'T', 'B', 'G', 'M']
    property var ahys: ['P', 'K', 'O', 'R', 'C', 'A', 'V', 'X', 'H', 'T', 'B', 'M']
    property var ahysNames: ['Placidus', 'Koch', 'Porphyrius', 'Regiomontanus', 'Campanus', 'Iguales', 'Vehlow', 'Sistema de Rotación Axial', 'Azimuthal', 'Topocéntrico', 'Alcabitus', 'Morinus']
    /*
                ‘P’     Placidus
                ‘K’     Koch
                ‘O’     Porphyrius
                ‘R’     Regiomontanus
                ‘C’     Campanus
                ‘A’ or ‘E’     Equal (cusp 1 is Ascendant)
                ‘V’     Vehlow equal (Asc. in middle of house 1)
                ‘X’     axial rotation system
                ‘H’     azimuthal or horizontal system
                ‘T’     Polich/Page (“topocentric” system)
                ‘B’     Alcabitus
                ‘G’     Gauquelin sectors
                ‘M’     Morinus
*/



    property var cmd

    //XAs
    property var currentXAs
    property bool showPointerXAs: true
    property var currentXAsBack
    property bool showPointerXAsBack: true

    property var ci: xApp
    property var ciPrev

    property bool sspEnabled: false

    property bool show3D: false

    //Del main de zool3d
    property color c: 'white'

    menuBar: ZoolTopMenuBar {
        id: menuBar
    }
    onDevChanged: {
        if(dev){
            let c=u.getFile('./dev.qml')
            let comp=Qt.createQmlObject(c, xApp, 'devqmlcode')
        }
    }
    onShow3DChanged: {
        if(!show3D)tRestoreLate3D.restart()
    }
    Timer{
        id: tRestoreLate3D
        running: false
        repeat: false
        interval: 1000
        onTriggered: zm.unloadExt(app.t)
    }
    Connections {
        target: typeof qmlErrorLogger!=='undefined'?qmlErrorLogger:null
        ignoreUnknownSignals: true
        function onMessagesChanged() {
            if(apps.showQmlErrors)log.lv(qmlErrorLogger.messages[qmlErrorLogger.messages.length-1]);
        }
    }
    FontLoader {source: "./fonts/fa-brands-400.ttf";}
    FontLoader {source: "./fonts/fontawesome-webfont.ttf";}
    FontLoader {source: "./fonts/ArialMdm.ttf";}
    FontLoader {source: "./fonts/typewriter.ttf";}
    ZoolUnik{id: u}
    Swe{
        id: swe
        Component.onCompleted: {
            //QString getBodiePosJson(int bi, int a, int m, int d, int h, int min, int gmt, double lon, double lat, double alt);
            /*log.lv('')
            log.lv('Calculando posición actual de sol...')
            let jb=swe.getBodiePosJson(0, 1975, 6, 20, 23, 4, -3, -69.59, -35.48, 1440);
            log.lv('Posición: '+JSON.stringify(JSON.parse(jb), null, 2))

            //QString getHousesPos(int a, int m, int d, int h, int min, int gmt, double lon, double lat, QString hsys);
            */
            //zm.getSweJson(1975, 6, 20, 23, 4, -3, -69.59, -35.48, 1440)
        }
    }
    ZoolAppSettings{id: apps}
    //Runik/TV: los paneles izquierdo y derecho no se muestran a la vez
    Connections{
        target: apps
        function onShowLatIzqChanged(){ if(apps.showLatIzq && apps.showLatDer)apps.showLatDer=false }
        function onShowLatDerChanged(){ if(apps.showLatDer && apps.showLatIzq)apps.showLatIzq=false }
    }
    ZoolRemoteDataManager{id: zrdm}
    ZoolFileDataManager{id: zfdm}
    ZoolDataSheet{id: zds}
    ZoolServerFileDataManager{id: zsfdm}
    Rectangle{
        id: xVisibleItems
        color: apps.backgroundColor
        anchors.fill: parent
        visible: !app.show3D
        Item{
            id: xApp
            objectName: 'xApp'
            anchors.fill: parent
            Rectangle{
                id: xZoolMap
                width: xMed.width
                height: xMed.height
                border.width: xZoolMap.showDevLines?10:0
                border.color: '#ff8833'
                color: xZoolMap.showDevLines?'gray':'transparent'
                //Runik/TV: el mapa ocupa exactamente el área de xMed (lo que dejan libre los paneles).
                //Antes se centraba en toda la ventana y con la lista derecha visible quedaba corrido y recortado.
                x: xMed.x
                anchors.bottom: parent.bottom
                property bool showDevLines: false
                Rectangle{
                    id: xSwe1
                    width: parent.width
                    height: parent.height
                    transform: Scale{ xScale: xZoolMap.showDevLines?0.25:1.0; yScale: xZoolMap.showDevLines?0.25:1.0 }
                    color: apps.backgroundColor
                    x: (xZoolMap.showDevLines?(parent.width*0.5)-width*0.25*0.5:0)
                    y: xZoolMap.showDevLines?(parent.height*0.5)-height*0.25*0.5:0
                    clip: true
                    //ZoolBodies{id: sweg;objectName: 'sweg'; visible: !apps.dev}
                    ZoolMap{
                        id: zm;
                        rectXBackItems.width: xMed.width
                        rectXBackItems.height: xMed.height
                    }
                    Image {
                        id: xDataBarUItemGrabber
                        //source: xDataBar.uItemGrabber
                        source: zoolDataView.uItemGrabber
                        width: parent.width
                        fillMode: Image.PreserveAspectCrop
                        visible: zm.capturing
                    }
                    /*
                    Image{
                        id: xAspsUItemGrabber
                        source: zm.objZoolAspectsView.uItemGrabber
                        width: parent.width*0.2
                        height: parent.width*0.2
                        fillMode: Image.PreserveAspectCrop
                        anchors.bottom: parent.bottom
                        visible: zm.capturing
                        Rectangle{
                            anchors.fill: parent
                            color: 'transparent'
                            border.width: 1
                            border.color: 'red'
                            visible: apps.dev
                        }
                    }
                    Image{
                        id: xAspsUItemGrabberBack
                        source: zm.objZoolAspectsViewBack.uItemGrabber
                        width: parent.width*0.2
                        height: parent.width*0.2
                        fillMode: Image.PreserveAspectCrop
                        anchors.top: parent.top
                        visible: zm.capturing && zm.ev
                        Rectangle{
                            anchors.fill: parent
                            color: 'transparent'
                            border.width: 1
                            border.color: 'red'
                            visible: apps.dev
                        }
                    }
                    Image {
                        id: xElementsUItemGrabber
                        //source: panelElements.uItemGrabber
                        //source: zoolElementsView.uItemGrabber
                        //width: panelElements.width
                        //fillMode: Image.PreserveAspectFit
                        fillMode: Image.PreserveAspectCrop
                        anchors.top: xDataBarUItemGrabber.bottom
                        anchors.right: parent.right
                        anchors.rightMargin: 0-width*0.75
                        transform: Scale {
                            xScale: 0.25
                            yScale: 0.25
                        }
                        visible: zm.capturing
                    }
                    */
                    Rectangle{
                        anchors.fill: parent
                        color: 'transparent'
                        border.width: 1
                        border.color: 'yellow'
                        visible: apps.dev
                    }
                    Rectangle{
                        width: 6
                        height: xApp.height*2
                        color: 'transparent'//apps.fontColor
                        border.width: 1
                        border.color: 'red'
                        anchors.centerIn: parent
                        visible: app.showCenterLine
                    }
                    Rectangle{
                        width: xApp.height*2
                        height: 6
                        color: 'transparent'//apps.fontColor
                        border.width: 1
                        border.color: 'red'
                        anchors.centerIn: parent
                        visible: app.showCenterLine
                    }
                    ZoolText{
                        id: capDate
                        text: 'Imagen creada por Zool'
                        tf: Text.PlainText
                        w: app.fs*6
                        font.pixelSize: app.fs*0.5
                        anchors.bottom: parent.bottom
                        anchors.right: parent.right
                        visible: zm.capturing
                    }
                }
                Rectangle{
                    id: xDevLines
                    width: 4
                    height: parent.height*4
                    anchors.centerIn: parent
                    visible: xZoolMap.showDevLines
                    Rectangle{
                        width: parent.parent.width*4
                        height: 4
                        anchors.centerIn: parent
                    }
                }
            }
            Rectangle{
                id: xMsgProcDatos
                width: txtPD.contentWidth+app.fs
                height: app.fs*4
                color: 'black'
                border.width: 2
                border.color: 'white'
                visible: false
                anchors.centerIn: parent
                ZoolText {
                    id: txtPD
                    text: 'Procesando datos...'
                    w: app.fs*6
                    //font.pixelSize: app.fs
                    //color: 'white'
                    anchors.centerIn: parent
                }
                MouseArea{
                    anchors.fill: parent
                    onClicked: parent.visible=false
                }
            }
            //Keys.onDownPressed: Qt.quit()
        }
        Item{
            id: capa101
            anchors.fill: xApp
            ZoolDataView{id: zoolDataView;}
            Row{
                anchors.top: zoolDataView.bottom
                anchors.bottom: xBottomBar.top
                Rectangle{
                    id: xLatIzq
                    width: xApp.width*0.4 //Runik/TV: el doble de ancho
                    height: parent.height
                    color: apps.backgroundColor
                    visible: apps.showLatIzq
                    ZoolSectionsManager{id: zsm}

                    FocusSen{visible: apps.zFocus==='xLatIzq'}
                }
                Item{
                    width: xLatIzq.width;
                    height: 1;
                    visible: false //Runik/TV: al ocultar un panel, xMed usa ese espacio


                }
                Item{
                    id: xMed
                    width: xApp.width-(xLatIzq.visible?xLatIzq.width:0)-(xLatDer.visible?xLatDer.width:0)
                    height: parent.height


                    //ZoolElementsView{id: zoolElementsView}
                    //ExtId
                    Text{
                        text: '<b>uExtId: '+zoolDataView.uExtIdLoaded+'</b>'
                        font.pixelSize: app.fs*0.5
                        color: apps.fontColor
                        anchors.horizontalCenter: parent.horizontalCenter
                        visible: apps.dev
                    }
                    /*
                    Item{
                        id: xControlsTime
                        width: controlsTime.width
                        height: controlsTime.height
                        anchors.bottom: parent.bottom
                        anchors.horizontalCenter: parent.horizontalCenter
                        property bool showCT: false
                        MouseArea{
                            anchors.fill: parent
                            onClicked: xControlsTime.showCT=!xControlsTime.showCT
                        }
                        Item{
                            id:xIconClock
                            width: app.fs
                            height: width
                            //anchors.horizontalCenter: parent.horizontalCenter
                            anchors.right: parent.left
                            anchors.bottom: parent.bottom
                            anchors.bottomMargin: app.fs*0.1
                            MouseArea{
                                anchors.fill: parent
                                onClicked: {
                                    xControlsTime.showCT=!xControlsTime.showCT
                                    xControlsTimeBack.showCT=false
                                }
                            }
                            Text{
                                id:ccinit
                                text:'\uf017'
                                font.family: 'FontAwesome'
                                font.pixelSize: app.fs*0.75
                                color: apps.houseColor
                                anchors.centerIn: parent
                            }
                        }
                        //Comps.ControlsTime{
                        ZoolControlsTime{
                            id: controlsTime
                            anchors.horizontalCenter: parent.horizontalCenter
                            anchors.bottom: parent.bottom
                            anchors.bottomMargin: h
                            property int h: parent.showCT?0:0-height
                            setAppTime: true
                            onGmtChanged: zm.currentGmt=gmt
                            Behavior on h{NumberAnimation{duration: 250; easing.type: Easing.InOutQuad}}
                        }

                    }
                    Item{
                        id: xControlsTimeBack
                        width: controlsTimeBack.width
                        height: controlsTimeBack.height
                        anchors.bottom: parent.bottom
                        anchors.horizontalCenter: parent.horizontalCenter
                        visible: zm.ev
                        property bool showCT: false
                        MouseArea{
                            anchors.fill: parent
                            onClicked: xControlsTimeBack.showCT=!xControlsTimeBack.showCT
                        }
                        Item{
                            id:xIconClockBack
                            width: app.fs
                            height: width
                            //anchors.horizontalCenter: parent.horizontalCenter
                            //anchors.horizontalCenterOffset: width+app.fs*0.5
                            anchors.left: parent.right
                            anchors.bottom: parent.bottom
                            anchors.bottomMargin: app.fs*0.1
                            MouseArea{
                                anchors.fill: parent
                                onClicked: {
                                    xControlsTimeBack.showCT=!xControlsTimeBack.showCT
                                    xControlsTime.showCT=false
                                }
                            }
                            Text{
                                id:ccinitBack
                                text:'\uf017'
                                font.family: 'FontAwesome'
                                font.pixelSize: app.fs*0.75
                                color: apps.houseColorBack//apps.fontColor
                                anchors.centerIn: parent
                            }
                        }
                        ZoolControlsTime{
                            id: controlsTimeBack
                            isBack: true
                            anchors.horizontalCenter: parent.horizontalCenter
                            anchors.bottom: parent.bottom
                            anchors.bottomMargin: h
                            property int h: parent.showCT?0:0-height
                            setAppTime: true
                            onGmtChanged: zm.currentGmtBack=gmt
                            Behavior on h{NumberAnimation{duration: 250; easing.type: Easing.InOutQuad}}
                        }
                    }
                    */
                    FocusSen{
                        width: parent.width
                        anchors.left: parent.left
                        visible: apps.zFocus==='xMed'
                    }
                    Rectangle{
                        id: centro
                        width: 10
                        height: 5000
                        anchors.centerIn: parent
                        visible: false
                        Rectangle{
                            width: pppText.contentWidth+10
                            height: app.fs
                            anchors.centerIn: parent
                            Text{
                                id: pppText
                                font.pixelSize: app.fs*0.5
                                anchors.centerIn: parent
                            }
                        }
                    }
                    ZoolBodiesGuiTools{
                        id: xTools
                        anchors.bottom: parent.bottom
                        anchors.right: parent.right
                        //anchors.rightMargin: app.width*0.2
                    }
                }
                Item{
                    id: xLatDer
                    width: xApp.width*0.4 //Runik/TV: el doble de ancho
                    height: parent.height
                    visible: apps.showLatDer //Runik/TV: Ctrl+Right muestra/oculta

                    //Chat{id: chat; z: onTop?panelPronEdit.z+1:panelControlsSign.z-1}
                    //PanelControlsSign{id: panelControlsSign}
                    ZoolDataBodies{id: zoolDataBodies}
                    //PanelPronEdit{id: panelPronEdit;}
                    FocusSen{visible: apps.zFocus==='xLatDer'}
                }
            }
            //Runik/TV: las notificaciones quedan fuera del panel derecho para verse aunque esté oculto
            Item{
                id: xNotificaciones
                width: xApp.width*0.2
                anchors.top: zoolDataView.bottom
                anchors.bottom: xBottomBar.top
                anchors.right: parent.right
                ZoolPanelNotifications{
                    id: zpn
                    anchors.right: parent.right
                    anchors.rightMargin: apps.zFocus==='xLatDer'&&apps.showLatDer?xLatDer.width:0
                }
            }
            //Comps.XDataStatusBar{id: xDataStatusBar}

            ZoolBottomBar{
                id: xBottomBar
                //clip: true

            }
            ZoolInfoDataView{id: xInfoData; z: 1500}
            ZoolDataEditor{id: xEditor; z: 1500}
            ZoolEvolutionView{id: zev; z: 5000} //Runik/TV: por encima de todo (grilla de aspectos z 1000)
            //Zool v6: sin splash interno (tapaba el mapa ~9 s). El lanzador main.qml ya muestra
            //"Cargando Zool..." mientras se crea la app.
        }
        ZoolLogView{
            id: log;
            width: xLatIzq.width
            height: xLatIzq.height
            anchors.bottom: parent.bottom
            anchors.bottomMargin:apps.zFocus!=='cmd'?0:xBottomBar.height
        }
        ZoolWebStatusManager{id: zwsm}
        ZoolDataManager{id: zdm}
    }






    //--->3D
    property var zoolMap3D
    //ZoolMap3D{}
    //<---3D

    Item{id: xuqps}
    QtObject{
        id: setHost
        function setData(data, isData){
            if(isData){
                console.log('Host: '+data)
                let h=(''+data).replace(/\n/g, '')
                apps.host=h
                let ms=new Date(Date.now()).getTime()
                if(!apps.newClosed){
                    JS.getRD('https://github.com/nextsigner/nextsigner.github.io/raw/master/zool/windowstart/main.qml?r='+ms, setZoolStart)
                }
            }else{
                console.log('Data '+isData+': '+data)
                JS.showMsgDialog('Error! - Zool Informa', 'Problemas de conexión a internet', 'Por alguna razón, la aplicación no está pudiendo acceder a internet para obtener los datos requeridos. Error: '+data)
            }
        }
    }
    QtObject{
        id: setZoolStart
        function setData(data, isData){
            if(isData){
                console.log('Host: '+data)
                let comp=Qt.createQmlObject(data, app, 'xzoolstart')
            }else{
                console.log('setXZoolStart Data '+isData+': '+data)
                app.j.showMsgDialog('Error! - Zool Informa', 'Problemas de conexión a internet', 'Por alguna razón, la aplicación no está pudiendo acceder a internet para obtener los datos requeridos. Error: '+data)
            }
        }
    }
    PushOver{id: pushOver}
    //    Text{
    //        text: '->'+menuBar.expanded
    //        font.pixelSize: app.fs*3
    //        color: 'red'
    //    }
    //Comps.MenuPlanets{id: menuPlanets}
    ZoolMenuCtxAs{id: menuPlanets}
    ZoolMapMenuCtx{id: menuRuedaZodiacal}
    ZoolMenuPlanetsCtxAsc{id: menuPlanetsCtxAsc}
    ZoolMenuCtxHouses{id: menuCtxHouses}
    //Runik: registro de errores en tiempo de ejecución (botón 'log' o F12)
    ZoolErrorLog{id: zoolErrorLog}
    //ZoolMenuCtxView3D{id: menuView3D}
    //ZoolMediaLive{id: zoolMediaLive;parent: zoolDataBodies}

    //Este esta en el centro
    Rectangle{
        id: centroideXMed
        visible: apps.dev
        width: 6
        height: width
        color: 'transparent'
        border.width: 1
        border.color: apps.fontColor
        anchors.centerIn: parent
    }

    //Linea vertical medio
    Rectangle{
        width: 2
        height: xApp.height*2
        anchors.centerIn: parent
        visible: apps.dev
    }
    //-->Captura de pantalla (Ctrl+C) y diálogos
    //Recorte para capturar solo el área del mapa (xMed): queda detrás de todo (z negativo).
    //Se carga la captura de toda la ventana y se recorta con clip al tamaño de xMed.
    Item{
        id: recorteCaptura
        width: 10
        height: 10
        clip: true
        z: -100000
        property string ruta: ''
        property bool pendiente: false
        Image{
            id: imgRecorteCaptura
            cache: false
            smooth: true
            onStatusChanged: {
                if(status===Image.Ready && recorteCaptura.pendiente){
                    recorteCaptura.pendiente=false
                    tRecorteCaptura.restart()
                }
                if(status===Image.Error && recorteCaptura.pendiente){
                    recorteCaptura.pendiente=false
                    zpn.logTemp('No se pudo recortar la captura.', 6000)
                }
            }
        }
        Timer{
            id: tRecorteCaptura
            interval: 100
            onTriggered: {
                let dpr=Screen.devicePixelRatio>0?Screen.devicePixelRatio:1
                recorteCaptura.grabToImage(function(res){
                    app.guardarYCompartirCaptura(res, recorteCaptura.ruta)
                }, Qt.size(Math.round(recorteCaptura.width*dpr), Math.round(recorteCaptura.height*dpr)))
            }
        }
    }
    Timer{
        id: tCaptura
        interval: 350 //espera a que se cierre el diálogo antes de capturar
        property int modo: 0
        onTriggered: app.capturar(modo)
    }
    property var uGrabCaptura
    ZoolDialogo{id: zoolDialogo}
    //<--Captura de pantalla (Ctrl+C) y diálogos

    //    Timer{
    //        id: tLoadModules
    //        running: false
    //        repeat: false
    //        interval: 5000
    //        onTriggered: JS.loadModules()
    //    }

    Component.onCompleted: {
        app.proc('Zool.qml: inicio de Component.onCompleted')
        let c=''
        c='import ZoolDataManager 1.0\n'
        c+='ZoolDataManager{}'
        let obj=Qt.createQmlObject(c, capa101, 'ziscode')
        menuBar.aMenuItems.push(menuRuedaZodiacal)


        if(apps.showLatIzq && apps.showLatDer)apps.showLatDer=false
        //Runik: los archivos JSON se buscan y guardan en Documents/Zool
        if(!u.folderExist(u.zoolFolder())){
            u.mkdir(u.zoolFolder())
        }
        if(apps.workSpace===''||!u.folderExist(apps.workSpace))apps.workSpace=u.zoolFolder()
        if(apps.dev)log.lv('Ultimo archivo cargado con anterioridad: '+apps.url)
        let args=Qt.application.arguments
        JS.setFs()
        zm.setTheme(apps.currentThemeIndex)
        //Check is dev with the arg -dev
        if(args.indexOf('-dev')>=0){
            apps.dev=true
        }





        let v=u.getFile('./version')
        app.version=v.replace(/\n/g, '')
        /*if(app.version!==apps.lastVersion || apps.dev){
            apps.lastVersion=app.version
            let c='import QtQuick\n'
            c+='import ZoolNewsAndUpdates 3.4\n'
            c+='ZoolNewsAndUpdates{}\n'
            let obj=Qt.createQmlObject(c, xLatIzq, 'znaucode')
            obj.z=log.z+1
        }*/
        //if(Qt.platform.os==='linux'){
        /*if(Qt.platform.os==='windows'){
            let c='import QtQuick\n'
            c+='import comps.ZoolWinUpdate 1.0\n'
            c+='ZoolWinUpdate{}\n'
            let obj=Qt.createQmlObject(c, xLatIzq, 'zoolwinupdatecode')
            obj.z=log.z+1
        }else{
            let c='import QtQuick\n'
            c+='import comps.ZoolMultiOSUpdate 1.0\n'
            c+='ZoolMultiOSUpdate{}\n'
            let obj=Qt.createQmlObject(c, xLatIzq, 'zoolwinupdatecode')
            obj.z=log.z-1
        }*/


        //Argumentos
        var i=0
        for(i=0;i<args.length;i++){
            let a=args[i]
            if(a.indexOf('-title=')>=0){
                let mt=a.split('-title=')
                app.title=mt[1]
            }
        }

        //Check apps.workSpaceTemp
        if(apps.workSpace===''){
            let jft=u.getPath(3)+'/Zool/Temp'
            u.mkdir(jft)
            apps.workSpaceTemp=jft
        }
        if(apps.isJsonsFolderTemp){
            let jsonF=apps.workSpace
            let jsonFT=apps.workSpaceTemp
            apps.workSpace=jsonFT
            apps.workSpaceTemp=jsonF
        }

        if(apps.dev){
            log.ls('\nRunning as Dev', 0, xLatIzq.width)
            //log.ls('\nVersion:\n'+version, log.x,
            log.ls('\nu.currentFolderPath():\n'+u.currentFolderPath(), log.x, log.width)
            log.ls('\nu.getPath(4):\n'+u.getPath(4), log.x, log.width)
            log.ls('\napps.workSpace:\n'+apps.workSpace, log.x, log.width)
            log.ls('\nDocumentPath:\n'+u.getPath(3), log.x, log.width)
        }

        app.mainLocation=u.getPath(5)
        if(Qt.platform.os==='windows'){
            app.mainLocation="\""+app.mainLocation+"\""
        }
        console.log('app.mainLocation: '+app.mainLocation)
        console.log('u.getPath(3): '+u.getPath(3))
        console.log('Init app.url: '+app.url)
        let fileLoaded=false
        let appArgs=Qt.application.arguments
        let arg=''
        for(i=0;i<appArgs.length;i++){
            let a=appArgs[i]
            if(a.indexOf('file=')>=0){
                let ma=a.split('=')
                if(ma.length>1){
                    arg=ma[1]
                    //log.ls('File: '+arg, 0, xApp.width*0.5)
                    if(apps.dev)log.lv('Cargando '+arg)
                    zm.loadJsonFromFilePath(arg, false)
                    fileLoaded=true
                }
            }
        }
        if(!fileLoaded){
            //let fp=
            if(apps.url!==''&&u.fileExist(apps.url)&&apps.workSpace!==''){
                console.log('Cargando al iniciar: '+apps.url)
                //Detalles Técnicos extras
                if(apps.dev){
                    log.visible=true
                    log.l('\nEl módulo Python SwissEph se encuentra instalado en '+app.pythonLocation)
                }
                if(apps.dev)log.lv('Cargando en modo desarrollo: '+apps.url)
                app.proc('Cargando el último mapa: '+apps.url)
                let t0=Date.now()
                zm.loadJsonFromFilePath(apps.url)
                app.proc('Último mapa cargado en '+(Date.now()-t0)+' ms')
                return
            }else{
                if(apps.url===''){
                    zdm.firstRunTime()
                }else{
                    if(!u.fileExist(apps.url)){
                        log.lv('El archivo '+apps.url+' que se intenta cargar, no existe o ha sido eliminado. Se procede a cargar los tránsitos actuales.')
                        zm.loadNow(false)
                        /*let sep='Sinastría'
                    let aL=[]
                    aL.push('Trásitos de Ahora')
                    let aR=[]
                    zoolDataView.setDataView(sep, aL, aR)*/
                    }
                    if(apps.dev){
                        log.visible=true
                        log.l('\nEl módulo Python SwissEph se encuentra instalado en '+app.pythonLocation)
                        log.l('\nEl módulo MinymaClient se conecta mediante el host: '+minymaClient.host)
                        log.l('\napp.url: '+app.url)
                        log.l('\napp.url exist: '+u.fileExist(apps.url))
                    }
                }

            }
        }
        //JS.getRD('https://github.com/nextsigner/nextsigner.github.io/raw/master/zool/zool', setHost)
        apps.host='https://zool.loca.lt'
        //app.j.loadModules()
        app.requestActivate()
        //log.focus=true
    }
    function isCiActive(){
        return app.ci && app.ci.objectName.indexOf('mm_ModulesLoader')<0 && app.j.qmltypeof(app.ci)!=='ModulesLoader' && app.ci.objectName!=='xApp'
    }

    //Anota un proceso en el informe (F12 / botón "informe")
    function proc(t){
        try{ zoolErrorLog.proc(t) }catch(e){ console.log('proc: '+t) }
    }
    //-->Diálogos, captura y salida
    function hayDialogo(){
        return zoolDialogo.visible
    }
    function confirmarSalir(){
        zoolDialogo.abrir('¿Cerrar Zool?', ['No', 'Sí, cerrar'], 0, function(i){
            if(i===1){
                app.salidaConfirmada=true
                Qt.quit()
            }
        }, null)
    }
    function pedirCaptura(){
        zoolDialogo.abrir('¿Qué querés capturar?', ['Toda la ventana', 'Solo el mapa'], 0, function(i){
            tCaptura.modo=i
            tCaptura.restart()
        }, null)
    }
    function dosDigitos(n){
        return n<10?'0'+n:''+n
    }
    function capturar(modo){
        //Documentos/Zool/Capturas (se crea si no existe)
        if(!u.folderExist(u.zoolFolder()))u.mkdir(u.zoolFolder())
        let carpeta=u.zoolFolder()+'/Capturas'
        if(!u.folderExist(carpeta))u.mkdir(carpeta)
        let d=new Date()
        let nom='zool_'+d.getFullYear()+dosDigitos(d.getMonth()+1)+dosDigitos(d.getDate())
        nom+='_'+dosDigitos(d.getHours())+dosDigitos(d.getMinutes())+dosDigitos(d.getSeconds())
        nom+=(modo===1?'_mapa':'_ventana')+'.png'
        let ruta=carpeta+'/'+nom
        let dpr=Screen.devicePixelRatio>0?Screen.devicePixelRatio:1
        //Se captura xVisibleItems (toda la app). No sirve app.contentItem: lo crea C++ y
        //grabToImage falla ("no QML Engine"), por eso salía "No se pudo capturar la pantalla".
        let ci=xVisibleItems
        app.proc('Captura: '+(modo===1?'solo el mapa':'toda la ventana')+' -> '+ruta)
        let ok=ci.grabToImage(function(res){
            if(modo!==1){
                app.guardarYCompartirCaptura(res, ruta)
                return
            }
            //Solo el mapa: se recorta el área de xMed
            app.uGrabCaptura=res
            let p=xMed.mapToItem(ci, 0, 0)
            recorteCaptura.width=xMed.width
            recorteCaptura.height=xMed.height
            imgRecorteCaptura.width=ci.width
            imgRecorteCaptura.height=ci.height
            imgRecorteCaptura.x=0-p.x
            imgRecorteCaptura.y=0-p.y
            recorteCaptura.ruta=ruta
            recorteCaptura.pendiente=true
            imgRecorteCaptura.source=''
            imgRecorteCaptura.source=res.url
        }, Qt.size(Math.round(ci.width*dpr), Math.round(ci.height*dpr)))
        if(!ok)zpn.logTemp('No se pudo capturar la pantalla.', 6000)
    }
    function guardarYCompartirCaptura(res, ruta){
        if(!res || !res.saveToFile(ruta)){
            zpn.logTemp('No se pudo guardar la captura en '+ruta, 8000)
            return
        }
        //Runik: AndroidShare.compartirArchivo abre el menú Compartir de Android
        if(typeof AndroidShare!=='undefined' && AndroidShare && typeof AndroidShare.compartirArchivo==='function'){
            if(!AndroidShare.compartirArchivo(ruta, 'image/png', 'Compartir captura de Zool')){
                zpn.logTemp('Captura guardada en '+ruta+'\nNo se pudo abrir el menú para compartir.', 8000)
            }
        }else{
            zpn.logTemp('Captura guardada en '+ruta+'\nPara compartirla desde acá hace falta actualizar Runik.', 8000)
        }
    }
    //<--Diálogos, captura y salida

}

