# language: pt
@wip
Funcionalidade: Gerenciamento de turnos e intervalos do FastPass
    Como administrador
    Quero criar quantos intervalos do FastPass forem necessários, para qualquer refeição e com qualquer duração
    Para organizar a distribuição dos FastPasses

    Contexto:
        Dado que estou autenticado como administrador
        E estou na página "Turnos e Time-frames"
        E o turno do almoço vai das "11:15" às "14:15"

    # Cenários positivos
    Esquema do Cenário: Criar um intervalo do FastPass
        Quando crio um intervalo do FastPass no almoço das "<início>" às "<fim>"
        E clico no botão de salvar configuração
        Então devo ver o intervalo das "<início>" às "<fim>" no turno do almoço

        Exemplos:
            | início | fim   |
            | 11:30  | 11:45 |
            | 12:00  | 12:40 |
            | 11:15  | 14:15 |

    Cenário: Criar vários intervalos no mesmo turno
        Quando crio um intervalo do FastPass no almoço das "11:30" às "11:45"
        E crio um intervalo do FastPass no almoço das "12:00" às "12:30"
        E clico no botão de salvar configuração
        Então devo ver 2 intervalos no turno do almoço

    # Cenários negativos
    Esquema do Cenário: Intervalo inválido
        Quando crio um intervalo do FastPass no almoço das "<início>" às "<fim>"
        E clico no botão de salvar configuração
        Então devo ver uma mensagem de intervalo inválido

        Exemplos:
            | início | fim   | motivo                          |
            | 10:00  | 10:30 | fora do turno do almoço         |
            | 14:00  | 14:30 | termina depois do turno do almoço |
            | 12:30  | 12:00 | termina antes de começar        |
            | 12:00  | 12:00 | duração igual a zero            |
