# Constructor de vigas

App web de una sola página para armar el plano de vigas de un rack arrastrando las piezas, y exportarlo como imagen a Excel.

## Cómo usar

Abre la página en Chrome o Edge (GitHub Pages) o `index.html` con doble clic. El editor funciona sin internet; los racks guardados en la nube necesitan conexión e iniciar sesión (ver al final).

- **Barra lateral izquierda**: *Modelos de ejemplo*, *Vigas* y *Aditamentos*, uno debajo del otro; cada pieza muestra solo su icono y su nombre (la medida aparece al pasar el mouse).
- **Agregar**: arrastra una pieza al rack, o tócala para ponerla en el primer espacio libre. Secciones: **Vigas** (Viga 7 cm, Viga 10 cm y Viga 15 cm; la de arriba se vuelve de término y la de abajo de inicio solas) y **Aditamentos** (panel, canasto con ruedas, carrito, frente, fondo y fondo perforado (los dos en paneles de 120 x 30 cm), charola (lisa o con rejilla; sus brazos ocupan 3 ranuras y no se enciman), gancheras de precios y barra adelantada).
- **Nombre automático de las vigas**: la viga más alta es de término y la más baja de inicio; las de en medio son intermedias. Cualquier viga, también la de inicio y la de término, puede ser de **7, 10 o 15 cm** (se elige en *Tipo*; el tamaño se conserva aunque la viga cambie de lugar). Si arrastras una viga hasta arriba se vuelve de término, y hasta abajo, de inicio. Las traseras se nombran aparte, entre ellas.
- **Vigas traseras**: selecciona una viga y marca *Convertir en viga trasera*. Se dibuja al 50% de opacidad y su número se resalta en rojo en la numeración de la derecha (las delanteras se resaltan en amarillo a la izquierda). El texto de la viga trasera no se aclara, para que se lea bien. Una **viga de 7 cm trasera** se llama **"Viga 7cm para forrado"**, se dibuja siempre en gris y conserva sus 7 cm (no se vuelve de inicio ni de término).
- **Selección**: muestra las opciones de la pieza; para moverla se arrastra en el rack o se usan las flechas del teclado. Los fondos se pintan solo en blanco, gris claro, gris oscuro o negro; el frente conserva todos los colores.
- **Bloquear / desbloquear**: la pieza seleccionada tiene un candado (junto a duplicar, en el rack y en *Selección*). Una pieza bloqueada lleva un candadito, se puede seleccionar pero no se mueve, no se estira ni se elimina (ni con el mouse ni con el teclado) hasta desbloquearla.
- **Duplicar / eliminar**: la pieza seleccionada muestra dos iconos pequeños (duplicar y eliminar) junto a ella y en el panel *Selección*.
- **Tarima**: al seleccionar una viga, en *Sobre la viga* elige Nada o Tarima (apoyada directo sobre la viga). Las vigas traseras no llevan tarima: al convertir una viga en trasera se le quita.
- **Medidas de los aditamentos**: cada botón de *Aditamentos* muestra cuánto mide la pieza (ancho × alto en cm). El ancho sale del largo del rack (el hueco entre parantes es el largo menos 2 cm: 120 cm en 1.22 m) y el alto de las perforaciones que ocupa (7.62 cm cada una). Al seleccionar una pieza, *Selección* muestra su medida actual. La imagen exportada no lleva medidas. Solo las vigas resaltan su número de anclaje.
- **Agarre de las vigas**: cada viga usa un conector de 3 agujeros. La de **inicio** va en el agujero de abajo (hoyito, hoyito, viga), la de **término** en el de arriba (viga, hoyito, hoyito) y las **intermedias** en el del medio (hoyito, viga, hoyito). Su número (el resaltado) es la primera gota, la de arriba. Dos vigas no pueden compartir agujeros.
- **Mover**: arrastra una pieza desde cualquier parte. Las asas para estirar aparecen solo en la pieza seleccionada, y la pieza seleccionada se puede arrastrar aunque esté detrás de otra. En *Piezas en el rack* puedes seleccionar cualquier pieza de la lista.
- **Medida del rack**: en *Datos del rack* se captura **Fondo / Alto / Largo** en cm (profundidad x altura x ancho), por ejemplo 61 / 365 / 122. El largo se elige con dos botones: **1.22 m** o **2.50 m** en el rack; las **góndolas solo son de 1.22 m** (el botón de 2.50 m se desactiva y una góndola guardada con 2.50 se abre en 1.22). En 2.50 m el dibujo es más ancho, el hueco se divide en dos columnas y los fondos de 120 cm llevan 2 paneles. Los racks guardados con el formato anterior se convierten solos. El **alto se calcula con las perforaciones**: cada gota mide 7.62 cm (3 pulgadas), así que 48 gotas = 365 cm (se redondea hacia abajo). Si cambias *Perforaciones* se actualiza el alto, y si escribes un alto se ajusta al número de gotas más cercano. En la góndola cada hoyito mide 2.5 cm y el zócalo suma 10 cm (68 hoyitos = 180 cm).
- **Modelos de ejemplo**: "Rack Default" (parantes de gotas, viga de inicio en la 3 y término en la 48) y "Góndola" (base de 56 / 180 / 122 cm, sin vigas ni aditamentos; cada número es un hoyito de la cremallera, cada 2.5 cm: 5 fondos de 12 hoyitos + 2 chicos de 4 = 68 hoyitos = 170 cm, más 10 cm de zócalo = 180 cm): parantes delgados gris claro con dos filas de hoyitos rectangulares oscuros (igual que los Pilares de góndola, dos por ranura), ganchito arriba, sin travesaño, y zócalo de lado a lado con patas niveladoras. Los fondos de la góndola son de 120 x 30 cm y ocupan 12 hoyitos. Primero se ponen todos los que quepan; solo si falta espacio se agregan abajo, pegados al zócalo, fondos chicos de 4 hoyitos (68 hoyitos = 5 de 12 + 2 de 4; 72 hoyitos = 6 de 12, sin chicos). Cada fondo se ancla en sus hoyitos 1, 3, 5, 7, 9 y 11 (uno sí y uno no). En el dibujo, los fondos de la góndola cuelgan sobre los parantes, de la mitad de uno a la mitad del otro, y tapan las hileras de adentro y el soporte central. Lo mismo la charola, las gancheras de precios y la barra adelantada (en 2.50 m, cada columna va de la mitad del parante a la mitad del soporte central). En la góndola no hay opción de *Pilares de góndola* porque los pilares son los propios parantes; en el rack, los pilares se dibujan igual que el parante de la góndola. Las charolas se sostienen con una ménsula diagonal en cada extremo y los demás aditamentos cuelgan de las ranuras. El rack lleva dos filas de gotas por parante; la góndola, dos filas de ranuras. Cargar un modelo no cambia pasillo, lado, metro ni bays.
- **Color del rack** (gris, amarillo o negro): cambia todo el esqueleto, también el de la góndola (parantes, soporte central, zócalo y patas).
- **Racks repetidos en varios metros**: en *Racks guardados* llena *Metro* y *Hasta metro* (por ejemplo, Pasillo 57, Lado 2, Metro 1 hasta 4) y se guarda un solo rack que vale para esos metros. La tabla dice "Metro 1 al 4", la búsqueda lo encuentra con cualquiera de esos metros ("57 2 3") y en la cuadrícula de metros aparecen marcados todos. Si ya había racks guardados en alguno de esos metros, se reemplazan (el aviso lo dice antes de guardar). Deja *Hasta metro* vacío para un solo metro.
- **Requerimientos guardados**: lo que se guarda por pasillo, lado y metro es el **requerimiento** (el rack con su ficha). En *Buscar requerimientos*, cada uno tiene **Abrir**, **PDF** (baja el PDF del requerimiento guardado sin abrirlo, con su fecha de guardado) y **Borrar**.
- **Ficha de requerimientos (PDF)**: el icono de hoja en la cabecera abre la ficha, con el formulario a la izquierda y una vista previa grande a la derecha. Lleva los datos del proyecto (nombre, gerencia, productos del metro, JL), el **equipamiento** (Rack, Rack reforzado, Rack sillas, Rack "C", Rack gond., Hi Cube o Góndola, con la medida Fondo / Alto / Largo), los **accesorios** que salen solos del rack (vigas por tipo con su largo: cada viga dibujada cuenta 1 y si lleva tarima cuenta 2 (la tarima se apoya en dos vigas); las vigas traseras van en su propio renglón ("Viga Intermedia 7 trasera"); todo se multiplica por bays; charolas, gancheras, fondos, frentes...) más los que agregues a mano, **exhibición** (Mb especial, Casetón, forros, cielo, pisos; Forro fondo y Casetón se sugieren según el rack), **iluminación / eléctrico**, **comunicación** y una **foto**. *Descargar PDF* baja una hoja carta con el logo de Sodimac; el rack de la ficha marca dónde van las vigas (amarillo a la izquierda las del frente, rojo a la derecha las traseras). La ficha se guarda junto con el rack.
- **Buscar requerimientos**: el buscador del centro de la cabecera (o Ctrl+K) abre al centro, con el fondo oscurecido, la búsqueda con resultados, pasillos, metros, la tarjeta para abrir o borrar y los respaldos. Se cierra con Esc, con ✕, tocando afuera o al abrir un rack.
- **Imagen** (columna derecha): el botón rojo **Ver Requerimiento** (con un ojo) abre la ficha; ahí están **Copiar imagen**, **Guardar requerimiento** y **Descargar PDF**.
- **Dibujo**: el rack se dibuja a escala (la misma escala a lo alto y a lo ancho); el rack de 2.50 m se achica parejo para caber y si las perforaciones quedan muy juntas se numeran de 2 en 2 o de 4 en 4 (las de las vigas siempre se marcan). La góndola llena todo el alto del lienzo, con sus 68 hoyitos numerados uno por uno.
- **Encabezado**: el logo, el **buscador** al centro (en celular, en su propio renglón), la sesión (nombre y **Salir**) y un botón redondo de sol / luna para cambiar entre modo noche y modo luz. La imagen para Excel siempre sale con fondo blanco.
- **Deshacer, Rehacer y Reiniciar**: botones pequeños abajo a la derecha del rack (también Ctrl+Z / Ctrl+Y).
- **Logo**: el encabezado muestra `logo.svg`; reemplaza ese archivo para cambiarlo.
- **Mover**: arrastra la viga. Se ajusta a las perforaciones (los números azules de 1 a 48). El número amarillo indica la perforación donde está la viga.
- **Panel, charola, carrito, casetón**: arrástralos para moverlos; arrastra su borde superior o inferior para cambiar el alto. En "Selección" se cambian barras de ganchos, canastos por nivel, separador, cantidad de carritos, número de paneles y color del casetón.
- **Eliminar**: arrastra la pieza fuera del rack, o selecciónala y pulsa `Supr`.
- `↑` / `↓` mueven la pieza seleccionada 1 perforación (`Shift` = 5). `Ctrl+Z` deshace.
- El dibujo se guarda solo en el navegador.

