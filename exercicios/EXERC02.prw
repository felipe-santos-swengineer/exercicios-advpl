#Include "Protheus.ch"
/*/{Protheus.doc} EXERC02
Chamada de Funções 
/*/

User Function EXERC02()
	Local aArea := GetArea()
	
	//Chamada de função padrão
	Mata010()

	//Chamada de função estática no mesmo prw
	fTesteA()

	//Chamada de função de usuário
	u_fTesteB()
	
	RestArea(aArea)
Return

//Função estática
Static Function fTesteA()
	Local aArea := GetArea()
	MsgInfo("Estou em uma função estática <b>TESTE STATIC FUNCTION</b>!", "Atenção")
	RestArea(aArea)
Return

//Função do Usuário
User Function fTesteB
	fwAlertInfo("Uso da USER FUNCTION", "Atenção")
Return
