from django.test import TestCase
from django.urls import reverse

from menu import views
from menu.models import Producto


class CatalogoViewTests(TestCase):
    """Pruebas de las vistas del catálogo."""

    def setUp(self):
        # Arrange común
        Producto.objects.create(id_producto=1, descripcion='Whisky Jack Daniels', precio=25000)
        Producto.objects.create(id_producto=2, descripcion='Vodka Absolut 750ml', precio=23000)
        Producto.objects.create(id_producto=3, descripcion='Ron Bacardi 750ml', precio=21000)
        Producto.objects.create(id_producto=4, descripcion='Cerveza Corona', precio=4000)
        Producto.objects.create(id_producto=5, descripcion='Piscola', precio=4500)

    def test_categoria_botellas_excludes_corona_beer(self):
        # Act ("Corona" contiene "ron", por eso la vista la excluye explícitamente)
        response = self.client.get(reverse(views.categoria_botellas))
        # Assert
        nombres = sorted(p.descripcion for p in response.context['tragos'])
        self.assertEqual(response.status_code, 200)
        self.assertEqual(nombres, ['Ron Bacardi 750ml', 'Vodka Absolut 750ml', 'Whisky Jack Daniels'])
        self.assertEqual(response.context['categoria_actual'], 'botellas')


class CarritoViewTests(TestCase):
    """Pruebas del carrito de compras basado en sesión."""

    def setUp(self):
        # Arrange común
        self.piscola = Producto.objects.create(id_producto=1, descripcion='Piscola', precio=4500)
        self.cuba = Producto.objects.create(id_producto=2, descripcion='Cuba Libre', precio=5000)

    def _set_cart(self, cart):
        session = self.client.session
        session['cart'] = cart
        session.save()

    def test_add_to_cart_increases_quantity(self):
        # Arrange
        url = reverse(views.add_to_cart, kwargs={'product_id': self.piscola.id_producto})
        # Act: agregar el mismo producto dos veces
        self.client.get(url)
        response = self.client.get(url)
        # Assert
        self.assertEqual(response.status_code, 302)
        self.assertEqual(self.client.session['cart'], {'1': 2})

    def test_ver_carrito_calculates_total_price(self):
        # Arrange: 2 Piscolas (4500) + 1 Cuba Libre (5000)
        self._set_cart({'1': 2, '2': 1})
        # Act
        response = self.client.get(reverse(views.ver_carrito))
        # Assert
        self.assertEqual(response.status_code, 200)
        self.assertEqual(len(response.context['items']), 2)
        self.assertEqual(response.context['total_price'], 14000)

    def test_ver_carrito_ignores_nonexistent_product(self):
        # Arrange: id 9999 no existe en la tabla producto
        self._set_cart({'9999': 1})
        # Act
        response = self.client.get(reverse(views.ver_carrito))
        # Assert: no se cae y no suma el producto fantasma
        self.assertEqual(response.status_code, 200)
        self.assertEqual(response.context['items'], [])
        self.assertEqual(response.context['total_price'], 0)

    def test_ver_carrito_empty_cart_returns_zero_total(self):
        # Arrange: sesión nueva, sin carrito
        # Act
        response = self.client.get(reverse(views.ver_carrito))
        # Assert
        self.assertEqual(response.status_code, 200)
        self.assertEqual(response.context['items'], [])
        self.assertEqual(response.context['total_price'], 0)
