import QtQuick

// Reemplazo de UniKey (Unik de escritorio) para Runik.
// Reenvía todo al objeto global "unik" (UL de Runik) y deja
// funciones vacías para lo que en Android no existe.
QtObject {
    id: r
    objectName: 'runik'
    property var uk: (typeof unik !== 'undefined') ? unik : null

    // Carpeta por defecto de los archivos JSON de Zool: Documents/Zool
    function zoolFolder() { return getPath(3) + '/Zool' }

    function getPath(n) { return uk ? uk.getPath(n) : '' }
    function currentFolderPath() { return uk ? uk.currentFolderPath() : '.' }
    function currentFolderName() { return uk ? uk.currentFolderName() : '' }
    function cd(p) { if (uk) uk.cd(p) }
    function getFile(f) {
        if (!uk) return ''
        let s = '' + f
        if (s.indexOf('file://') === 0) s = s.substring(7)
        return uk.getFile(s)
    }
    function setFile(f, d, codec) {
        if (!uk) return false
        let s = '' + f
        if (s.indexOf('file://') === 0) s = s.substring(7)
        return uk.setFile(s, '' + d)
    }
    function fileExist(f) {
        if (!uk) return false
        let s = '' + f
        if (s.indexOf('file://') === 0) s = s.substring(7)
        return uk.fileExist(s)
    }
    function folderExist(f) {
        if (!uk) return false
        let s = '' + f
        if (s.indexOf('file://') === 0) s = s.substring(7)
        return uk.folderExist(s)
    }
    function mkdir(p) { return uk ? uk.mkdir('' + p) : false }
    function deleteFile(f) { return uk ? uk.deleteFile('' + f) : false }
    function deleteFolder(f) { return uk ? uk.deleteFolder('' + f) : false }
    function isFolder(f) { return uk ? uk.isFolder('' + f) : false }
    function getFileList(folder, types) { return uk ? uk.getFileList(folder, types) : [] }
    function getFolderFileList(folder) { return uk ? uk.getFolderFileList(folder) : [] }
    function cpFile(a, b) { return uk ? uk.cpFile(a, b) : false }
    function getFileSize(f) { let c = getFile(f); return c ? c.length : 0 }
    function log(d) { if (uk) uk.log('' + d); else console.log(d) }
    function speak(t) { if (uk) uk.speak('' + t) }
    function clearComponentCache() { if (uk) uk.clearComponentCache() }
    function addImportPath(p) { if (uk) uk.addImportPath(p) }
    function restartApp(args) { if (uk) { if (args === undefined) uk.restartApp(); else uk.restartApp(args) } }
    function restart(args, wd) { if (uk) uk.restart(args, wd) }
    function encData(d, us, k) { return uk ? uk.encData(d, us, k) : '' }
    function decData(d, us, k) { return uk ? uk.decData(d, us, k) : '' }
    function runOut(c) { return uk ? uk.runOut(c) : false }
    function getHttpFile(url) { return uk ? uk.getHttpFile(url) : '' }
    function downloadGitHubZip(url, out) { if (uk) uk.downloadGitHubZip(url, out) }
    function uncompressZip(z, d) { return uk ? uk.uncompressZip(z, d) : false }

    // No disponibles en Runik: no hacen nada.
    function sendToTcpServer(host, port, user, to, data) { console.log('Runik: sendToTcpServer no disponible') }
    function downloadGit(url, folder) { console.log('Runik: downloadGit no disponible'); return false }
    function downloadZipFile(url, file) { console.log('Runik: downloadZipFile no disponible'); return false }
    function createEvent() { }
}
