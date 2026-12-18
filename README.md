# Sitio web editable desde Excel

Este proyecto transforma el currículum HTML recibido en un sitio web que obtiene su contenido del archivo `data/contenido_web.xlsx`.

## Cómo funciona

1. Abre `data/contenido_web.xlsx` con Excel.
2. Edita los valores de las hojas que correspondan. Las hojas principales son `Perfil`, `Idiomas`, `Programacion`, `Educacion`, `Experiencia`, `OtrasExperiencias`, `Cursos`, `Logros` y `Configuracion`.
3. Guarda el Excel con el mismo nombre y en la misma carpeta.
4. Abre o recarga `http://127.0.0.1:5000/` en el navegador. La aplicación vuelve a leer el Excel en cada petición, por lo que los cambios guardados se ven al recargar la página.

No cambies los nombres de las hojas ni los encabezados de las tablas. En las hojas que contienen una columna `Mostrar`, escribe `Sí` o `No` para mostrar u ocultar cada fila. La columna `Orden` controla el orden en que aparecen los registros.

## Instalación en Windows

Necesitas tener Python instalado.

1. Descomprime el archivo ZIP en una carpeta.
2. Abre esa carpeta en el Explorador de archivos.
3. Haz doble clic en `iniciar_windows.bat`.
4. Cuando aparezca el mensaje de ejecución, abre `http://127.0.0.1:5000/`.

La primera ejecución instala Flask y openpyxl. Si Windows no reconoce el comando `python`, instala Python desde https://www.python.org/downloads/ y marca la opción para añadir Python al PATH.

## Inicio manual

Desde una terminal abierta en la carpeta del proyecto, ejecuta:

```bash
python -m pip install -r requirements.txt
python app.py
```

Luego visita `http://127.0.0.1:5000/`. Para cerrar el servidor, vuelve a la terminal y pulsa `Ctrl+C`.

## Guardar la página como PDF (sin acordeones)

En la página web, pulsa el botón **Guardar página en PDF**. Se abrirá el cuadro de impresión del navegador. En el campo de destino selecciona **Guardar como PDF** y pulsa **Guardar**. La versión para impresión excluye la sección completa de información adicional (acordeones), además de los botones de descarga. El PDF conserva la información principal que se muestra en la página.

## Archivos PDF

Los documentos PDF no venían incluidos con el HTML recibido. Para que funcionen los botones de descarga, copia los PDF originales a `static/docs/`. Los nombres de archivo deben coincidir con los indicados en las hojas `Configuracion` y `Cursos`. Si se cambia el nombre de un PDF, actualiza también la celda correspondiente en Excel.

## Estructura

- `app.py`: servidor local que lee el Excel y entrega la página.
- `data/contenido_web.xlsx`: contenido editable.
- `templates/index.html`: estructura de la página.
- `static/curriculum.css`: estilos adaptables a móvil y escritorio.
- `static/docs/`: carpeta para los PDF de descarga.
- `requirements.txt`: dependencias de Python.

## Nota de publicación

Este proyecto está configurado para ejecutarse localmente en tu computador. Para publicarlo en internet se requiere un servicio de alojamiento compatible con Python/Flask y configurar un servidor de producción. No publiques datos personales si no deseas que sean accesibles públicamente.

## CV profesional de dos columnas con código QR

El botón **Descargar CV profesional** genera un PDF A4 independiente del diseño web. La columna izquierda reúne contacto, idiomas, programación y cursos; la columna derecha presenta el perfil, educación, experiencia y proyectos. Se conserva la imagen QR del currículum de referencia en `static/qr_linkedin.png`. Si deseas cambiar el QR, reemplaza ese archivo por otra imagen QR manteniendo el mismo nombre.
