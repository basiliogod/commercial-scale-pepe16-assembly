;--------------------------------
;Base de Dados
;--------------------------------
Place 1000H
    STRING 'UVAS        '            ;ESCREVE O NOME DO PRODUTO ocupando 12 bytes
    BYTE 100, 0 , 5, 34              ; CODIGO DO PRODUTO , byte de separação (0) ,preço(parte do euro), preço (parte dos centimos)

    STRING 'MELANCIA    '
    BYTE 101,0,1,87

    STRING 'ANANAS      '
    BYTE 102,0,1,87

    STRING 'KIWI        '
    BYTE 103,0,3,56

    STRING 'PESSEGO     '
    BYTE 104,0,4,46

    STRING 'BANANA      '
    BYTE 105,0,2,58

    STRING 'MORANGO     '
    BYTE 106,0,4,46

    STRING 'FRAMBOESA   '
    BYTE 107,0,17,81

    STRING 'LARANJA     '
    BYTE 108,0,1,60

    STRING 'TANGERINA   '
    BYTE 109,0,2,22

    STRING 'CENOURA     '
    BYTE 110,0,1,04

    STRING 'BATATA      '
    BYTE 111,0,1,14

    STRING 'NABO        '
    BYTE 112,0,2,28

    STRING 'BETERRABA   '
    BYTE 113,0,5,23

    STRING 'ALHO        '
    BYTE 114,0,6,19

    STRING 'CEBOLA      '
    BYTE 115,0,1,43

    STRING 'ERVILHA     '
    BYTE 116,0,1,42

    STRING 'LENTILHAS   '
    BYTE 117,0,2,19

    STRING 'TRIGO       '
    BYTE 118,0,0,95

    STRING 'MILHO       '
    BYTE 119,0,3,62

    STRING 'FAVAS       '
    BYTE 120,0,4,07

    STRING 'CASTANHAS   '
    BYTE 121,0,8,92

    STRING 'NOZ         '
    BYTE 122,0,18,39

    STRING 'AMENDOIM    '
    BYTE 123,0, 8,03

    STRING 'CAFE        '
    BYTE 124,0,20,25

;--------------------------------
;Periferico de saida
;--------------------------------
Display         EQU 100H    ;endereco do display

;--------------------------------
;Perifericos de entrada
;--------------------------------
ON_OFF          EQU 200H    ;botao de on/off
SEL_NR_MENU     EQU 201H    ;opcao selecionada
OK              EQU 202H    ;botao de OK
CHANGE          EQU 203H    ;botao de change
CANCEL          EQU 204H    ;botao de CANCEL
PESO            EQU 205H    ;peso do produto (em 205h é colocado a parte inteira , em 206h a parte decimal)
                            ;por exemplo: peso  2,23kg -> 205h - 2h  , 206h - 17h

CaracterVazio   EQU 20H     ;Caracter para limpar o display
COD_SEL         EQU 300H    ; endereço de memória para guardar o código de produto selecionado no menu da balança
PESO_SEL        EQU 301H    ; endereço de memória para guardar o peso do produto (301h- parte inteira , 302h- parte decimal)
PRECO           EQU 303H    ; endereço de memória para guardar o preço final calculado (303h - parte inteira, 304h - parte decimal)

;--------------------------------
;Opcoes MenuPrincipal
;--------------------------------
MBalanca        EQU 1
MRegistos       EQU 2
MLimpar         EQU 3   
MDesligar       EQU 4

;--------------------------------
;Opcoes MenuBalanca
;--------------------------------
MProduto        EQU 1
MPreco          EQU 2

StackPointer    EQU 500H

;-------------------------------
;Menus
;-------------------------------
PLACE 2000H
MenuPrincipal:
        String " MENU PRINCIPAL "
        String " 1 - Balança    "
        String " 2 - Registos   "
        String "----------------"
        String " 3 - Limpar     "
        String "     registos   "
        String " 4 - Desligar   "

PLACE 20A0H
MenuErro: 
        String "     ERRO       "
        String "                "
        String "   SELECIONE    "
        String "     UMA        "
        String "    OPCAO       "
        String "    VALIDA      "
        String "                "

PLACE 2150H
MenuBalancaInicial:
        String "      ---       "
        String "                "
        String " PESO: 0,0   kg "
        String "----------------"
        String " 1 - Escolher   "
        String "     Produto    "
        String " 2- Calc Preço  "

PLACE 2200H
MenuProdutos1:
        String "  SELECIONE     "
        String "100 - UVAS      "
        String "101 - MELANCIA  "
        String "102 - ANANÁS    "
        String "103 - KIWI      "
        String "104 - PÊSSEGO   "
        String "     1/5        " 

PLACE 2300H
MenuProdutos2:
        String "  SELECIONE     "
        String "105 - BANANA    "
        String "106 - MORANGO   "
        String "107 - FRAMBOESA "
        String "108 - LARANJA   "
        String "109 - TANGERINA "
        String "     2/5        "    

PLACE 2400H
MenuProdutos3:
        String "  SELECIONE     "
        String "110 - CENOURA   "
        String "111 - BATATA    "
        String "112 - NABO      "
        String "113 - BETERRABA "
        String "114 - ALHO      "
        String "     3/5        "  

PLACE 2500H
MenuProdutos4:
        String "  SELECIONE     "
        String "115 - CEBOLA    "
        String "116 - ERVILHA   "
        String "117 - LENTILHAS "
        String "118 - TRIGO     "
        String "119 - MILHO     "
        String "     4/5        "  

PLACE 2600H
MenuProdutos5:
        String "  SELECIONE     "
        String "120 - FAVAS     "
        String "121 - CASTANHAS "
        String "122 - NOZ       "
        String "123 - AMENDOIM  "
        String "124 - CAFÉ      "
        String "     5/5        " 

