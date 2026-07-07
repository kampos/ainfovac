# AinfoVac

AinfoVac es una aplicacion de escritorio desarrollada con Gambas 3 para la gestion agroganadera.

El proyecto incluye el codigo fuente de la aplicacion, recursos graficos, traducciones y bases SQLite de referencia necesarias para iniciar la aplicacion o generar paquetes. Tambien conserva los archivos usados para construir el paquete Snap.

## Codigo fuente

El codigo principal esta en:

- `.project`: definicion del proyecto Gambas.
- `.src/`: clases, modulos y formularios.
- `.hidden/bases/`: bases SQLite de referencia y datos base.
- `.hidden/Android`: plantilla SQLite sin datos de usuario.
- `.lang/`: traducciones fuente en formato `.po`.
- `icons/`, `logos/`, `informes/`, `documentacion/`, `fondos/`, `softainfogra/`: recursos de la aplicacion.

No se publican ficheros locales de conexion, configuracion de IDE, artefactos compilados ni ficheros generados por Gambas.

## Requisitos

Para compilar desde codigo fuente en Ubuntu/Debian:

```bash
sudo apt install gambas3 sqlite3 curl wkhtmltopdf
```

El proyecto usa componentes de Gambas 3 como `gb.qt6`, `gb.form`, `gb.db`, `gb.db.sqlite3`, `gb.net.curl`, `gb.desktop`, `gb.xml` y otros declarados en `.project`.

## Compilar

Desde la raiz del repositorio:

```bash
gbc3 -a -t .
gba3 -o ainfovac.gambas
```

Para ejecutar el resultado:

```bash
gbr3 ainfovac.gambas
```

Tambien puede abrirse el directorio del proyecto directamente con el IDE de Gambas 3.

## Snap

Este repositorio mantiene los archivos de empaquetado Snap:

- `snapcraft.yaml`
- `build-snap.sh`
- `ainfovac-launch`
- `ainfovac.desktop`
- `gambas-snap-compat.c`

Para construir el paquete Snap, use el flujo definido por esos archivos desde la raiz del repositorio.

## Privacidad del repositorio

Antes de publicar el codigo fuente se retiraron o excluyeron:

- Ficheros `.connection/` con rutas locales.
- Configuracion local del IDE (`.settings`).
- Artefactos generados (`.gambas/`, `.desc/`, `.pot`, `.mo`, `.calls`).
- Ejecutable compilado `ainfovac.gambas`.
- Datos reales de `.hidden/Android`, conservando solo el esquema.

## Licencia

El proyecto declara licencia GPL en los metadatos de Gambas. Consulte `.project` y los avisos incluidos en la aplicacion.

