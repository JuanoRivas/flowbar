from .settings import *  # noqa: F401,F403

# 1) Base de datos aislada en memoria (no toca MySQL ni Railway)
DATABASES = {
    'default': {
        'ENGINE': 'django.db.backends.sqlite3',
        'NAME': ':memory:',
    }
}


# 2) Sin migraciones: Django crea las tablas directamente desde los modelos.
#    Necesario porque las migraciones de los modelos legacy dicen managed=False.
class DisableMigrations:
    def __contains__(self, item):
        return True

    def __getitem__(self, item):
        return None


MIGRATION_MODULES = DisableMigrations()

# 3) Runner que vuelve managed=True a los modelos legacy durante los tests
TEST_RUNNER = 'flowbar_project.test_runner.ManagedModelTestRunner'

# 4) WhiteNoise "Manifest" falla en tests si usas {% static %}; usamos el storage simple
STATICFILES_STORAGE = 'django.contrib.staticfiles.storage.StaticFilesStorage'

# 5) Hash de contraseñas rápido para acelerar los tests
PASSWORD_HASHERS = ['django.contrib.auth.hashers.MD5PasswordHasher']
