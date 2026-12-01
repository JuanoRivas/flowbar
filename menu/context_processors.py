def mesa_context(request):
    mesa_param = request.GET.get('mesa')
    if mesa_param and mesa_param.isdigit():
        mesa_num = int(mesa_param)
        if 1 <= mesa_num <= 200:
            request.session['mesa'] = mesa_num

    return {
        'mesa_actual': request.session.get('mesa')
    }