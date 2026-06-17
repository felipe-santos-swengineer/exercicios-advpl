#INCLUDE "PROTHEUS.CH"
#DEFINE ENTER CHR(13)+CHR(10)

User Function RELCAD()
    Private cPerg := "RELCAD"
    Private cNextAlias := GetNextAlias()

    ValidPerg(cPerg)

return

Static Function ValidPerg(cPerg)
    Local aAlias := GetArea()
    Local aRegs := {}
    Local i,j 

    cPerg := PadR(cPerg,Len(SX1->X1_GRUPO)," ")

    AADD(aRegs,{cPerg,"01","Estado"})
return
