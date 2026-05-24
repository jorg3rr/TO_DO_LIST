# TO DO LIST

> Entorno de desarrollo basado en Docker para la aplicación **TO DO LIST**.
> El proyecto utiliza **Django REST Framework** como backend/API y **Flutter** como frontend multiplataforma.
> La arquitectura separa completamente el backend y el frontend móvil/web para facilitar el desarrollo, mantenimiento y escalabilidad.

---

# Arquitectura del proyecto

```text
Flutter (Frontend)
        ↓ HTTP / JSON
Django REST API (Backend)
        ↓
MySQL
```

---

# Tecnologías utilizadas

* 🐍 Python
* 🌐 Django
* 🔌 Django REST Framework
* 📱 Flutter
* 🎯 Dart
* 🐬 MySQL
* 🐳 Docker & Docker Compose
* ⚡ Gunicorn

---

# Arquitectura utilizada

## Backend

El backend utiliza:

* Django
* Django REST Framework
* MySQL
* Docker

El backend funciona únicamente como API REST.

### Django NO renderiza templates HTML

Django devuelve respuestas JSON consumidas por Flutter.

Ejemplo:

```json
[
  {
    "id": 1,
    "titulo": "Comprar leche",
    "completada": false
  }
]
```

---

## Frontend

El frontend utiliza:

* Flutter
* Dart

Flutter consume la API REST de Django mediante peticiones HTTP.

---

# Estructura del proyecto

```text
TO_DO_LIST/
│
├── backend/
│   ├── config/
│   ├── todo/
│   ├── Dockerfile
│   ├── docker-compose.yml
│   ├── requirements.txt
│   ├── .env
│   └── manage.py
│
└── mobile/
    ├── lib/
    │   ├── screens/
    │   ├── widgets/
    │   ├── services/
    │   ├── models/
    │   └── utils/
    │
    └── pubspec.yaml
```

---

# Arquitectura Flutter

```text
screens/   -> Pantallas principales
widgets/   -> Componentes reutilizables
services/  -> Consumo API HTTP
models/    -> Modelos Dart
utils/     -> Helpers y constantes
```

---

# Arquitectura Django

```text
models.py       -> Modelos MySQL
serializers.py  -> Conversión Model -> JSON
views.py        -> Endpoints API
urls.py         -> Rutas API
```

---

# Requisitos previos

Asegúrate de tener instalado lo siguiente:

| Herramienta    | Versión recomendada |
| -------------- | ------------------- |
| Docker Desktop | Última versión      |
| Docker Compose | `>= 2.0`            |
| Flutter SDK    | `>= 3.x`            |
| Python         | `>= 3.12`           |
| Git            | Opcional            |

---

# Instalación de Docker

## Windows / Mac

Descargar Docker Desktop:

```txt
https://www.docker.com/products/docker-desktop/
```

Verificar instalación:

```bash
docker --version
```

---

# Instalación de Flutter

Descargar Flutter SDK:

```txt
https://docs.flutter.dev/get-started/install
```

Verificar instalación:

```bash
flutter doctor
```

---

# Configuración inicial

## Clonar el repositorio

```bash
git clone https://github.com/jorg3rr/TO_DO_LIST.git
cd TO_DO_LIST
```

---

# Variables de entorno

Dentro de:

```text
backend/
```

Renombrar:

```text
template_env
```

por:

```text
.env
```

---

# Levantar Backend Django

## Entrar a backend

```bash
cd backend
```

---

# Construir contenedores

```bash
docker compose build
```

> Ejecutar `build` cuando:
>
> * Se modifica el Dockerfile
> * Se agregan dependencias
> * Se modifica requirements.txt

---

# Levantar servicios

```bash
docker compose up -d
```

Esto creará los contenedores:

| Contenedor | Descripción     |
| ---------- | --------------- |
| `db`       | Servidor MySQL  |
| `backend`  | Django REST API |

---

# Verificar contenedores

```bash
docker compose ps
```

