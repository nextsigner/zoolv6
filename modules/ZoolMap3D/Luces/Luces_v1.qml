import QtQuick
import QtQuick3D

Node{
    id: r
    property bool soloLuzDelSol: zoolMap3D.cfg.soloLuzDelSol
    property alias l: l4
    property bool verPosicionDeCamara: false
    //Luz desde el centro hacia arriba
    DirectionalLight {
        id:l1
        position.x: 0
        position.y: 0
        position.z: -1000
        eulerRotation: Qt.vector3d(-50, 0, 0)
        brightness: cfg.intensidadDeLasLuces*0.01 //Qt6: escala 1 = 100 de Qt5
    }
    //Luz desde el centro hacia abajo
    DirectionalLight {
        id:l2
        position.x: 0
        position.y: 0
        position.z: -1000
        eulerRotation: Qt.vector3d(50, 0, 0)
        brightness: cfg.intensidadDeLasLuces*0.01 //Qt6: escala 1 = 100 de Qt5
    }
    //Luz desde el centro hacia la derecha
    DirectionalLight {
        id:l3
        position.x: 0
        position.y: 0
        position.z: -1000
        eulerRotation: Qt.vector3d(0, 50, 0)
        brightness: cfg.intensidadDeLasLuces*0.01 //Qt6: escala 1 = 100 de Qt5
    }
    //Luz desde el centro hacia la izquierda
    DirectionalLight {
        id:l4
        position.x: 0
        position.y: 0
        position.z: -1000
        eulerRotation: Qt.vector3d(0, -50, 0)
        brightness: cfg.intensidadDeLasLuces*0.01 //Qt6: escala 1 = 100 de Qt5
    }
    Node{
        position: l1.position
        eulerRotation: l1.eulerRotation
        visible: r.verPosicionDeCamara
        Model {
            id: esferaFoco
            source: "#Sphere"
            pickable: true
            scale.x: 0.5
            scale.y: 0.5
            scale.z: 0.5
            materials: DefaultMaterial {
                diffuseColor: 'red'
            }
        }
        Model {
            source: "#Cube"
            pickable: true
            scale.x: 0.1
            scale.y: 1.0
            scale.z: 0.1
            materials: DefaultMaterial {
                diffuseColor: 'blue'
            }
        }
        Model {
            source: "#Cube"
            pickable: true
            scale.x: 0.1
            scale.y: 0.1
            scale.z: 1.0
            materials: DefaultMaterial {
                diffuseColor: 'yellow'
            }
        }
        Model {
            source: "#Cube"
            pickable: true
            scale.x: 1.0
            scale.y: 0.1
            scale.z: 0.1
            materials: DefaultMaterial {
                diffuseColor: 'white'
            }
        }
        Model {
            source: "#Cone"
            pickable: true
            scale.x: 0.5
            scale.y: 0.5
            scale.z: 0.5
            eulerRotation.y:-90
            eulerRotation.z:90
            position.z:50
            materials: DefaultMaterial {
                diffuseColor: '#ff8833'
            }
        }
    }
}