## Racks guardados

- En *Racks guardados* escribe o ajusta con − / + **pasillo, metro y bays**, elige el **lado** (1, 2 o Cabecera) y pulsa **Guardar rack**. Si ya existe uno con esos datos, se reemplaza.
- En *Buscar racks* escribe "18 1 4" (pasillo, lado, metro) para ver miniaturas, o navega: elige el pasillo, el lado y toca el metro en el mapa. La tarjeta muestra la miniatura con **Abrir** y **Borrar**.
- Se guardan en el navegador. Usa **Descargar respaldo** para tener una copia o pasarlos a otra computadora, y **Cargar respaldo** para recuperarlos.

## Imagen

- **Descargar PNG** o **Copiar imagen** (para pegarla con Ctrl+V). La imagen lleva solo el rack: la tabla Pasillo / Lado / Metro / Bays se ve siempre en pantalla pero no se copia ni se descarga.

## Racks guardados en la nube (Supabase)

> El inicio de sesión y la nube se pueden apagar cambiando `const LOGIN_ON = true;` a `false` en `index.html` (la app abre directo y guarda en el navegador).

Los racks guardados se guardan en una base de datos en la nube (Supabase), no en el navegador. Así se ven iguales desde cualquier computadora o celular, y todos los que inician sesión trabajan sobre los mismos racks.

