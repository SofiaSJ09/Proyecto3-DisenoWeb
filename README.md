# Proyecto 3 - GS Store (Generador de Sitios Estáticos con InjaX)

Sitio web estático de la tienda virtual **GS Store**, generado con [InjaX](https://github.com/arce/InjaX) a partir de archivos JSON y plantillas INJA, manteniendo el diseño del Proyecto 2.

## Estructura del proyecto

```
Proyecto3/
├── data/                    # Datos JSON de la tienda
│   ├── main.json            # Página de inicio
│   ├── search.json          # Página de búsqueda
│   ├── carrito.json         # Carrito de compras
│   ├── facturacion.json     # Facturación / checkout
│   └── catalogo/            # Productos individuales
│       ├── iphone-15.json
│       ├── samsung-s24.json
│       └── ...
├── templates/               # Plantillas INJA
│   ├── index-html.inja
│   ├── search-html.inja
│   ├── carrito-html.inja
│   ├── facturacion-html.inja
│   └── catalogo/
│       ├── index-html.inja
│       └── producto-html.inja
├── output/                  # HTML generado (publicar este folder)
├── css/styles.css
├── tools/                   # InjaX para Windows
└── build.bat                # Script para generar el sitio
```

## Cómo generar el sitio

1. Haz doble clic en **`build.bat`**
2. El script genera todas las páginas en la carpeta **`output/`**
3. Abre `output/index.html` en el navegador para verificar

> **Importante:** InjaX no funciona en rutas con caracteres especiales (como la **ñ** en "Diseño"). Por eso `build.bat` copia el proyecto a una ruta temporal sin esos caracteres, genera el sitio y devuelve el resultado a `output/`.

## Tipos de página (requisitos del proyecto)

| Tipo | Archivo generado | Características |
|------|------------------|-----------------|
| Índice / navegación | `index.html` | Hero, productos destacados, nav global, footer |
| Búsqueda | `search.html` | Formulario de búsqueda, migas de pan, resultados |
| Contenido | `catalogo/index.html`, `catalogo/*.html` | Catálogo con sidebar/filtros, detalle de producto |
| E-commerce | `carrito.html`, `facturacion.html` | Carrito, resumen, formulario de pago |

## Publicar en hosting (Netlify)

1. Sube la carpeta **`output/`** a un repositorio de GitHub
2. En [Netlify](https://netlify.com), conecta el repositorio
3. Configura:
   - **Publish directory:** `output` (o la raíz si subes solo el contenido de output)
4. Copia la URL generada (ej. `https://gsstore-proyecto3.netlify.app`)

## Entrega al Aula Virtual

Debes subir:

1. **PDF** con descripción del proyecto y capturas de pantalla de cada tipo de página
2. **Archivos del proyecto:** carpeta completa con JSON, INJA y HTML
3. **Enlace al sitio publicado** en el PDF y en el Aula Virtual

### Capturas sugeridas para el PDF

- Página de inicio (`index.html`)
- Página de búsqueda (`search.html`)
- Catálogo con menú lateral (`catalogo/index.html`)
- Detalle de producto (`catalogo/iphone-15.html`)
- Carrito (`carrito.html`)
- Facturación (`facturacion.html`)

## Comando manual de InjaX

Si prefieres ejecutar InjaX manualmente (desde una ruta sin caracteres especiales):

```bat
injax.exe data\main.json templates\index-html.inja output\index.html
injax.exe data\search.json templates\search-html.inja output\search.html
injax.exe data\carrito.json templates\carrito-html.inja output\carrito.html
injax.exe data\facturacion.json templates\facturacion-html.inja output\facturacion.html
injax.exe data\catalogo templates\catalogo output\catalogo
```

Modo directorio (catálogo):

```bat
injax data\catalogo templates\catalogo output\catalogo
```