PLACE 2700H
MenuPreco:
        String "                "       ;aqui deve ser escrito o nome do produto 
        String "                " 
        String "Peso:           "
        String "        00,00 kg"
        String "Preço:          "
        String "     00,00EUR/kg"
        String "Total: 000,00EUR"

PLACE 2800H
MenuExcedido:
        String "                " 
        String "       PESO     " 
        String "     EXCEDIDO   "
        String "                "
        String "                "
        String "                "
        String "                "

PLACE 28A0H
MenuOverflow:
        String "                "       ;Menu quando ocorre overflow
        String "       PREÇO    " 
        String "       FINAL    "
        String "    MAIOR  QUE  "
        String "    PERMITIDO   "
        String "                "
        String "                "    

PLACE 2950H
MenuRegistos:
        String "      Registos  " 
        String "PROD PESO  PREÇO" 
        String "                "
        String "                "
        String "                "
        String "                "
        String "                "    

PLACE 0000H 
inicio: 
    MOV R0, ProgramaPrincipal
    JMP R0


PLACE 3000H
ProgramaPrincipal:
    MOV SP, StackPointer
    CALL LimpaDisplay       
    CALL LimpaPerifericos
    MOV R0, ON_OFF          ; R0 = 200H

VerificaLigado:
    MOVB R1, [R0]           ; R1 = valor do endereço ON_OFF(200H)
    CMP R1, 1               ; Compara o valor proveniente do botão ON_OFF com 1 para ver se está ligado
    JNE VerificaLigado      ; Repete novamente para verificar se está ligado

Ligado:
    MOV R3, MenuPrincipal   ; R3 = 2000H
    CALL MostraDisplay      ; Chama a rotina MostraDisplay de forma a imprimir o MenuPrincipal

Leitura_SEL_NR_MENU:
    MOV R0, SEL_NR_MENU     ; R0 = 201H
    MOVB R1, [R0]           ; R1 = valor no endereço 201H, (opção que foi selecionada)
    CMP R1, 0               ; Compara R1 com 0
    JEQ Leitura_SEL_NR_MENU ; Se R1 = 0 , salta para Leitura_SEL_NR_MENU (nenhuma opção selecionada)
    MOV R7, 0               ; R7 = 0 (indica que estamos no MenuPrincipal)
    CMP R1, MBalanca        ; Compara R1 com MBalanca (1)
    JEQ SELValida           ; Se R1 = 1, salta para SELValida (opção 1 foi selecionada)
    CMP R1, MRegistos       ; Compara R1 com MRegistos (2)
    JEQ SELValida           ; Se R1 = 2, salta para SELValida (opção 2 foi selecionada)
    CMP R1, MLimpar         ; Compara R1 com MLimpar (3)
    JEQ SELValida           ; Se R1 = 3, salta para SELValida (opção 3 foi selecionada)
    CMP R1, MDesligar       ; Compara R1 com MDesligar (4)
    JEQ SELValida           ; Se R1 = 4, salta para SELValida (opção 4 foi selecionada)
    CALL SELErro            ; Se foi selecionada uma opção diferente das possiveis, chama rotina SELErro
    CALL LimpaPerifericos   ; limpa os perifericos de forma a remover o SEL_NR_MENU inválido e o botao OK que foi pressionado
    JMP Ligado              ; Salta para Ligado, de forma a ser possivel selecionar outra opção

;-------------------------------
;Validação com OK (ou CANCEL)
;-------------------------------
ValidarOK:
    PUSH R0
    PUSH R1
    PUSH R2
    PUSH R3
    MOV R0, OK              ; R0 = 202H
    MOV R1, CANCEL          ; R1 = 204H

CicloOK:
    MOVB R2, [R0]           ; R2 = valor no endereço R0 (202H) 
    MOVB R3, [R1]           ; R3 = valor no endereço R1 (204H)
    CMP R2, 1               ; compara R2 com 1 (verifica se OK foi pressionado)
    JEQ Confirmado          ; Se R2 = 1, salta para Confirmado
    CMP R3, 1               ; Compara R3 com 1 (verifica se CANCEL foi pressionado)
    JEQ NaoConfirmado       ; Se R3 = 1, salta para NaoConfirmado
    JMP CicloOK             ; Recomeça o ciclo até algum botão ser pressionado

Confirmado:
    POP R3                  
    POP R2
    POP R1
    POP R0
    RET                     ; se OK foi pressionado retorna 

NaoConfirmado:
    POP R3
    POP R2
    POP R1
    POP R0
    CALL LimpaPerifericos
    CMP R7, 0       ; se R7=0, volta para Ligado
    JEQ Ligado
    CMP R7, 1       ; se R7=1, volta para SELBalanca
    JEQ SELBalanca
    RET             ; se R7 diferente de 0 ou 1 , retorna

