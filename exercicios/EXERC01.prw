//Bibliotecas
#Include "Protheus.ch"
//Variáveis Estáticas
Static cTesteSta := 'VAR STATIC'

/*/{Protheus.doc} EXERC01
Função exemplo de escopo de variáveis
https://tdn.totvs.com/pages/viewpage.action?pageId=6063098
/*/

User Function EXERC01()
	Local aArea := GetArea()
	
	//Variáveis Locais
	Local nVar01 := 5
	Local nVar02 := 8
	Local aTeste := {}
	
	//Variáveis Privadas
	Private cTst := "Teste Pvt"
	Private cTst2 := "Teste Pvt2"
	//Variáveis públicas
	Public __cTeste  := "Teste Public"
	Public __cTeste2 := "Teste Public2"
	cTesteSta:= "X"
	//Chamando outra rotina para demonstrar o escopo de variáveis
	fEscopo(nVar01, nVar02)
	
	Alert('Apenas passando na função '+cvaltochar(nVar02))
	Alert("Public: "+__cTeste + " " + __cTeste2)

	nVar02:= 8
	fEscopo(nVar01, @nVar02)
	Alert('Por referência '+cvaltochar(nVar02))

	RestArea(aArea)
Return

Static Function fEscopo(nValor1, nValor2, nValor3)
	Local aArea := GetArea()
	
	//Variáveis locais
	Local __cTeste2 := "Teste dentro da função"
	
	//Valores Default
	Default nValor1 := 0
	Default nValor2 := 0
	Default nValor3 := 0
	
	//Alterando conteúdo do nValor2
	nValor2 += 10
	
	//Mostrando conteúdo da variável private
	Alert("Private: "+cTst2)
	
	//Setando valor da variável pública para demonstrar como pode ser perigoso a utilização
	__cTeste := "Teste1"
	
	RestArea(aArea)
Return
