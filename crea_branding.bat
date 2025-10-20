@echo off
setlocal EnableExtensions EnableDelayedExpansion
chcp 65001 >nul
title Generador de estructura de Branding (ManiAt1k)

REM === Preguntar nombre del branding ===
echo.
echo ================================
echo   Generador de Branding Folder
echo ================================
echo.
set "BRAND_NAME="
set /p BRAND_NAME=Nombre del branding (carpeta raiz): 

if "%BRAND_NAME%"=="" (
  echo.
  echo [ERROR] Debes ingresar un nombre. Intenta de nuevo.
  goto :eof
)

set "ROOT=%cd%\%BRAND_NAME%"

if exist "%ROOT%" (
  echo.
  echo [AVISO] La carpeta "%ROOT%" ya existe.
  choice /m "¿Continuar usando esa carpeta y agregar lo que falte?"
  if errorlevel 2 (
    echo Operacion cancelada.
    goto :eof
  )
)

echo.
echo Creando estructura en:
echo   "%ROOT%"
echo.

REM === Estructura principal ===
mkdir "%ROOT%\01_Estrategia_de_marca" 2>nul
mkdir "%ROOT%\02_Manual_de_identidad" 2>nul

REM === 03_Logo ===
mkdir "%ROOT%\03_Logo\01_Isotipo" 2>nul
mkdir "%ROOT%\03_Logo\02_Logotipo_Principal" 2>nul
mkdir "%ROOT%\03_Logo\03_Logotipo_Secundario" 2>nul
mkdir "%ROOT%\03_Logo\04_Variantes\Positivo" 2>nul
mkdir "%ROOT%\03_Logo\04_Variantes\Negativo" 2>nul
mkdir "%ROOT%\03_Logo\04_Variantes\Monocromo_BN" 2>nul
mkdir "%ROOT%\03_Logo\05_Perfiles_de_color\RGB" 2>nul
mkdir "%ROOT%\03_Logo\05_Perfiles_de_color\CMYK" 2>nul
mkdir "%ROOT%\03_Logo\06_Export\SVG" 2>nul
mkdir "%ROOT%\03_Logo\06_Export\PNG" 2>nul
mkdir "%ROOT%\03_Logo\06_Export\JPG" 2>nul
mkdir "%ROOT%\03_Logo\99_Fuentes_y_editables" 2>nul

REM === 04_Elementos_graficos ===
mkdir "%ROOT%\04_Elementos_graficos\Iconos" 2>nul
mkdir "%ROOT%\04_Elementos_graficos\Patron_de_marca" 2>nul
mkdir "%ROOT%\04_Elementos_graficos\Ilustraciones" 2>nul
mkdir "%ROOT%\04_Elementos_graficos\Colores\RGB" 2>nul
mkdir "%ROOT%\04_Elementos_graficos\Colores\CMYK" 2>nul
mkdir "%ROOT%\04_Elementos_graficos\Export\SVG" 2>nul
mkdir "%ROOT%\04_Elementos_graficos\Export\PNG" 2>nul

REM === Resto de carpetas ===
mkdir "%ROOT%\05_BrandBoard" 2>nul
mkdir "%ROOT%\06_Editable" 2>nul
mkdir "%ROOT%\07_Guia_archivos_finales" 2>nul
mkdir "%ROOT%\08_Tipografias" 2>nul
mkdir "%ROOT%\09_Social_Media\Avatares" 2>nul
mkdir "%ROOT%\09_Social_Media\Banners" 2>nul
mkdir "%ROOT%\09_Social_Media\Plantillas" 2>nul

REM === Archivos guia utiles ===
REM LEEME en la raiz
> "%ROOT%\LEEME.txt" (
  echo Branding: %BRAND_NAME%
  echo Estructura base creada automaticamente.
  echo.
  echo 01_Estrategia_de_marca: brief, proposito, valores, tono de voz, publico, competencia.
  echo 02_Manual_de_identidad: usos del logo, reticula, paleta ^(HEX/RGB/CMYK^), tipografias, licencias.
  echo 03_Logo: isotipo, logotipos, variantes ^(positivo/negativo/BN^), perfiles de color, exports y editables.
  echo 04_Elementos_graficos: iconos, patrones, ilustraciones y paletas.
  echo 05_BrandBoard: resumen 1 pagina ^(PDF^).
  echo 06_Editable: fuentes maestras ^(SVG/XCF/AI si aplica^).
  echo 07_Guia_archivos_finales: checklist de entrega.
  echo 08_Tipografias: fuentes o enlaces a licencias/descargas.
  echo 09_Social_Media: avatares, banners y plantillas.
)

REM Checklist en 07_Guia_archivos_finales
> "%ROOT%\07_Guia_archivos_finales\CHECKLIST.txt" (
  echo [ ] Brief completado ^(01_Estrategia_de_marca^)
  echo [ ] Manual de identidad ^(PDF^) ^(02_Manual_de_identidad^)
  echo [ ] Isotipo y logotipos finalizados ^(03_Logo^)
  echo [ ] Variantes ^(positivo/negativo/BN^) exportadas
  echo [ ] Perfiles de color ^(RGB/CMYK^) confirmados
  echo [ ] Exports: SVG/PNG/JPG organizados
  echo [ ] Elementos graficos ^(iconos/patrones/ilustraciones^) listos ^(04_Elementos_graficos^)
  echo [ ] BrandBoard 1 pagina ^(05_BrandBoard^)
  echo [ ] Editables maestros guardados ^(06_Editable^)
  echo [ ] Tipografias: archivos o enlaces + licencias ^(08_Tipografias^)
  echo [ ] Pack Social Media ^(avatares/banners/plantillas^) ^(09_Social_Media^)
)

REM ENLACES en 08_Tipografias
> "%ROOT%\08_Tipografias\ENLACES.txt" (
  echo Pega aqui enlaces oficiales de descarga/licencia de las fuentes.
  echo Ejemplo:
  echo - https://fonts.google.com/specimen/Inter
  echo - https://fontshare.com
)

echo.
echo ✅ Estructura creada/actualizada con exito.
echo Carpeta: "%ROOT%"
echo.
choice /m "¿Abrir la carpeta ahora en el Explorador?"
if errorlevel 1 explorer "%ROOT%"

endlocal