;-------------------------------------------------------
;-------------------------------------------------------
CalculaTotal:
    ; R0 aponta para codigo na linha do produto na base de dados (xxxCH) definida na rotina anterior - ProcuraProduto
    ; Obtem o preço por kg da base de dados
    ADD R0, 2        ; R0= R0+2 , adiciona 2 a R2 de forma a mover para o endereço onde está o preço (xxxEH)
    MOVB R1, [R0]    ; R1= valor no endereço R0 (parte inteira do preço/kg)
    INC R0           ; R0 = R0+1 , move mais um endereço de forma a obter a parte decimal do preço (xxxFH)
    MOVB R2, [R0]    ; R2= valor no endereço R0 (parte decimal do preço/kg)

    ;Converte preço que está em euros para cêntimos
    ; (parte inteira * 100) + parte decimal
    MOV R3, 100      ; R3 = 100
    MUL R1, R3       ; R1= R1*R3 (parte inteira*100)
    ADD R1, R2       ; R1 = R1 + R2 , R1 = preço em centimos

    ; Obter peso que foi guardado na memória
    MOV R0, PESO_SEL    ; R0 = 301H (endereço onde foi guardado o peso)
    MOVB R2, [R0]       ; R2 = valor no endereço R0 (parte inteira do peso)
    INC R0              ; R0 = R0+1= 302H
    MOVB R3, [R0]       ; R3 = valor no endereço R0 (parte decimal do peso)

    MOV R4, 30          ; R4 = 30   
    CMP R2, R4          ; compara R2 com R4 (verifica se peso máximo foi atingido)
    JGE PesoExcedido    ; se peso for maior ou igual a 30kg , salta para PesoExcedido

    ; Converte parte decimal do peso para gramas, por exemplo 0.23kg = 230 gramas
    MOV R4, 10       ; R4 = 10
    MUL R3, R4       ; R3 = R3 * R4 = R3 * 10

    ; Cálculo total do peso com arrendondamento
    ; (parte inteira do peso * preço em centimos) 
    ;               + 
    ; (preço em centimos/1000 * parte decimal do peso)
    ;               + 
    ; ((preço em centimos % 1000 * parte decimal do peso + 500) / 1000 )

    MUL R2, R1       ; R2= R2*R1 (parte inteira do peso * preço em centimos)

    MOV R4, 1000     ; R4=1000
    MOV R5, R1       ; R5 = R1
    DIV R5, R4       ; R5 = R5/R4 = R5/1000
    MUL R5, R3       ; R5= R5*R3 (preço em centimos/1000 * parte decimal do peso)

    MOV R6, R1       ; R6 = R1
    MOD R6, R4       ; R6 = R6 % R4 = R6 % 1000
    MUL R6, R3       ; R6 = R6 * R3 (preço em centimos % 1000 * parte decimal do peso)

    ;Arrendondamento do preço para até duas casas decimais
    MOV R8, 500      ; R8 = 500
    ADD R6, R8       ; R6 = R6 + R8 = R6 + 500
    DIV R6, R4       ; R6 = R6/1000

    ;Somar todos os valores obtidos de forma a ter o preço final
    ADD R5, R6      ; R5 = R5+R6
    ADD R2, R5      ; R2 = R2+R5 (R2 = preço final em cêntimos)

    MOV R8, 0       ; R8 = 0
    CMP R2, R8      ; compara R2 com 0 (verifica se o preço final está negativo, ou seja, ocorreu overflow)
    JLT Overflow    ; se R2 menor que 0, salta para Overflow

    RET             ; se preço foi calculado corretamente, retorna 

PesoExcedido:
    ;mostra no display o MenuExcedido
    MOV R3, MenuExcedido 
    CALL MostraDisplay
    ; espera por botão de OK
    CALL ValidarOK
    ;pula para SELBalanca novamente
    JMP SELBalanca

Overflow:
    ;mostra no display o MenuOverflow
    MOV R3, MenuOverflow
    CALL MostraDisplay
    ; espera por botão de OK
    CALL ValidarOK
    ;pula para SELBalanca novamente
    JMP SELBalanca

;-------------------------------
;Redireciona para a rotina selecionada (apenas para opções válidas)
;-------------------------------
SELValida:
    CALL ValidarOK          ; aguarda confirmação do botão OK
    CALL LimpaPerifericos   ; limpa perifericos antes de avançar para o proximo menu
    ;vai saltar para  a rotina selecionada pela opção
    CMP R1, MBalanca
    JEQ SELBalanca
    CMP R1, MRegistos
    JEQ SELRegistos
    CMP R1, MLimpar
    JEQ SELLimpar
    CMP R1, MDesligar
    JEQ Desligar
    CMP R2, MProduto
    JEQ SELProduto
    CMP R2, MPreco
    JEQ CalculaPreco

SELValidaBalanca:
    CALL LeituraPeso        ; Faz a leitura do peso
    JMP SELValida           ; Salta para SELValida

;-------------------------------
;Usar Balança
;-------------------------------
SELBalanca:
    ; mostra MenuBalancaInicial no display
    MOV R3, MenuBalancaInicial
    CALL MostraDisplay
    ;atualiza o código guardado na memória no display 
    CALL AtualizaCodigo
    CALL LimpaPerifericos

LeituraBalanca_SEL_NR_MENU:
    ; Se botão de Cancel for pressionado volta para Ligado (MenuPrincipal)
    MOV R0, CANCEL
    MOVB R1, [R0]
    CMP R1, 1
    JEQ Ligado

    MOV R1, SEL_NR_MENU     ; R1 = 201H
    MOVB R2, [R1]           ; R2 = valor no endereço R1 (opção selecionada)
    CMP R2, 0               ; compara R2 com 0 (nenhuma opção foi selecionada)
    JEQ LeituraBalanca_SEL_NR_MENU      ;Refaz o ciclo até ter uma opção selecionada
    MOV R7, 1               ; R7 = 1 (indica que estamos no Menu da Balanca)
    CMP R2, MProduto        ; compara R2 com MProduto (1) (verifica se opção 1 foi selecionada)
    JEQ SELValida           ; se R2 = 1 , salta para SELValida
    CMP R2, MPreco          ; compara R2 com MPreco (2)
    JEQ SELValidaBalanca            ; se R2 = 2 , salta para SELValidaBalanca (rotina SELValida + LeituraPeso)
    CALL SELErro            ; Se foi selecionada uma opção diferente das possiveis, chama rotina SELErro
    CALL LimpaPerifericos   ; limpa os perifericos de forma a remover o SEL_NR_MENU inválido e o botao OK que foi pressionado
    JMP SELBalanca          ; Retorna para SELBalanca, de forma a ser possivel selecionar outra opção
