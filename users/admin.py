from django.contrib import admin
from django.contrib.auth.admin import UserAdmin
from .models import User, Cliente, Trabajador, Sucursal


class CustomUserAdmin(UserAdmin):
    model = User
    fieldsets = UserAdmin.fieldsets + (
        ('Información Adicional', {
            'fields': ('is_bartender', 'avatar', 'cliente_asociado', 'trabajador_asociado')
        }),
    )

    list_display = ['username', 'email', 'is_bartender', 'trabajador_asociado', 'is_staff']


admin.site.register(User, CustomUserAdmin)
admin.site.register(Cliente)
admin.site.register(Trabajador)
admin.site.register(Sucursal)