
#Include "Protheus.ch"
/*/{Protheus.doc} EXERC03
Teste função de usuário
@type function
@author diogo
/*/
User Function EXERC03()
	Local aArea := GetArea()
	
	//Mostra mensagem e chama função estática
	MsgInfo("Estou na função u_EXERC03()", "Atenção")
	fTesteB()
	fTesteB("TESTE")
	
	RestArea(aArea)
Return

Static Function fTesteB(cPar1)
	Local aArea := GetArea()
	Default cPar1 := ""
	
	//Mostrando mensagem
	MsgInfo("Estou em uma função estática <b>(PASSAGEM DEFAULT DO cpar)</b>, "+cPar1+"!", "Atenção")
	
	RestArea(aArea)
Return


//Abaixo uma função padrão, porém somente é possível compilar se tiver chave de compilação
/*
Function cTesteFun()
Return
*/