;------------------------------
; Calcula o preço total
;------------------------------
CalculaPreco:
    CALL ProcuraProduto     
    CALL CalculaTotal
    CALL CentimosParaEuros
    CALL MostraPrecoFinal

    MOV R7, 1               ; R7 = 1 (indica que estamos no Menu da Balanca)
    CALL ValidarOK          ; espera botão ok

    ; se foi pressionado ok, guarda em registo
    MOV R1,10H              ; R1=10H (endereço inicial onde serão colocados os registos)

ProximoEspaco:
    MOVB R2, [R1]       ; R2 = valor no endereço R1
    CMP R2, 0           ; compara R2 com 0 (verifica se o endereço está vazio)
    JEQ GuardaRegisto   ; se estiver vazio, salta para GuardaRegisto

    ; se estiver completo pula para a próxima linha
    MOV R5, 10H        ; R5 = 10H
    ADD R1, R5         ; R1 = R1 + R5 = R1 + 10H
    MOV R4, 60H        ; R4 = 60H
    CMP R1, R4         ; compara R1 com R4 (verifica se passou do ultimo endereço disponivel para registos)
    JGE ReiniciaRegistos ; se R1 for maior ou igual a 60H , salta para ReiniciaRegistos
    JMP ProximoEspaco   ; repete o ciclo até encontrar uma linha vazia

ReiniciaRegistos:
    MOV R1, 10H         ; Reinicia no início (vai sobrescrever registos antigos)

GuardaRegisto:
    ; Copia os 5 bytes a partir de 300H (COD_SEL e restantes)
    MOV R0, COD_SEL     ; R0 = 300H 
    MOV R2, 5           ; R2 = 5 (vai copiar 5 bytes)

CopiaRegisto:
    MOVB R3, [R0]       ; R3 = valor no endereço R0
    MOVB [R1], R3       ; escreve no endereço R1, o valor de R3
    INC R0              ; R0 = R0 + 1
    INC R1              ; R1 = R1 + 1
    DEC R2              ; R2 = R2 - 1
    JNZ CopiaRegisto    ; enquanto R2 diferente de 0, repete o ciclo 

    CALL LimpaMemoria   ; limpa os dados do produto pesado
    JMP SELBalanca      ; volta para SELBalanca
;-------------------------------
;Mostrar historico de registos
;-------------------------------
SELRegistos:
    ; mostra MenuRegistos no display
    MOV R3, MenuRegistos    
    CALL MostraDisplay

    MOV R4, 10h         ; R4 = 10H (endereço inicial onde estão os registos)
    MOV R5, 120H        ; R5 = 120H (endereço onde serão exibidos os dados do registo)

ProximoRegisto:
    MOVB R6, [R4]       ; R6 = valor no endereço R4
    CMP R6,0            ; compara R6 com 0 (verifica se o registo está vazio)
    JEQ SaltaProximo    ; se R6 igual a 0 , salta para SaltaProximo

    MOV R10,R6          ; R10 = R6
    CALL MostraCodigoRegisto    ; exibe o codigo no display

    MOV R8, CaracterVazio   ; R8 = 20H
    MOVB [R5],R8            ; coloca um espaço vazio no display, depois do código
    INC R5                  ; R5 = R5 + 1

    MOV R3, R4              ; R3 = R4
    ADD R3,1                ; R3 = R3 + 1
    MOVB R0, [R3]           ; R0 = valor no endereço R3 (parte inteira do peso)
    MOV R3, R4              ; R3 = R4
    ADD R3, 2               ; R3 = R3 + 2
    MOVB R9, [R3]           ; R9 = valor no endereço R3 (parte decimal do peso)
    CALL MostraPesoRegisto  ; exibe o peso no display

    MOVB [R5], R8           ; coloca um espaço vazio no display, depois do peso
    INC R5                  ; R5 = R5 + 1

    MOV R3, R4              ; R3 = R4
    ADD R3, 3               ; R3 = R3 + 3
    MOVB R0, [R3]           ; R0 = valor no endereço R3 (parte inteira do preço final)
    MOV R3, R4              ; R3 = R4
    ADD R3, 4               ; R3 = R3 + 4
    MOVB R9, [R3]           ; R9 = valor no endereço R3 (parte decimal do preço final)
    CALL MostraPrecoRegisto ; exibe preço final no display

SaltaProximo:
    MOV R8, 10H             ; R8 = 10H
    MOV R9, 60H             ; R9 = 60H
    ADD R4, R8              ; R4 = R4 + R8 (passa para próximo registo)
    CMP R4, R9              ; compara R4 com 60H (verifica se já atingiu o ultimo registo)
    JGE FimSELRegistos      ; se R4 maior ou igual a 60h , salta para FimSELRegistos
    JMP ProximoRegisto      ; volta para ProximoRegisto, de forma a escrever o proximo registo no display

FimSELRegistos:
    CALL ValidarOK          ;espera por OK
    JMP Ligado              ;volta para Ligado (MenuPrincipal)

;-------------------------------
;Limpar Registos
;-------------------------------
SELLimpar:
    MOV R7,0                ; R7 = 0
    CALL ValidarOK          ; espera por ok
    MOV R0, 10h             ; R0 = 10H
    MOV R1, 50h             ; R1 = 50H

CicloLimparRegistos:
    MOV R2,0                ; R2 = 0
    MOVB [R0],R2            ; zera o valor no endereço R0
    INC R0                  ; R0 = R0 + 1
    DEC R1                  ; R1 = R1 - 1
    JNZ CicloLimparRegistos ; recomeça o ciclo até limpar todos os registros
    JMP Ligado              ; volta para Ligado (MenuPrincipal)

