#include 'protheus.ch'
#include 'parmtype.ch'
#include "fwmvcdef.ch"

/*/{Protheus.doc} EXERC25
Marcação de registros - FWMarkBrowse - https://tdn.totvs.com/pages/viewpage.action?pageId=394220051
@type function
/*/
User Function EXERC25()
	Private oMark 
	oMark := FWMarkBrowse():New()

	oMark:SetOnlyFields( { 'A1_COD', 'A1_NOME','A1_EST', 'A1_LOJA' } )

	//tabela que sera utilizada
	oMark:SetAlias( "SA1" )

	oMark:SetProfileID("4")
	oMark:SetMenuDef("")
	oMark:SetDoubleClick({|| nil })
	oMark:SetFilterDefault("A1_PESSOA == 'J'")
	
	oMark:SetDescription( "Rotina de marcação dos clientes" )
	oMark:AddButton("Marcando os clientes",{||,Processa({ || FConfirma()}, "Selecionando registros","Processando...", .T.)},,,)
	oMark:SetFieldMark( "A1_YOK" )
	oMark:Activate()
return

Static function FConfirma(cGet1,cDia)
	Local cMarcad:= ""
	SA1->(DbGoTop("SA1"))
	WHILE !SA1->(EOF())
		If Alltrim(SA1->A1_YOK) == Alltrim(oMark:Mark())
			cMarcad+= alltrim(SA1->A1_NOME)+"/"+chr(13)+chr(10)
		Endif
		SA1->(DbSkip())
	ENDDO
	MsgInfo("Marcados: "+cMarcad)
	oMark:GoTop(.T.)
return

