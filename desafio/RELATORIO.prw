#include 'protheus.ch'
#include 'parmtype.ch'
#include "fwmvcdef.ch"
#include "topconn.ch"

/*/{Protheus.doc} EXERC28
TREPORT - Construindo relatório
@type function
/*/
User Function RELATORIO()
	Local oReport
	oReport:=ReportDef()
	oReport:PrintDialog()
Return

Static Function ReportDef()
	Local cPerg  	:= "RELATORIO"
	Local cTitle 	:= "Listagem de Projetos"
	Local cHelp  	:= "Listagem de Projetos"
	Local oReport
	Local oSection1
	Local oSection2
	Local oSection3
	Local oSection4
	Local oBreak
	Local oTrFuntion

	oReport:= TReport():New("RELATORIO",cTitle,cPerg,{|oReport| ReportPrint(oReport)},cHelp)
	Pergunte(cPerg,.F.)
	oReport:SetLandscape()
	oReport:SetTotalInLine(.F.)
	oReport:nFontBody := 10


	oSection1:= TRSection():New(oReport,OemToAnsi("Listagem de Projetos"),{"ZZ1"})
	oSection1:SetTotalInLine(.F.)
	TrCell():New(oSection1,"CODIGO","","Codigo",PesqPict("ZZ1","ZZ1_COD")  ,10)
	TrCell():New(oSection1,"NOME","","Projeto",PesqPict("ZZ1","ZZ1_NOME ")   ,GetSX3Cache("ZZ1_NOME","X3_TAMANHO"))
	TrCell():New(oSection1,"CLIENTE","","Cliente",PesqPict("ZZ1","ZZ1_CODCLI ") ,10)
	TrCell():New(oSection1,"VALOR","","Valor"  ,PesqPict("ZZ1","ZZ1_VALOR ") ,GetSX3Cache("ZZ1_VALOR","X3_TAMANHO"))

	oSection2:= TRSection():New(oReport,OemToAnsi("Listagem de Analistas"),{"ZZ2"})
	oSection2:SetTotalInLine(.F.)
	TrCell():New(oSection2,"CODIGO","","Codigo",PesqPict("ZZ2","ZZ2_CODAN")  ,10)
	TrCell():New(oSection2,"NOME","","Analista"  ,PesqPict("ZZ2","ZZ2_NOMEAN")   ,GetSX3Cache("ZZ2_NOMEAN","X3_TAMANHO"))
	TrCell():New(oSection2,"CPJ","","Cod. Proj."  ,PesqPict("ZZ2","ZZ2_CPJ") ,20)
	TrCell():New(oSection2,"SALARIO","","Salario"  ,PesqPict("ZZ2","ZZ2_SALARI") ,GetSX3Cache("ZZ2_SALARI","X3_TAMANHO"))
	

	oSection3:= TRSection():New(oReport,OemToAnsi("Listagem de titulos"),{"SE1"})
	oSection3:SetTotalInLine(.F.)
	TrCell():New(oSection3,"NUMERO","","Numero",PesqPict("SE1","E1_NUM")  ,GetSX3Cache("E1_NUM","X3_TAMANHO"))
	TrCell():New(oSection3,"DATA_EMISSAO","","DT Emis."  ,PesqPict("SE1","E1_EMISSAO")   ,12)
	TrCell():New(oSection3,"DATA_VENCIMENTO","","DT Venc."  ,PesqPict("SE1","E1_VENCTO") ,12)
	TrCell():New(oSection3,"VALOR","","Valor"  ,PesqPict("SE1","E1_VALOR") ,GetSX3Cache("E1_VALOR","X3_TAMANHO"))


	oSection4:= TRSection():New(oReport,OemToAnsi("Valores Totais"),{"ZZ1"})
	oSection4:SetTotalInLine(.F.)
	TrCell():New(oSection4,"PROJETO","","Projeto",PesqPict("ZZ1","ZZ1_NOME")  ,GetSX3Cache("ZZ1_NOME","X3_TAMANHO"))
	TrCell():New(oSection4,"VALOR","","Valor Salarios"  ,PesqPict("ZZ1","ZZ1_VALOR")   ,GetSX3Cache("ZZ1_VALOR","X3_TAMANHO"))

/*
	oBreak    := TRBreak():New(oSection1,{||REL->C7_FORNECE},{|| "Total"},.F.)	
	oTrFuntion:= TRFunction():New(oSection1:Cell("QUANTIDADE"),,"SUM",oBreak,,PesqPict("SD1","D1_QUANT" ),,.F.,.T.,,,)
   	oTrFuntion:= TRFunction():New(oSection1:Cell("PRECO")     ,,"SUM",oBreak,,PesqPict("SD1","D1_VUNIT" ),,.F.,.T.,,,)
   	oTrFuntion:= TRFunction():New(oSection1:Cell("TOTAL")     ,,"SUM",oBreak,,PesqPict("SD2","D2_TOTAL" ),,.F.,.T.,,,) 
 */  	
Return(oReport)