---

# Entrar al contenedor backend

```bash
docker compose exec backend bash
```

---

# Migraciones de base de datos

## Crear migraciones

```bash
python manage.py makemigrations
```

---

## Aplicar migraciones

```bash
python manage.py migrate
```

---

# Crear superusuario

```bash
python manage.py createsuperuser
```

---

# Ejecutar logs

```bash
docker compose logs -f
```

---

# Reiniciar contenedores

```bash
docker compose restart
```

---

# Detener contenedores

```bash
docker compose down
```

---

# Eliminar volúmenes

```bash
docker compose down -v
```

> Esto elimina completamente la base de datos local.

---

# Dependencias Backend

## requirements.txt

```txt
Django==5.2
djangorestframework==3.15.1
django-cors-headers==4.7.0
mysqlclient==2.2.4
gunicorn==23.0.0
python-dotenv==1.1.0
```

---

# Configuración Flutter

## Entrar a mobile

```bash
cd mobile
```

---

# Instalar dependencias Flutter

```bash
flutter pub get
```

---

# Ejecutar Flutter en Chrome

```bash
flutter run -d chrome
```

---

# Verificar dispositivos Flutter

```bash
flutter devices
```

---

# Hot Reload

Mientras Flutter esté ejecutándose:

```text
r
```

---

# Detener Flutter

```text
CTRL + C
```

---

# Comunicación Flutter ↔ Django

Flutter consume la API mediante HTTP.

Ejemplo:

```text
GET http://localhost:8000/api/todo/

(ESTO AUN NO FUNCIONA)
```

---

# IMPORTANTE

## Android Emulator

Cuando se utilice emulador Android:

```text
10.0.2.2
```

representa el localhost de la computadora anfitriona.

---

# Flujo de trabajo

## Backend

1. Crear Model
2. Crear Serializer
3. Crear View API
4. Crear URL endpoint
5. Ejecutar migraciones

---

## Frontend Flutter

1. Crear Screen
2. Consumir API
3. Mostrar datos
4. Crear Widgets reutilizables

---

# Ejemplo arquitectura completa

```text
Flutter Screen
        ↓
ApiService
        ↓
Django URL
        ↓
Django View
        ↓
Serializer
        ↓
Model
        ↓
MySQL
```

---

# Comandos útiles Backend

| Acción                 | Comando                            |
| ---------------------- | ---------------------------------- |
| Construir contenedores | `docker compose build`             |
| Levantar servicios     | `docker compose up -d`             |
| Ver logs               | `docker compose logs -f`           |
| Entrar a backend       | `docker compose exec backend bash` |
| Crear migraciones      | `python manage.py makemigrations`  |
| Aplicar migraciones    | `python manage.py migrate`         |
| Crear superusuario     | `python manage.py createsuperuser` |
| Reiniciar servicios    | `docker compose restart`           |
| Eliminar contenedores  | `docker compose down`              |

---

# Comandos útiles Flutter

| Acción                | Comando                 |
| --------------------- | ----------------------- |
| Instalar dependencias | `flutter pub get`       |
| Ejecutar Chrome       | `flutter run -d chrome` |
| Ver dispositivos      | `flutter devices`       |
| Limpiar cache         | `flutter clean`         |

---

# Notas importantes

* Django funciona únicamente como API REST.
* Flutter es el frontend completo de la aplicación.
* No se utilizan templates HTML de Django.
* MySQL es utilizado como base de datos relacional.
* Docker encapsula únicamente el backend y MySQL.
* Flutter se ejecuta localmente fuera de Docker.

---

# Notas para desarrollo

Si existen problemas con:

* migraciones
* dependencias
* contenedores
* MySQL

reconstruir el entorno:

```bash
docker compose down -v
docker compose build
docker compose up -d
```

---

# Autores

* Jorge Jesús Ruvalcaba Ruíz
* Dayan Josseline Chávez Vazquez


Proyecto desarrollado para:

**TO DO LIST**
