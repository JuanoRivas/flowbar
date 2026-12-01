"""
Django settings for flowbar_project project.
Generado con Django 4.2.26
"""

from pathlib import Path
from decouple import config, Csv
import dj_database_url
import os
import pymysql

# Necesario para usar MySQL en Django
pymysql.install_as_MySQLdb()

# ---------------------------------
# BASE DIR
# ---------------------------------
BASE_DIR = Path(__file__).resolve().parent.parent


# ---------------------------------
# SECURITY
# ---------------------------------
SECRET_KEY = config('SECRET_KEY', default='django-insecure-clave-temporal-12345')

DEBUG = config('DEBUG', default=False, cast=bool)

# Configurable por variable de entorno (por defecto '*' para Railway y pruebas móviles en red local)
ALLOWED_HOSTS = config('ALLOWED_HOSTS', default='*', cast=Csv())


# ---------------------------------
# APPS
# ---------------------------------
INSTALLED_APPS = [
    'django.contrib.admin',
    'django.contrib.auth',
    'django.contrib.contenttypes',
    'django.contrib.sessions',
    'django.contrib.messages',
    'django.contrib.staticfiles',

    # Apps del proyecto
    'users',
    'menu',
    'orders',

    # Terceros
    'widget_tweaks',
]


# ---------------------------------
# MIDDLEWARE
# ---------------------------------
MIDDLEWARE = [
    'django.middleware.security.SecurityMiddleware',
    'whitenoise.middleware.WhiteNoiseMiddleware',
    'django.contrib.sessions.middleware.SessionMiddleware',
    'django.middleware.common.CommonMiddleware',
    'django.middleware.csrf.CsrfViewMiddleware',
    'django.contrib.auth.middleware.AuthenticationMiddleware',
    'django.contrib.messages.middleware.MessageMiddleware',
    'django.middleware.clickjacking.XFrameOptionsMiddleware',
]


# ---------------------------------
# ROOT + WSGI
# ---------------------------------
ROOT_URLCONF = 'flowbar_project.urls'
WSGI_APPLICATION = 'flowbar_project.wsgi.application'


# ---------------------------------
# TEMPLATES
# ---------------------------------
TEMPLATES = [
    {
        'BACKEND': 'django.template.backends.django.DjangoTemplates',
        'DIRS': [os.path.join(BASE_DIR, 'templates')],
        'APP_DIRS': True,
        'OPTIONS': {
            'context_processors': [
                'django.template.context_processors.debug',
                'django.template.context_processors.request',
                'django.contrib.auth.context_processors.auth',
                'django.contrib.messages.context_processors.messages',
                'menu.context_processors.mesa_context',
            ],
        },
    },
]


# ---------------------------------
# DATABASE (Railway / Local MySQL)
# ---------------------------------
DATABASES = {
    'default': dj_database_url.config(
        default=config(
            'DATABASE_URL',
            default='mysql://root:@localhost:3306/proyecto'
        ),
        conn_max_age=600,
        ssl_require=False
    )
}


# ---------------------------------
# AUTH USER MODEL
# ---------------------------------
AUTH_USER_MODEL = 'users.User'


# ---------------------------------
# PASSWORD VALIDATION
# ---------------------------------
AUTH_PASSWORD_VALIDATORS = [
    {'NAME': 'django.contrib.auth.password_validation.UserAttributeSimilarityValidator'},
    {'NAME': 'django.contrib.auth.password_validation.MinimumLengthValidator'},
    {'NAME': 'django.contrib.auth.password_validation.CommonPasswordValidator'},
    {'NAME': 'django.contrib.auth.password_validation.NumericPasswordValidator'},
]


# ---------------------------------
# LOCALIZATION
# ---------------------------------
LANGUAGE_CODE = 'es-cl'
TIME_ZONE = 'America/Santiago'
USE_I18N = True
USE_TZ = True


# ---------------------------------
# STATIC & MEDIA (Whitenoise)
# ---------------------------------
STATIC_URL = '/static/'
STATIC_ROOT = os.path.join(BASE_DIR, 'staticfiles')

STATICFILES_STORAGE = 'whitenoise.storage.CompressedManifestStaticFilesStorage'

MEDIA_URL = '/media/'
MEDIA_ROOT = os.path.join(BASE_DIR, 'media')


# ---------------------------------
# LOGIN / LOGOUT
# ---------------------------------
LOGIN_REDIRECT_URL = 'login_success'
LOGOUT_REDIRECT_URL = '/accounts/login/'
LOGIN_URL = '/accounts/login/'


# ---------------------------------
# CSRF – necesario para Railway
# ---------------------------------
CSRF_TRUSTED_ORIGINS = [
    'https://*.railway.app',
    'http://127.0.0.1:8000',
    'http://localhost:8000',
]


# ---------------------------------
# DEFAULT PRIMARY KEY
# ---------------------------------
DEFAULT_AUTO_FIELD = 'django.db.models.BigAutoField'