Static Function ReportPrint(oReport)
	Local oSection1 := oReport:Section(1)
	Local cQuery    := ""
	Local oSection2 := oReport:Section(2)
	Local cQuery2    := ""
	Local oSection3 := oReport:Section(3)
	Local cQuery3    := ""
	Local oSection4 := oReport:Section(4)
	Local cQuery4    := ""
	Local cQuery5    := ""
	Local projSum := 0

	/*
	cQuery+= " SELECT ZZ1_COD,ZZ1_NOME,ZZ1_CODCLI,A1_NOME,ZZ1_VALOR "
	cQuery+= " FROM "+RetSqlName("ZZ1")+" ZZ1 "
	cQuery+= " INNER JOIN "+RetSqlName("SA1")+" SA1 "
	cQuery+= " ON ZZ1_CODCLI = A1_COD "
	cQuery+= " AND ZZ1_CODLJ = A1_LOJA "
	cQuery+= " WHERE ZZ1.D_E_L_E_T_= ' ' "
	cQuery+= " AND SA1.D_E_L_E_T_= ' '  "
	cQuery+= " AND ZZ1_COD BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
	cQuery+= " AND ZZ1_CODCLI BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' "
	cQuery+= " ORDER BY ZZ1_COD, ZZ1_NOME "
	TcQuery cQuery New Alias REL
	*/

	cQuery+= " SELECT *"
	cQuery+= " FROM "+ RetSqlName("ZZ1") +" ZZ1 "

	mpSysOpenQuery(cQuery,"REL")

	dbSelectArea("REL")

	Local valor := 0
	oSection1:Init()
	While REL->(!Eof())

		oSection1:Cell("CODIGO"):SetValue(ZZ1_COD)
		oSection1:Cell("NOME"):SetValue(ZZ1_NOME)
		oSection1:Cell("CLIENTE"):SetValue(ZZ1_CODCLI)
		oSection1:Cell("VALOR"):SetValue(ZZ1_VALOR)

		oSection1:Printline()
		//alert(ZZ1_DTCR)
		valor += ZZ1_VALOR
		oReport:IncMeter()
		IncProc("Imprimindo relatorio de Projetos")

		If oReport:Cancel()
			Exit
		EndIf

		REL->(dbSkip())
	EndDo

	cQuery2+= " SELECT *"
	cQuery2+= " FROM "+ RetSqlName("ZZ2") +" ZZ2 "

	mpSysOpenQuery(cQuery2,"REL2")

	dbSelectArea("REL2")

	oSection2:Init()
	While REL2->(!Eof())

		oSection2:Cell("CODIGO"):SetValue(ZZ2_CODAN)
		oSection2:Cell("NOME"):SetValue(ZZ2_NOMEAN)
		oSection2:Cell("SALARIO"):SetValue(ZZ2_SALARI)
		oSection2:Cell("CPJ"):SetValue(ZZ2_CPJ)
		oSection2:Printline()

		oReport:IncMeter()
		IncProc("Imprimindo relatorio de analistas")

		If oReport:Cancel()
			Exit
		EndIf

		REL2->(dbSkip())
	EndDo

	cQuery3+= " SELECT *"
	cQuery3+= " FROM "+ RetSqlName("SE1") + " SE1 "

	mpSysOpenQuery(cQuery3,"REL3")

	dbSelectArea("REL3")

	oSection3:Init()
	While REL3->(!Eof())

		oSection3:Cell("NUMERO"):SetValue(E1_NUM)
		oSection3:Cell("DATA_EMISSAO"):SetValue(E1_EMISSAO)
		oSection3:Cell("DATA_VENCIMENTO"):SetValue(E1_VENCTO)
		oSection3:Cell("VALOR"):SetValue(E1_VALOR)

		oSection3:Printline()
		oReport:IncMeter()
		IncProc("Imprimindo relatorio de Projetos")

		If oReport:Cancel()
			Exit
		EndIf

		REL3->(dbSkip())
	EndDo

	cQuery4+= " SELECT *"
	cQuery4+= " FROM "+ RetSqlName("ZZ1") + " ZZ1 "

	mpSysOpenQuery(cQuery4,"REL4")

	dbSelectArea("REL4")

	valorTotal := 0

	oSection4:Init()
	While REL4->(!Eof())

		oSection4:Cell("PROJETO"):SetValue(ZZ1_NOME)

		cQuery5 = ""
		cQuery5+= " SELECT *"
		cQuery5+= " FROM "+ RetSqlName("ZZ2") + " ZZ2 "
		cQuery5+= " WHERE ZZ2_CPJ = " + ZZ1_COD

		mpSysOpenQuery(cQuery5,"REL5")

		dbSelectArea("REL5")

		projSum = 0
		While REL5->(!Eof())
			projSum+=ZZ2_SALARI
			REL5->(dbSkip())
		EndDo

		valorTotal+=projsum

		oSection4:Cell("VALOR"):SetValue(projSum)

		oSection4:Printline()
		oReport:IncMeter()
		IncProc("Imprimindo relatorio de Projetos")

		If oReport:Cancel()
			Exit
		EndIf

		REL4->(dbSkip())
	EndDo

	oSection4:Cell("PROJETO"):SetValue("Todos os projetos")
	oSection4:Cell("VALOR"):SetValue(valorTotal)
	oSection4:Printline()

	oSection1:Finish()
	REL->(dbCloseArea())
	oSection2:Finish()
	REL2->(dbCloseArea())
	oSection3:Finish()
	REL3->(dbCloseArea())
	oSection4:Finish()
	REL4->(dbCloseArea())
Return
