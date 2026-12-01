from users.models import Trabajador
from django.db.models import Count, Q


def assign_bartender_algorithm():
    """
    Busca al Bartender con MENOS pedidos ACTIVOS ('PREPARACION').
    Ignora los pedidos que ya están 'LISTO' o 'ENTREGADO'.
    """
    trabajadores = Trabajador.objects.all()

    if not trabajadores.exists():
        return None

    # Contamos solo los pedidos activos y desempatamos por id_trabajador
    trabajadores_con_carga = trabajadores.annotate(
        carga_actual=Count('pedidos', filter=Q(pedidos__estado='PREPARACION'))
    ).order_by('carga_actual', 'id_trabajador')

    best_bartender = trabajadores_con_carga.first()

    print("--- ASIGNACIÓN DE CARGA ---")
    for t in trabajadores_con_carga:
        print(f"Bartender: {t.nom_trabajador} | Carga Activa: {t.carga_actual}")
    print(f"--> Asignado a: {best_bartender.nom_trabajador}")
    print("---------------------------")

    return best_bartender