Mientras la nube no esté configurada, la app sigue guardando en el navegador como antes.

### Configurarla (una sola vez)

1. Crea una cuenta gratis en https://supabase.com y un proyecto nuevo (elige una contraseña de base de datos y la región más cercana).
2. En el proyecto, abre **SQL Editor → New query**, pega el contenido de [`supabase.sql`](supabase.sql) y presiona **Run**. Eso crea la tabla `racks` y las reglas para que solo quien inicia sesión pueda leer, guardar y borrar.
3. En **Authentication → Sign In / Providers**, apaga **Allow new users to sign up**. Así nadie puede crearse una cuenta solo.
4. En **Authentication → Users → Add user → Create new user**, crea un usuario (correo y contraseña) por cada persona que va a usar la app. Marca **Auto Confirm User**.
5. En **Project Settings → API** copia la **Project URL** y la clave **anon public**, y ponlas en `index.html`, en el bloque `const CLOUD = { url: '', key: '' }`. La clave *anon* es pública por diseño: lo que protege los datos son las reglas del paso 2 y el inicio de sesión. **Nunca** pongas ahí la clave `service_role`.

### Usarla

- Al abrir la app aparece primero la pantalla **Inicia sesión**: cada persona entra con su correo (el `@sodimac.com.mx` ya está puesto, solo se escribe `nombre.apellido`; si se escribe un correo completo con otro dominio, se respeta) y contraseña. Debajo del botón *Entrar* está el switch de *Modo noche* (o con **Entrar con Microsoft**, si está activado). La app no se abre sin sesión.
- Ya dentro, el nombre de la persona y el botón **Salir** están en la cabecera (al pasar el mouse sobre el nombre se ve su correo), arriba a la derecha. El punto verde indica que la nube está conectada (amarillo: sincronizando; rojo: sin conexión). La sesión se queda abierta en ese navegador hasta que toque **Salir**.
- **Guardar rack**, **Buscar racks**, **Borrar** y **Cargar respaldo** trabajan directo en la nube. **Actualizar** vuelve a traer los racks (también se actualiza solo al volver a la pestaña).
- Si en ese navegador había racks guardados de antes, aparece **Subir N rack(s) guardados en este navegador** para pasarlos a la nube una sola vez.
- **Descargar respaldo** sigue funcionando: baja un archivo con todos los racks de la nube.
- La nube funciona en GitHub Pages. El enlace de Claude no se conecta a la nube y guarda en el navegador.

