import QtQuick
import QtQuick.Controls

Item {
    id: r
    property alias text: t.text
    property alias fontSize: t.font.pixelSize
    signal clicked
    Button{
        id: b
        text: ''
        font.pixelSize: app.fs*0.35
        anchors.fill: r
        onClicked: {
            r.clicked()
        }
        Text{
            id: t
            font.family: "FontAwesome"
            //font.family: "Font Awesome 6 Brands"
            font.pixelSize: parent.width*0.8
            anchors.centerIn: parent
        }
    }
}
