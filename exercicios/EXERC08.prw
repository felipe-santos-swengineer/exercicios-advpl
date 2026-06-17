#Include "Protheus.ch"
#DEFINE CRLF Chr(13)+Chr(10)
//Arrays em ADVPL - https://tdn.totvs.com/display/tec/Array
User Function EXERC08()
Local aExemplo := {}
  Local cMensagem := ""
   
  //+----------------------------------------------------------------------------+
  //|Exemplifica o uso da função AFill                                           |
  //+----------------------------------------------------------------------------+
  ASize( aExemplo, 5 ) //Define tamanho do array
  AFill( aExemplo, "X" )
  AFill( aExemplo, "Y", 2, 3 )
   
  cMensagem += "aExemplo[1] = " + cValToChar(aExemplo[1]) + CRLF
  cMensagem += "aExemplo[2] = " + cValToChar(aExemplo[2]) + CRLF
  cMensagem += "aExemplo[3] = " + cValToChar(aExemplo[3]) + CRLF
  cMensagem += "aExemplo[4] = " + cValToChar(aExemplo[4]) + CRLF
  cMensagem += "aExemplo[5] = " + cValToChar(aExemplo[5])
 
  MsgInfo( cMensagem, "Exemplo do AFill" )

  //Realiza o clone do AExemplo
  aBkp := AClone(aExemplo)	
  ADel(aBkp, 5)
  ASize( aBkp, 4 )

   fAsort() //Função asort
   fAscan() //Função aScan
Return  

Static Function fAsort()
Local aExemplo := {}
Local cMensagem := ""
//+----------------------------------------------------------------------------+
//|Exemplifica o uso da função ASort                                           |
//+----------------------------------------------------------------------------+
  AAdd(aExemplo, "Banana")
  AAdd(aExemplo, "Maçã")
  AAdd(aExemplo, "Pêra")
  AAdd(aExemplo, "Limão")
  AAdd(aExemplo, "Abacaxi")
  AAdd(aExemplo, "Laranja")
  AAdd(aExemplo, "Mamão")
  AAdd(aExemplo, "Graviola")
  ASort(aExemplo)
  cMensagem += "Ordem crescente: " + CRLF
  cMensagem += aExemplo[1] + CRLF
  cMensagem += aExemplo[2] + CRLF
  cMensagem += aExemplo[3] + CRLF
  cMensagem += aExemplo[4] + CRLF
  cMensagem += aExemplo[5] + CRLF
  cMensagem += aExemplo[6] + CRLF
  cMensagem += aExemplo[7] + CRLF
  cMensagem += aExemplo[8] + CRLF
  
  ASort(aExemplo, , , {|x,y|x > y})
  
  cMensagem += "Ordem decrescente: " + CRLF
  cMensagem += aExemplo[1] + CRLF
  cMensagem += aExemplo[2] + CRLF
  cMensagem += aExemplo[3] + CRLF
  cMensagem += aExemplo[4] + CRLF
  cMensagem += aExemplo[5] + CRLF
  cMensagem += aExemplo[6] + CRLF
  cMensagem += aExemplo[7] + CRLF
  cMensagem += aExemplo[8] + CRLF
	
  MsgInfo(cMensagem, "Exemplo do ASort")
Return


Static Function fAscan()
Local aDados:= {}
Local nVal  := 20
Local nInd	:= 1
Local nPos  := 0

	while nVal >= 0 
		aadd(aDados,{nInd,"Indice achado de numero "+cvaltochar(nInd)})
		nVal-=1
		nInd+=1
	Enddo
	nPos:= aScan(aDados,{|x|(x[1])==5 .and. x[2] $ 'TESTE' })
	If nPos > 0 
		alert(aDados[nPos][2])
	Else
		alert("Não localizado")
	Endif
Return

