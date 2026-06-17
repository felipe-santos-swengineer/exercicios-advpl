
/*/{Protheus.doc} EXERC23
Realizar update no banco de dados
@type function
@author diogo
/*/
User Function EXERC23()
    Local cQuery:= ""
    
    cQuery:= "UPDATE "+RetSqlName("SB1")+" "
    cQuery+= "SET B1_GRUPO='0005'
    cQuery+= "WHERE B1_GRUPO = '0004'
    tcSqlExec(cQuery)

Return
