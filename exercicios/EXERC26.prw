#include 'protheus.ch'
#include 'parmtype.ch'
#include "fwmvcdef.ch"

/*/{Protheus.doc} EXERC26
Uso do parambox
@type function
/*/
User Function EXERC26()
Local aPergs   := {}
Local cArquivo := Space(100)
Local cProdDe  := Space(TamSX3('B1_COD')[01])
Local cProdAt  := Space(TamSX3('B1_COD')[01])
Local dDataDe  := FirstDate(Date())
Local dDataAt  := LastDate(Date())
Local nQuant   := 0
Local nValor   := 0
Local nTipo    := 1
Local nVinc    := 1

pergunte("DAPIMG",.T.)
 
aAdd(aPergs, {1, "Arquivo",     cArquivo, "",             ".T.",        "",    ".T.", 120, .T.})
aAdd(aPergs, {1, "Produto De",  cProdDe,  "",             ".T.",        "SB1", ".T.", 80,  .F.})
aAdd(aPergs, {1, "Produto Até", cProdAt,  "",             ".T.",        "SB1", ".T.", 80,  .T.})
aAdd(aPergs, {1, "Data De",  dDataDe,  "",             ".T.",        "",    ".T.", 80,  .F.})
aAdd(aPergs, {1, "Data Até", dDataAt,  "",             ".T.",        "",    ".T.", 80,  .T.})
aAdd(aPergs, {1, "Qtde",        nQuant,   "@E 9,999",     "Positivo()", "",    ".T.", 80,  .F.})
aAdd(aPergs, {1, "Valor",       nValor,   "@E 99,999.99", "Positivo()", "",    ".T.", 80,  .F.})
aAdd(aPergs, {2, "Tipo Importação",               nTipo, {"1=Pré Nota",              "2=Classificação em Documento de Entrada"},     122, ".T.", .F.})
aAdd(aPergs, {2, "Vincula Pedido de Compra",      nVinc, {"1=Sim (Automaticamente)", "2=Não"},                                       090, ".T.", .F.})
 
If ParamBox(aPergs, "Informe os parâmetros")
    Alert(MV_PAR01)
    Alert(MV_PAR02)
    Alert(MV_PAR03)
    Alert(MV_PAR04)
    Alert(MV_PAR05)
    Alert(MV_PAR06)
    Alert(MV_PAR07)
    Alert(MV_PAR08)
    Alert(MV_PAR09)
EndIf
fParam2()
return

Static Function fParam2
    Local aPergs   := {}
    Local cCodRec  := space(08)
    Local cRecDest := space(08)
    Local cArquivo := padr("",150)
    Local aRet	   := {}
 
    aAdd( aPergs ,{1,"Campo bloqueado",cCodRec,"@",".F.",,".F.",40,.F.})
    aAdd( aPergs ,{1,"Campo texto",cRecDest,"@!","!Empty(mv_par02)",,".T.",40,.T.})
    aAdd( aPergs ,{6,"Arquivo",cArquivo,"",,"", 90 ,.T.,"Arquivos .CSV |*.CSV","C:\"})
    aAdd( aPergs ,{2,"Combobox","Não",{"Sim", "Não" },60,"",.T.})
 
    If ParamBox(aPergs ,"Exemplo",aRet)
        alert("campo informado:"+aRet[2])
    Else
        alert("Processo cancelado")
    EndIf
Return .T.

/*

Parametros ExpA1 : Array contendo os parametros 
[1] Tipo do parametro - 
1 - MsGet 
[2] : Descricao 
[3] : String contendo o inicializador do campo 
[4] : String contendo a Picture do campo 
[5] : String contendo a validacao 
[6] : Consulta F3 
[7] : String contendo a validacao When 
[8] : Tamanho do MsGet 
[9] : Flag .T./.F. Parametro Obrigatorio ? 
 
2 - Combo 
[2] : Descricao 
[3] : Numerico contendo a opcao inicial do combo 
[4] : Array contendo as opcoes do Combo 
[5] : Tamanho do Combo 
[6] : Validacao 
[7] : Flag .T./.F. Parametro Obrigatorio ? 
 
3 - Radio 
[2] : Descricao 
[3] : Numerico contendo a opcao inicial do Radio 
[4] : Array contendo as opcoes do Radio 
[5] : Tamanho do Radio 
[6] : Validacao 
[7] : Flag .T./.F. Parametro Obrigatorio ? 
[8] : String contendo a validacao When 
 
4 - CheckBox ( Com Say ) 
[2] : Descricao 
[3] : Indicador Logico contendo o inicial do Check 
[4] : Texto do CheckBox 
[5] : Tamanho do Radio 
[6] : Validacao 
[7] : Flag .T./.F. Parametro Obrigatorio ? 
 
5 - CheckBox ( linha inteira ) 
[2] : Descricao 
[3] : Indicador Logico contendo o inicial do Check 
[4] : Tamanho do Radio 
[5] : Validacao 
[6] : Flag .T./.F. Parametro Obrigatorio ? 
 
6 - File 
[2] : Descricao 
[3] : String contendo o inicializador do campo 
[4] : String contendo a Picture do campo 
[5] : String contendo a validacao 
[6] : String contendo a validacao When 
[7] : Tamanho do MsGet 
[8] : Flag .T./.F. Parametro Obrigatorio ? 
[9] : Texto contendo os tipos de arquivo Ex.: "Arquivos .CSV |*.CSV" 
[10]: Diretorio inicial do cGetFile 
[11]: PARAMETROS do cGETFILE 
[12]: Se .T. apresenta árvore do servidor 
 
7 - Montagem de expressao de filtro 
[2] : Descricao 
[3] : Alias da tabela 
[4] : Filtro inicial 
[5] : Opcional - Clausula When Botao Editar Filtro 
 
8 - MsGet Password 
[2] : Descricao 
[3] : String contendo o inicializador do campo 
[4] : String contendo a Picture do campo 
[5] : String contendo a validacao 
[6] : Consulta F3 
[7] : String contendo a validacao When 
[8] : Tamanho do MsGet 
[9] : Flag .T./.F. Parametro Obrigatorio ? 
 
9 - MsGet Say 
[2] : String Contendo o Texto a ser apresentado 
[3] : Tamanho da String 
[4] : Altura da String 
[5] : Negrito (logico) 
 
10- Range (experimental) 
[2] : Descricao 
[3] : Range Inicial 
[4] : ConsultaF3 
[5] : Largo em pixels do Get 
[6] : Tipo 
[7] : Tamanho do campo (em chars) 
[8] : String contendo a validacao When 
 
11-MultiGet (MEMO) 
[2] : Descrição 
[3] : Inicializador padrão 
[4] : String contendo o VALID 
[5] : String contendo o WHEN 
[6] : Flag .T./.F. Parametro Obrigatorio ? 
 
12-Filtro de usuario por rotina 
[2] : Titulo do filtro 
[3] : Alias da tabela onde vai aplicar o filtro 
[4] : Expressao de filtro de inicio 
[5] : String contendo o WHEN 
 
ExpC2 : Titulo da Janela 
ExpA3 : Array passado por referencia que contem o retorno 
dos parametros.
*/
