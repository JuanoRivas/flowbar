# Guía de Instalación y Ejecución - FlowBar

Sigue estos pasos en orden para levantar el proyecto localmente.

## 1. Requisitos previos

* **Python 3.12** (o superior)
* **XAMPP** (con **Apache** y **MySQL**)

## 2. Configurar la Base de Datos (XAMPP)

1. Abre **XAMPP Control Panel** e inicia los servicios **Apache** y **MySQL**.
2. Entra en tu navegador a `http://localhost/phpmyadmin`.
3. Crea una nueva base de datos llamada **`proyecto`**.
4. Selecciona la base de datos `proyecto`, ve a la pestaña **Importar**, selecciona el archivo **`base de datos flowbar (proyecto).sql`** incluido en la carpeta del proyecto y haz clic en **Continuar**.

## 3. Configurar el Entorno Virtual (Python)

Abre una terminal dentro de la carpeta raíz del proyecto (donde está `manage.py`) y ejecuta:

```bash
# 1. Crear el entorno virtual
python -m venv venv

# 2. Activar el entorno virtual
# En Windows:
venv\Scripts\activate
# En macOS / Linux:
source venv/bin/activate

# 3. Instalar las dependencias
pip install -r requirements.txt
```

## 4. Verificar el archivo `.env`

Asegúrate de que exista el archivo `.env` en la carpeta principal (junto a `manage.py`) con la siguiente configuración:

```env
DB_NAME=proyecto
DB_USER=root
DB_PASSWORD=
DB_HOST=127.0.0.1
DB_PORT=3306
```

## 5. Iniciar el Servidor

Con el entorno virtual `(venv)` activado en la terminal, ejecuta:

```bash
python manage.py runserver
```

Abre tu navegador y entra a: **`http://127.0.0.1:8000/`**