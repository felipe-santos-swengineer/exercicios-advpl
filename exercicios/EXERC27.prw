#include 'protheus.ch'
#include 'parmtype.ch'
#include "fwmvcdef.ch"
#include "topconn.ch"

/*/{Protheus.doc} EXERC27
Rotina de execauto - SB1
@type function
/*/
User Function EXERC27()
    Local aCadPro:= {}
	Local cQuery := "" 
	Local aArray := {}
    Private lMsErroAuto := .F.
	/*
	aCadPro := {{"B1_COD", '000008',NIL},;
		{"B1_DESC",   'TESTE EXECAUTO',NIL},;
		{"B1_TIPO",   'ME',NIL},;
		{"B1_UM",     'UN',NIL},;
		{"B1_LOCPAD", '01',NIL};
        }
		MsExecAuto({|x,y| Mata010(x,y)}, aCadPro, 3)
		if lMsErroAuto 
			MostraErro()
		endif
	*/
 
PRIVATE lMsErroAuto := .F.
 
//inclusão
/*
aArray := { { "E2_PREFIXO"  , "PAG"             , NIL },;
            { "E2_NUM"      , "000000123"       , NIL },;
            { "E2_TIPO"     , "NF"              , NIL },;
            { "E2_NATUREZ"  , "IRF       "      , NIL },;
            { "E2_FORNECE"  , "000001"          , NIL },;
            { "E2_EMISSAO"  , date()			, NIL },;
            { "E2_VENCTO"   , date()+30, NIL },;
            { "E2_VALOR"    , 5000              , NIL } }
 
MsExecAuto( { |x,y,z| FINA050(x,y,z)}, aArray,, 3)  // 3 - Inclusao, 4 - Alteração, 5 - Exclusão
*/


//Alteração
cQuery:= "SELECT R_E_C_N_O_ RECNO FROM "+RetSqlName("SE2")+" "
cQuery+= "WHERE E2_NUM='000000123' AND D_E_L_E_T_=' ' "
tcQuery cQuery new Alias TSE2

SE2->(dbGoto(TSE2->RECNO))

TSE2->(dbCloseArea())

aArray := { { "E2_PREFIXO"  , SE2->E2_PREFIXO      , NIL },;
            { "E2_NUM"      , SE2->E2_NUM 		   , NIL },;
            { "E2_TIPO"     , SE2->E2_TIPO         , NIL },;
            { "E2_FORNECE"  , SE2->E2_FORNECE      , NIL },;
            { "E2_VALOR"    , 333                  , NIL } }
 
MsExecAuto( { |x,y,z| FINA050(x,y,z)}, aArray,, 4)  // 3 - Inclusao, 4 - Alteração, 5 - Exclusão

If lMsErroAuto
    MostraErro()
Else
    Alert("Título alterado com sucesso!")
Endif
 
Return		
Return
