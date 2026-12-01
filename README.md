# Zool v6

## Zool Aplicación de Astrología para Runik (Qt 6.11)

Versión de [zoolv4](https://github.com/nextsigner/zoolv4) adaptada a **Qt 6.11.0** para
ejecutarse dentro de **Runik** en Android.

Está pensada para usarse **solo en la pantalla grande del TV** (por ejemplo con Roku),
con el teléfono conectado mediante **Smart Connect en modo PC**: pantalla apaisada,
mouse y teclado.

### Cómo se ejecuta

En Runik escribir la url del repositorio: `https://github.com/nextsigner/zoolv6`

- `main.qml` es un lanzador mínimo: carga `Zool.qml` (la aplicación). Si algo falla al
  cargar, Runik no se cierra y muestra el error para copiarlo.
- Runik agrega la carpeta `modules` a las rutas de importación.

### Archivos

- Los archivos JSON (cartas, revoluciones, etc.) se buscan y se guardan por defecto en
  **Documents/Zool** (`unik.getPath(3) + '/Zool'`). La carpeta se crea sola.
- La configuración se guarda en la carpeta de datos de Runik con el prefijo `zoolv6_`.

### Cálculos

Las posiciones se piden al Swiss Ephemeris de Runik (`import swe 1.0`), con las
efemérides que Runik copia en `AppData/ephe`. La hora local se pasa a UT antes de
llamar a Swe, así se aceptan GMT con fracciones (por ejemplo 5.5).

### Cambios respecto de zoolv4

- Imports sin número de versión de Qt 6 (`import QtQuick`, `import QtQuick.Controls`...).
- `Qt.labs.settings` → `QtCore` (`Settings.location`).
- `UniKey` → `ZoolUnik` (`modules/ZoolUnik`), que reenvía todo al objeto `unik` de Runik.
- Módulos que Runik no incluye, reemplazados en `modules/ZoolCompat`:
  - `QtGraphicalEffects` (ColorOverlay, OpacityMask) → Canvas.
  - `QtQuick.Dialogs` (FileDialog, ColorDialog) → diálogos propios para el TV.
  - `QtQuick.Shapes` (líneas de aspectos) → Canvas.
  - `QtQuick.Particles` → animación simple.
  - `Audio` de QtMultimedia 5 → `SoundEffect`.
- Sin vista 3D (para 3D usar la app zoolar en Runik).
- Paneles izquierdo (Ctrl+Left) y derecho (Ctrl+Right): uno a la vez, al 40% del ancho.
- Se quitaron las versiones viejas de módulos que ya no se usaban, Python, los
  actualizadores de Windows/Linux y los paneles que dependían de WebView o Charts.

### Tipo de Licencia

Licencia LGPLv2

Creado por Ricardo Martín Pizarro con el Framework Qt Open Source.

### Contacto

**E-Mail:** nextsigner@gmail.com
**YouTube:** AstrólogoRicardoMartin
