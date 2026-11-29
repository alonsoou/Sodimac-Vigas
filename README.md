# Constructor de vigas

App web de una sola página para armar el plano de vigas de un rack arrastrando las piezas, y exportarlo como imagen a Excel.

## Cómo usar

Abre `index.html` en Chrome o Edge (doble clic). No necesita instalación ni internet.

- **Agregar**: arrastra una pieza al rack, o tócala para ponerla en el primer espacio libre. Secciones: **Vigas** (Inicio 10, Viga 7, Viga 10, Término 10), **Vigas traseras** (término 10, dibujada al 70% de opacidad) y **Aditamentos** (panel con gancheras, charola —con rejilla, lisa o con divisores—, canastilla colgante, canasto con ruedas, carrito con ruedas, viga + tarima, frente —siempre dentro del rack y detrás de los aditamentos— fondo perforado de 120 x 30 cm, y fondo: paneles de 30 cm apilados entre pilares de góndola, de color a elegir, detrás de todo; bandeja metálica 2 posiciones, gancheras de precios y barra adelantada, que van en la columna izquierda, derecha o en ambas).
- **Duplicar / eliminar**: la pieza seleccionada muestra dos iconos pequeños (duplicar y eliminar) junto a ella y en el panel *Selección*.
- **Mover**: arrastra una pieza desde cualquier parte. Las asas para estirar aparecen solo en la pieza seleccionada, y la pieza seleccionada se puede arrastrar aunque esté detrás de otra. En *Piezas en el rack* puedes seleccionar cualquier pieza de la lista.
- **Ancho del rack**: 1.22 m (lo más común con fondo: una columna) o 2.50 m (dos columnas de 120 cm). Se elige en *Datos del rack*.
- **Modelos de ejemplo**: "Rack Default" (parantes de gotas, viga de inicio y término) y "Góndola" (mueble de 180 cm con parantes delgados de ranuras rectangulares, zócalo y travesaño, sin vigas ni aditamentos). Cargar un modelo no cambia pasillo, lado, metro ni bays.
- **Tipo de parante**: Rack (gotas) o Góndola (ranuras rectangulares), en *Datos del rack*.
- **Modo noche / modo luz**: botón en el encabezado. La imagen para Excel siempre sale con fondo blanco.
- **Logo**: el encabezado muestra `logo.svg`; reemplaza ese archivo para cambiarlo.
- **Mover**: arrastra la viga. Se ajusta a las perforaciones (los números azules de 1 a 48). El número amarillo indica la perforación donde está la viga.
- **Panel, charola, carrito, casetón**: arrástralos para moverlos; arrastra su borde superior o inferior para cambiar el alto. En "Selección" se cambian barras de ganchos, canastos por nivel, separador, cantidad de carritos, número de paneles y color del casetón.
- **Eliminar**: arrastra la pieza fuera del rack, o selecciónala y pulsa `Supr`.
- `↑` / `↓` mueven la pieza seleccionada 1 perforación (`Shift` = 5). `Ctrl+Z` deshace.
- El dibujo se guarda solo en el navegador.

## Racks guardados

- En *Racks guardados* escribe **pasillo, lado, metro y bays** y pulsa **Guardar rack**. Si ya existe uno con esos datos, se reemplaza.
- En *Buscar racks* filtra por pasillo, lado y/o metro. La lista agrupa los racks por pasillo; toca uno para abrirlo, o el bote para borrarlo (pide un segundo toque).
- Se guardan en el navegador. Usa **Descargar respaldo** para tener una copia o pasarlos a otra computadora, y **Cargar respaldo** para recuperarlos.

## Imagen

- **Descargar PNG** o **Copiar imagen** (para pegarla con Ctrl+V). Opcionalmente incluye la tabla Pasillo / Lado / Metro / Bays.