;-------------------------------
;Desliga Balança
;-------------------------------
Desligar:
    CALL LimpaDisplay       ; coloca o display vazio
    RET                     ; retorna para o inicio do programa

;-------------------------------
;Rotina para Selecionar Produto
;-------------------------------
SELProduto:
    MOV R4, 1               ; R4 = 1 , página inicial dos produtos é a pagina 1

MostrarProdutos:
    CMP R4, 1               ; compara R4 com 1 
    JEQ MenuPagina1         ; se R4 = 1, mostra MenuProdutos1
    CMP R4, 2               ; compara R4 com 2
    JEQ MenuPagina2         ; se R4 = 2, mostra MenuProdutos2
    CMP R4, 3               ; compara R4 com 3
    JEQ MenuPagina3         ; se R4 = 3, mostra MenuProdutos3
    CMP R4, 4               ; compara R4 com 4
    JEQ MenuPagina4         ; se R4 = 4, mostra MenuProdutos4
    CMP R4, 5               ; compara R4 com 5
    JEQ MenuPagina5         ; se R4 = 5, mostra MenuProdutos5

;-------------------------------
;Menus de páginas de Produtos
;-------------------------------
MenuPagina1:
    ;mostra MenuProdutos1 no display
    MOV R3, MenuProdutos1   ; R3 = 2200H
    CALL MostraDisplay
    JMP VerificaProdutoSelecionado ;verifica se algum produto foi selecionado

MenuPagina2:
    ;mostra MenuProdutos2 no display
    MOV R3, MenuProdutos2   ; R3 = 2300H
    CALL MostraDisplay
    JMP VerificaProdutoSelecionado ;verifica se algum produto foi selecionado

MenuPagina3:
    ;mostra MenuProdutos3 no display
    MOV R3, MenuProdutos3   ; R3 = 2400H
    CALL MostraDisplay
    JMP VerificaProdutoSelecionado    ;verifica se algum produto foi selecionado

MenuPagina4:
    ;mostra MenuProdutos4 no display
    MOV R3, MenuProdutos4   ; R3 = 2500H
    CALL MostraDisplay
    JMP VerificaProdutoSelecionado ;verifica se algum produto foi selecionado

MenuPagina5:
    ;mostra MenuProdutos5 no display
    MOV R3, MenuProdutos5   ; R3 = 2600H
    CALL MostraDisplay
    JMP VerificaProdutoSelecionado ;verifica se algum produto foi selecionado

;-------------------------------
;Verifica se foi digitado o codigo de algum produto
;Muda a pagina de produtos se CHANGE estiver a 1
;Armazena o codigo do produto selecionado
;-------------------------------
VerificaProdutoSelecionado:
    MOV R0, CHANGE          ; R0 = 203H
    MOV R1, SEL_NR_MENU     ; R1 = 201H

Ciclo_VerificaProdutoSelecionado:
    MOVB R2, [R1]           ; R2 = valor no endereço R1 
    CMP R2, 0               ; compara R2 com 0 (nenhum produto foi selecionado)
    JNE VerificaCodigoValido; Se R2 for diferente de 0 , salta para VerificaCodigoValido (foi selecionado um codigo)

    MOVB R3, [R0]           ; R3 = valor no endereço R0
    CMP R3, 1               ; compara R3 com 1 (verifica se botão de change foi pressionado)
    JNE Ciclo_VerificaProdutoSelecionado    ;retorna o ciclo até um produto ser selecionado ou change pressionado

    MOV R5, 0               ; R5 = 0
    MOVB [R0], R5           ; coloca CHANGE a 0
    ADD R4, 1               ; R4 = R4 + 1 (vai mudar para próxima página de produtos)
    CMP R4, 5               ; compara R4 com 5 (verifica se chegou á ultima página)
    JLE MostrarProdutos     ;se R4 for menor ou igual a 5, salta para MostrarProdutos
    MOV R4, 1               ; R4 = 1 , se chegou á ultima página retorna para a primeira página
    JMP MostrarProdutos     ; salta para MostrarProdutos

VerificaCodigoValido:
    MOV R5, 99              ; R5 = 99
    CMP R2, R5              ; compara R2 com 99 
    JLE CodigoInvalido      ; se R2 for menor ou igual a 99, salta para CodigoInvalido

    MOV R5, 125             ; R5 = 125
    CMP R2, R5              ; compara R2 com 125 
    JGE CodigoInvalido      ; se R2 for maior ou igual a 125, salta para CodigoInvalido

    MOV R0, COD_SEL         ; R0 = 300H
    MOVB [R0], R2           ; guarda o código em R0

    CALL LimpaPerifericos
    JMP SELBalanca          ; volta para SELBalanca

CodigoInvalido: 
    CALL SELErro            ; mostra mensagem de erro

    CALL LimpaPerifericos
    JMP SELBalanca          ; volta para SELBalanca
