# language: pt
@wip
Funcionalidade: Remoção de intervalos do FastPass
    Como administrador
    Quero remover intervalos do FastPass
    Para que os estudantes só se inscrevam em intervalos existentes

    Contexto:
        Dado que estou autenticado como administrador
        E o turno do almoço vai das "11:15" às "14:15"
        E o turno do almoço tem um intervalo das "12:00" às "12:15"
        E estou na página "Turnos e Time-frames"

    # Cenário positivo
    Cenário: Remover um intervalo
        Quando clico no botão de remover o intervalo das "12:00" às "12:15"
        E confirmo a remoção
        Então não devo ver o intervalo das "12:00" às "12:15" no turno do almoço

    # Cenários negativos
    Cenário: Cancelar a remoção
        Quando clico no botão de remover o intervalo das "12:00" às "12:15"
        E cancelo a remoção
        Então devo ver o intervalo das "12:00" às "12:15" no turno do almoço

    Cenário: Intervalo com estudantes inscritos
        Dado que há estudantes inscritos no intervalo das "12:00" às "12:15"
        Quando clico no botão de remover o intervalo das "12:00" às "12:15"
        E confirmo a remoção
        Então devo ver o intervalo das "12:00" às "12:15" no turno do almoço
        E devo ver uma mensagem informando que há estudantes inscritos no intervalo
