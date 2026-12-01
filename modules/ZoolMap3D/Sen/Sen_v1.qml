import QtQuick
import QtQuick.Controls
import QtQuick3D
import ZoolMap3D.Cartel 1.0

Node{
    id: r
    visible: view.camera===cameraGiro
    property alias rot: ejeCarteles.eulerRotation.z


    property int ciSignSen: -1
    property int ciDegSen: -1

    property int currentDegSen: 0
    property color cCursorColor: 'white'
    onCurrentDegSenChanged: {
        r.ciSignSen=zoolMap3D.zm3d.getIndexSign(currentDegSen-1)
        let gs=(r.currentDegSen-(r.ciSignSen*30))//-1
        r.ciDegSen=gs
    }
    DefaultMaterial{id: mat1; diffuseColor: 'red'}
    Node{
        id: ejeCarteles
        //eulerRotation.z:view.cCam.eulerRotation.y
        Behavior on eulerRotation.z{NumberAnimation{duration: 2000}}
        Node{
            position.y: -1200
            position.z: 50
            Model {
                id: baseDePerno
                source: "#Cube"
                position.y:90
                scale: Qt.vector3d(0.25, 1.85, 0.25)

                materials: [mat1]

            }
            Model {
                id: perno
                source: "#Cylinder"
                scale: Qt.vector3d(0.25, 0.8, 0.25)
                eulerRotation.x: 90
                position.z:-60
                position.y: 100 //Distancia hacia la rueda
                materials: [mat1]
                Model {
                    id: senGira
                    source: "#Cube"
                    scale: Qt.vector3d(1.5, 0.25, 1.5)
                    position.y:-36
                    eulerRotation.y:45
                    materials: mat1
                    SequentialAnimation on eulerRotation.y{
                        loops: Animation.Infinite
                        //running: false
                        PropertyAnimation{
                            duration: 250
                            from: 45
                            to: 45+15
                        }
                        PropertyAnimation{
                            duration: 250
                            from: 45+15
                            to: 45
                        }
                        PropertyAnimation{
                            duration: 250
                            from: 45
                            to: 45-15
                        }
                        PropertyAnimation{
                            duration: 250
                            from: 45-15
                            to: 45
                        }
                    }
                }
            }
            Model {
                source: "#Cube"
                scale: Qt.vector3d(0.25, 0.25, 1.5)
                //eulerRotation.z: 90
                position.y:100
                visible: false
                materials: [
                    DefaultMaterial {
                        diffuseColor: 'white'
                    }
                ]
            }
        }

        Node{
            position.y: -1100
            position.z: 300
            eulerRotation.z:-90
            Cartel{
                id: cartelSen
                position.x: 160
                position.y: 0
                position.z: -250
                itemTexture: zoolMap3D.zm3d.cbi<-1?itemSen1:(zoolMap3D.zm3d.cbi===-1?itemAscSen:itemBodieSen)
            }
//            Cartel{
//                id: cartel1
//                position.y:700
//                itemTexture: itemBodieSen
//            }
//            Cartel{
//                id: cartel2
//                position.y:-700
//            }
        }
    }
}
