import QtQuick
import QtQuick.Controls
import '../../comps' as Comps


import ZoolModulesManager 1.0
import ZoolSectionsManager.ZoolFiles.ZoolFileManager 1.4
import ZoolSectionsManager.ZoolFileExtDataManager 1.2
import ZoolSectionsManager.ZoolMods 1.0
import ZoolSectionsManager.ZoolListLunar 1.0
import ZoolSectionsManager.ZoolSabianos 1.1
import ZoolSectionsManager.ZoolRevolutionList 1.7
import ZoolSectionsManager.ZoolNumPit 1.6
import ZoolSectionsManager.ZoolHelp 1.0
import ZoolSectionsManager.ZoolConfig 1.0
import mods.ModulesManager 1.0





import ZoolButton 1.2


Item{
    id: r
    width: xLatIzq.width
    height: xLatIzq.height//-indicatorSV.height-xPanelesTits.height
    clip: true
    property int currentIndex: -1
    property var currentSectionPrev: r
    property var currentSectionFocused: r
    property int count: aPanelsIds.length
    //Runik/TV: lista fija de paneles (antes cada panel se agregaba al crearse)
    property var aPanelsIds: ['ZoolFileManager', 'ZoolFileExtDataManager', 'ZoolMods', 'ZoolListLunar', 'ZoolRevolutionList', 'ZoolNumPit', 'ZoolSabianos', 'ZoolHelp', 'ModulesManager', 'ZoolConfig']
    property var aPanelesTits: ['Administrar archivos', 'Lista de Exteriores', 'Métodos', 'Lista Lunar', 'Revolución Solar', 'Numerología', 'Sabianos', 'Ayuda', 'Extras', 'Ajustes']
    property var aComps: [cZoolFileManager, cZoolFileExtDataManager, cZoolMods, cZoolListLunar, cZoolRevolutionList, cZoolNumPit, cZoolSabianos, cZoolHelp, cModulesManager, cZoolConfig]
    Component{id: cZoolFileManager; ZoolFileManager{}}
    Component{id: cZoolFileExtDataManager; ZoolFileExtDataManager{}}
    Component{id: cZoolMods; ZoolMods{}}
    Component{id: cZoolListLunar; ZoolListLunar{}}
    Component{id: cZoolRevolutionList; ZoolRevolutionList{}}
    Component{id: cZoolNumPit; ZoolNumPit{}}
    Component{id: cZoolSabianos; ZoolSabianos{}}
    Component{id: cZoolHelp; ZoolHelp{}}
    Component{id: cModulesManager; ModulesManager{}}
    Component{id: cZoolConfig; ZoolConfig{}}
    property string uPanelIdHovered: ''
    property string cPanelName: ''

    property string currentSectionFocusedName: ''



    onCurrentSectionFocusedChanged: {
        r.currentSectionFocusedName=app.j.qmltypeof(currentSectionFocused)
    }
    onCurrentIndexChanged:{
        if(currentIndex<0)return
        apps.currentSwipeViewIndex=currentIndex
        r.showPanel(r.aPanelsIds[zsm.currentIndex])
        if(r.currentSectionPrev!==r){
            let panelPrevio=getPanelSiExiste(app.j.qmltypeof(currentSectionPrev))
            let panelType=app.j.qmltypeof(panelPrevio)
            //if(r.currentSectionPrev.hasUnUsedFunction){
                //r.currentSectionPrev.unUsed();
                //log.lv('Panel Anterior con unUsed(): '+panelType)
            //}else{
                //log.lv('Panel Anterior sin unUsed(): '+panelType)
            //}
        }

        r.currentSectionPrev=getPanelObject(currentIndex)
        let prl=getPanelSiExiste('ZoolRevolutionList')
        if(prl)prl.desactivar()
    }
    MouseArea{
        anchors.fill: parent
    }
    Column{
        width: r.width
        anchors.centerIn: parent
        Rectangle{
            id: xPanelesTits
            width: xLatIzq.width
            height: r.aPanelesTits[zsm.currentIndex]?app.fs*0.6:0
            color: apps.fontColor
            anchors.horizontalCenter: parent.horizontalCenter

            Text{
                text: parseInt(zsm.currentIndex + 1)+': '+r.aPanelesTits[zsm.currentIndex]
                color: apps.backgroundColor
                font.pixelSize: app.fs*0.5
                anchors.centerIn: parent
            }
        }

        Item{
            id: xPanels
            width: r.width
            height: r.height-xPanelesTits.height-xIndicadorSV.height

            //Runik/TV: cada módulo se crea recién cuando hace falta (Loader),
            //así no ocupan memoria los paneles que no se usan.
            Repeater{
                id: repPanels
                model: r.aPanelsIds.length
                Comps.XPaneles{
                    property alias ld: ldPanel
                    Loader{
                        id: ldPanel
                        width: parent.width
                        height: parent.height
                        active: false
                        sourceComponent: r.aComps[index]
                    }
                }
            }
        }
        Rectangle{
            id: xIndicadorSV
            width: xLatIzq.width
            height: indicatorSV.height
            color: 'transparent'
            anchors.horizontalCenter: parent.horizontalCenter
            Rectangle{
                id: container
                width: r.width-app.fs
                height: txtUPanelIdHovered.contentHeight+app.fs*0.25
                color: apps.fontColor
                border.width: 2
                border.color: 'blue'
                radius: app.fs*0.25
                anchors.bottom: parent.top
                anchors.bottomMargin: app.fs*0.5
                anchors.horizontalCenter: parent.horizontalCenter
                visible: r.uPanelIdHovered!==''
                property int minFontSize: 10 // Tamaño mínimo de fuente permitido
                property int maxFontSize: app.fs

                Text{}
                Text{
                    id: txtUPanelIdHovered
                    text: r.uPanelIdHovered
                    //width: contentWidth
                    font.pixelSize: app.fs
                    color: apps.backgroundColor
                    anchors.centerIn: parent
                    onTextChanged: ajustarTamanioFuente()
                    function ajustarTamanioFuente() {
                                    var newFontSize = container.maxFontSize;
                                    txtUPanelIdHovered.font.pixelSize = newFontSize;
                                    while (txtUPanelIdHovered.contentWidth > container.width-app.fs && newFontSize > container.minFontSize) {
                                        newFontSize -= 1;
                                        txtUPanelIdHovered.font.pixelSize = newFontSize;
                                    }
                                    tHideTxtUPanelId.restart()
                                }
                }
                Timer{
                    id: tHideTxtUPanelId
                    running: false
                    repeat: false
                    interval: 5000
                    onTriggered: r.uPanelIdHovered=''
                }

            }
            Text{
                text: r.currentSectionFocusedName
                font.pixelSize: app.fs*0.25
                color: apps.fontColor
                visible: false
            }
            MouseArea{
                anchors.fill: parent
                onClicked: {
                    apps.zFocus='xLatIzq'
                }
            }
            PageIndicator {
                id: indicatorSV
                interactive: true
                count: zsm.aPanelsIds.length
                currentIndex: apps.currentSwipeViewIndex//zsm.currentIndex
                anchors.centerIn: parent
                onCurrentIndexChanged: zsm.currentIndex=currentIndex
                delegate: Rectangle{
                    width: app.fs*0.5
                    height: width
                    radius: width / 2
                    color: apps.fontColor
                    opacity: index === indicatorSV.currentIndex?0.95: pressed ? 0.7: 0.45
                    /*Rectangle{
                        width: parent.width*0.65
                        height: width
                        color: apps.backgroundColor
                        anchors.centerIn: parent
                        rotation: r.currentSectionFocusedName===app.j.qmltypeof(getPanelVisible())?45:0
                        visible:rotation===45
                        //rotation: 'ZoolNumPit'===app.j.qmltypeof(getPanelVisible())?45:0
                    }*/
                    Text{
                        text:'\uf04b'
                        font.family: "FontAwesome"
                        font.pixelSize: parent.width*0.75
                        color: apps.backgroundColor
                        anchors.centerIn: parent
                        rotation: 270
                        visible:r.currentSectionFocusedName===app.j.qmltypeof(getPanelVisible()) && parent.opacity===0.95
                    }
                    Text{
                        text:'\uf26c'
                        font.family: "FontAwesome"
                        font.pixelSize: parent.width*0.6
                        color: apps.backgroundColor
                        anchors.centerIn: parent
                        visible: index===0&&apps.repLectVisible
                    }
                    MouseArea{
                        anchors.fill: parent
                        hoverEnabled: true
                        onPositionChanged: r.uPanelIdHovered=r.aPanelesTits[index]
                        onEntered: {
                            //log.lv('PageIndicator: '+r.aPanelsIds[index])
                            r.uPanelIdHovered=r.aPanelesTits[index]
                        }
                        onExited: {
                            //log.lv('PageIndicator exited... ')
                            r.uPanelIdHovered=''
                        }
                        onClicked: {
                            zsm.currentIndex=index
                            if (mouse.modifiers) {
                                apps.repLectVisible=!apps.repLectVisible
                            }
                        }
                    }
                }
            }
            ZoolButton{
                text:'\uf0ab'
                width: parent.height-4
                height: width
                rotation: 90
                borderWidth: 0
                borderColor: 'transparent'
                colorInverted: true
                anchors.verticalCenter: xIndicadorSV.verticalCenter
                anchors.left: parent.left
                anchors.leftMargin: 2
                onClicked: {
                    if(r.currentIndex>0)r.currentIndex--
                }
            }
            ZoolButton{
                text:'\uf0ab'
                width: parent.height-4
                height: width
                rotation: -90
                colorInverted: true
                anchors.verticalCenter: xIndicadorSV.verticalCenter
                anchors.right: parent.right
                anchors.rightMargin: 2
                onClicked: {
                    if(r.currentIndex<r.count)r.currentIndex++
                }
            }
        }

    }
    Timer{
        running: true
        repeat: false
        interval: 2000
        onTriggered: {
            let ci=apps.currentSwipeViewIndex
            if(ci<0||ci>=r.aPanelsIds.length)ci=0
            if(r.currentIndex<0)r.currentIndex=ci
            else showPanel(r.aPanelsIds[r.currentIndex])
        }
    }
    Component.onCompleted: {
        allToEscape()
    }
    //-->Runik/TV: paneles creados a demanda
    function loaderAt(i){
        if(i<0||i>=r.aPanelsIds.length)return null
        let it=repPanels.itemAt(i)
        return it?it.ld:null
    }
    //Devuelve el panel del índice i; si crear no es false y no existe, lo crea.
    function panelAt(i, crear){
        let l=loaderAt(i)
        if(!l)return undefined
        if(!l.active){
            if(crear===false)return undefined
            l.active=true
        }
        return l.item?l.item:undefined
    }
    function isLoaded(typeOfSection){
        let l=loaderAt(r.aPanelsIds.indexOf(''+typeOfSection))
        return l?(l.active&&l.item!==null):false
    }
    function getPanelSiExiste(typeOfSection){
        return panelAt(r.aPanelsIds.indexOf(''+typeOfSection), false)
    }
    function getPanel(typeOfSection){
        return panelAt(r.aPanelsIds.indexOf(''+typeOfSection), true)
    }
    function getPanelObject(index){
        let o=panelAt(index, true)
        return o?o:panelAt(0, true)
    }
    function showPanel(typeOfSection){
        let ti=r.aPanelsIds.indexOf(''+typeOfSection)
        for(var i=0;i<r.aPanelsIds.length;i++){
            let o=panelAt(i, i===ti)
            if(!o)continue
            if(i===ti){
                o.visible=true
                r.cPanelName=typeOfSection
            }else{
                o.visible=false
            }
        }
    }
    function getPanelIndex(typeOfSection){
        return r.aPanelsIds.indexOf(''+typeOfSection)
    }
    function getPanelVisible(){
        for(var i=0;i<r.aPanelsIds.length;i++){
            let o=panelAt(i, false)
            if(o && o.visible)return o
        }
        return undefined
    }
    //<--Runik/TV
    function setCurrentSectionFocusedName(){
        let s='-->:'+app.j.qmltypeof(currentSectionFocused)
        s+=' -->: '+currentSectionFocused.objectName
        log.lv(s)

    }
    function cleanDinamicItems(){
        for(var i=0;i<r.children.length;i++){
            let o=r.children[i]
            //zpn.log(o.objectName)
            if(o.objectName.indexOf('ItemHelp')>=0){
                o.destroy(0)
            }
        }
    }
    function cleanOneDinamicItems(objectName){
        let ret=false
        for(var i=0;i<r.children.length;i++){
            let o=r.children[i]
            //zpn.log(o.objectName)
            if(o.objectName.indexOf(objectName)>=0){
                o.destroy(0)
                ret=true
            }
        }
        return ret
    }
    //-->Teclado
    function toEnter(ctrl){
        cleanDinamicItems()
        r.currentSectionFocused=getPanelVisible()
    }
    function toLeft(ctrl){
        cleanDinamicItems()
        if(!ctrl){
            //setCurrentSectionFocusedName()
            if(!currentSectionFocused || currentSectionFocused===r){
                if(r.currentIndex>0){
                    r.currentIndex--
                }else{
                    r.currentIndex=r.aPanelesTits.length-1
                }
            }else{
                getPanelVisible().toLeft()
            }
        }else{
            getPanelVisible().toLeft(ctrl)
        }
    }
    function toRight(ctrl){
        cleanDinamicItems()
        //zpn.log('ZoolSectionsManager.toRight('+ctrl+')')
        if(!ctrl){
            if(!currentSectionFocused || currentSectionFocused===r){
                if(r.currentIndex<r.aPanelesTits.length-1){
                    r.currentIndex++
                }else{
                    r.currentIndex=0
                }
            }
        }else{
            getPanelVisible().toRight(ctrl)
        }
    }
    function toUp(){
        cleanDinamicItems()
        getPanelVisible().toUp()
    }
    function toDown(){
        cleanDinamicItems()
        getPanelVisible().toDown()
    }
    function toTab(){
        cleanDinamicItems()
        getPanelVisible().toTab()
    }
    function toEscape(){
        cleanDinamicItems()
        let o=getPanelVisible()
        if(o)o.toEscape()
    }
    function toHelp(){
        cleanDinamicItems()
        let o=getPanelVisible()
        if(o)o.toHelp()
    }
    //<--Teclado

    function allToEscape(){
        cleanDinamicItems()
        //Runik/TV: solo los paneles ya creados
        for(var i=0;i<r.aPanelsIds.length;i++){
            let o=panelAt(i, false)
            if(o && typeof o.toEscape==='function')o.toEscape()
        }
    }
}
