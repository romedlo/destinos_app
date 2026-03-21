# Destinos App

Aplicación móvil desarrollada en Flutter para explorar destinos turísticos. Permite buscar lugares, y visualizar la ubicación en Google Maps.

<img src=".example/images/capture_1.png" width="200px">
<img src=".example/images/capture_3.png" width="200px">
<img src=".example/images/capture_2.png" width="200px">

## Características
- Listado de destinos turísticos

- Almacenamiento local usando SQLite

- ORM con Drift para consultas tipadas

- Manejo de estado simple con Provider

- Integración con Google Places para obtener imágenes

- Visualización de ubicaciones con Google Maps

## ¿Cómo funciona?

La app utiliza una base de datos local (SQLite) precargada con información de destinos.
Drift se encarga de mapear los datos y facilitar las consultas.

Cuando se muestran los destinos, la app usa el `place_id` para obtener imágenes desde Google Places API, utilizando una API Key configurada en variables de entorno.

Además, cada destino puede visualizarse en un mapa mediante Google Maps usando sus coordenadas geográficas.

El estado de la aplicación se maneja con Provider, lo que permite una arquitectura simple y reactiva.

# Configuración del proyecto
1. Clonar el repositorio
2. Instalar dependencias

    ```bash 
    flutter pub get
    ```
3. Configurar variables de entorno

    Crear un archivo .env en la raíz del proyecto:
    ```ini
    MAPS_API_KEY=tu_api_key_aqui
    ```

    Asegúrate de tener habilitadas las APIs necesarias (Google Places y Google Maps) en tu cuenta de Google Cloud.
        
4. Ejecutar la aplicación
    ```bash
    flutter run
    ```

## Base de datos
- Motor: SQLite
- ORM: Drift
- La base de datos es precargada al instalar la app
- Para correr la generación de código de drift ejecuta:

    ```bash
    dart run build_runner build   
    ```


## Manejo de estado

Se utiliza Provider para manejar el estado de forma sencilla y eficiente.
