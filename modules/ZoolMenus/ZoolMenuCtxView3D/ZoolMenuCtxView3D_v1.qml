import QtQuick
import QtQuick.Controls
import ZoolMenus 1.0
ZoolMenus {
    id: r
    property int currentIndexPlanet: -1
    property int currentIndexSign: -1
    property int currentIndexHouse: -1
    property var aMI: []
    property bool isBack: false
    title: 'Menu '+zm.aBodies[r.currentIndexPlanet]
    Action {
        text: qsTr("Ver como 2D")
        onTriggered: {
            zoolMap3D.view.camera=zoolMap3D.camera
        }
    }
    Action {
        text: zoolMap3D.cfg.soloLuzDelSol?qsTr("Iluminar todo"):qsTr("Iluminar con el sol")
        onTriggered: {
            zoolMap3D.cfg.soloLuzDelSol=!zoolMap3D.cfg.soloLuzDelSol
        }
    }
    Action {
        text: qsTr("Salir de 3D")
        onTriggered: {
            zm.lockEv=true
            app.show3D=false            
            //app.update();
        }
    }
    Action {
        text: qsTr("Salir")
        onTriggered: {
            Qt.quit()
        }
    }
}
