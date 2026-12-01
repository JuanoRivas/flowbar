from django.shortcuts import render, redirect, get_object_or_404
from django.contrib.auth.decorators import login_required
from django.utils import timezone
from django.db import transaction
from django.http import JsonResponse

from .models import Pedidos, DetallePedido
from menu.models import Producto
from users.models import Cliente, Trabajador
from .logic import assign_bartender_algorithm

FORMAS_PAGO_VALIDAS = {'Tarjeta', 'Efectivo', 'Transferencia'}


def _es_personal_barra(user):
    return user.is_authenticated and (user.is_staff or getattr(user, 'is_bartender', False))


def _usuario_puede_ver_pedido(user, pedido):
    if not user.is_authenticated:
        return False
    if _es_personal_barra(user):
        return True
    cliente = getattr(user, 'cliente_asociado', None)
    return cliente is not None and pedido.id_cliente_id == cliente.id_cliente


@login_required
@transaction.atomic
def checkout(request):
    # 1. Bloquear accesos directos por GET (ej. escribir /orders/checkout/ en la URL)
    if request.method != 'POST':
        return redirect('ver_carrito')

    cart = request.session.get('cart', {})
    if not cart:
        return redirect('ver_carrito')

    # 2. Validar tipo de entrega y número de mesa en el servidor (1 a 200)
    tipo_entrega = request.POST.get('tipo_entrega', 'barra')
    mesa_input = (request.POST.get('mesa') or '').strip()

    if tipo_entrega == 'barra':
        mesa_final = None
        request.session.pop('mesa', None)
    elif tipo_entrega == 'mesa' and mesa_input.isdigit() and 1 <= int(mesa_input) <= 200:
        mesa_final = int(mesa_input)
        request.session['mesa'] = mesa_final
    else:
        return redirect('ver_carrito')

    # 3. Validar forma de pago exclusivamente desde POST
    forma_pago_raw = request.POST.get('forma_pago', 'Tarjeta')
    forma_pago_final = forma_pago_raw if forma_pago_raw in FORMAS_PAGO_VALIDAS else 'Tarjeta'

    user = request.user

    # 4. Obtener o vincular el cliente asociado
    if user.cliente_asociado:
        cliente_final = user.cliente_asociado
    else:
        cliente_final = Cliente.objects.filter(nom_cliente=user.username).first()
        if not cliente_final:
            cliente_final = Cliente.objects.create(nom_cliente=user.username)
        user.cliente_asociado = cliente_final
        user.save(update_fields=['cliente_asociado'])

    # 5. Asignar bartender con menor carga activa
    assigned_bartender = assign_bartender_algorithm() or Trabajador.objects.first()
    if not assigned_bartender:
        return render(request, 'orders/error.html', {'message': 'No hay personal disponible.'})

    # 6. Validar productos vigentes del carrito antes de crear el pedido
    items_validos = []
    for product_id_str, quantity in cart.items():
        if quantity <= 0:
            continue
        product = Producto.objects.filter(id_producto=int(product_id_str)).first()
        if product:
            items_validos.append((product, quantity))

    if not items_validos:
        del request.session['cart']
        request.session.modified = True
        return redirect('ver_carrito')

    # 7. Crear pedido y su detalle dentro de la transacción atómica
    nuevo_pedido = Pedidos.objects.create(
        id_cliente=cliente_final,
        id_trabajador=assigned_bartender,
        fecha_hora=timezone.now(),
        forma_pago=forma_pago_final,
        estado='PREPARACION',
        mesa=mesa_final
    )

    for product, quantity in items_validos:
        DetallePedido.objects.create(
            id_pedido=nuevo_pedido,
            id_producto=product,
            cantidad=quantity
        )

    del request.session['cart']
    request.session.modified = True

    return redirect('order_status', pedido_id=nuevo_pedido.id_pedido)


@login_required
def order_status(request, pedido_id):
    pedido = get_object_or_404(Pedidos, id_pedido=pedido_id)

    if not _usuario_puede_ver_pedido(request.user, pedido):
        return render(request, 'orders/error.html', {'message': 'No tienes permiso para ver este pedido.'})

    if pedido.estado in ('LISTO', 'ENTREGADO'):
        return render(request, 'orders/status_listo.html', {'pedido': pedido})

    context = {
        'pedido': pedido,
        'bartender_name': pedido.id_trabajador.nom_trabajador if pedido.id_trabajador else 'Barra',
        'pedido_id': pedido.id_pedido
    }
    return render(request, 'orders/status_pedido.html', context)


def _serializar_pedidos_panel(queryset):
    resultado = []
    for p in queryset:
        detalles = DetallePedido.objects.filter(id_pedido=p).select_related('id_producto')
        items = [f"{d.cantidad}x {d.id_producto.descripcion}" for d in detalles]
        resultado.append({
            'info': p,
            'items': items,
            'hora': p.fecha_hora
        })
    return resultado


@login_required
def panel_bartender(request):
    if not _es_personal_barra(request.user):
        return render(request, 'orders/error.html', {'message': 'Acceso denegado.'})

    trabajador = getattr(request.user, 'trabajador_asociado', None)

    if not trabajador:
        trabajador = Trabajador.objects.filter(nom_trabajador__iexact=request.user.username).first()
        if trabajador:
            request.user.trabajador_asociado = trabajador
            request.user.save(update_fields=['trabajador_asociado'])

    if not trabajador:
        trabajador = Trabajador.objects.first()

    mis_pedidos_prep = Pedidos.objects.filter(
        id_trabajador=trabajador,
        estado='PREPARACION'
    ).order_by('fecha_hora')[:15]

    mis_pedidos_listos = Pedidos.objects.filter(
        id_trabajador=trabajador,
        estado='LISTO'
    ).order_by('-fecha_hora')[:15]

    return render(request, 'orders/panel_bartender.html', {
        'pedidos': _serializar_pedidos_panel(mis_pedidos_prep),
        'pedidos_listos': _serializar_pedidos_panel(mis_pedidos_listos),
        'trabajador': trabajador
    })


@login_required
def marcar_listo(request, pedido_id):
    if not _es_personal_barra(request.user):
        return render(request, 'orders/error.html', {'message': 'Acceso denegado.'})

    pedido = get_object_or_404(Pedidos, id_pedido=pedido_id)
    pedido.estado = 'LISTO'
    pedido.save(update_fields=['estado'])
    return redirect('panel_bartender')


@login_required
def marcar_entregado(request, pedido_id):
    if not _es_personal_barra(request.user):
        return render(request, 'orders/error.html', {'message': 'Acceso denegado.'})

    pedido = get_object_or_404(Pedidos, id_pedido=pedido_id)
    pedido.estado = 'ENTREGADO'
    pedido.save(update_fields=['estado'])
    return redirect('panel_bartender')


@login_required
def check_order_status(request, pedido_id):
    pedido = get_object_or_404(Pedidos, id_pedido=pedido_id)

    if not _usuario_puede_ver_pedido(request.user, pedido):
        return JsonResponse({'error': 'Acceso denegado'}, status=403)

    return JsonResponse({
        'listo': pedido.estado in ('LISTO', 'ENTREGADO'),
        'estado': pedido.estado
    })