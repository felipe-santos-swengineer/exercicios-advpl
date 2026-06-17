#Include "rwmake.ch"
/*/{Protheus.doc} EXERC13
Validação no cadastro do produto
@type function
/*/
User Function BLOCKPFISICA()
	Local lRet:= .T.
	//Posicionar na SBM
	If alltrim(M->A1_PESSOA) = 'F'
		lRet:= .F.
		alert("Não é permitido cadastro de pessoa fisica")
	else
		lRet:= .T.
	Endif

Return lRet
