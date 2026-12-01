import QtQuick
import QtQuick.Controls
import Qt.labs.folderlistmodel
import ZoolButton 1.2
import ZoolText 1.4
import QtCore

Rectangle {
    id: r
    width: xLatIzq.width
    height: zsm.getPanel('ZoolFileManager')?zsm.getPanel('ZoolFileManager').hp:0
    visible: false
    color: apps.backgroundColor
    border.width: 2
    border.color: apps.fontColor

    //property alias xCfgItem: colXConfig

    property alias ti: txtDataSearch
    property alias currentIndex: lv.currentIndex
    property alias listModel: lm
    property string currentFile: ''
    property int svIndex: zsm.currentIndex
    property int itemIndex: -1
    onVisibleChanged: {
        //if(visible)zoolVoicePlayer.stop()
        //if(visible)zoolVoicePlayer.speak('Sección para buscar y cargar archivos.', true)
    }
    Settings{
        id: s
        location: 'file://'+(u.getPath(4)+'/zoolv6_favorites.cfg')
        property bool showToolItem: false
        property var favorites: []
    }
    FolderListModel{
        id: flm
        folder: 'file:'+apps.workSpace
        showDirs: false
        showFiles: true
        showHidden: false
        nameFilters: [ "*.json" ]
        sortReversed: true
        sortField: FolderListModel.Time
        onCountChanged: {
            updateList()
        }
    }
    Column{
        id: col
        spacing: 0//app.fs*0.25
        anchors.horizontalCenter: parent.horizontalCenter
        Item{width: 1; height: app.fs*0.25}
        Item{
            id: xth1
            width: r.width
            height: th1.contentHeight+app.fs*0.5
            ZoolText{
                id: th1
                text: 'Para ver la Ayuda presiona F1'
                font.pixelSize: app.fs*0.35
                t.wrapMode: Text.Normal
                anchors.centerIn: parent
            }
        }
        Column{
            id: colTopElements
            anchors.horizontalCenter: parent.horizontalCenter
            //Item{width: 1; height: app.fs*0.5; visible: colXConfig.visible}
            Rectangle{
                id:xTit
                width: lv.width//-app.fs
                height: app.fs*1.5
                color: apps.backgroundColor
                border.width: 2
                border.color: apps.fontColor//txtDataSearch.focus?'red':'white'
                anchors.horizontalCenter: parent.horizontalCenter
                TextInput {
                    id: txtDataSearch
                    //text: 'Archivos svIndex: '+r.svIndex+' itemIndex: '+r.itemIndex+' focus:'+focus
                    text: 'Escribir aquí el nombre'
                    font.pixelSize: app.fs*0.5
                    width: parent.width-app.fs
                    wrapMode: Text.WordWrap
                    color: apps.fontColor
                    focus: r.itemIndex===r.svIndex
                    anchors.centerIn: parent
                    maximumLength: 30
                    Keys.onReturnPressed: {
                        //app.j.loadJson(lm.get(lv.currentIndex).fileName)
                        zm.loadJsonFromFilePath(lm.get(lv.currentIndex).fileName, false)
                        //r.state='hide'
                    }
                    Keys.onRightPressed: {
                        //app.j.loadJsonNow(lm.get(lv.currentIndex).fileName)
                        //r.state='hide'
                    }
                    Keys.onDownPressed: {
                        //Qt.quit()
                        //focus=false
                        //xApp.focus=true
                    }
                    onTextChanged: {
                        zsm.currentSectionFocused=r
                        botFavoriteGlobal.showFavorites=false
                        tSearch.restart()
                    }
                    onFocusChanged: {
                        if(focus){
                            apps.zFocus='xLatIzq'
                            selectAll()
                        }

                    }
                    Timer{
                        id: tSearch
                        running: false
                        repeat: false
                        interval: 250
                        onTriggered: {
                            updateList()
                        }
                    }
                    Rectangle{
                        width: parent.width+app.fs
                        height: parent.height+app.fs
                        color: 'transparent'
                        //border.width: 2
                        //border.color: 'white'
                        z: parent.z-1
                        anchors.centerIn: parent
                    }
                }
                Item{
                    id: botFavoriteGlobal
                    width: app.fs*0.7
                    height: width
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.right: parent.right
                    anchors.rightMargin: width*0.5
                    property bool showFavorites: false
                    Text {
                        text: '\uf005'
                        font.family: 'FontAwesome'
                        font.pixelSize: parent.width*0.8+5
                        anchors.centerIn: parent
                        color: apps.fontColor
                    }
                    Text {
                        text: '\uf00c'
                        font.family: 'FontAwesome'
                        font.pixelSize: parent.width*0.5
                        anchors.centerIn: parent
                        //color: index===lv.currentIndex?apps.fontColor:apps.backgroundColor
                        color: apps.backgroundColor
                        visible: botFavoriteGlobal.showFavorites
                    }
                    MouseArea{
                        anchors.fill: parent
                        onClicked: {
                            botFavoriteGlobal.showFavorites=!botFavoriteGlobal.showFavorites
                            if(botFavoriteGlobal.showFavorites){
                                updateListFavorites()
                            }else{
                                updateList()
                            }
                        }
                    }
                }
            }
            Rectangle{
                id:xTitInf
                width: lv.width
                height: txtTitInfo.contentHeight+app.fs*0.25
                color: 'transparent'
                border.width: 1
                border.color: apps.fontColor
                anchors.horizontalCenter: parent.horizontalCenter
                clip: true
                ZoolText {
                    id: txtTitInfo
                    t.text: '<b>Cantidad Total:</b> '+flm.count+' <b>Encontrados:</b> '+lm.count+'<br/><b>Carpeta: </b>'+(''+flm.folder).replace('file://', '')
                    font.pixelSize: app.fs*0.35
                    t.wrapMode: Text.Normal
                    w: parent.width-app.fs
                    anchors.centerIn: parent
                }
            }
        }
        ListView{
            id: lv
            width: r.width-app.fs
            height: r.height-colTopElements.height-xth1.height-app.fs*0.25-(r.border.width)
            anchors.horizontalCenter: parent.horizontalCenter
            delegate: compItemList
            model: lm
            clip: true
            onCurrentIndexChanged: {
                if(currentIndex>=0){
                    //zsm.currentSectionFocused=r
                    ti.focus=false
                }
                if(!lm.get(currentIndex) || !lm.get(currentIndex).fileName)return
                r.currentFile=lm.get(currentIndex).fileName
            }
        }
    }
    ListModel{
        id: lm
        function addItem(vFileName, vData, vTipo, vIsFavorite){
            return {
                fileName: vFileName,
                dato: vData,
                tipo: vTipo,
                esFavorito: vIsFavorite
            }
        }
    }
    Component{
        id: compItemList
        Rectangle{
            id: xDatos
            width: lv.width
            height: colDatos.height+app.fs
            color: index===lv.currentIndex?apps.fontColor:apps.backgroundColor
            border.width: index===lv.currentIndex?4:2
            border.color: 'white'
            property bool selected: index===lv.currentIndex
            MouseArea{
                anchors.fill: parent
                onClicked: {
                    lv.currentIndex=index
                    if(!s.showToolItem)return
                    for(var i=0; i<xItemView.children.length;i++){
                        xItemView.children[i].destroy(0)
                    }
                    let comp=compItemView.createObject(xItemView, {
                                                           fileName: fileName,
                                                           dato: dato,
                                                           tipo: tipo})
                }
                onDoubleClicked: {
                    //app.j.loadJson(fileName)
                    zm.setCtxToInit()
                    zm.loadJsonFromFilePath(fileName, false)
                }
            }
            Column{
                id: colDatos
                spacing: app.fs*0.25
                anchors.centerIn: parent
                Text {
                    id: txtData
                    //text: dato
                    font.pixelSize: app.fs*0.5
                    width: xDatos.width-app.fs
                    wrapMode: Text.WordWrap
                    textFormat: Text.RichText
                    color: index!==lv.currentIndex?apps.fontColor:apps.backgroundColor
                    anchors.horizontalCenter: parent.horizontalCenter
                    //anchors.centerIn: parent
                }
                Text {
                    id: txtDataExtra
                    font.pixelSize: app.fs*0.35
                    width: xDatos.width-app.fs
                    wrapMode: Text.WordWrap
                    textFormat: Text.RichText
                    color: index!==lv.currentIndex?apps.fontColor:apps.backgroundColor
                    anchors.horizontalCenter: parent.horizontalCenter
                    visible: xDatos.selected && !s.showToolItem
                    //anchors.centerIn: parent
                }
                Row{
                    spacing: app.fs*0.25
                    anchors.horizontalCenter: parent.horizontalCenter
                    ZoolButton{
                        id: btnLoad
                        text:'Cargar'
                        visible: index===lv.currentIndex && !s.showToolItem// && tipo !== 'rs'  && tipo !== 'sin'
                        colorInverted: true
                        onClicked: {
                            //app.j.loadJson(fileName)
                            zm.setCtxToInit()
                            zm.loadJsonFromFilePath(fileName, false)
                        }
                    }
                    ZoolButton{
                        id: btnLoadExt
                        text:'Cargar como Sinastría'
                        visible: index===lv.currentIndex && !s.showToolItem && tipo !== 'rs'  && tipo !== 'sin'
                        colorInverted: true
                        onClicked: {
                            loadAsSin(fileName)
                        }
                    }
                }
                Row{
                    spacing: app.fs*0.25
                    anchors.horizontalCenter: parent.horizontalCenter
                    ZoolButton{
                        text:'Cargar en el Interior'
                        visible: index===lv.currentIndex && !s.showToolItem && zm.ev
                        colorInverted: true
                        onClicked: {
                            //zm.loadFromFile(fileName, 'sin', false)
                            zm.loadIntOrExt(fileName, false)
                        }
                    }
                }
            }

            Rectangle{
                id: botDelete
                width: txtDelete.contentWidth+app.fs*0.35
                height: width
                radius: app.fs*0.3
                anchors.right: parent.right
                anchors.rightMargin: app.fs*0.3
                anchors.top: parent.top
                anchors.topMargin: app.fs*0.3
                color: index!==lv.currentIndex?apps.fontColor:apps.backgroundColor
                visible: index===lv.currentIndex
                Text {
                    id: txtDelete
                    text: 'X'
                    font.pixelSize: app.fs*0.25
                    anchors.centerIn: parent
                    color: index===lv.currentIndex?apps.fontColor:apps.backgroundColor
                }
                MouseArea{
                    anchors.fill: parent
                    onDoubleClicked: deleteVnData(fileName)
                }
            }
            Item{
                id: botFavorite
                width: app.fs*0.7
                height: width
                anchors.horizontalCenter: botDelete.horizontalCenter
                anchors.top: botDelete.bottom
                anchors.topMargin: app.fs*0.3
                Text {
                    id: tf1
                    text: '\uf005'
                    font.family: 'FontAwesome'
                    font.pixelSize: parent.width*0.8+5
                    anchors.centerIn: parent
                    color: index===lv.currentIndex?apps.backgroundColor:apps.fontColor
                }
                Text {
                    id: tf2
                    text: '\uf00c'
                    font.family: 'FontAwesome'
                    font.pixelSize: parent.width*0.5
                    anchors.centerIn: parent
                    color: index===lv.currentIndex?apps.fontColor:apps.backgroundColor
                    visible: esFavorito//s.favorites.indexOf(fileName)>=0
                }
                MouseArea{
                    anchors.fill: parent
                    onClicked: {
                        esFavorito=!esFavorito
                        let modificado=zfdm.setFavoriteDataJson(fileName, esFavorito)
                    }
                }
            }
            Component.onCompleted: {
                let m0=dato.split('<!-- extra -->')
                txtData.text=m0[0]
                txtDataExtra.text=m0[1]
            }
        }
    }
    Component{
        id: compItemView
        Rectangle{
            id: xDatosView
            width: app.fs*30
            height: colDatos.height+app.fs
            color: apps.backgroundColor
            //border.width: 2
            border.color: 'white'
            anchors.centerIn: parent
            property int fs: xDatosView.width*0.075
            property string fileName: ''
            property string dato: ''
            property string tipo: ''
            property bool f: false
            MouseArea{
                anchors.fill: parent
                onClicked: lv.currentIndex=index
                onDoubleClicked: {
                    zm.setCtxToInit()
                    zm.loadJsonFromFilePath(fileName, false)
                    //zm.loadJsonFromFilePath(fileName, false)
                    //r.state='hide'
                }
            }
            Column{
                id: colDatos
                spacing: app.fs*0.25
                anchors.centerIn: parent
                Text {
                    id: txtData
                    text: dato
                    font.pixelSize: xDatosView.fs*0.5
                    width: xDatosView.width-app.fs
                    wrapMode: Text.WordWrap
                    textFormat: Text.RichText
                    color: apps.fontColor
                    anchors.horizontalCenter: parent.horizontalCenter
                    //anchors.centerIn: parent
                }
                Text {
                    id: txtDataExtra
                    font.pixelSize: xDatosView.fs*0.35
                    width: xDatosView.width-app.fs
                    wrapMode: Text.WordWrap
                    textFormat: Text.RichText
                    color: apps.fontColor
                    anchors.horizontalCenter: parent.horizontalCenter
                }
                Row{
                    spacing: xDatosView.fs
                    ZoolButton{
                        text:'Eliminar Archivo'
                        colorInverted: true
                        fs: xDatosView.fs*0.25
                        onClicked: {
                            deleteVnData(fileName)
                        }
                    }
                    ZoolButton{
                        text:'Cargar como Sinastría'
                        colorInverted: true
                        fs: xDatosView.fs*0.25
                        onClicked: {
                            //let fromTipo='vn'
                            let tipo=JSON.parse(zm.currentData).params.t
                            if(tipo==='vn'){
                                //xDataBar.stringMiddleSeparator='Sinastría'
                                app.t='sin'
                                JSON.parse(app.currentData).params.t='sin'
                            }
                            zm.loadFromFile(fileName, 'sin', true)
                            //app.j.loadJsonBack(fileName, 'sin')
                            //r.state='hide'
                        }
                    }
                }
            }
            Rectangle{
                width: txtDelete.contentWidth+app.fs*0.35
                height: width
                radius: app.fs*0.3
                anchors.right: parent.right
                anchors.rightMargin: app.fs*0.3
                anchors.top: parent.top
                anchors.topMargin: app.fs*0.3
                color: apps.backgroundColor
                Text {
                    id: txtDelete
                    text: 'X'
                    font.pixelSize: xDatosView.fs*0.25
                    anchors.centerIn: parent
                    color: apps.fontColor
                }
                MouseArea{
                    anchors.fill: parent
                    onClicked: {
                        for(var i=0; i<xItemView.children.length;i++){
                            xItemView.children[i].destroy(0)
                        }
                        lv.currentIndex=-1
                    }
                }
            }
            Component.onCompleted: {
                let m0=dato.split('<!-- extra -->')
                txtData.text=m0[0]
                txtDataExtra.text=m0[1]
            }
        }
    }
    Rectangle{
        id: xItemView
        width: !visible?1:parent.width
        height: !visible?1:parent.height
        color: apps.backgroundColor
        anchors.centerIn: parent
        visible: r.visible && lv.currentIndex>=0 && s.showToolItem
        parent: visible?xMed:r
    }
    function loadAsSin(fileName){
        //zpn.log('loadAsSin( '+fileName+' )...')
        zm.loadFromFile(fileName, 'sin', true)

        let jsonFileData=u.getFile(fileName)
        let j=JSON.parse(jsonFileData).params
        let t='sin'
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
        let ciudad=j.c
        let e='1000'

        let sep='Sinastría'
        let aL=zoolDataView.atLeft
        let aR=[]
        aR.push(nom, d+'/'+m+'/'+a, h+':'+min+'hs', 'GMT: '+gmt, 'Lat:'+lat, 'Lon: '+lon, 'Alt: '+alt)
        zoolDataView.setDataView(sep, aL, aR)
    }
    function deleteVnData(fileName){
        u.deleteFile(fileName)
        let fn=fileName.replace('cap_', '').replace('.png', '')
        let jsonFileName=fn+'.json'
        u.deleteFile(jsonFileName)
        updateList()
    }
    function getEdad(dateString) {
        let hoy = new Date()
        let fechaNacimiento = new Date(dateString)
        let edad = hoy.getFullYear() - fechaNacimiento.getFullYear()
        let diferenciaMeses = hoy.getMonth() - fechaNacimiento.getMonth()
        if (
                diferenciaMeses < 0 ||
                (diferenciaMeses === 0 && hoy.getDate() < fechaNacimiento.getDate())
                ) {
            edad--
        }
        return edad
    }
    function updateList(){
        lv.currentIndex=-1
        lm.clear()
        for(var i=0;i<flm.count;i++){
            //let file='/home/ns/nsp/uda/astrologica/jsons/'+flm.get(i, 'fileName')
            //let file=app.mainLocation+'/jsons/'+flm.get(i, 'fileName')
            let file=apps.workSpace+'/'+flm.get(i, 'fileName')
            let fn=file//.replace('cap_', '').replace('.png', '')
            let jsonFileName=fn
            //console.log('FileName: '+jsonFileName)

            let jsonFileData
            if(u.fileExist(jsonFileName)){
                jsonFileData=u.getFile(jsonFileName)
            }else{
                continue
            }
            jsonFileData=jsonFileData.replace(/\n/g, '')
            //console.log(jsonFileData)
            if(jsonFileData.indexOf(':NaN,')>=0)continue
            let jsonData
            try {
                jsonData=JSON.parse(jsonFileData)
                let nom=''+jsonData.params.n.replace(/_/g, ' ')
                if((jsonData.params.t==='rs' && jsonData.paramsBack) || (jsonData.params.t==='sin' && jsonData.paramsBack)){
                    nom=''+jsonData.paramsBack.n.replace(/_/g, ' ')
                }
                if(nom.toLowerCase().indexOf(txtDataSearch.text.toLowerCase())>=0){
                    if(jsonData.asp){
                        //console.log('Aspectos: '+JSON.stringify(jsonData.asp))
                    }
                    //log.x=xApp.width-xLatIzq.width
                    //log.lv('Nom: '+jsonData.params.n)
                    let vd=jsonData.params.d
                    let vm=jsonData.params.m
                    let va=jsonData.params.a
                    let vh=jsonData.params.h
                    let vmin=jsonData.params.min
                    let vgmt=jsonData.params.gmt
                    let vlon=jsonData.params.lon
                    let vlat=jsonData.params.lat
                    let vCiudad=jsonData.params.c.replace(/_/g, ' ')
                    let edad=' <b>Edad:</b> '+getEdad(""+va+"/"+vm+"/"+vd+" "+vh+":"+vmin+":00")
                    let stringEdad=edad.indexOf('NaN')<0?edad:''

                    //Date of Make File
                    let d=new Date(jsonData.params.ms)
                    let dia=d.getDate()
                    let mes=d.getMonth() + 1
                    let anio=d.getFullYear()
                    let hora=d.getHours()
                    let minuto=d.getMinutes()
                    let sMkFile='<b>Creado: </b>'+dia+'/'+mes+'/'+anio+' '+hora+':'+minuto+'hs'
                    let sModFile='<b>Modificado:</b> Nunca'
                    if(jsonData.params.msmod){
                        d=new Date(jsonData.params.ms)
                        dia=d.getDate()
                        mes=d.getMonth() + 1
                        anio=d.getFullYear()
                        hora=d.getHours()
                        minuto=d.getMinutes()
                        sModFile='<b>Modificado: </b>'+dia+'/'+mes+'/'+anio+' '+hora+':'+minuto+'hs'
                    }
                    let sDataFile='<b>Tiene información:</b> No'
                    if(jsonData.params.data){
                        sDataFile='<b>Tiene información:</b> Si'
                    }
                    let stipo=''
                    if(jsonData.params.t==='vn'){
                        stipo='Carta Natal'
                    }else if(jsonData.params.t==='sin'){
                        stipo='Sinastría'
                    }else if(jsonData.params.t==='rs'){
                        stipo='Revolución Solar'
                    }else if(jsonData.params.t==='trans'){
                        stipo='Tránsitos'
                    }else{
                        stipo='Desconocido'
                    }
                    let sGenero='No especificado'
                    if(jsonData.params.g==='n'){
                        sGenero='No binario o no especificado.'
                    }else if(jsonData.params.g==='f'){
                        sGenero='Femenino'
                    }else if(jsonData.params.g==='m'){
                        sGenero='Masculino'
                    }else{
                        sGenero='Indefinido'
                    }

                    let textData=''
                        +'<b style="font-size:'+parseInt(app.fs*0.75)+'px;">'+nom+'</b>'
                        +'<p style="font-size:'+parseInt(app.fs*0.5)+'px;">'+vd+'/'+vm+'/'+va+' '+vh+':'+vmin+'hs GMT '+vgmt+stringEdad+'</p>'
                        +'<p style="font-size:'+parseInt(app.fs*0.5)+'px;">Género: '+sGenero+'</p>'
                    //+'<p style="font-size:'+parseInt(app.fs*0.5)+'px;">Favorito: '+jsonData.params.f+'</p>'
                        +'<p style="font-size:20px;"><b> '+vCiudad+'</b></p>'
                        +'<!-- extra -->'
                        +'<b>Tipo: </b>'+stipo
                        +'<p style="font-size:'+parseInt(app.fs*0.35)+'px;"> <b>long:</b> '+vlon+' <b>lat:</b> '+vlat+'</p>'
                        +sMkFile+'<br>'
                        +sModFile+'<br>'
                        +sDataFile+'<br>'
                        +'<b>Archivo: </b>'+file
                    //xNombre.nom=textData
                    lm.append(lm.addItem(file,textData, jsonData.params.t, jsonData.params.f))
                }
                //if(r.itemIndex===r.svIndex)txtDataSearch.focus=true
                //txtDataSearch.selectAll()
            } catch (e) {
                console.log('Error Json panelFileLoader: ['+file+'] '+jsonFileData)
                continue
                //return false;
            }
        }
    }
    function updateListFavorites(){
        lv.currentIndex=-1
        lm.clear()
        for(var i=0;i<flm.count;i++){
            //let file='/home/ns/nsp/uda/astrologica/jsons/'+flm.get(i, 'fileName')
            //let file=app.mainLocation+'/jsons/'+flm.get(i, 'fileName')
            let file=apps.workSpace+'/'+flm.get(i, 'fileName')
            let fn=file//.replace('cap_', '').replace('.png', '')
            let jsonFileName=fn
            //console.log('FileName: '+jsonFileName)

            let jsonFileData
            if(u.fileExist(jsonFileName)){
                jsonFileData=u.getFile(jsonFileName)
            }else{
                continue
            }
            jsonFileData=jsonFileData.replace(/\n/g, '')
            //console.log(jsonFileData)
            if(jsonFileData.indexOf(':NaN,')>=0)continue
            let jsonData
            try {
                jsonData=JSON.parse(jsonFileData)
                if(!jsonData.params.f)continue
                let nom=''+jsonData.params.n.replace(/_/g, ' ')
                if((jsonData.params.t==='rs' && jsonData.paramsBack) || (jsonData.params.t==='sin' && jsonData.paramsBack)){
                    nom=''+jsonData.paramsBack.n.replace(/_/g, ' ')
                }
                //if(nom.toLowerCase().indexOf(txtDataSearch.text.toLowerCase())>=0){
                if(true){
                    if(jsonData.asp){
                        //console.log('Aspectos: '+JSON.stringify(jsonData.asp))
                    }
                    //log.x=xApp.width-xLatIzq.width
                    //log.lv('Nom: '+jsonData.params.n)
                    let vd=jsonData.params.d
                    let vm=jsonData.params.m
                    let va=jsonData.params.a
                    let vh=jsonData.params.h
                    let vmin=jsonData.params.min
                    let vgmt=jsonData.params.gmt
                    let vlon=jsonData.params.lon
                    let vlat=jsonData.params.lat
                    let vCiudad=jsonData.params.c.replace(/_/g, ' ')
                    let edad=' <b>Edad:</b> '+getEdad(""+va+"/"+vm+"/"+vd+" "+vh+":"+vmin+":00")
                    let stringEdad=edad.indexOf('NaN')<0?edad:''

                    //Date of Make File
                    let d=new Date(jsonData.params.ms)
                    let dia=d.getDate()
                    let mes=d.getMonth() + 1
                    let anio=d.getFullYear()
                    let hora=d.getHours()
                    let minuto=d.getMinutes()
                    let sMkFile='<b>Creado: </b>'+dia+'/'+mes+'/'+anio+' '+hora+':'+minuto+'hs'
                    let sModFile='<b>Modificado:</b> Nunca'
                    if(jsonData.params.msmod){
                        d=new Date(jsonData.params.ms)
                        dia=d.getDate()
                        mes=d.getMonth() + 1
                        anio=d.getFullYear()
                        hora=d.getHours()
                        minuto=d.getMinutes()
                        sModFile='<b>Modificado: </b>'+dia+'/'+mes+'/'+anio+' '+hora+':'+minuto+'hs'
                    }
                    let sDataFile='<b>Tiene información:</b> No'
                    if(jsonData.params.data){
                        sDataFile='<b>Tiene información:</b> Si'
                    }
                    let stipo=''
                    if(jsonData.params.t==='vn'){
                        stipo='Carta Natal'
                    }else if(jsonData.params.t==='sin'){
                        stipo='Sinastría'
                    }else if(jsonData.params.t==='rs'){
                        stipo='Revolución Solar'
                    }else if(jsonData.params.t==='trans'){
                        stipo='Tránsitos'
                    }else{
                        stipo='Desconocido'
                    }
                    let sGenero='No especificado'
                    if(jsonData.params.g==='n'){
                        sGenero='No binario o no especificado.'
                    }else if(jsonData.params.g==='f'){
                        sGenero='Femenino'
                    }else if(jsonData.params.g==='m'){
                        sGenero='Masculino'
                    }else{
                        sGenero='Indefinido'
                    }

                    let textData=''
                        +'<b style="font-size:'+parseInt(app.fs*0.75)+'px;">'+nom+'</b>'
                        +'<p style="font-size:'+parseInt(app.fs*0.5)+'px;">'+vd+'/'+vm+'/'+va+' '+vh+':'+vmin+'hs GMT '+vgmt+stringEdad+'</p>'
                        +'<p style="font-size:'+parseInt(app.fs*0.5)+'px;">Género: '+sGenero+'</p>'
                    //+'<p style="font-size:'+parseInt(app.fs*0.5)+'px;">Favorito: '+jsonData.params.f+'</p>'
                        +'<p style="font-size:20px;"><b> '+vCiudad+'</b></p>'
                        +'<!-- extra -->'
                        +'<b>Tipo: </b>'+stipo
                        +'<p style="font-size:'+parseInt(app.fs*0.35)+'px;"> <b>long:</b> '+vlon+' <b>lat:</b> '+vlat+'</p>'
                        +sMkFile+'<br>'
                        +sModFile+'<br>'
                        +sDataFile+'<br>'
                        +'<b>Archivo: </b>'+file
                    //xNombre.nom=textData
                    lm.append(lm.addItem(file,textData, jsonData.params.t, jsonData.params.f))
                }
                //if(r.itemIndex===r.svIndex)txtDataSearch.focus=true
                //txtDataSearch.selectAll()
            } catch (e) {
                console.log('Error Json panelFileLoader: ['+file+'] '+jsonFileData)
                continue
                //return false;
            }
        }
    }
//    function updateListFavorites(){
//        lv.currentIndex=-1
//        lm.clear()
//        for(var i=0;i<s.favorites.length;i++){
//            let file=s.favorites[i]
//            let fn=file//.replace('cap_', '').replace('.png', '')
//            let jsonFileName=fn
//            //console.log('FileName: '+jsonFileName)

//            let jsonFileData
//            if(u.fileExist(jsonFileName)){
//                jsonFileData=u.getFile(jsonFileName)
//            }else{
//                continue
//            }
//            jsonFileData=jsonFileData.replace(/\n/g, '')
//            //log.lv('jsonFileData:\n '+jsonFileData)
//            //console.log(jsonFileData)
//            if(jsonFileData.indexOf(':NaN,')>=0)continue
//            let jsonData
//            try {
//                jsonData=JSON.parse(jsonFileData)
//                let nom=''+jsonData.params.n.replace(/_/g, ' ')
//                if((jsonData.params.t==='rs' && jsonData.paramsBack) || (jsonData.params.t==='sin' && jsonData.paramsBack)){
//                    nom=''+jsonData.paramsBack.n.replace(/_/g, ' ')
//                }
//                //if(nom.toLowerCase().indexOf(txtDataSearch.text.toLowerCase())>=0){
//                    if(jsonData.asp){
//                        //console.log('Aspectos: '+JSON.stringify(jsonData.asp))
//                    }
//                    let vd=jsonData.params.d
//                    let vm=jsonData.params.m
//                    let va=jsonData.params.a
//                    let vh=jsonData.params.h
//                    let vmin=jsonData.params.min
//                    let vgmt=jsonData.params.gmt
//                    let vlon=jsonData.params.lon
//                    let vlat=jsonData.params.lat
//                    let vCiudad=jsonData.params.c.replace(/_/g, ' ')
//                    let edad=' <b>Edad:</b> '+getEdad(""+va+"/"+vm+"/"+vd+" "+vh+":"+vmin+":00")
//                    let stringEdad=edad.indexOf('NaN')<0?edad:''

//                    //Date of Make File
//                    let d=new Date(jsonData.params.ms)
//                    let dia=d.getDate()
//                    let mes=d.getMonth() + 1
//                    let anio=d.getFullYear()
//                    let hora=d.getHours()
//                    let minuto=d.getMinutes()
//                    let sMkFile='<b>Creado: </b>'+dia+'/'+mes+'/'+anio+' '+hora+':'+minuto+'hs'
//                    let sModFile='<b>Modificado:</b> Nunca'
//                    if(jsonData.params.msmod){
//                        d=new Date(jsonData.params.ms)
//                        dia=d.getDate()
//                        mes=d.getMonth() + 1
//                        anio=d.getFullYear()
//                        hora=d.getHours()
//                        minuto=d.getMinutes()
//                        sModFile='<b>Modificado: </b>'+dia+'/'+mes+'/'+anio+' '+hora+':'+minuto+'hs'
//                    }
//                    let sDataFile='<b>Tiene información:</b> No'
//                    if(jsonData.params.data){
//                        sDataFile='<b>Tiene información:</b> Si'
//                    }
//                    let stipo=''
//                    if(jsonData.params.t==='vn'){
//                        stipo='Carta Natal'
//                    }else if(jsonData.params.t==='sin'){
//                        stipo='Sinastría'
//                    }else if(jsonData.params.t==='rs'){
//                        stipo='Revolución Solar'
//                    }else if(jsonData.params.t==='trans'){
//                        stipo='Tránsitos'
//                    }else{
//                        stipo='Desconocido'
//                    }

//                    let textData=''
//                        +'<b>'+nom+'</b>'
//                        +'<p style="font-size:'+parseInt(app.fs*0.5)+'px;">'+vd+'/'+vm+'/'+va+' '+vh+':'+vmin+'hs GMT '+vgmt+stringEdad+'</p>'
//                        +'<p style="font-size:20px;"><b> '+vCiudad+'</b></p>'
//                        +'<!-- extra -->'
//                        +'<b>Tipo: </b>'+stipo
//                        +'<p style="font-size:'+parseInt(app.fs*0.35)+'px;"> <b>long:</b> '+vlon+' <b>lat:</b> '+vlat+'</p>'
//                        +sMkFile+'<br>'
//                        +sModFile+'<br>'
//                        +sDataFile+'<br>'
//                        +'<b>Archivo: </b>'+file
//                    //xNombre.nom=textData
//                    lm.append(lm.addItem(file,textData, jsonData.params.t, jsonData.params.f))
//                //}
//                if(r.itemIndex===r.svIndex)txtDataSearch.focus=true
//                //txtDataSearch.selectAll()
//            } catch (e) {
//                console.log('Error Json panelFileLoader: ['+file+'] '+jsonFileData)
//                continue
//                //return false;
//            }
//        }
//    }

    //-->Teclado
    function toEnter(){
        zm.loadJsonFromFilePath(r.currentFile, false)
        r.currentIndex=-1
        //r.state='hide'
    }
    function toUp(){
        //log.lv('up() lv.currentIndex: '+lv.currentIndex)
        if(lv.currentIndex>0){
            lv.currentIndex--
        }else{
            lv.currentIndex=lv.count-1
        }
    }
    function toDown(){
        //log.lv('down() lv.currentIndex: '+lv.currentIndex)
        if(lv.currentIndex<lv.count-1){
            lv.currentIndex++
        }else{
            lv.currentIndex=0
        }
    }
    function toLeft(){}
    function toRight(){

    }
    function toTab(){
        if(lv.currentIndex<0){
            txtDataSearch.focus=!txtDataSearch.focus
            if(txtDataSearch.focus){
                txtDataSearch.selectAll()
            }else{
                lv.currentIndex=0
            }
        }else{
            if(lv.currentIndex<lm.count){
                lv.currentIndex++
            }else{
                lv.currentIndex=-1
                txtDataSearch.focus=true
            }
        }
    }
    function toEscape(){
        txtDataSearch.text='Archivos'
        txtDataSearch.focus=false
        lv.currentIndex=-1
    }
    function isFocus(){
        return txtDataSearch.focus
    }
    function toHelp(){
        let itemHelpExist=zsm.cleanOneDinamicItems("ItemHelp_"+app.j.qmltypeof(r))
        if(!itemHelpExist){
            let text='<h2>Ayuda para Buscar Archivo</h2><br><br><b>Presionar TAB: </b>Para saltar de un campo de introducción de nomre de archivos hacia la lista de archivos encontrados.<id:br><br><b>Presionar ARRIBA o ABAJO: </b>Esto permite seleccionar en la lista uno a uno entre los archivos encontrados.<br><br><b>Presionar CTRL+ENTER: </b>Para cargar el archivo seleccionado como mapa o carta y poder visualizarla.<br><br><b>Presionar F1: </b>Para ver u ocultar esta ayuda.'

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
        txtDataSearch.focus=true
        txtDataSearch.selectAll()
    }

    //-->Funciones de Control Focus y Teclado
    property bool hasUnUsedFunction: true
    function unUsed(){
        //log.lv(app.j.qmltypeof(r)+'.unUsed()...')
    }
    //-->Funciones de Control Focus y Teclado
}
