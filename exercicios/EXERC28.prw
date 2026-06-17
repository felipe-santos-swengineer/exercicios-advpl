#include 'protheus.ch'
#include 'parmtype.ch'
#include "fwmvcdef.ch"
#include "topconn.ch"

/*/{Protheus.doc} EXERC28
TREPORT - Construindo relatório
@type function
/*/
User Function EXERC28()
	Local oReport
	oReport:=ReportDef()
	oReport:PrintDialog()
Return

Static Function ReportDef()
	Local cPerg  	:= "EXERC28"
	Local cTitle 	:= "Listagem de Projetos"
	Local cHelp  	:= "Listagem de Projetos"
	Local oReport
	Local oSection1
	Local oBreak
	Local oTrFuntion
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Criacao do componente de impressao                                      ³
	//³                                                                        ³
	//³TReport():New                                                           ³
	//³ExpC1 : Nome do relatorio                                               ³
	//³ExpC2 : Titulo                                                          ³
	//³ExpC3 : Pergunte                                                        ³
	//³ExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  ³
	//³ExpC5 : Descricao                                                       ³
	//³                                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	oReport:= TReport():New("EXERC28",cTitle,cPerg,{|oReport| ReportPrint(oReport)},cHelp)
	Pergunte(cPerg,.F.)
	oReport:SetLandscape() 
	oReport:SetTotalInLine(.F.)
	oReport:nFontBody := 10
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Criacao da secao utilizada pelo relatorio                               ³
	//³                                                                        ³
	//³TRSection():New                                                         ³
	//³ExpO1 : Objeto TReport que a secao pertence                             ³
	//³ExpC2 : Descricao da seçao                                              ³
	//³ExpA3 : Array com as tabelas utilizadas pela secao. A primeira tabela   ³
	//³        sera considerada como principal para a seção.                   ³
	//³ExpA4 : Array com as Ordens do relatório                                ³
	//³ExpL5 : Carrega campos do SX3 como celulas                              ³
	//³        Default : False                                                 ³
	//³ExpL6 : Carrega ordens do Sindex                                        ³
	//³        Default : False                                                 ³
	//³                                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Criacao da celulas da secao do relatorio                                ³
	//³                                                                        ³
	//³TRCell():New                                                            ³
	//³ExpO1 : Objeto TSection que a secao pertence                            ³
	//³ExpC2 : Nome da celula do relatório. O SX3 será consultado              ³
	//³ExpC3 : Nome da tabela de referencia da celula                          ³
	//³ExpC4 : Titulo da celula                                                ³
	//³        Default : X3Titulo()                                            ³
	//³ExpC5 : Picture                                                         ³
	//³        Default : X3_PICTURE                                            ³
	//³ExpC6 : Tamanho                                                         ³
	//³        Default : X3_TAMANHO                                            ³
	//³ExpL7 : Informe se o tamanho esta em pixel                              ³
	//³        Default : False                                                 ³
	//³ExpB8 : Bloco de código para impressao.                                 ³
	//³        Default : ExpC2                                                 ³
	//³                                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	oSection1:= TRSection():New(oReport,OemToAnsi("Listagem de Projetos"),{"ZZ1"}) 
	oSection1:SetTotalInLine(.F.)
	TrCell():New(oSection1,"CODIGO"     ,"","Codigo Projeto",PesqPict("ZZ1","ZZ1_CODIGO")  ,GetSX3Cache("ZZ1_CODIGO","X3_TAMANHO"))
	TrCell():New(oSection1,"NOME"    	,"","Nome Projeto"  ,PesqPict("ZZ1","ZZ1_NOME ")   ,GetSX3Cache("ZZ1_NOME","X3_TAMANHO"))
	TrCell():New(oSection1,"CLIENTE"    ,"","Cod. Cliente"  ,PesqPict("ZZ1","ZZ1_CODCLI ") ,GetSX3Cache("ZZ1_CODCLI","X3_TAMANHO"))
	TrCell():New(oSection1,"NOMECLI" 	,"","Nome Cliente"  ,PesqPict("SA1","A1_NOME ")    ,GetSX3Cache("A1_NOME","X3_TAMANHO"))
	TrCell():New(oSection1,"VALOR" 		,"","Valor Projeto"  ,PesqPict("ZZ1","ZZ1_VALOR ") ,GetSX3Cache("ZZ1_VALOR","X3_TAMANHO"))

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
	
	cQuery+= " SELECT ZZ1_CODIGO,ZZ1_NOME,ZZ1_CODCLI,A1_NOME,ZZ1_VALOR "
	cQuery+= " FROM "+RetSqlName("ZZ1")+" ZZ1 "
	cQuery+= " INNER JOIN "+RetSqlName("SA1")+" SA1 "
	cQuery+= " ON ZZ1_CODCLI = A1_COD "
	cQuery+= " AND ZZ1_LOJA = A1_LOJA "
	cQuery+= " WHERE ZZ1.D_E_L_E_T_= ' ' "
	cQuery+= " AND SA1.D_E_L_E_T_= ' '  "
	cQuery+= " AND ZZ1_CODIGO BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
	cQuery+= " AND ZZ1_CODCLI BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' "
	cQuery+= " ORDER BY ZZ1_CODIGO, ZZ1_NOME "
	//TcQuery cQuery New Alias REL
	mpSysOpenQuery(cQuery,"REL")

	dbSelectArea("REL")
	
	oSection1:Init()
	While REL->(!Eof())
		
		//Inicio da impressão do relatório
		oSection1:Cell("CODIGO"):SetValue(REL->ZZ1_CODIGO)
		oSection1:Cell("NOME"):SetValue(ZZ1_NOME)
		oSection1:Cell("CLIENTE"):SetValue(ZZ1_CODCLI)
		oSection1:Cell("NOMECLI"):SetValue(REL->A1_NOME)
		oSection1:Cell("VALOR"):SetValue(REL->ZZ1_VALOR)

		oSection1:Printline()
		
		oReport:IncMeter()
		IncProc("Imprimindo relatório de Projetos")	
		
		If oReport:Cancel()
			Exit
		EndIf

		REL->(dbSkip())
	EndDo
	oSection1:Finish()
	REL->(dbCloseArea())
Return
