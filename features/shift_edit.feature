# language: pt
@wip
Funcionalidade: Edição dos horários dos turnos
    Como administrador
    Quero definir o início e o fim de cada turno de refeição
    Para que as catracas e o FastPass sigam o horário do restaurante

    Contexto:
        Dado que estou autenticado como administrador
        E estou na página "Turnos e Time-frames"
        E o turno do café da manhã vai das "07:00" às "09:00"
        E o turno do almoço vai das "11:15" às "14:15"

    # Cenário positivo
    Cenário: Alterar o horário do almoço
        Quando defino o turno do almoço das "11:00" às "14:30"
        E clico no botão de salvar configuração
        Então devo ver o turno do almoço das "11:00" às "14:30"

    # Cenários negativos
    Esquema do Cenário: Horário inválido para o almoço
        Quando defino o turno do almoço das "<início>" às "<fim>"
        E clico no botão de salvar configuração
        Então devo ver uma mensagem de turno inválido

        Exemplos:
            | início | fim   | motivo                         |
            | 14:15  | 11:15 | termina antes de começar       |
            | 08:30  | 14:15 | sobrepõe o café da manhã       |
            | 25:00  | 14:15 | horário inexistente             |
