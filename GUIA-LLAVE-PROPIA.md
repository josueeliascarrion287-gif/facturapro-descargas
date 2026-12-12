# FacturaPro — corrección antes de entrar la llave

Actualizado el 12 de diciembre de 2026. La compilación firmada de venta todavía no se ejecutó.

## Lo que quedó listo

El paquete subido a `facturapro-descargas` ya está en la versión **2.0.0** (antes 1.9.0) en `package.json`, `electron/preload.js`, `enlaces-descargas.plantilla.json` y las guías, para que el instalador salga como `FacturaPro-Setup-2.0.0.exe` y la Release sea `v2.0.0`.

`build-instaladores.yml` ahora:

- Exige los 4 secretos exactos de la llave propia y se detiene si falta alguno.
- Nunca cae a la llave de depuración.
- Decodifica la llave solo dentro de GitHub Actions.
- Compila `assembleRelease` y publica `app-release.apk` como `FacturaPro.apk`.
- Compila también `bundleRelease` y publica `app-release.aab` como `FacturaPro.aab` para Google Play.
- El Release de venta incluye `.aab`, `.apk` y `.exe`.

## Los 4 secretos exactos en GitHub

En el repositorio: **Settings → Secrets and variables → Actions → New repository secret**.

1. `ANDROID_KEYSTORE_BASE64` — el archivo `.keystore` convertido a Base64.
2. `ANDROID_KEYSTORE_PASSWORD` — contraseña del archivo de la llave.
3. `ANDROID_KEY_ALIAS` — alias de la llave, por ejemplo `facturapro`.
4. `ANDROID_KEY_PASSWORD` — contraseña de esa llave.

Nunca pegar la llave ni sus contraseñas en el chat ni subir el `.keystore` al repositorio. Guardar una copia segura fuera de GitHub: si se pierde, no se puede actualizar la app firmada con esa llave.

## Orden correcto

1. La corrección de compilación y el cambio a 2.0.0 ya están en el repositorio.
2. Josue crea su llave propia él mismo y guarda su copia segura.
3. Josue entra él mismo los 4 secretos en GitHub, nunca por chat.
4. Solo después, ejecutar Actions y probar el `.exe`, el `.apk` y el `.aab` firmados antes de publicar la Release `v2.0.0`.
