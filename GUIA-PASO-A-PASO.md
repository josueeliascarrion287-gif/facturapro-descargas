# FacturaPro — instaladores .exe, .apk y .aab por la ruta RD$0

Guía en español sencillo. Actualizado el 12 de diciembre de 2026 tras la
aprobación de Josue. No se gastó dinero ni se creó ninguna cuenta.

## Lo que ya quedó listo en esta carpeta

- `electron/main.js` y `preload.js`: ventana de Windows segura (sin acceso
  directo del contenido web al sistema), nombre FacturaPro.
- `capacitor.config.json`: app Android `com.facturapro.app`, nombre FacturaPro.
- `package.json`: Electron + electron-builder (instalador NSIS
  `FacturaPro-Setup-2.0.0.exe`) y Capacitor para Android.
- `build/icon.png` y `assets/icon.png`: icono oficial 1024×1024 (el mismo de
  la foto de perfil del canal @FacturaProRD).
- `www/index.html`: pantalla de arranque con marca y precios. **Ojo:** es solo
  el arranque del paquete, NO es todavía el programa de facturación completo.
- `.github/workflows/build-instaladores.yml`: compilación gratis en GitHub
  Actions (Windows para el .exe, Ubuntu+Java 17+Android SDK para el .apk firmado y el .aab firmado de Google Play).
- `enlaces-descargas.plantilla.json`: plantilla de los 3 enlaces a pegar en
  Descargas de FacturaPro.
- `scripts/verificar-entorno.sh`: comprueba qué herramientas hay.

## La verdad sobre compilar aquí, hoy

Verificado en este entorno el 11 dic 2026: hay Node 24.22.1, npm 10.9.4 y
`gh` 2.102.0, pero **no hay Java, ni Android SDK, ni Wine, ni NSIS**, y `gh`
no tiene sesión iniciada. Por eso **aquí no se generó ningún .exe ni .apk
verificable**, y no se promete que exista. La ruta RD$0 que sí funciona sin
instalar todo eso localmente es compilar en GitHub Actions, que ya trae
Windows, Java y Android SDK gratis para repositorios públicos.

Y hay una segunda verdad, más importante: FacturaPro vive hoy dentro de Muse
con su servidor y su base de datos. Envolver esa pantalla no crea un programa
independiente. Antes de vender el instalador hay que construir la versión
propia fuera de Muse y copiarla en `www/`, decidiendo datos locales en el
aparato (recomendado para empezar, funciona sin internet) o cuenta en la
nube, más la activación de licencia cuando paguen.

## Paso a paso cuando Josue cree su cuenta gratis de GitHub

1. Crear la cuenta en github.com (gratis, 2 minutos). No compartir la
   contraseña con nadie; solo decir el nombre de usuario.
2. Crear un repositorio público nuevo, por ejemplo `facturapro-descargas`.
   Solo se suben los instaladores y esta estructura; nunca claves ni datos
   de clientes.
3. Subir el contenido de esta carpeta al repositorio (botón «Add file →
   Upload files» en la web, o `git push` desde una computadora).
4. En el repositorio, pestaña **Actions** → «Compilar instaladores
   FacturaPro (venta firmada)» → **Run workflow**. GitHub compila el .exe en Windows
   y el .apk y el .aab firmados en Ubuntu, gratis. La compilación de venta exige los 4 secretos de la llave propia de Josue (ver `GUIA-LLAVE-PROPIA.md`); si falta alguno, se detiene sin compilar.
5. Descargar los artefactos `facturapro-windows-exe` y
   `facturapro-android-apk` y `facturapro-android-aab` y probarlos: el .exe en una computadora Windows
   y el .apk en un teléfono Android.
6. Cuando la prueba pase, crear la versión pública: pestaña **Releases** →
   «Draft a new release» → etiqueta `v2.0.0` → adjuntar
   `FacturaPro-Setup-2.0.0.exe`, `FacturaPro.apk` y `FacturaPro.aab` → publicar. Eso es el
   servidor de descargas, RD$0, con historial de versiones.
7. Copiar los enlaces reales usando `enlaces-descargas.plantilla.json` y
   pegarlos en FacturaPro, sección Descargas (acción `savereleasecenter`):
   - `downloadServerUrl`: página de la última versión en GitHub Releases.
   - `windowsExeUrl`: enlace directo al .exe.
   - `androidApkUrl`: enlace directo al .apk.
   Los botones de descarga aparecen en la página pública sin tocar datos.
8. En la página de descarga y el tutorial, poner los avisos honestos:
   - Windows sin firmar: «Windows protegió tu PC → Más información →
     Ejecutar de todas formas».
   - Android directo: permitir «instalar aplicaciones desconocidas» desde
     el navegador.

## Firma y tiendas (después, con ventas y aprobación de Josue)

- .apk y .aab de venta: generar llave propia (`keytool`), guardarla con copia de
  seguridad (si se pierde, no se puede actualizar la app) y compilar
  `assembleRelease` (`.apk`) y `bundleRelease` (`.aab` para Google Play). El flujo de venta de Actions ya exige los 4 secretos de esa llave propia y se detiene si falta alguno; todavía no se ha ejecutado la compilación firmada de venta. Antes se usaba llave de depuración,
  solo para probar, no para vender en serio.
- Google Play: US$25 una sola vez + verificación + prueba cerrada. El `.aab` firmado saldrá del mismo flujo de venta.
- Firma Windows: certificado desde ~US$129/año; no quita el aviso el primer
  día. No pagar nada de esto sin aprobación explícita.

## Lo que falta solo de Josue

1. **Cuenta de GitHub** gratis (solo el nombre de usuario, nunca la clave).
2. **RNC y cuenta bancaria** a su nombre (o titular de confianza) para
   Azul/CardNet, o decidir la ruta internacional (Paddle/Creem) para cobrar.
3. **Modo local o nube:** ¿la app instalada guarda todo en el aparato
   (recomendado para empezar) o con cuenta en la nube desde el primer día?
4. Probar el primer .exe en una Windows y el primer .apk en su teléfono
   cuando GitHub los compile.

## Siguiente paso exacto

Josue crea su cuenta gratis de GitHub y dice su nombre de usuario. Con eso
se sube esta estructura, se corre Actions, se prueban .exe y .apk, se publica
la Release v2.0.0 y se pegan los 3 enlaces en Descargas de FacturaPro.
En paralelo hay que construir la versión independiente de la app en `www/`
antes de ofrecer el instalador a clientes.
