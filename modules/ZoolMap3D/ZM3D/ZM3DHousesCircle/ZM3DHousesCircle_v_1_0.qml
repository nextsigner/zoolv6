import QtQuick
import QtQuick3D
import ZoolMap3D.ZM3D.ZM3DHousesCircle.ZM3DHouse 1.0

Model {
    id: r
    source: "#Sphere"
    pickable: true
    property bool isPicked: false
    property real rot: 0
    property int ih: 12
    scale.x: 1.0
    scale.y: 1.0
    scale.z: 1.0
    eulerRotation.z:r.rot
    materials: DefaultMaterial {
        diffuseColor: "yellow"
    }
    Node{
        id: xHouses
    }

    Component{
        id: compHouse
        ZM3DHouse{}
    }
    Component.onCompleted: {
        //load()
    }
    function load(j){
        for(var i=0;i<xHouses.children.length;i++){
            xHouses.children[i].destroy(0)
        }
        let aDegs=[]
        for(i=0;i<12;i++){
            aDegs.push(j['h'+parseInt(i + 1)].gdec)
            if(i===0){
                zoolMap3D.zm3d.cAscDeg=j['h'+parseInt(i + 1)].gdec
                zoolMap3D.zm3d.cAscRsDeg=zoolMap3D.zm3d.cAscDeg-(j['h'+parseInt(i + 1)].is*30)
                zoolMap3D.zm3d.cAscIs=j['h'+parseInt(i + 1)].is
            }
        }
        for(i=0;i<12;i++){
            let obj=compHouse.createObject(xHouses, {deg: i})
            //obj.eulerRotation=Qt.vector3d(0, 0, parseFloat(aDegs[i])-1)
            obj.eulerRotation=Qt.vector3d(0, 0, parseInt(aDegs[i])-1)
            obj.ih=parseInt(i + 1)
            obj.objectName='house_'+parseInt(i + 1)
        }
    }
    function getModelHouse(h){
        return findModelByObjectName(xHouses, 'house_'+h)
    }
    function findModelByObjectName(parentItem, targetName) {
        // Verificamos si el nodo actual es el que buscamos
        if (parentItem.objectName === targetName) {
            return parentItem;
        }

        // Recorremos los hijos del objeto
        for (var i = 0; i < parentItem.children.length; ++i) {
            var found = findModelByObjectName(parentItem.children[i], targetName);
            if (found) {
                return found;
            }
        }

        return null;
    }
    function getHousesLength(){
        return xHouses.children.length
    }
}