;-------------------------------
;Atualiza o codigo no menu da Balança
;-------------------------------
AtualizaCodigo:
    MOV R0, COD_SEL         ; R0 = 300h
    MOVB R10, [R0]          ; R10 = valor no endereço R0

    ;verifica se é codigo válido antes de mostrar no display
    CMP R10, 0              
    JEQ FimAtualizaCodigo
    MOV R5, 99
    CMP R10, R5
    JLE FimAtualizaCodigoComErro
    MOV R5,125
    CMP R10,R5
    JGE FimAtualizaCodigoComErro

    PUSH R0
    PUSH R1
    PUSH R2

    MOV R2, R10             ; R2 = R10 = código de produto selecionado  
    ;Converte algarismo das centenas do código para ASCII         
    MOV R3, 100             
    DIV R2, R3             
    MOV R3, 30H
    ADD R2, R3 

    MOV R0, R10             ; R0 = código de produto selecionado  
    MOV R3, 100             
    MOD R0, R3              ; R0 = R0 % R3
    ; converte algarismo das dezenas e unidades do código para ASCII
    CALL ConverteASCII    ; R0 = dezena (ASCII), R1 = unidade (ASCII)

    ;Imprimir no display
    MOV R4, 0106H           ; R4 = 0106H , endereço onde será colocado o algarismo da centena do codigo do produto
    MOVB [R4], R2           ; em 0106H , irá colocar o valor R2 (centena)
    INC R4                  ; incrementa 1 , 0106H + 1 = 0107H
    MOVB [R4], R0           ; em 0107h, irá colocar o valor de R0 (dezena)
    INC R4                  ; incrementa 1 , 0107H + 1 = 0108H
    MOVB [R4], R1           ; em 0108h, irá colocar o valor de R1 (unidade)

    POP R2
    POP R1
    POP R0

FimAtualizaCodigo:
    RET

FimAtualizaCodigoComErro:
    CALL SELErro
    RET
;------------------------------
;Faz a leitura do peso do produto
;------------------------------
LeituraPeso:
    PUSH R0
    PUSH R1
    PUSH R2
    PUSH R3

    ;Lê entradas
    MOV R0, PESO            ; R0 = 205H
    MOVB R2, [R0]           ; R2 = valor no endereço R0 (205h) (parte inteira do peso)
    INC R0                  ; 205h + 1= 206h 
    MOVB R3, [R0]           ; R3 = valor no endereço 206h (parte decimal do peso)

    ;Guarda peso na memória
    MOV R0, PESO_SEL        ; R0 = 301H
    MOVB [R0],R2            ; coloca em R0, o valor de R2 (parte inteira do peso)
    INC R0                  ; R0 = R0 + 1 
    MOVB [R0],R3            ; coloca em R0 (302H), o valor de R3 (parte decimal do peso)


    CMP R2, 0               ; compara R2 com 0 (verifica se parte inteira do peso é 0)
    JNE Continua            ; se diferente de 0, salta para Continua (peso pode ser apenas gramas)

    CMP R3,0                ; compara R3 com 0 (verifica se parte decimal do peso é 0)
    JEQ PesoZero            ; peso é 0,00 kg , salta para PesoZero
    
    JMP Continua            ; salta para Continua

Continua:
    CALL AtualizaPeso       ;atualiza o peso no display

    POP R3
    POP R2
    POP R1
    POP R0
    RET

PesoZero:
    POP R3
    POP R2
    POP R1
    POP R0
    RET

;-------------------------------
; Atualiza o Peso no Display
;-------------------------------
AtualizaPeso:
    PUSH R0
    PUSH R1
    PUSH R2
    PUSH R3
    PUSH R4

    ; parte inteira do peso
    MOV R0, R2          ; R0 = R2 (parte inteira do peso)
    ; converte para ASCII
    CALL ConverteASCII    ; R0 = dezena (ASCII), R1 = unidade (ASCII)  
    MOV R4, 0126h           ; R4 = 126H (onde será escrito o peso)
    MOVB [R4], R0           
    INC R4                  ; R4 = R4 + 1 
    MOVB [R4], R1           
    INC R4                  ; R4 = R4 + 1 

    ;repete o mesmo mas para a parte decimal do peso
    MOV R0, R3              
    CALL ConverteASCII      
    INC R4                  
    MOVB [R4], R0           
    INC R4                  
    MOVB [R4], R1           

    POP R4
    POP R3
    POP R2
    POP R1
    POP R0
    RET

;----------------------
ProcuraProduto:
    MOV R0, 1000H       ; R0 = 1000H (endereço onde começa a base de dados)
    MOV R1, COD_SEL     ; R1 = 300H
    MOVB R1, [R1]       ; escreve em R1, o código do produto selecionado

CicloProcuraCodigo:
    MOV R2, 0CH         ; R2 = 0CH
    ADD R0, R2          ; R0 = R0 + R2 (porque todos os códigos estão em xxxCh)
    MOVB R3, [R0]       ; R3 = valor no endereço R0
    CMP R1, R3          ; compara R1 com R3 (verifica se o código selecionada e o da linha da base de dados são os mesmos)
    JEQ ProdutoEncontrado   ; se forem iguais , salta para ProdutoEncontrado

    SUB R0, R2          ; R0 = R0 - R2 (volta para o inicio da linha)
    MOV R4, 10H         ; R4 = 10h
    ADD R0, R4          ; R0 = R0 + R4 = R0 + 10H (avança para próxima linha)
    JMP CicloProcuraCodigo  ; repete o ciclo até encontrar o código selecionado na base de dados

ProdutoEncontrado:
    ; R0 aponta ao endereço do codigo na linha do produto na base de dados, será usado pela  proxima rotina
    RET
;-------------------------------------------------------
MostraPrecoFinal:
    ; mostra o MenuPreco no display
    MOV R3, MenuPreco
    CALL MostraDisplay

	;atualiza o display com os dados 
    CALL MostraNomeProduto
    CALL MostraPesoDisplay
    CALL MostraPrecoKgDisplay
    CALL MostraPrecoTotalDisplay
    RET

;------------------------------
;Mostra o nome do produto no display
;------------------------------
MostraNomeProduto:
   CALL ProcuraProduto
   ; R0 aponta ao endereço do codigo na linha do produto na base de dados
   MOV R4, 0CH			; R3 = 0CH
   SUB R0, R4			; R0 = R0 - R4
   MOV R1, Display		; R1= 100H
   MOV R2, 0CH			; R2 = 0CH
