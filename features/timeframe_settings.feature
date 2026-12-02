# language: pt
@wip
Funcionalidade: Configuração das regras de horário do FastPass
    Como administrador
    Quero configurar a tolerância de atraso e a liberação antecipada, podendo ativar ou desativar a tolerância
    Para que as catracas sigam as regras de pontualidade que escolhi

    Contexto:
        Dado que estou autenticado como administrador
        E estou na página "Turnos e Time-frames"

    # Cenários positivos
    Cenário: Configurar a tolerância de atraso e a liberação antecipada
        Quando preencho "fastpass-tolerance" com "3"
        E preencho "fastpass-early-release" com "2"
        E clico no botão de salvar configuração
        Então devo ver a tolerância de atraso definida em "3" minutos
        E devo ver a liberação antecipada definida em "2" minutos

    Cenário: Desativar a tolerância de atraso
        Dado que a tolerância de atraso do FastPass está ativada
        Quando desmarco a caixa de seleção da tolerância de atraso
        E clico no botão de salvar configuração
        Então devo ver a tolerância de atraso desativada

    Cenário: Ativar a tolerância de atraso
        Dado que a tolerância de atraso do FastPass está desativada
        Quando marco a caixa de seleção da tolerância de atraso
        E clico no botão de salvar configuração
        Então devo ver a tolerância de atraso ativada

    # Cenários negativos
    Esquema do Cenário: Configuração inválida do FastPass
        Quando preencho "<campo>" com "<valor>"
        E clico no botão de salvar configuração
        Então devo ver uma mensagem de configuração inválida do FastPass

        Exemplos:
            | campo                  | valor | motivo          |
            | fastpass-tolerance     | -1    | valor negativo  |
            | fastpass-tolerance     | abc   | não é um número |
            | fastpass-early-release | -1    | valor negativo  |
            | fastpass-early-release | abc   | não é um número |
