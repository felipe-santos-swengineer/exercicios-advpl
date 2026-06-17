
/*/{Protheus.doc} EXERC24
Manipulaçao de arquivos
@type function
@author diogo
/*/
User Function EXERC24()
    fImportCSV()
    fExpCSV()
Return

Static Function fImportCSV
Local aDados     := {}
Local cLinha     := ""
Private aErro    := {}
Private cArq := cGetFile("*.csv | *.csv", OemToAnsi("Selecione o arquivo"))


If !File(cArq)
	MsgStop(" O arquivo " + cArq + " não foi encontrado. A importação será abortada!","ATENCAO")
	Return 
EndIf

FT_FUSE(cArq)
ProcRegua(FT_FLASTREC())
FT_FGOTOP()

While !FT_FEOF()
	cLinha := FT_FREADLN()
	if cLinha == ""
		FT_FSKIP()
		loop
	endif
	aAdd(aDados,Separa(cLinha,";",.T.))
	FT_FSKIP()
EndDo

Return

Static Function fExpCSV
    Local oExcel
	Local cTexto := ''
	Local nArq

	If !ApOleClient("MSExcel")
		MsgAlert("Microsoft Excel não instalado!")
		Return
	EndIf

	cArq := "C:\temp\teste"+substr(time(),1,2)+substr(time(),4,2)

	nArq := Fcreate(cArq+ ".CSV")
	If nArq == -1
		MsgAlert("Nao conseguiu criar o arquivo! Diretório informado não existe")
		Return
	EndIf

	cTexto := "COLUNA1;COLUNA2;COLUNA3;COLUNA4"
	FWrite(nArq,  cTexto )
    fWrite(nArq, chr(13)+chr(10) )
	FWrite(nArq,  '1;2;3;4' )
	FClose(nArq)

	oExcel := MSExcel():New()

	oExcel:WorkBooks:Open(cArq+".CSV")
	oExcel:SetVisible(.T.)
	oExcel:Destroy()

Return
