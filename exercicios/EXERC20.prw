/*/{Protheus.doc} EXERC20
MBrowse com filtro
@type function
@author diogo
/*/
User Function EXERC20()

Private aRotina := {}
Private cCadastro := "Cadastro de Produtos"

aAdd( aRotina, { "Pesquisar"  , "AxPesqui" , 0 , 1 })
aAdd( aRotina, { "Visualizar" , "AxVisual" , 0 , 2 })
aAdd( aRotina, { "Incluir"    , "AxInclui" , 0 , 3 })
aAdd( aRotina, { "Alterar"    , "AxAltera" , 0 , 4 })
aAdd( aRotina, { "Excluir"    , "AxDeleta" , 0 , 5 })
aAdd( aRotina, { "Curso Advpl", "u_fTest1()" , 0 , 5 })

dbSelectArea("SB1")
dbSetOrder(1)

Set Filter To AllTrim(SB1->B1_GRUPO) == '0004'

dbGoTop()

mBrowse(6,1,22,75,"SB1")

Return Nil

User function fTest1
    alert("teste")
Return
