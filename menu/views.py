from django.shortcuts import render, redirect
from .models import Producto
from django.db.models import Q


def obtener_carrito(request):
    cart = request.session.get('cart', {})
    return sum(cart.values())


def carta(request):
    tragos = Producto.objects.all()
    return render(request, 'menu/carta.html', {
        'tragos': tragos,
        'cart_count': obtener_carrito(request),
        'categoria_actual': 'todos'
    })


def categoria_tragos(request):
    nombres = [
        'Piscola', 'Cuba Libre', 'Ramazzotti', 'Tropical Gin',
        'Mojito', 'Aperol', 'Margarita', 'Pisco Sour'
    ]

    query = Q()
    for nombre in nombres:
        query |= Q(descripcion__icontains=nombre)

    tragos = Producto.objects.filter(query)

    return render(request, 'menu/carta.html', {
        'tragos': tragos,
        'cart_count': obtener_carrito(request),
        'categoria_actual': 'tragos'
    })


def categoria_cervezas(request):
    tragos = Producto.objects.filter(descripcion__icontains='Cerveza')

    return render(request, 'menu/carta.html', {
        'tragos': tragos,
        'cart_count': obtener_carrito(request),
        'categoria_actual': 'cervezas'
    })


def categoria_botellas(request):
    nombres = ['Whisky', 'Vodka', 'Ron']

    query = Q()
    for nombre in nombres:
        query |= Q(descripcion__icontains=nombre)

    tragos = Producto.objects.filter(query).exclude(descripcion__icontains='Cerveza')

    return render(request, 'menu/carta.html', {
        'tragos': tragos,
        'cart_count': obtener_carrito(request),
        'categoria_actual': 'botellas'
    })


def categoria_sinalcohol(request):
    nombres = ['Coca-Cola', 'Sprite', 'Agua Mineral', 'Red Bull', 'Jugo Natural']

    query = Q()
    for nombre in nombres:
        query |= Q(descripcion__icontains=nombre)

    tragos = Producto.objects.filter(query)

    return render(request, 'menu/carta.html', {
        'tragos': tragos,
        'cart_count': obtener_carrito(request),
        'categoria_actual': 'sinalcohol'
    })


# --- FUNCIONES DEL CARRITO ---
def add_to_cart(request, product_id):
    cart = request.session.get('cart', {})
    product_id_str = str(product_id)
    if product_id_str in cart:
        cart[product_id_str] += 1
    else:
        cart[product_id_str] = 1
    request.session['cart'] = cart
    request.session.modified = True
    return redirect(request.META.get('HTTP_REFERER', 'carta'))


def decrease_from_cart(request, product_id):
    cart = request.session.get('cart', {})
    product_id_str = str(product_id)

    if product_id_str in cart:
        if cart[product_id_str] > 1:
            cart[product_id_str] -= 1
        else:
            del cart[product_id_str]

    request.session['cart'] = cart
    request.session.modified = True
    return redirect('ver_carrito')


def ver_carrito(request):
    cart = request.session.get('cart', {})
    items = []
    total_price = 0
    ids_invalidos = []

    for product_id, quantity in cart.items():
        try:
            product = Producto.objects.get(id_producto=product_id)
        except Producto.DoesNotExist:
            ids_invalidos.append(product_id)
            continue
        subtotal = (product.precio or 0) * quantity
        total_price += subtotal
        items.append({'product': product, 'quantity': quantity, 'subtotal': subtotal})

    if ids_invalidos:
        for pid in ids_invalidos:
            del cart[pid]
        request.session['cart'] = cart
        request.session.modified = True

    return render(request, 'menu/carrito.html', {'items': items, 'total_price': total_price})


def remove_from_cart(request, product_id):
    cart = request.session.get('cart', {})
    product_id_str = str(product_id)

    if product_id_str in cart:
        del cart[product_id_str]

    request.session['cart'] = cart
    request.session.modified = True

    return redirect('ver_carrito')