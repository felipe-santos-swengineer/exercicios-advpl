#include 'protheus.ch'
#include 'parmtype.ch'
#include "fwmvcdef.ch"

/*/{Protheus.doc} EXERC25
Marcação de registros - FWMarkBrowse - https://tdn.totvs.com/pages/viewpage.action?pageId=394220051
@type function
/*/
User Function ROTINAFATURAR()
	Private oMark 
	oMark := FWMarkBrowse():New()

	oMark:SetOnlyFields( { 'ZZ1_COD', 'ZZ1_NOME','ZZ1_STATUS', 'ZZ1_VALOR' } )

	//tabela que sera utilizada
	oMark:SetAlias("ZZ1")

	oMark:SetProfileID("4")
	oMark:SetMenuDef("")
	oMark:SetDoubleClick({|| nil })
	//oMark:SetFilterDefault("A1_PESSOA == 'J'")
	
	oMark:SetDescription( "Rotina de Faturar projetos" )
	oMark:AddButton("Marcando os projetos",{||,Processa({ || FConfirma()}, "Selecionando registros","Processando...", .T.)},,,)
	oMark:SetFieldMark("ZZ1_FILIAL")
	oMark:Activate()
return

Static function FConfirma(cGet1,cDia)
	Local cMarcad:= ""
	ZZ1->(DbGoTop("ZZ1"))
	WHILE !ZZ1->(EOF())
        //alert(Alltrim(oMark:Mark()))
		If Alltrim(ZZ1->ZZ1_FILIAL) == Alltrim(oMark:Mark())
			cMarcad+= alltrim(ZZ1->ZZ1_NOME)+"/"+chr(13)+chr(10)
		Endif
		ZZ1->(DbSkip())
	ENDDO
	MsgInfo("Marcados: "+ cMarcad)
	oMark:GoTop(.T.)
return

