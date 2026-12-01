from django.shortcuts import render, redirect
from django.urls import reverse_lazy
from django.views import generic
from django.contrib.auth.decorators import login_required
from .forms import CustomUserCreationForm
from orders.models import Pedidos, DetallePedido
from users.models import Cliente


class SignUpView(generic.CreateView):
    form_class = CustomUserCreationForm
    success_url = reverse_lazy('login')
    template_name = 'registration/register.html'

    def form_valid(self, form):
        self.object = form.save()
        nuevo_cliente_sql = Cliente.objects.create(
            nom_cliente=self.object.username
        )
        self.object.cliente_asociado = nuevo_cliente_sql
        self.object.save(update_fields=['cliente_asociado'])
        return super().form_valid(form)


@login_required
def login_success(request):
    user = request.user
    es_bartender = getattr(user, 'is_bartender', False)
    if es_bartender or user.is_staff:
        return redirect('panel_bartender')
    return redirect('carta')


@login_required
def perfil(request):
    return render(request, 'users/perfil.html', {'user': request.user})


@login_required
def historial_pedidos(request):
    try:
        user = request.user
        cliente_actual = getattr(user, 'cliente_asociado', None)

        if not cliente_actual:
            cliente_actual = Cliente.objects.filter(nom_cliente=user.username).first()
            if not cliente_actual:
                cliente_actual = Cliente.objects.create(nom_cliente=user.username)
            user.cliente_asociado = cliente_actual
            user.save(update_fields=['cliente_asociado'])

        mis_pedidos = Pedidos.objects.filter(id_cliente=cliente_actual).order_by('-fecha_hora')

        historial = []
        for p in mis_pedidos:
            detalles = DetallePedido.objects.filter(id_pedido=p).select_related('id_producto')
            total = sum((d.id_producto.precio or 0) * (d.cantidad or 0) for d in detalles)

            if p.estado == 'ENTREGADO':
                estado_texto = "Entregado"
            elif p.estado == 'LISTO':
                estado_texto = "Listo para retirar"
            else:
                estado_texto = "En preparación"

            historial.append({
                'pedido': p,
                'detalles': detalles,
                'total': total,
                'estado': estado_texto,
                'estado_codigo': p.estado,
                'esta_listo': p.estado in ('LISTO', 'ENTREGADO')
            })

    except Exception as e:
        print(f"Error al cargar historial: {e}")
        historial = []

    return render(request, 'users/historial.html', {'historial': historial})