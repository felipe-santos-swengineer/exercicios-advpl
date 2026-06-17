/*/{Protheus.doc} EXERC18
Cadastro de Clientes x Projetos
@type function
@author diogo
/*/
User Function EXERC18()

Local aCores := {}

Private aRotina := {}
Private cCadastro := "Analistas x Clientes"

aAdd( aRotina, { "Pesquisar"  , "AxPesqui" , 0 , 1 })
aAdd( aRotina, { "Visualizar" , "AxVisual" , 0 , 2 })
aAdd( aRotina, { "Incluir"    , "AxInclui" , 0 , 3 })
aAdd( aRotina, { "Alterar"    , "AxAltera" , 0 , 4 })
aAdd( aRotina, { "Excluir"    , "AxDeleta" , 0 , 5 })

dbSelectArea("ZZ2")
dbSetOrder(1)
dbGoTop()

mBrowse(6,1,22,75,"ZZ2")

Return Nil
