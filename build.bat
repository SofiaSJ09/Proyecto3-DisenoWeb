@echo off
setlocal
cd /d "%~dp0"

echo ============================================
echo  GS Store - Generador de sitio estatico
echo ============================================
echo.
echo NOTA: InjaX no soporta rutas con caracteres especiales (ej. la n con tilde).
echo Este script copia el proyecto a una ruta temporal, genera el sitio y copia el resultado.
echo.

set TEMP_BUILD=C:\Users\sjime\Proyecto3-GSStore-build
set INJAX=%TEMP_BUILD%\tools\injax-windows-x64\injax-windows-x64\injax.exe

echo [1/3] Copiando proyecto a ruta temporal...
if exist "%TEMP_BUILD%" rmdir /s /q "%TEMP_BUILD%"
xcopy /E /I /Q "%~dp0" "%TEMP_BUILD%" >nul

echo [2/3] Generando paginas HTML con InjaX...
cd /d "%TEMP_BUILD%"

if not exist output mkdir output
if not exist output\catalogo mkdir output\catalogo
if not exist output\css mkdir output\css

"%INJAX%" data\main.json templates\index-html.inja output\index.html
"%INJAX%" data\search.json templates\search-html.inja output\search.html
"%INJAX%" data\carrito.json templates\carrito-html.inja output\carrito.html
"%INJAX%" data\facturacion.json templates\facturacion-html.inja output\facturacion.html
"%INJAX%" data\catalogo templates\catalogo output\catalogo
copy /Y css\styles.css output\css\styles.css >nul

echo [3/3] Copiando resultado a output\...
cd /d "%~dp0"
if not exist output mkdir output
xcopy /E /I /Y "%TEMP_BUILD%\output\*" "output\" >nul

echo.
echo Sitio generado correctamente en la carpeta output\
echo.
echo Paginas generadas:
echo   - output\index.html          (Pagina de inicio / indice)
echo   - output\search.html         (Pagina de busqueda)
echo   - output\catalogo\index.html (Catalogo con menu lateral)
echo   - output\catalogo\*.html     (Paginas de producto / contenido)
echo   - output\carrito.html        (Comercio electronico - carrito)
echo   - output\facturacion.html    (Comercio electronico - facturacion)
echo.
pause
