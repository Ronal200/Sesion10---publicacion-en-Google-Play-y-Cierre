# Wallet UNSAAC

App Flutter de finanzas personales con clima de Cusco. Desarrollo de Software II (IF616BIN), UNSAAC, 2026-II.

**Estudiante:** Ronal Franklin Choquenaira Garcia
**Docente:** Mtro. Ing. Yover Collantes Valer

## Estado
Versión **10.0.0+10**. El AAB está compilado y firmado con mi llave, y el material de la ficha está preparado. **No se subió a Google Play**, por indicación del docente.

[Informe E4](docs/Informe_S10_Wallet_UNSAAC.docx)

## Compilar
```bash
flutter pub get
flutter analyze
flutter test
flutter build appbundle --flavor prod --release --obfuscate --split-debug-info=build/symbols
```
AAB: `build/app/outputs/bundle/prodRelease/app-prod-release.aab`

Para firmar se necesitan `android/key.properties` y el keystore, que no se suben al repositorio.

## Desarrollo paso a paso

### 1. Revisar el proyecto
El análisis salió sin observaciones y pasaron las 181 pruebas.

![Análisis y pruebas](docs/capturas/01_base.png)

### 2. Poner la versión
Cambié la versión a `10.0.0+10`. El 10 es el número que Play usa para ordenar las actualizaciones.

![Versión](docs/capturas/02_version.png)

### 3. Crear la llave de firma
Generé `wallet-unsaac.jks`, que identifica que la app es mía.

![Llave](docs/capturas/03_keystore.png)

Git ignora la llave y `key.properties`, para no publicar las contraseñas.

![Archivos ignorados](docs/capturas/04_git.png)

Este es el certificado de mi llave.

![Certificado](docs/capturas/06_firma.png)

Guardé una copia en otra carpeta de la PC.

![Copia de la llave](docs/capturas/12_respaldo.png)

### 4. Compilar el AAB
Generé el paquete que recibe Google Play.

![AAB](docs/capturas/05_aab.png)

### 5. Comprobar la firma
Al principio el AAB salió con la clave de pruebas porque faltaba `key.properties`. Lo creé y volví a compilar. Ahora aparece mi nombre y la huella coincide con la de mi llave.

![Firma del AAB](docs/capturas/13_firma_aab2.png)

### 6. Probar con bundletool
Convertí el AAB en un APK universal y lo instalé en el celular.

![bundletool](docs/capturas/07_bundletool.png)

### 7. Verificar la app
Movimientos, clima y tipo de cambio:

<img src="docs/capturas/08_app.jpg" width="250" alt="Movimientos y clima">

Firebase conectado:

<img src="docs/capturas/captura_clima.jpg" width="250" alt="Firebase conectado">

Saldo, ingresos y egresos:

<img src="docs/capturas/captura_panel.jpg" width="250" alt="Saldo">

Gastos por categoría:

<img src="docs/capturas/resumenFinanciero.jpg" width="250" alt="Resumen financiero">

### 8. Preparar la ficha
Reuní el ícono, el gráfico, las capturas, las descripciones y el correo de contacto. Falta que el ícono sea igual al de la app instalada.

![Ficha](docs/capturas/09_ficha.png)

**Seguridad de datos:** el correo se usa para iniciar sesión y los movimientos para el funcionamiento. No se comparten. La app no lee el GPS.

## Retos

### 1. Publicación controlada
No se ejecutó, porque no se publicó en Play.

### 2. Integración continua
GitHub Actions analizó el proyecto, ejecutó las pruebas y compiló un APK. Falta que genere el AAB y guarde los símbolos.

![GitHub Actions](docs/capturas/10_ci.png)

### 3. Flavors
Instalé la versión Dev y la final en el mismo celular. Falta evidenciar que sus datos no se mezclan.

<img src="docs/capturas/11_flavors.jpg" width="250" alt="Versiones Dev y final">

## Checklist
- ✅ Versión 10.0.0+10
- ✅ Llave creada e ignorada por Git
- ✅ AAB compilado
- ✅ Firma del AAB comprobada
- ✅ APK probado con bundletool
- ✅ Material de la ficha preparado
- ⚠️ Respaldo de la llave: solo en la misma PC
- ⚪ Ficha y clasificación en Play Console: no se cargaron
- ⚪ Pista interna: no aplica por indicación del docente
- ✅ Video

## Guía de publicación
1. Aumentar el número de versión.
2. Tener `key.properties` y el keystore.
3. Compilar el AAB y revisar su firma.
4. Crear la app en Play Console y llenar ficha, seguridad y clasificación.
5. Subir a prueba interna, agregar testers e instalar.

| Error | Solución |
|---|---|
| Sale `CN=Android Debug` | Crear o revisar `android/key.properties` |
| Keystore file not found | Revisar la ruta `storeFile` |
| versionCode ya usado | Aumentar el número |

## Manual de usuario
- Inicia sesión con tu correo y contraseña.
- Registra con “Ingreso”, “Egreso” o “+”; el lápiz edita y el tacho elimina.
- Actualiza el clima con el botón circular.
- Revisa las gráficas y filtros en el Panel.

## Manual técnico
- **Tecnologías:** Flutter, BLoC, go_router, Firebase Auth, Cloud Firestore y Open-Meteo.
- **Arquitectura:** `lib/core` y `lib/features`, con capas `data`, `domain` y `presentation`.
- **Pruebas:** `flutter test` e `integration_test/app_test.dart`.
- **Símbolos:** conservar `build/symbols` para leer los errores.

## Póster
- **Problema:** es difícil saber en qué se va el dinero.
- **Usuario:** estudiantes universitarios.
- **Solución:** registrar movimientos y ver saldo, gráficas y clima.
- **Repositorio (QR):** https://github.com/Ronal200/Sesion10---publicacion-en-Google-Play-y-Cierre

## Video
video se subira a la plataforma classroom o tambien se subira a github mas adelante.

## Uso de IA
Usé Claude para generar comandos de obtencion de pruebas para el informe, revisar errores y su solucion.
