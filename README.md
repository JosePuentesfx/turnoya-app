# TurnoYa - Aplicación Móvil para Reserva y Gestión de Citas

Proyecto Final Integrador — **Universidad Tecnológica del Norte de Aguascalientes (UTNA)**  
Carrera: **Ingeniería en Desarrollo y Gestión de Software (IDGS)**  
Asignaturas:
- **Desarrollo Móvil Integral** — Docente: Argel Rhandú Rodríguez Hernández
- **Gestión del Proceso de Desarrollo de Software** — Docente: Kenia Isabel Zamarripa Silva

## Equipo de Desarrollo
- Naidelin Johana Carranza Aguilar
- Areli Jazmin Fernandez Lozano
- Luis Antonio Guillen Ovalle
- Isaac Emanuel Servin Rojas
- Jose Puentes Flores

## Arquitectura y Patrones
- **Framework:** Flutter 3.27.4 / Dart 3.6.2 (Material Design 3)
- **Arquitectura:** Clean Architecture + MVVM (`presentation`, `domain`, `data`, `core`)
- **Patrones:** Repository, Observer (`ChangeNotifier` + `ListenableBuilder`), Singleton (`ServiceLocator` y `SessionManager`).

## Historias de Usuario Implementadas (100% Funcionales)
- **HU01:** Registro de cuenta como Cliente o Negocio con validaciones en tiempo real.
- **HU02:** Inicio de sesión, mensajes de error genéricos, recuperación de contraseña y cierre de sesión seguro.
- **HU03:** Catálogo de negocios y filtrado dinámico por nombre o categoría, más vista de detalle y servicios.
- **HU04:** Cálculo de disponibilidad por intervalos de 30 min excluyendo días inhábiles, descansos, citas activas y horas pasadas.
- **HU05:** Agendamiento de citas con resumen previo, prevención de empalmes y consulta en *Mis citas*.
- **HU08:** Agenda del Negocio (vista diaria y semanal) con confirmación y rechazo de citas pendientes.

## Credenciales de Prueba (Pre-cargadas en la App)
- **Perfil Cliente:** `cliente@turnoya.com` / `Turno2026`
- **Perfil Negocio:** `negocio@turnoya.com` / `Turno2026`

## Comandos de Ejecución, Pruebas y Generación de APK
```bash
# 1. Descargar dependencias
flutter pub get

# 2. Ejecutar análisis estático
flutter analyze

# 3. Ejecutar suite de pruebas unitarias (18 pruebas)
flutter test

# 4. Ejecutar en emulador o dispositivo conectado
flutter run

# 5. Generar APK instalable en modo Release
flutter build apk --release
```
El instalable se genera en: `build/app/outputs/flutter-apk/app-release.apk`
