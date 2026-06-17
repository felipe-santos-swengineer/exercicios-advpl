#include 'topconn.ch'

/*/{Protheus.doc} EXERC22
Select no banco de dados
@type function
@author diogo
/*/
User Function EXERC22()
    Local cQuery:= ""
    Local cNomes:= ""

    cQuery:= "SELECT A1_COD, A1_NOME, A1_YCLASS FROM "+RetSqlName("SA1")+" "
    cQuery+= "WHERE A1_YCLASS = 'AZUL' AND "
    cQuery+= "D_E_L_E_T_= ' ' "
    tcQuery cQuery new Alias "QUERY"
    //mpSysOpenQuery(cQuery,"QUERY")
    
    while QUERY->(!eof())
        cNomes+= alltrim(QUERY->A1_NOME)+"/"
        QUERY->(dbSkip())
    enddo
    QUERY->(dbCloseArea())
    alert(cNomes)
Return
