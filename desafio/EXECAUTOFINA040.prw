#include 'protheus.ch'
#include 'parmtype.ch'
#include "fwmvcdef.ch"
#include "topconn.ch"
#INCLUDE "TBICONN.CH"

User Function EXECAUTOFINA040()
	
LOCAL aArray := {}

PRIVATE lMsErroAuto := .F.

//PREPARE ENVIRONMENT EMPRESA "T1" FILIAL "D MG 01" MODULO "FIN" TABLES "SE1","SE5","SA1","SA2"

alert("----Inicio da Rotina Automatica!------")

aArray := { { "E1_PREFIXO"  , "AUT"             , NIL },;
            { "E1_NUM"      , "000004"          , NIL },;
            { "E1_TIPO"     , "RA"              , NIL },;
            { "E1_NATUREZ"  , "00001"          , NIL },;
            { "E1_CLIENTE"  , "000001"          , NIL },;
            { "E1_LOJA"     , "01"              , NIL },;
            { "E1_EMISSAO"  , CtoD("06/07/2018"), NIL },;
            { "E1_VENCTO"   , CtoD("06/07/2018"), NIL },;
            { "E1_VENCREA"  , CtoD("06/07/2018"), NIL },;
            { "E1_VALOR"    , 600               , NIL },;
            { "CBCOAUTO"    , "341"             , NIL },;
            { "CAGEAUTO"    , "0001"            , NIL },;
            { "CCTAAUTO"    , "00001"          , NIL }}
            

MsExecAuto( { |x,y| FINA040(x,y)} , aArray, 3)  // 3 - Inclusao, 4 - Alteração, 5 - Exclusão

If lMsErroAuto

    MostraErro()

Else
    alert("Título incluído com sucesso!")
Endif

//RESET ENVIRONMENT

Return