CopiaNome:
    MOVB R3, [R0]		;R3 = valor no endereço R0
    MOVB [R1], R3		;escreve no endereço R1, o valor de R3
    INC R0				; R0 = R0 + 1
    INC R1				; R1 = R1 + 1
    DEC R2				; R2 = R2 - 1
    JNZ CopiaNome		; repete o ciclo até ter copiado todo o nome do produto
    RET

;------------------------------
;Mostra peso no display
;------------------------------
MostraPesoDisplay:
	;obtem o parte inteira do peso da memoria
    MOV R4, PESO_SEL
    MOVB R0, [R4]
	;converte para ascii
    CALL ConverteASCII
	
	;escreve no display
    MOV R3, 0138H
    MOVB [R3], R0
    INC R3
    MOVB [R3], R1

	;obtem o parte decimal do peso da memoria
    INC R4
    MOVB R0, [R4]
	;converte para ascii
    CALL ConverteASCII
	
	;escreve no display
    MOV R3, 013BH
    MOVB [R3], R0
    INC R3
    MOVB [R3], R1
	
    RET

;-----------------------------
;mostra preço/kg no display
;-----------------------------
MostraPrecoKgDisplay:
    CALL ProcuraProduto
	
	;obtem a parte inteira do preço/kg do produto
    ADD R0,2                ; adiciona 2 a R0, de forma a obter preço
    MOV R4,R0               ; R4 = R0 (guarda em R4 o endereço R0)
    MOVB R0,[R4]            
    CALL ConverteASCII
	
	;imprime no display
    MOV R3, 0155h
    MOVB [R3], R0
    INC R3
    MOVB [R3],R1

	;obtem a parte decimal do preço/kg do produto
    INC R4
    MOVB R0,[R4]
    CALL ConverteASCII
	
	;imprime no display
    MOV R3, 0158H
    MOVB [R3], R0
    INC R3
    MOVB [R3],R1
	
    RET

;--------------------------
;Mostra preço final no display
;-------------------------
MostraPrecoTotalDisplay:
    MOV R4, PRECO
    MOVB R0, [R4]

   ; converte algarismo das centenas para ASCII
    MOV R2, R0                ; cópia de R0 para R2
    MOV R3, 100
    DIV R2, R3                ; R2 = centena
    MOV R3, 30H
    ADD R2, R3                ; converte centena para ASCII

	; converte dezena e unidade para ascii
    MOV R3, 100
    MOD R0, R3                ; R0 = valor entre 0–99
    CALL ConverteASCII        ; converte para ASCII: R0 = dezena, R1 = unidade

	;imprime no display
    MOV R3, 0167H
    MOVB [R3], R2
    INC R3
    MOVB [R3], R0
    INC R3
    MOVB [R3], R1

	; converte parte decimal do preço/kg para ascii
    INC R4
    MOVB R0, [R4]
    CALL ConverteASCII
	
	;imprime no display
    MOV R3, 016BH
    MOVB [R3], R0
    INC R3
    MOVB [R3], R1
    RET
;-------------------------------
;ROTINA ERRO (SELECIONOU OPÇÃO INVALIDA)
;-------------------------------
SELErro:
    PUSH R0
    PUSH R1
    PUSH R3 
    
    ; mostra MenuErro no display
    MOV R3, MenuErro        ; R3 = 20A0H
    CALL MostraDisplay      ; chama rotina MostraDisplay
    MOV R0, OK              ; R0 = 202H

CicloErro:
    ;espera botão de ok
    MOVB R1, [R0]           ; R1 = valor no endereço R0 (202H)
    CMP R1,1                ; Compara valor de R1 com 1
    JNE CicloErro           ; se R1 diferente de 1, recomeça o ciclo Erro

    POP R2
    POP R1
    POP R0
    RET

;-----------------------------------------
; Converte preço em centimos (R2) para:
;   R3 = parte inteira
;   R4 = parte decimal
;-----------------------------------------
CentimosParaEuros:
    MOV R1, 100       ; R1 = 100

    ; Parte inteira em euros
    MOV R3, R2          
    DIV R3, R1        ; R3 = R0 / 100 (parte inteira)

    ; Parte decimal em centimos
    MOV R4, R2
    MOD R4, R1        ; R4 = R0 % 100 (parte decimal)

    ; Armazenar R3 e R4 em memória
    MOV R0, PRECO     
    MOVB [R0], R3     ; armazena parte inteira
    INC R0
    MOVB [R0], R4     ; armazena parte decimal
    RET

;-------------------------------
;Converte valor entre 0 e 99 para ASCII
;-------------------------------
ConverteASCII:
    PUSH R2

    ;R0 contém um número definida na rotina anterior
    MOV R1, R0              ; R1 = R0   , copiamos o valor de R0 em R1 para operações futuras
    MOV R2, 10              ; R2 = 10
    DIV R0, R2              ; R0/10    , R0 = quociente -> algarismo da dezena
    MOD R1, R2              ; R1%10     , R1 = resto -> algarismo da unidades
    MOV R2, 30H
    ADD R0, R2             ;converte dezenas para ASCII
    ADD R1, R2             ; converte unidades para ASCII
    POP R2
    RET

;-------------------------------
;Mostra Display (Saida)
;-------------------------------
MostraDisplay:
    PUSH R0
    PUSH R1
    PUSH R2
    MOV R0, Display         ; R0 = 100H
    MOV R1, 111             ; 7 * 16 = 112 caracteres vazios (20H) (Como começa em 0, adicionamos 112-1)
    ADD R1, R0              ; R1 = R0 + 111 = 100H + 111 = 16FH

CicloDisplay:
    MOV R2, [R3]            ; R2 = valor do endereço de R3
    MOV [R0], R2            ; O valor em 100H = R2
    ADD R3, 2               ; R3 = R3 + 2 
    ADD R0, 2               ; R0 = 100H + 2 = 102H
    CMP R0, R1              ; Verifica se o menu já foi todo copiado para o display 
    JLE CicloDisplay        ; Repete o ciclo até ter todo o MenuPrincipal exibido no Display
    POP R2
    POP R1
    POP R0
    RET

