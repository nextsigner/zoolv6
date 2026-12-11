import QtQuick
import QtQuick.Controls
import "../../js/Capture.js" as Cap

ApplicationWindow {
    id: r
    property alias ip: itemXPlanets
    Item{
        id: itemXPlanets
        anchors.fill: parent
        //XPlanets{id: xPlanets}
        function showSS(){
            let comp=Qt.createComponent("XPlanets.qml")
            let obj=comp.createObject(itemXPlanets)
            if(obj){
                app.sspEnabled=true
            }
        }
        function hideSS(){
            for(var i=0;itemXPlanets.children.length;i++){
                itemXPlanets.children[i].destroy(1)
            }
        }
        //Runik: XPlanets no se incluye
    }

    //    Keys.onDownPressed: {
    //        log.l('event: '+event.text)
    //        log.visible=true
    //    }


    Component.onCompleted: {

    }

    Shortcut{
        sequence: 'Space'
        onActivated: {
            if(apps.zFocus==='xLatIzq'){
                if(zsm.currentIndex===9){
                    panelZoolData.tooglePlayPause()
                }
            }
            if(apps.zFocus==='xMed'){
                zm.toSpace(false)
                return
            }
        }
    }


    Shortcut{
        sequence: 'Ctrl+w'
        onActivated: {
            minymaClient.test()
        }
    }

    //--->Cap
    Shortcut{
        sequence: 'Ctrl+Shift+c'
        onActivated: {
            zm.zmc.startSinNombreYAbrir(xVisibleItems)
        }
    }
    Shortcut{
        sequence: 'Ctrl+Shift+e'
        onActivated: {
            zev.visible=!zev.visible
        }
    }
    Shortcut{
        sequence: 'e'
        onActivated: {
            //zoolElementsView.zoom+=0.1//zoolElementsView.zoom*2
            if(zm.zev.settings.zoom===5.0){
                zm.zev.settings.zoom=1.0
            }else{
                if(app.t!=='dirprim'&&app.t!=='progsec'){
                    zm.zev.settings.zoom=5.0
                }else{
                    zm.zev.settings.zoom=2.5
                }
            }
        }
    }
    //<---Cap

    //--->GUI
    /*Shortcut{
        sequence: ''
        onActivated: {

        }
    }*/
    //<--GUI

    Shortcut{
        sequence: 'Ctrl+Shift+w'
        onActivated: {
            //minymaClient.sendData(minymaClient.loginUserName, 'zool_data_editor', 'openPlanet|1|3|a')
        }
    }


    Shortcut{
        sequence: 'Ctrl+Space'
        onActivated: {
            if(apps.zFocus==='xMed'){
                zm.toSpace(true)
                return
            }
            if(zm.currentPlanetIndex>=0&&app.currentXAs){
                app.showPointerXAs=!app.showPointerXAs
                return
            }
            //            if(panelZonaMes.state==='show'){
            //                panelZonaMes.pause()
            //                return
            //            }
            //sweg.nextState()
            //swegz.sweg.nextState()
        }
    }

    //Seleccionar Area
    Shortcut{
        sequence: '0'
        onActivated: {
            apps.zFocusPrev=apps.zFocus
            apps.zFocus='cmd'
        }
    }
    Shortcut{
        sequence: '1'
        onActivated: {
            apps.zFocusPrev=apps.zFocus
            apps.zFocus='xLatIzq'
        }
    }
    Shortcut{
        sequence: '2'
        onActivated: {
            apps.zFocusPrev=apps.zFocus
            apps.zFocus='xMed'
        }
    }
    Shortcut{
        sequence: '3'
        onActivated: {
            apps.zFocusPrev=apps.zFocus
            apps.zFocus='xLatDer'
        }
    }
    //Seleccionar Planeta
    Shortcut{
        sequence: 'Ctrl+0'
        onActivated: {
            zm.currentPlanetIndex=0
        }
    }
    Shortcut{
        sequence: 'Ctrl+1'
        onActivated: {
            zm.currentPlanetIndex=1
        }
    }
    //Seleccionar Planeta
    Shortcut{
        sequence: 'Ctrl+2'
        onActivated: {
            zm.currentPlanetIndex=2
        }
    }
    //Seleccionar Planeta
    Shortcut{
        sequence: 'Ctrl+3'
        onActivated: {
            zm.currentPlanetIndex=3
        }
    }
    //Seleccionar Planeta
    Shortcut{
        sequence: 'Ctrl+4'
        onActivated: {
            zm.currentPlanetIndex=4
        }
    }
    //Seleccionar Planeta
    Shortcut{
        sequence: 'Ctrl+5'
        onActivated: {
            zm.currentPlanetIndex=5
        }
    }
    //Seleccionar Planeta
    Shortcut{
        sequence: 'Ctrl+6'
        onActivated: {
            zm.currentPlanetIndex=6
        }
    }
    //Seleccionar Planeta
    Shortcut{
        sequence: 'Ctrl+7'
        onActivated: {
            zm.currentPlanetIndex=7
        }
    }
    //Seleccionar Planeta
    Shortcut{
        sequence: 'Ctrl+8'
        onActivated: {
            zm.currentPlanetIndex=8
        }
    }
    //Seleccionar Planeta
    Shortcut{
        sequence: 'Ctrl+9'
        onActivated: {
            zm.currentPlanetIndex=9
        }
    }
    //Seleccionar Planeta
    Shortcut{
        sequence: 'Ctrl+*'
        onActivated: {
            zm.currentPlanetIndex=20
        }
    }
    //Seleccionar Planeta
    Shortcut{
        sequence: 'Ctrl+/'
        onActivated: {
            zm.currentPlanetIndex=21
        }
    }


    //Esto en algunos casos funciona con la tecla Return
    //de la derecha del teclado.
    Shortcut{
        sequence: 'Return'
        onActivated: {
            ctrlReturnEnter(false, 'Return')
        }
    }
    Shortcut{
        sequence: 'Enter'
        onActivated: {
            ctrlReturnEnter(false, 'Enter')
        }
    }
    Shortcut{
        sequence: 'Ctrl+Return'
        onActivated: {
            ctrlReturnEnter(true, 'Return')
        }
    }
    Shortcut{
        sequence: 'Ctrl+Enter'
        onActivated: {
            ctrlReturnEnter(true, 'Enter')
        }
    }
    //Cuadro de diálogo abierto (ZoolDialogo), o null. Mientras está abierto se queda con las teclas.
    function dlg(){
        return (app.hayDialogo && app.hayDialogo())?zoolDialogo:null
    }
    //Ctrl+C: captura de pantalla (pregunta si toda la ventana o solo el mapa) y la comparte
    Shortcut{
        sequence: 'Ctrl+c'
        context: Qt.ApplicationShortcut
        onActivated: {
            if(dlg())return
            app.pedirCaptura()
        }
    }
    //Control de fecha (ZoolControlsTime) que se está editando con el teclado, o null
    function zctActive(){
        let it=r.activeFocusItem
        if(it && it.objectName==='zctTiData' && it.zctOwner)return it.zctOwner
        return null
    }
    //Lista derecha (cuerpos y casas) visible y el foco no está en el panel izquierdo:
    //Arriba/Abajo navegan la lista e Intro activa el ítem elegido.
    function latDerNav(){
        return apps.showLatDer && (apps.zFocus==='xLatDer' || apps.zFocus==='xMed')
    }
    function ctrlReturnEnter(ctrl, tecla){
        let d=dlg()
        if(d){
            d.aceptar()
            return
        }
        //Si se está escribiendo en una celda de fecha (ej. el año), se guarda y se pasa a la siguiente
        let zct=zctActive()
        if(zct){
            zct.enterCell()
            return
        }
        //INTRO sobre un botón con foco (ej. Crear/Modificar en Crear Carta): se activa el botón.
        //(Los CheckBox no: son "checkable".)
        let afb=r.activeFocusItem
        if(afb && afb.checkable===false && typeof afb.clicked==='function' && afb.enabled && afb.visible){
            afb.clicked()
            return
        }
        if(apps.zFocus==='cmd'){
            xBottomBar.toEnter()
            return
        }
        if(menuBar.expanded){
            menuBar.e()
            return
        }
        if(latDerNav()){
            apps.zFocus='xLatDer'
            zoolDataBodies.toEnter()
            return
        }
        if(apps.zFocus==='xLatDer'){
            zoolDataBodies.toEnter(ctrl)
            return
        }
        if(apps.zFocus==='xLatIzq'){
            zsm.getPanelVisible().toEnter(ctrl)
            return
        }
        if(apps.zFocus==='xLatDer'){
            zoolDataBodies.toEnter()
            return
        }
    }
    Shortcut{
        sequence: 'Tab'
        onActivated: {
            if(dlg()){
                dlg().toRight()
                return
            }
            let zct=zctActive()
            if(zct){
                zct.enterCell()
                return
            }
            if(apps.zFocus==='xLatIzq'){
                zsm.toTab()
                return;
            }

        }
    }
    Shortcut{
        sequence: 'Ctrl+Tab'
        onActivated: {
            if(apps.zFocus==='xLatIzq'){apps.zFocusPrev=apps.zFocus;apps.zFocus='xMed';return;}
            if(apps.zFocus==='xMed'){apps.zFocusPrev=apps.zFocus;apps.zFocus='xLatDer';return;}
            if(apps.zFocus==='xLatDer'){apps.zFocusPrev=apps.zFocus;apps.zFocus='xLatIzq';return;}
            apps.zFocus='xLatIzq'
        }
    }
    //    Shortcut{
    //        sequence: 'Ctrl+Shift+Esc'
    //        onActivated: {
    //            Qt.quit()
    //        }
    //    }
    //Escape (y la tecla Atrás de Android: en modo escritorio el Esc del teclado físico
    //puede llegar como Atrás). Nunca cierra la app sin preguntar.
    Shortcut{
        sequences: ['Esc', 'Back']
        context: Qt.ApplicationShortcut
        onActivated: r.escapar()
    }
    //Si Android/Qt intenta cerrar la ventana (Atrás, gesto, Qt.quit...), se cancela y se
    //pregunta. Ojo: en Qt 6 Qt.quit() primero cierra las ventanas; si una rechaza el
    //cierre, no sale. Por eso, al confirmar, salidaConfirmada=true.
    property bool salidaConfirmada: false
    onClosing: (close) => {
        if(r.salidaConfirmada)return
        close.accepted=false
        if(!dlg())app.confirmarSalir()
    }
    function escapar(){
        try{
            r.escaparPasos()
        }catch(e){
            //Si algo falla, que Escape igual permita salir
            console.warn('escapar(): '+e)
            if(!dlg())app.confirmarSalir()
        }
    }
    function escaparPasos(){
        {
            //1) Si hay un cuadro de diálogo, ESC lo cierra (nunca cierra la app)
            let d=dlg()
            if(d){
                d.cancelar()
                return
            }
            let zct=zctActive()
            if(zct){
                zct.cancelEdit()
                return
            }
            //2) Si se está escribiendo en un campo de texto, ESC le quita el foco
            //(así vuelven a funcionar los atajos de teclado)
            let afi=r.activeFocusItem
            if(afi && afi.cursorPosition!==undefined && afi.readOnly!==true){
                afi.focus=false
                xApp.forceActiveFocus()
                return
            }
            //app.ci por defecto es xApp (no tiene toEscape): solo si es otro objeto
            if(app.isCiActive() && typeof app.ci.toEscape==='function'){
                //zpn.log('app.ci.objectName: '+app.ci.objectName+' Escape!')
                console.log('app.ci->app.j.qmltype:'+app.j.qmltypeof(app.ci))
                console.log('app.ci.objectName:'+app.ci.objectName)
                app.ci.toEscape()
                return
            }
            if(apps.zFocus==='cmd'){
                apps.zFocus=apps.zFocusPrev
                return
            }
            if(apps.zFocus==='xLatIzq'){
                if(zsm.isLoaded('ZoolNumPit')&&zsm.getPanel('ZoolNumPit').isFocus()){
                    zsm.getPanel('ZoolNumPit').toEscape()
                    return
                }
                if(zsm.isLoaded('ZoolNumPit')&&zsm.getPanel('ZoolNumPit').logView.visible){
                    zsm.getPanel('ZoolNumPit').logView.visible=false
                    return
                }
                if((zsm.isLoaded('ZoolSabianos')&&zsm.getPanel('ZoolSabianos').view.visible)){
                    zsm.getPanel('ZoolSabianos').view.visible=false
                    return
                }
                let pv=zsm.getPanelVisible()
                if(pv && typeof pv.isFocus==='function' && pv.isFocus()){
                    if(typeof pv.toEscape==='function')pv.toEscape()
                    return
                }
                if(zsm.currentSectionFocusedName!=='ZoolSectionsManager'){
                    zsm.currentSectionFocused=zsm
                    return
                }
                //Qt.quit()
            }
            //2) Si se ve un panel lateral (derecho o izquierdo), ESC lo esconde
            if(apps.showLatDer){
                apps.showLatDer=false
                apps.zFocus='xMed'
                return
            }
            if(apps.showLatIzq){
                apps.showLatIzq=false
                apps.zFocus='xMed'
                return
            }
            if(log.visible){
                log.visible=false
                return
            }
            if(app.objInFullWin){
                //app.objInFullWin.escaped()
                return
            }
            if(xEditor.visible&&xEditor.e.textEdit.focus){
                xEditor.e.textEdit.focus=false
                xEditor.focus=true
                return
            }
            if(xEditor.visible&&xEditor.editing){
                xEditor.editing=false
                xEditor.e.textEdit.focus=false
                xEditor.focus=true
                return
            }
            if(xEditor.visible){
                xEditor.visible=false
                return
            }
            if(zm.currentPlanetIndex>=0){
                zm.currentPlanetIndex=-1
                zm.currentHouseIndex=-1
                return
            }
            if(zm.currentPlanetIndexBack>=0){
                zm.currentPlanetIndexBack=-1
                zm.currentPlanetIndexBack=-1
                zm.currentHouseIndexBack=-1
                //sweg.objHousesCircleBack.currentHouse=-1
                return
            }


            /*if(xBottomBar.objPanelCmd.state==='show'){
                xBottomBar.objPanelCmd.state='hide'
                return
            }*/
            if(xInfoData.visible){
                xInfoData.visible=false
                return
            }
            //3) Para salir, pedir confirmación
            app.confirmarSalir()
        }
    }
    Shortcut{
        sequence: 'Ctrl+Esc'
        onActivated: {
            if(app.show3D){
                zoolMap3D.view.cCam.position=Qt.vector3d(0, 0, (0-zm3d.d)*2)
                zoolMap3D.view.cCam.eulerRotation=Qt.vector3d(0, 0, 0)
                return
            }
            xApp.focus=true
        }
    }
    Shortcut{
        sequence: 'Up'
        onActivated: {
            if(dlg())return
            if(app.show3D){
                if(zoolMap3D.view.camera===zoolMap3D.cameraGiro){
                    if(
                            zoolMap3D.zm3d.cbi<zoolMap3D.zm3d.aBodies.length-1){
                        zoolMap3D.zm3d.cbi++
                    }else{
                        zoolMap3D.zm3d.cbi=-1
                    }

                }else{
                    if(zoolMap3D.view.cCam.position.y<2000){
                        let cr=zoolMap3D.view.cCam.eulerRotation.x
                        cr+=5
                        zoolMap3D.view.cCam.eulerRotation.x=cr

                        let cp=zoolMap3D.view.cCam.position.y
                        cp+=200
                        zoolMap3D.view.cCam.position.y=cp
                    }
                }
                return
            }
            let zct=zctActive()
            if(zct){
                zct.toUp()
                return
            }
            ctrlUp(false)
        }
    }
    Shortcut{
        sequence: 'Shift+Up'
        onActivated: {
            if(app.show3D){
                zoolMap3D.view.cCam.position.z+=50.0
                return
            }
        }
    }
    Shortcut{
        sequence: 'Ctrl+Up'
        onActivated: {
            if(app.show3D){
                if(zoolMap3D.view.camera===zoolMap3D.cameraGiro){
                    if(zoolMap3D.zm3d.cbi<zoolMap3D.zm3d.aBodies.length-1){
                        zoolMap3D.zm3d.cbi++
                    }else{
                        zoolMap3D.zm3d.cbi=-1
                    }

                }else{
                    if(zoolMap3D.view.cCam.position.y<2000){
                        let cr=zoolMap3D.view.cCam.eulerRotation.x
                        cr+=5
                        zoolMap3D.view.cCam.eulerRotation.x=cr

                        let cp=zoolMap3D.view.cCam.position.y
                        cp+=200
                        zoolMap3D.view.cCam.position.y=cp
                    }
                }
                return
            }
            ctrlUp(true)
        }
    }
    function ctrlUp(ctrl){
        if(isCiActive()){
            app.ci.toUp(ctrl)
            return
        }
        if(!ctrl){
            if(xBottomBar.state==='show'){
                xBottomBar.toUp()
            }
            if(menuBar.expanded){
                menuBar.u()
                return
            }
            if(latDerNav()){
                apps.zFocus='xLatDer'
                zoolDataBodies.toUp()
                return
            }
            if(apps.zFocus==='xLatIzq'){
                zsm.currentSectionFocused.toUp()
                //zsm.toUp()
                return
            }
            if((zsm.isLoaded('ZoolSabianos')&&zsm.getPanel('ZoolSabianos').view.visible)){
                zpn.log('Up Sabianos...')
                zsm.getPanel('ZoolSabianos').view.toup()
                return
            }

            if(apps.zFocus==='xLatIzq'){
                if(apps.currentSwipeViewIndex===2){
                    if(zsm.getPanel('ZoolFileManager').currentIndex>0){
                        zsm.getPanel('ZoolFileManager').currentIndex--
                    }else{
                        zsm.getPanel('ZoolFileManager').currentIndex=zsm.getPanel('ZoolFileManager').listModel.count-1
                    }
                    return
                }
                if(apps.currentSwipeViewIndex===3){
                    zsm.getPanel('ZoolFileManager').toUp()
                    return
                }
                //                if(panelControlsSign.state==='show'&&zoolDataBodies.state==='hide'){
                //                    if(currentSignIndex>0){
                //                        currentSignIndex--
                //                    }else{
                //                        currentSignIndex=12
                //                    }
                //                    return
                //                }
                if(apps.currentSwipeViewIndex===4){
                    if(zsm.getPanel('ZoolRevolutionList').currentIndex>0){
                        zsm.getPanel('ZoolRevolutionList').currentIndex--
                    }else{
                        zsm.getPanel('ZoolRevolutionList').currentIndex=zsm.getPanel('ZoolRevolutionList').listModel.count-1
                    }
                    return
                }
            }
            if(apps.zFocus==='xMed'){
                zm.toUp(false)
                return
            }
            if(apps.zFocus==='xLatDer'){
                //tAutoMaticPlanets.stop()
                zoolDataBodies.toUp()
                //                if(zoolDataBodies.latFocus===0){
                //                    if(currentPlanetIndex>-1){
                //                        currentPlanetIndex--
                //                    }else{
                //                        currentPlanetIndex=16
                //                    }
                //                }
                //                if(zoolDataBodies.latFocus===1){
                //                    if(currentPlanetIndexBack>-1){
                //                        currentPlanetIndexBack--
                //                    }else{
                //                        currentPlanetIndexBack=16
                //                    }
                //                }

            }
            //xAreaInteractiva.back()
        }else{
            if((zsm.isLoaded('ZoolSabianos')&&zsm.getPanel('ZoolSabianos').view.visible)){
                zsm.getPanel('ZoolSabianos').view.ctrlUp()
                return
            }
        }
    }

    Shortcut{
        sequence: 'Down'
        //enabled: !menuBar.expanded
        onActivated:{
            if(dlg())return
            if(app.show3D){
                if(zoolMap3D.view.camera===zoolMap3D.cameraGiro){
                    if(zoolMap3D.zm3d.cbi>-1){
                        zoolMap3D.zm3d.cbi--
                    }else{
                        zoolMap3D.zm3d.cbi=zm3d.aBodies.length-1
                    }
                }else{
                    if(view.cCam.position.y>-2000){
                        let cr=view.cCam.eulerRotation.x
                        cr-=5
                        view.cCam.eulerRotation.x=cr

                        let cp=view.cCam.position.y
                        cp-=200
                        view.cCam.position.y=cp
                    }
                }
                return
            }
            let zct=zctActive()
            if(zct){
                zct.toDown()
                return
            }
            ctrlDown(false)
        }
    }
    Shortcut{
        sequence: 'Shift+Down'
        onActivated: {
            if(app.show3D){
                zoolMap3D.view.cCam.position.z-=50.0
                return
            }
        }
    }
    Shortcut{
        sequence: 'Ctrl+Down'
        onActivated: {
            ctrlDown(true)
        }
    }
    function ctrlDown(ctrl){
        if(isCiActive()){
            app.ci.toDown(ctrl)
            return
        }
        if(!ctrl){
            if(xBottomBar.state==='show'){
                xBottomBar.toDown()
            }
            if(menuBar.expanded){
                menuBar.d()
                return
            }
            if(latDerNav()){
                apps.zFocus='xLatDer'
                zoolDataBodies.toDown()
                return
            }
            if(apps.zFocus==='xLatIzq'){
                zsm.currentSectionFocused.toDown()
                return
            }
            if((zsm.isLoaded('ZoolSabianos')&&zsm.getPanel('ZoolSabianos').view.visible)){
                zsm.getPanel('ZoolSabianos').view.todown()
                return
            }
            if(apps.zFocus==='xLatIzq'){
                if(apps.currentSwipeViewIndex===2){
                    if(zsm.getPanel('ZoolFileManager').currentIndex<zsm.getPanel('ZoolFileManager').listModel.count){
                        zsm.getPanel('ZoolFileManager').currentIndex++
                    }else{
                        zsm.getPanel('ZoolFileManager').currentIndex=0
                    }
                    return
                }
                if(apps.currentSwipeViewIndex===3){
                    zsm.getPanel('ZoolFileManager').toDown()
                    return
                }
                //                if(panelControlsSign.state==='show'&&zoolDataBodies.state==='hide'){
                //                    if(currentSignIndex<12){
                //                        currentSignIndex++
                //                    }else{
                //                        currentSignIndex=0
                //                    }
                //                    return
                //                }
                if(apps.currentSwipeViewIndex===4){
                    if(zsm.getPanel('ZoolRevolutionList').currentIndex<zsm.getPanel('ZoolRevolutionList').listModel.count-1){
                        zsm.getPanel('ZoolRevolutionList').currentIndex++
                    }else{
                        zsm.getPanel('ZoolRevolutionList').currentIndex=0
                    }
                    return
                }

            }
            if(apps.zFocus==='xMed'){
                zm.toDown(false)
                return
            }
            if(apps.zFocus==='xLatDer'){
                //tAutoMaticPlanets.stop()
                zoolDataBodies.toDown()

                //                if(zoolDataBodies.latFocus===0){
                //                    if(currentPlanetIndex<16){
                //                        currentPlanetIndex++
                //                    }else{
                //                        currentPlanetIndex=-1
                //                    }
                //                }
                //                if(zoolDataBodies.latFocus===1){
                //                    if(currentPlanetIndexBack<16){
                //                        currentPlanetIndexBack++
                //                    }else{
                //                        currentPlanetIndexBack=-1
                //                    }
                //                }

            }

            //log.visible=true
            //log.width=xApp.width*0.2
            //log.l('currentPlanetIndex: '+currentPlanetIndex)
            //log.l('zm.currentPlanetIndex: '+zm.currentPlanetIndex)
            //xAreaInteractiva.next()
        }else{
            if((zsm.isLoaded('ZoolSabianos')&&zsm.getPanel('ZoolSabianos').view.visible)){
                zsm.getPanel('ZoolSabianos').view.ctrlDown()
                return
            }
        }
    }

    //    Shortcut{
    //        sequence: 'Ctrl+Left'
    //        onActivated: {
    //            //if(zsm.getPanel('ZoolFileManager').state==='show'){


    //        }
    //    }
    Shortcut{
        sequence: 'Left'
        onActivated: {
            if(dlg()){
                dlg().toLeft()
                return
            }
            if(app.show3D){
                zoolMap3D.zm3d.cbi=-4
                zoolMap3D.rotCam(5, 'l')
                return
            }
            ctrlLeft(false)
        }
    }
    Shortcut{
        sequence: 'Ctrl+Left'
        onActivated: {
            if(app.show3D){
                zoolMap3D.zm3d.cbi=-4
                zoolMap3D.rotCam(1, 'l')
                return
            }
            //Runik/TV: Ctrl+Left muestra/oculta el panel izquierdo (secciones)
            apps.showLatIzq=!apps.showLatIzq
        }
    }
    function ctrlLeft(ctrl){
        if(!ctrl){
            if(isCiActive()){
                app.ci.toLeft(ctrl)
                return
            }
            if((zsm.isLoaded('ZoolSabianos')&&zsm.getPanel('ZoolSabianos').view.visible)){
                if((zsm.isLoaded('ZoolSabianos')&&zsm.getPanel('ZoolSabianos').view.visible)){
                    zsm.getPanel('ZoolSabianos').view.toleft()
                    return
                }

            }
            //            if(apps.zFocus==='xLatIzq' && zsm.getPanel('ZoolFileManager').visible){
            //                zsm.currentSectionFocused.toLeft()
            //                return
            //            }
            if(apps.zFocus==='xLatIzq'){
                zsm.toLeft()
            }
            if(apps.zFocus==='xMed'){
                zm.toLeft(false)
                return
            }
            if(apps.zFocus==='xLatDer'){
                zoolDataBodies.toLeft(ctrl)
                return
            }
        }else{
            if(isCiActive()){
                app.ci.toRight(ctrl)
                return
            }
            if(apps.zFocus==='xLatIzq' || (zsm.isLoaded('ZoolSabianos')&&zsm.getPanel('ZoolSabianos').view.visible)){
                if((zsm.isLoaded('ZoolSabianos')&&zsm.getPanel('ZoolSabianos').view.visible)){
                    zsm.getPanel('ZoolSabianos').view.toleft()
                    return
                }
                if(zsm.currentIndex===2){
                    zsm.getPanel('ZoolFileManager').toLeft()
                    return
                }
            }

            if(apps.zFocus==='xMed'){
                if(zm.currentPlanetIndex>=0 && app.currentXAs){
                    app.currentXAs.rot(false)
                    return
                }
                if(zm.currentPlanetIndexBack>=0 && app.currentXAsBack){
                    app.currentXAsBack.rot(false)
                    return
                }
            }
            if(apps.zFocus==='xLatDer'){
                zoolDataBodies.toLeft(ctrl)
                return
            }
            //            if(apps.zFocus==='xLatDer'){
            //                zoolDataBodies.latFocus=zoolDataBodies.latFocus===0?1:0
            //                return
            //            }
            if(menuBar.expanded&&!(zsm.isLoaded('ZoolSabianos')&&zsm.getPanel('ZoolSabianos').view.visible)){
                menuBar.left()
                return
            }
            zsm.toLeft(ctrl)
        }
    }
    Shortcut{
        sequence: 'Right'
        onActivated: {
            if(dlg()){
                dlg().toRight()
                return
            }
            if(app.show3D){
                zoolMap3D.zm3d.cbi=-4
                zoolMap3D.rotCam(5, 'r')
                return
            }
            ctrlRight(false)
        }
    }
    Shortcut{
        sequence: 'Ctrl+Right'
        onActivated: {
            if(app.show3D){
                zoolMap3D.zm3d.cbi=-4
                zoolMap3D.rotCam(1, 'r')
                return
            }
            //Runik/TV: Ctrl+Right muestra/oculta el panel derecho (lista de cuerpos y casas)
            apps.showLatDer=!apps.showLatDer
            if(!apps.showLatDer && apps.zFocus==='xLatDer')apps.zFocus='xMed'
            //Al mostrar la lista, el foco pasa a ella para navegarla con Arriba/Abajo
            if(apps.showLatDer)apps.zFocus='xLatDer'
        }
    }
    function ctrlRight(ctrl){
        if(!ctrl){
            if(isCiActive()){
                app.ci.toRight(ctrl)
                return
            }
            if((zsm.isLoaded('ZoolSabianos')&&zsm.getPanel('ZoolSabianos').view.visible)){
                if((zsm.isLoaded('ZoolSabianos')&&zsm.getPanel('ZoolSabianos').view.visible)){
                    zsm.getPanel('ZoolSabianos').view.toright()
                    return
                }

            }
            if(apps.zFocus==='xLatIzq'){
                zsm.toRight(ctrl)
                return
            }
            if(apps.zFocus==='xMed'){
                zm.toRight(false)
                return
            }
            if(apps.zFocus==='xLatDer'){
                //zpn.log('111')
                zoolDataBodies.toRight(ctrl)
                return
            }
        }else{
            if(isCiActive()){
                app.ci.toRight(ctrl)
                return
            }
            if(apps.zFocus==='xLatIzq' || (zsm.isLoaded('ZoolSabianos')&&zsm.getPanel('ZoolSabianos').view.visible)){
                if(zsm.currentIndex===2){
                    zsm.getPanel('ZoolFileManager').toRight()
                    return
                }
                if((zsm.isLoaded('ZoolSabianos')&&zsm.getPanel('ZoolSabianos').view.visible)){
                    zsm.getPanel('ZoolSabianos').view.toright()
                    return
                }
            }
            if(apps.zFocus==='xMed'){
                if(zm.currentPlanetIndex>=0 && app.currentXAs){
                    app.currentXAs.rot(true)
                    return
                }
                if(zm.currentPlanetIndexBack>=0 && app.currentXAsBack){
                    app.currentXAsBack.rot(true)
                    return
                }
            }
            if(apps.zFocus==='xLatDer'){
                zoolDataBodies.toRight(ctrl)
                return
            }
            if(menuBar.expanded&&!(zsm.isLoaded('ZoolSabianos')&&zsm.getPanel('ZoolSabianos').view.visible)){
                menuBar.right()
                return
            }
            zsm.toRight(ctrl)
        }

    }

    //Ver/Ocultar xLatIzq
    Shortcut{
        sequence: 'Ctrl+Shift+Right'
        context: Qt.ApplicationShortcut
        onActivated: r.rotarPuntero(true)
    }
    //Ctrl+Shift+Left / Ctrl+Shift+Right: rotan el cartel (PointerPlanet) del cuerpo activo,
    //de a 5 grados en un sentido u otro. Si hay un cuerpo del mapa exterior activo, rota ese.
    //(El panel izquierdo se muestra/oculta con Ctrl+Left.)
    Shortcut{
        sequence: 'Ctrl+Shift+Left'
        context: Qt.ApplicationShortcut
        onActivated: r.rotarPuntero(false)
    }
    function rotarPuntero(sentido){
        if(dlg())return
        let o=null
        if(zm.currentPlanetIndexBack>=0 && app.currentXAsBack)o=app.currentXAsBack
        else if(zm.currentPlanetIndex>=0 && app.currentXAs)o=app.currentXAs
        if(!o || typeof o.rot!=='function'){
            zpn.logTemp('No hay ningún cuerpo activo con su cartel visible para rotar.', 3000)
            return
        }
        o.rot(sentido)
    }
    //Mostrar/Activar Show Log
    Shortcut{
        sequence: 'Ctrl+Shift+l'
        onActivated: {
            apps.showLog=!apps.showLog
        }
    }

    //Guardar Zoom y Pos
    Shortcut{
        sequence: 'Ctrl+Shift+r'
        onActivated: {
            app.j.saveZoomAndPos()
        }
    }
    //Restaurar xAs Pointer rotation
    Shortcut{
        sequence: 'r'
        onActivated: {
            app.currentXAs.restoreRot()
        }
    }
    //Centrar Sweg
    Shortcut{
        sequence: 'Ctrl+Shift+Space'
        onActivated: {
            if(!sweg.zoomAndPosCentered){
                sweg.centerZoomAndPos()
            }else{
                sweg.setZoomAndPos(sweg.uZp)
            }
        }
    }

    //ANULADO POR ASPS
    /*Shortcut{
        sequence: 'Ctrl+Shift+a'
        onActivated: {
            apps.lt=!apps.lt
        }
    }*/
    //Mostrar/Ocultar Información
    Shortcut{
        sequence: 'Ctrl+Shift+i'
        onActivated: {
            if(!xEditor.visible){
                xEditor.showInfo()
            }else{
                xEditor.visible=false
            }
        }
    }
    //Mostrar/Ocultar MenuBar
    Shortcut{
        sequence: 'Ctrl+m'
        onActivated: {
            apps.showMenuBar=!apps.showMenuBar
        }
    }
    //Mostrar/Ocultar Panel Numerología
    /*Shortcut{
        sequence: 'Ctrl+n'
        onActivated: {
            //zsm.getPanel('ZoolNumPit').visible=!zsm.getPanel('ZoolNumPit').visible
        }
    }*/
    //Mostrar/Ocultar lineas de número de grados
    Shortcut{
        sequence: 'Ctrl+Shift+l'
        onActivated: {
            apps.showNumberLines=!apps.showNumberLines
        }
    }
    //Mostrar / Ocultar Decanatos
    Shortcut{
        sequence: 'Ctrl+Shift+d'
        onActivated: {
            apps.showDec=!apps.showDec
            //swegz.sweg.objSignsCircle.showDec=!swegz.sweg.objSignsCircle.showDec
        }
    }
    //Mostrar Panel para Cargar Archivos
    Shortcut{
        sequence: 'Ctrl+f'
        onActivated: {
            apps.currentSwipeViewIndex=2
            //apps.currentSwipeViewIndex
        }
    }
    //Mostrar Panel PL Signos
    //    Shortcut{
    //        sequence: 'Ctrl+w'
    //        onActivated: {
    //            panelControlsSign.state=panelControlsSign.state==='show'?'hide':'show'
    //        }
    //    }
    //Mostrar Panel Editor de Pronósticos
    Shortcut{
        sequence: 'Ctrl+e'
        onActivated: {
            //panelPronEdit.state=panelPronEdit.state==='show'?'hide':'show'
        }
    }
    //Mostrar Panel para Lineas de Comando
    Shortcut{
        sequence: 'Ctrl+b'
        onActivated: {
            xBottomBar.objPanelCmd.state=xBottomBar.objPanelCmd.state==='show'?'hide':'show'
        }
    }
    //Mostrar/Ocultar ZoolMediaLive
    /*Shortcut{
        sequence: 'Ctrl+l'
        onActivated: {
            if(zoolMediaLive.settings.stateShowOrHide==='hide'){
                zoolMediaLive.settings.stateShowOrHide='show'
            }else{
                zoolMediaLive.settings.stateShowOrHide='hide'
            }

        }
    }*/
    //Mostrar/Ocultar ZoolVoicePlayer
    Shortcut{
        sequence: 'Ctrl+p'
        onActivated: {
            if(zoolVoicePlayer.settings.stateShowOrHide==='hide'){
                zoolVoicePlayer.settings.stateShowOrHide='show'
            }else{
                zoolVoicePlayer.settings.stateShowOrHide='hide'
            }

        }
    }
    //Insertar
    Shortcut{
        sequence: 'Ctrl+i'
        onActivated: {
            if(apps.zFocus==='xLatIzq'){
                zsm.currentSectionFocused.insert()
                return
            }
            //zoolDataBodies.state=zoolDataBodies.state==='show'?'hide':'show'
        }
    }
    //Mostrar Panel para Crear Nuevo VN
    /*Shortcut{
        sequence: 'Ctrl+n'
        onActivated: {
            zsm.getPanel('ZoolFileManager').state=zsm.getPanel('ZoolFileManager').state==='show'?'hide':'show'
        }
    }*/
    //Mostrar Panel de Revoluciones Solares
    Shortcut{
        sequence: 'Ctrl+r'
        onActivated: {
            //zsm.getPanel('ZoolRevolutionList').state=zsm.getPanel('ZoolRevolutionList').state==='show'?'hide':'show'
            apps.zFocus='xMed'
            zsm.currentIndex=4
        }
    }
    //Mostrar Panel de Aspectos en Transito
    /*Shortcut{
        sequence: 'Ctrl+t'
        onActivated: {
            panelAspTransList.state=panelAspTransList.state==='show'?'hide':'show'
        }
    }*/
    Shortcut{
        sequence: 'Ctrl+Shift+p'
        onActivated: {
            panelZonaMes.state=panelZonaMes.state==='hide'?'show':'hide'
        }
    }

    //AutoMatic Planets-ANULADO POR ASPS
    /*Shortcut{
        sequence: 'Ctrl+a'
        onActivated: {
            tAutoMaticPlanets.running=!tAutoMaticPlanets.running
        }
    }*/
    Shortcut{
        sequence: 'a'
        onActivated: {
            aspsCtrlShift(false, false)
        }
    }
    Shortcut{
        sequence: 'Ctrl+a'
        onActivated: {
            aspsCtrlShift(true, false)
        }
    }
    Shortcut{
        sequence: 'Shift+A'
        onActivated: {
            aspsCtrlShift(false, true)
        }
    }
    Shortcut{
        sequence: 'Ctrl+Shift+a'
        onActivated: {
            aspsCtrlShift(true, true)
        }
    }
    function aspsCtrlShift(ctrl, shift){
        if(!shift){
            zm.objAspsCircle.opacity=1.0
            zm.objAspsCircleBack.opacity=1.0
            if(ctrl){
                apps.showAspPanel=!apps.showAspPanel
                zm.objAspsCircle.visible=apps.showAspPanel
            }else{
                zm.objAspsCircle.visible=!zm.objAspsCircle.visible
                if(zm.objAspsCircle.visible){
                    zm.objAspsCircle.z=zm.objAspsCircleBack.z+1
                    if(zm.ev)zm.objAspsCircleBack.opacity=0.65
                }else{
                    if(zm.ev)zm.objAspsCircle.z=zm.objAspsCircleBack.z-1
                }
            }
            if(zm.objAspsCircle.visible){
                zpn.logTemp('Se comienzan a mostrar los aspectos astrológicos.\nPresionar las teclas "a" o "Ctrl+a" para ocultar.', 10000)
            }else{
                zpn.logTemp('Se deja de mostrar los aspectos astrológicos.\nPresionar las teclas "a" o "Ctrl+a" para mostrar.', 10000)
            }
        }else{
            zm.objAspsCircle.opacity=1.0
            zm.objAspsCircleBack.opacity=1.0
            if(ctrl){
                apps.showAspPanelBack=!apps.showAspPanelBack
                zm.objAspsCircleBack.visible=apps.showAspPanelBack
                zpn.logTemp('apps.showAspPanelBack: '+apps.showAspPanelBack)
            }else{
                if(!zm.ev)return
                zm.objAspsCircleBack.visible=!zm.objAspsCircleBack.visible
                if(zm.objAspsCircleBack.visible){
                    zm.objAspsCircleBack.z=zm.objAspsCircle.z+1
                    zm.objAspsCircle.opacity=0.65
                }else{
                    zm.objAspsCircleBack.z=zm.objAspsCircle.z-1
                }
            }
            if(zm.objAspsCircleBack.visible){
                zpn.logTemp('Se comienzan a mostrar los aspectos astrológicos externos.\nPresionar las teclas "Shift+a" o "Ctrl+Shift+a" para ocultar.', 10000)
            }else{
                zpn.logTemp('Se deja de mostrar los aspectos astrológicos externos.\nPresionar las teclas "Shift+a" o "Ctrl+Shift+a" para mostrar.', 10000)
            }
        }
    }

    /*Shortcut{
        sequence: 'Ctrl+D'
        onActivated: {
            apps.showDec=!apps.showDec
        }
    }*/
    Shortcut{
        sequence: 'Ctrl+d'
        onActivated: {
            zm.toogleDrac()
        }
    }
    Shortcut{
        sequence: 'c'
        onActivated: {
            if(app.show3D){
                if(zoolMap3D.view.camera===zoolMap3D.cameraGiro){
                    zoolMap3D.view.camera=zoolMap3D.camera
                    zoolMap3D.view.cCam=zoolMap3D.camera
                }else if(zoolMap3D.view.camera===zoolMap3D.camera){
                    zoolMap3D.view.camera=zoolMap3D.cameraLeft
                    zoolMap3D.view.cCam=zoolMap3D.cameraLeft
                }else{
                    zoolMap3D.view.camera=zoolMap3D.cameraGiro
                    zoolMap3D.view.cCam=zoolMap3D.cameraGiro
                }
            }
            return
        }
    }

    Shortcut{
        sequence: 'Ctrl+n'
        onActivated: {
            apps.showNumberLines=!apps.showNumberLines
        }
    }
    Shortcut{
        sequence: 'Ctrl+Shift+N'
        onActivated: {
            apps.numberLinesMode=apps.numberLinesMode===0?1:0
        }
    }
    Shortcut{
        sequence: 'Ctrl+s'
        onActivated: {
            if(xEditor.visible){
                xEditor.save()
                return
            }
            if(app.fileData!==app.currentData){
                app.j.saveJson()
                let s ='Se ha grabado el archivo '+apps.url+' correctamente.'
                log.ls(s, xApp.width*0.2, xApp.width*0.2)
                return
            }

            //zsm.getPanel('ZoolSabianos').z=panelRemoto.z+1
            //if(zsm.getPanel('ZoolSabianos').z<panelSa)
            //log.ls('z1:'+zsm.getPanel('ZoolSabianos').z, xApp.width*0.2, xApp.width*0.2)
            //log.ls('z2:'+panelRemoto.z, xApp.width*0.2, xApp.width*0.2)
            zsm.getPanel('ZoolSabianos').state=zsm.getPanel('ZoolSabianos').state==='hide'?'show':'hide'
        }
    }
    Shortcut{
        sequence: 'Ctrl+x'
        onActivated: {
            if(xEditor.visible){
                xEditor.close()
                return
            }
        }
    }
    Shortcut{
        sequence: 'Ctrl+Shift+Down'
        onActivated: {
            if((zsm.isLoaded('ZoolSabianos')&&zsm.getPanel('ZoolSabianos').view.visible)){
                zsm.getPanel('ZoolSabianos').view.zoomDown()
                return
            }
            //signCircle.subir()
            zm.objSignsCircle.rotarSegundos(0)
        }
    }
    Shortcut{
        sequence: 'Ctrl+Shift+Up'
        onActivated: {
            if((zsm.isLoaded('ZoolSabianos')&&zsm.getPanel('ZoolSabianos').view.visible)){
                zsm.getPanel('ZoolSabianos').view.zoomUp()
                return
            }
            //signCircle.bajar()
            zm.objSignsCircle.rotarSegundos(1)
        }
    }
    Shortcut{
        sequence: '-'
        onActivated: {
            zm.setPlanetsSize(false, 0)
        }
    }
    Shortcut{
        sequence: '+'
        onActivated: {
            zm.setPlanetsSize(false, 1)
        }
    }
    Shortcut{
        sequence: 'Shift++'
        onActivated: {
            if(!zm.ev)return
            zm.setPlanetsSize(true, 1)
        }
    }
    Shortcut{
        sequence: 'Shift+-'
        onActivated: {
            if(!zm.ev)return
            zm.setPlanetsSize(true, 0)
        }
    }
    //Tamaño de letra de toda la app (app.fs). Varias combinaciones porque según
    //la distribución del teclado físico el + puede venir con Shift o desde el teclado numérico.
    Shortcut{
        sequences: ['Ctrl++', 'Ctrl+=', 'Ctrl+Shift++', 'Ctrl+Shift+=', 'Ctrl+Num++']
        context: Qt.ApplicationShortcut
        onActivated: app.cambiarFs(1)
    }
    Shortcut{
        sequences: ['Ctrl+-', 'Ctrl+_', 'Ctrl+Shift+-', 'Ctrl+Shift+_', 'Ctrl+Num+-']
        context: Qt.ApplicationShortcut
        onActivated: app.cambiarFs(-1)
    }
    Shortcut{
        sequence: 'F1'
        onActivated: {
            if(apps.zFocus==='xLatIzq'){
                zsm.getPanelVisible().toHelp()
                return
            }
        }
    }
    Shortcut{
        sequence: 'F11'
        onActivated: {
            app.visibility=app.visibility===ApplicationWindow.FullScreen?ApplicationWindow.Maximized:ApplicationWindow.FullScreen
        }
    }
    Shortcut{
        sequence: 't'
        onActivated: {

        }
    }
    property int rv: 0
    Shortcut{
        sequence: '*'
        onActivated: {
            //zm.objAspsCircle.showOneBodieAsp(0)
            //zsm.getPanel('ModulesManager').loadModule('InterLink', '1.0')
            //log.lv('json: '+JSON.stringify(zm.currentJson, null, 2))
            //zsm.showPanel('ZoolNumPit')


            /*
            zm.currentPlanetIndex=2
            let as=zm.objPlanetsCircle.getAs(zm.currentPlanetIndex)
            log.lv('as.rotation: '+as.rotation)
            zm.objXII.setPosAndRot(as.rotation, as.width)
            */

            //apps.showDec=!apps.showDec
            //zpn.log('zm.listCotasShowingBack: '+zm.listCotasShowingBack.toString())
            //zpn.log('zm.listCotasShowing: '+zm.listCotasShowing.toString())

            //zm.loadTransFromCurrentMap()

            //ZoolMap3D
            /*if(!zoolMap3D){
                let c=''
                c+='import ZoolMap3D 1.0\n'
                c+='ZoolMap3D{}\n'
                var objZM3D=Qt.createQmlObject(c, app, 'zm3dcode')
            }
            app.show3D=true
            zoolMap3D.cbi=9
            zoolMap3D.soloLuzDelSol=true/!zoolMap3D.soloLuzDelSol
            */

            //app.visible = false;
            //app.visible = true;

            //zoolMap3D.createAspectLine(0, ggg, "red");
            //zoolMap3D.conectar(zoolMap3D.model1, zoolMap3D.model2, 'red', 0-ggg+zoolMap3D.zm3d.currentSignRot)
            //ggg+=10.00
            //zoolMap3D.createAspect(90, 180, "yellow");


            //zoolMap3D.crearAspEstela(zoolMap3D.view.scene, zoolMap3D.model1, zoolMap3D.model2)
            //app.update();
            if(zm.draconiana!==0 && zm.draconiana!==-1){
                zm.draconiana=0
            }else{
                zm.draconiana=1
            }




        }
    }
    property real ggg: 0.0

    /*
    //Plantilla Teclado
    //-->Teclado
    function toEnter(ctrl){}
    function toTab(ctrl){}
    function toUp(ctrl){}
    function toDown(ctrl){}
    function toLeft(ctrl){}
    function toRight(ctrl){}
    function toEscape(ctrl){}
    function isFocus(){return false}
    //<--Teclado
    */
}
