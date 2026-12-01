import QtQuick
import QtQuick.Controls
import QtCore

import ZoolButton 1.0
import ZoolText 1.4

import ZoolSectionsManager.ZoolConfig.ConfigFiles 1.0
import ZoolSectionsManager.ZoolConfig.ConfigGui 1.0
import ZoolSectionsManager.ZoolConfig.ConfigAsps 1.0

Rectangle {
    id: r
    width: parent.width
    height: parent.height
    color: apps.backgroundColor
    border.width: 2
    border.color: apps.fontColor

    property int hp: r.parent.height-xBtns.height//-rowBtns.parent.spacing //Altura de los paneles

    property var panelActive: configFiles
    property alias s: settings

    visible: zsm.aPanelsIds.indexOf(app.j.qmltypeof(r))===zsm.currentIndex

    Settings{
        id: settings
        location: 'file://'+(u.getPath(4)+'/zoolv6_ZoolConfig.cfg')
        property string currentQmlTypeShowed: 'ConfigFiles'
    }
    Column{
        anchors.horizontalCenter: parent.horizontalCenter
        Rectangle{
            id: xBtns
            width: r.width
            height: rowBtns.height+app.fs*0.5
            color: 'transparent'
            border.width: 0
            border.color: 'red'
            Flow{
                id: rowBtns
                spacing: app.fs*0.25
                width: parent.width-app.fs*0.5
                anchors.centerIn: parent
                ZoolButton{
                    text:'Archivos'
                    colorInverted: !configFiles.visible
                    onClicked: {
                        showSection('ConfigFiles')
                    }
                }
                ZoolButton{
                    text:'Apariencia'
                    colorInverted: !configGui.visible
                    onClicked: {
                        showSection('ConfigGui')
                    }
                }
                ZoolButton{
                    text:'Aspectos'
                    colorInverted: !configAsps.visible
                    onClicked: {
                        showSection('ConfigAsps')
                    }
                }
            }
        }
        Item{
            id: xSections
            width: r.width-app.fs*0.5
            height: r.hp
            anchors.horizontalCenter: parent.horizontalCenter
            ConfigFiles{id: configFiles}
            ConfigGui{id: configGui}
            ConfigAsps{id: configAsps}
        }
    }





    Component.onCompleted: {
        //Runik/TV: zsm.aPanelsIds es una lista fija
        //zsm.aPanelesTits.push('Ajustes')
        r.showSection(s.currentQmlTypeShowed)
        r.panelActive=r.getSection(s.currentQmlTypeShowed)
    }

    function showSection(qmltype){
        let newCi=-1
        for(var i=0;i<xSections.children.length;i++){
            let o=xSections.children[i]
            o.visible=false
        }
        for(i=0;i<xSections.children.length;i++){
            let o=xSections.children[i]
            if(app.j.qmltypeof(o)!==qmltype){
                o.visible=false
            }else{
                o.visible=true
                newCi=i
            }
        }
        s.currentQmlTypeShowed=qmltype
        //if(newCi)r.currentIndex=newCi
        //zsm.currentSectionFocused=r
        apps.zFocus='xLatIzq'
    }
    function getSection(typeOfSection){
        let obj
        for(var i=0;i<xSections.children.length;i++){
            let o=xSections.children[i]//.children[0]
            //if(apps.dev)log.lv('getPanel( '+typeOfSection+' ): ' +app.j.qmltypeof(o))
            if(''+app.j.qmltypeof(o)===''+typeOfSection){
                obj=o
                break
            }
        }
        return obj
    }
    function getSectionVisible(){
        let obj=xSections.children[0]
        for(var i=0;i<xSections.children.length;i++){
            let o=xSections.children[i]//.children[0]
            //if(apps.dev)log.lv('getPanel( '+typeOfSection+' ): ' +app.j.qmltypeof(o))
            if(o.visible){
                obj=o
                break
            }
        }
        return obj
    }

    //-->Teclado
    function toEnter(ctrl){
        getSectionVisible().toEnter(ctrl)
    }
    function clear(){
        getSectionVisible().clear()
    }
    function toLeft(ctrl){
        if(!ctrl){
            getSectionVisible().toLeft()
        }else{
            if(r.currentIndex>0){
                r.currentIndex--
            }else{
                r.currentIndex=1
            }
            if(r.currentIndex===0){
                showSection('ZoolFileMaker')
            }else{
                showSection('ZoolFileLoader')
            }
        }
    }
    function toRight(ctrl){
        if(!ctrl){
            getSectionVisible().toRight()
        }else{
            if(r.currentIndex===0){
                r.currentIndex=1
            }else{
                r.currentIndex=0
            }
            if(r.currentIndex===0){
                showSection('ZoolFileMaker')
            }else{
                showSection('ZoolFileLoader')
            }
        }
    }
    function toUp(){
        getSectionVisible().toUp()
    }
    function toDown(){
        getSectionVisible().toDown()
    }
    function toTab(){
        getSectionVisible().toTab()
    }
    function toEscape(){
        getSectionVisible().toEscape()
    }
    function isFocus(){
        return getSectionVisible().isFocus()
    }
    function toHelp(){
        getSectionVisible().toHelp()
    }
    //<--Teclado

    property bool hasUnUsedFunction: true
    function unUsed(){
        for(var i=0;i<xSections.children.length;i++){
            let o=xSections.children[i]
            if(o.hasUnUsedFunction){
                o.unUsed();
                //log.lv('Panel Anterior con unUsed(): '+panelType)
            }else{
                //log.lv('Panel Anterior sin unUsed(): '+panelType)
            }
        }
    }
}
