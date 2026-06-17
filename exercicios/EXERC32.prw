#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'
//Visualização da View
User Function EXERC32()

	Local aArea := GetArea()

	DbSelectArea('SB1')
	SB1->(DbSetOrder(1)) //Filial + Código
	
	//Se conseguir posicionar
	If SB1->(DbSeek(FWxFilial('SB1') + "000008         "))
		
		FWExecView('Visualizacao Model', 'EXERC29', MODEL_OPERATION_UPDATE)
	EndIf
	RestArea(aArea)
Return	
