/*/{Protheus.doc} EXERC17
MBrowse com legenda
@type function
@author diogo
/*/
User Function EXERC17()

Local aCores := {}

Private aRotina := {}
Private cCadastro := "Cadastro de Projetos"

aAdd( aRotina, { "Pesquisar"  , "AxPesqui" , 0 , 1 })
aAdd( aRotina, { "Visualizar" , "AxVisual" , 0 , 2 })
aAdd( aRotina, { "Incluir"    , "AxInclui" , 0 , 3 })
aAdd( aRotina, { "Alterar"    , "AxAltera" , 0 , 4 })
aAdd( aRotina, { "Excluir"    , "AxDeleta" , 0 , 5 })

aCores := {{"ZZ1_STATUS == 'I' ", "BR_VERMELHO"},;
           {"ZZ1_STATUS == 'F'" , "BR_AZUL"    },;                                         
           {"ZZ1_STATUS == 'A'" , "BR_VERDE"   }}                                         

dbSelectArea("ZZ1")
dbSetOrder(1)
dbGoTop()

mBrowse(6,1,22,75,"ZZ1",,,,,6,aCores)

Return Nil