;------------------------
;Mostra o codigo do MenuRegistos
;-----------------------
MostraCodigoRegisto:
    PUSH R0
    PUSH R1
    PUSH R2
    PUSH R3
    PUSH R4

	;converte centena para ascii
    MOV R2, R10
    MOV R3, 100
    DIV R2, R3
    MOV R4, 30H
    ADD R2, R4             ; Centena ASCII

	;converte dezena e unidade para ascii
    MOV R0, R10
    MOD R0, R3
    CALL ConverteASCII      ; R0 = dezena ASCII, R1 = unidade ASCII

	;imprime no display
    MOVB [R5], R2
    INC R5
    MOVB [R5], R0
    INC R5
    MOVB [R5], R1
    INC R5

    POP R4
    POP R3
    POP R2
    POP R1
    POP R0
    RET

;------------------------
;Mostra o peso do MenuRegistos
;-----------------------

MostraPesoRegisto:
    PUSH R0
    PUSH R1
    PUSH R2
    
	;converte parte inteira do peso para ascii
    CALL ConverteASCII
	
	;imprime no display
    MOVB [R5], R0
    INC R5
    MOVB [R5], R1
    INC R5
	
	;coloca uma virgula
    MOV R6, 2CH
    MOVB [R5],R6
    INC R5

	;converte parte decimal do peso para ascii
    MOV R0, R9    
    CALL ConverteASCII
	
	
    MOVB [R5], R0
    INC R5
    MOVB [R5], R1
    INC R5

    POP R2
    POP R1
    POP R0
    RET

;------------------------
;Mostra o preço do MenuRegistos
;-----------------------
MostraPrecoRegisto:
    PUSH R0
    PUSH R1
    PUSH R2
    PUSH R3
    PUSH R4

	;converte centena do parte inteira do preço para ascii
    MOV R2, R0
    MOV R3, 100
    DIV R2, R3
    MOV R4, 30H
    ADD R2, R4            ; Centena ASCII
	
	;dezena e unidade para ascii
    MOD R0, R3
    CALL ConverteASCII      ; R0 = dezena ASCII, R1 = unidade ASCII
	
    MOVB [R5], R2
    INC R5
    MOVB [R5], R0
    INC R5
    MOVB [R5], R1
    INC R5

	;coloca uma virgula
    MOV R6, 2CH
    MOVB [R5], R6
    INC R5

	;converte parte decimal do preço total para ascii
    MOV R0, R9              
    CALL ConverteASCII
	
    MOVB [R5], R0
    INC R5
    MOVB [R5], R1
    INC R5

    POP R4
    POP R3
    POP R2
    POP R1
    POP R0
    RET


;---------------------------
;Limpa a memoria (dados obtidos na pesagem atual)
;---------------------------
LimpaMemoria:
    PUSH R0
    PUSH R1
    MOV R0, COD_SEL
    MOV R1, 5
    MOV R2,0
LimpaLoop:
    MOVB [R0], R2
    INC R0
    DEC R1
    JNZ LimpaLoop
    POP R1
    POP R0
    RET

;-------------------------------
;LIMPA PERIFERICOS DE ENTRADA
;-------------------------------
LimpaPerifericos:
    PUSH R0
    PUSH R1
    PUSH R2
    PUSH R3
    PUSH R4
    PUSH R5
    PUSH R6
    PUSH R7
    MOV R0, ON_OFF          ; R0 = 200H
    MOV R1, SEL_NR_MENU     ; R1 = 201H
    MOV R2, OK              ; R2 = 202H
    MOV R3, CHANGE          ; R3 = 203H
    MOV R4, CANCEL          ; R4 = 204H
    MOV R5, PESO            ; R5 = 205H
    MOV R6, R5              ; R6 = R5 = 205H
    INC R6                  ; R6= 205H +1 = 206H
    MOV R7, 0               ; R7 = 0 
    MOVB [R0], R7           ; zera o valor no endereço 200H    
    MOVB [R1], R7           ; zera o valor no endereço 201H      
    MOVB [R2], R7           ; zera o valor no endereço 202H 
    MOVB [R3], R7           ; zera o valor no endereço 203H   
    MOVB [R4], R7           ; zera o valor no endereço 204H      
    MOVB [R5], R7           ; zera o valor no endereço 205H 
    MOVB [R6], R7           ; zera o valor no endereco 206h
    POP R7
    POP R6
    POP R5
    POP R4
    POP R3
    POP R2
    POP R1
    POP R0
    RET             

;-------------------------------
;LIMPA DISPLAY / LIMPA PERIFERICO DE SAIDA
;-------------------------------
LimpaDisplay:
    PUSH R0
    PUSH R1
    PUSH R2
    MOV R0, Display         ; R0 = 100H 
    MOV R1, 111             ; 7 * 16 = 112 caracteres vazios (20H) (Como começa em 0, adicionamos 112-1)
    ADD R1, R0              ; R1 = R0 + 111 = 100H + 111 = 16FH

CicloLimpa:
    MOV R2, CaracterVazio   ; R2 = 20H (caracter vazio)
    MOVB [R0], R2           ; Escreve no endereço R0(100H) , o valor de R2 (20H)
    ADD R0, 1               ; Incrementa um no endereço de forma a preencher todas as posições
    CMP R0, R1              ; Compara R0 com R1
    JLE CicloLimpa          ; Se R0 <= R1 , então refaz o ciclo  (101H <= 170H -> True , logo refaz o ciclo)
    POP R2
    POP R1
    POP R0
    RET
