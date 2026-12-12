# FacturaPro — corrección antes de entrar la llave

Preparado el 11 de diciembre de 2026.

## Lo que se encontró

El paquete subido a `facturapro-descargas` quedó en la versión **1.8.0**, pero FacturaPro ya va en **1.9.0** con el análisis cada hora.

Además, la compilación Android subida usa `assembleDebug`: firma el APK con la llave de depuración e ignora cualquier llave guardada en los secretos de GitHub. Entrar la llave propia sin corregir eso no firmaría el APK de venta.

## Corrección preparada

`build-instaladores.yml` ahora:

- Exige los 4 secretos de la llave propia y se detiene si falta uno.
- Nunca cae a la llave de depuración.
- Decodifica la llave solo dentro de GitHub Actions.
- Compila `assembleRelease` y publica `app-release.apk` como `FacturaPro.apk`.

Antes de compilar también hay que subir la versión del paquete de 1.8.0 a **1.9.0** en `package.json`, `electron/preload.js`, la plantilla de enlaces y la guía, para que el instalador salga como `FacturaPro-Setup-1.9.0.exe` y la Release sea `v1.9.0`.

## Los 4 secretos exactos en GitHub

En el repositorio: **Settings → Secrets and variables → Actions → New repository secret**.

1. `ANDROID_KEYSTORE_BASE64` — el archivo `.keystore` convertido a Base64.
2. `ANDROID_KEYSTORE_PASSWORD` — contraseña del archivo de la llave.
3. `ANDROID_KEY_ALIAS` — alias de la llave, por ejemplo `facturapro`.
4. `ANDROID_KEY_PASSWORD` — contraseña de esa llave.

Nunca pegar la llave ni sus contraseñas en el chat ni subir el `.keystore` al repositorio. Guardar una copia segura fuera de GitHub: si se pierde, no se puede actualizar la app firmada con esa llave.

## Orden correcto

1. Subir primero la corrección de compilación y el cambio a 1.9.0 al repositorio.
2. Crear la llave propia y guardar su copia segura.
3. Entrar los 4 secretos en GitHub.
4. Ejecutar Actions y probar el `.exe` y el `.apk` firmados antes de publicar la Release `v1.9.0`.
