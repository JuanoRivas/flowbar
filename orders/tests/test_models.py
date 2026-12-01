from django.db import IntegrityError, transaction
from django.test import TestCase

from menu.models import Producto
from orders.models import DetallePedido, Pedidos


class PedidosModelTests(TestCase):
    """Pruebas del modelo Pedidos."""

    def test_pedido_has_default_estado_preparacion(self):
        # Arrange: datos mínimos de un pedido (sin indicar estado)
        # Act
        pedido = Pedidos.objects.create(forma_pago='Tarjeta')
        # Assert
        self.assertEqual(pedido.estado, 'PREPARACION')
        self.assertEqual(str(pedido), f'Pedido #{pedido.id_pedido} - PREPARACION')


class DetallePedidoModelTests(TestCase):
    """Pruebas del modelo DetallePedido (relaciones y datos obligatorios)."""

    def setUp(self):
        # Arrange común
        self.producto = Producto.objects.create(id_producto=1, descripcion='Piscola', precio=4500)

    def test_detalle_links_pedido_and_producto(self):
        # Arrange
        pedido = Pedidos.objects.create(forma_pago='Efectivo')
        # Act
        detalle = DetallePedido.objects.create(id_pedido=pedido, id_producto=self.producto, cantidad=2)
        # Assert
        self.assertEqual(pedido.detallepedido_set.count(), 1)
        self.assertEqual(detalle.cantidad, 2)
        self.assertEqual(detalle.id_producto.descripcion, 'Piscola')

    def test_detalle_without_pedido_raises_integrity_error(self):
        # Arrange: detalle sin pedido asociado (dato obligatorio faltante)
        # Act / Assert
        with self.assertRaises(IntegrityError):
            with transaction.atomic():
                DetallePedido.objects.create(id_producto=self.producto, cantidad=1)
        self.assertEqual(DetallePedido.objects.count(), 0)
