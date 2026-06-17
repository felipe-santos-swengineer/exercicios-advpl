#Include "rwmake.ch"
/*/{Protheus.doc} EXERC14
Gatilho no cadastro do produto
@type function
/*/
User Function EXERC14()
    Local cRet:= ""
    If alltrim(M->A1_YCLASS) = 'VERMELHO'
       cRet:= "CLIENTE COM COR VERMELHA" 
    else
        cRet:= "CLIENTE DEFAULT" 
    Endif    
Return cRet