### Entrar con Microsoft (cuentas de la empresa)

El botón **Entrar con Microsoft** aparece solo cuando se activa en Supabase. Lo configura alguien con permisos de administrador en Microsoft Entra ID (Azure AD) de la empresa:

1. En https://entra.microsoft.com → **App registrations → New registration**: nombre "Constructor de vigas", tipo de cuenta **Solo este directorio organizativo (un solo inquilino)**, y en **Redirect URI** (Web): `https://tkoqlvuivmrogwbzvilf.supabase.co/auth/v1/callback`.
2. En la app creada, **Certificates & secrets → New client secret**: copia el **Value**. Copia también el **Application (client) ID** y el **Directory (tenant) ID**.
3. En Supabase → **Authentication → Sign In / Providers → Azure**: actívalo y pega el Client ID, el secreto y en **Azure Tenant URL** `https://login.microsoftonline.com/<Directory (tenant) ID>`.
4. En Supabase → **Authentication → URL Configuration**: en **Site URL** y en **Redirect URLs** pon `https://alonsoou.github.io/Sodimac-Vigas/`.
5. Como el registro libre está apagado, crea en **Authentication → Users** a cada persona con **el mismo correo de su cuenta Microsoft**: al entrar con Microsoft, Supabase la une a ese usuario. Así solo entran las personas que tú das de alta.

### Nombre que se muestra en la cabecera

- Con **Entrar con Microsoft**, el nombre llega solo desde la cuenta de la empresa.
- Con correo y contraseña, ponle nombre a cada usuario en Supabase → **SQL Editor** (cambia el nombre y el correo):

  ```sql
  update auth.users
  set raw_user_meta_data = coalesce(raw_user_meta_data, '{}'::jsonb) || '{"full_name": "Nombre Apellido"}'
  where email = 'correo@empresa.com';
  ```

- Si un usuario no tiene nombre, la app lo arma con su correo: `maria.lopez@...` se muestra como "Maria Lopez".

## Celular y tableta

- **Vertical**: todo va en una columna (piezas, rack, Selección, Datos y Requerimientos guardados).
- **Horizontal** (pantallas bajas): piezas a la izquierda, el rack alto al centro (se recorre con scroll) y Selección / Datos / Requerimientos a la derecha; en celulares chicos la columna derecha baja debajo del rack. El inicio de sesión, la búsqueda y la ficha se acomodan para caber sin salirse de la pantalla.
