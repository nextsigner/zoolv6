import QtQuick
import ZoolText 1.4
Rectangle{
    id: r
    width: row.width+app.fs
    height: r.parent.height
    color: 'transparent'
    border.width: 1
    border.color: 'white'
    anchors.right: parent.right
    anchors.bottom: parent.bottom
    Row{
        id: row
        anchors.centerIn: parent
        spacing: app.fs*0.25
        ZoolText{
            text: '<b>State:</b> '+zoolDataBodies.state
            font.pixelSize: r.height*0.25
            w: app.fs*4
        }
        Column{
            visible: false
            ZoolText{
                text: '<b>Sol:</b> '+app.currentGradoSolar
                w: app.fs*3
                font.pixelSize: r.height*0.25                
            }
            ZoolText{
                text: '<b>Asc:</b> '+zm.uAscDegree
                font.pixelSize: r.height*0.25
                w: app.fs*2
            }
            ZoolText{
                text: '<b>Mc:</b> '+zm.uMcDegree
                w: app.fs*3
                font.pixelSize: r.height*0.25                
            }
        }
        ZoolText{
            text: '<b>Mod:</b> '+app.t
            w: app.fs*3
            font.pixelSize: r.height*0.5
        }
//        ZoolText{
//            id: txtStatus
//            text: '<b>SWEG:</b> ???'//+sweg.state
//            font.pixelSize: r.height*0.5
//            color: 'white'
//        }
//        ZoolText{
//            text: '<b>LT:</b> '+(xLayerTouch.visible?'SI':'NO')
//            font.pixelSize: app.fs*0.5
//            color: 'white'
//        }
    }
}
