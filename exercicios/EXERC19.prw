/*/{Protheus.doc} EXERC18
Axcadastro
@type function
@author diogo
/*/
User Function EXERC19()


AxCadastro("SB1","Exerc05","Execblock('VDel')",".T.")
//AxCadastro("SB1","Exerc05","u_VDel()",".T.")

Return

//-------------------------------------------------
User Function VDel()

Local cArea := Alias()
Local nRecno := Recno()
Local cInd := IndexOrd()
Local lDel := .T.


alert("Produto nao pode ser excluido!")
lDel:= .F.

dbSelectArea(cArea)
dbSetOrder(cInd)
dbGoTo(nRecno)

Return lDel
