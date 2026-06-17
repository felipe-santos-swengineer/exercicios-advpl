#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'
#include 'parmtype.ch'
#include "topconn.ch"


Static cTitulo := "Cadastro de projeto + analistas"

User Function GRIDCADASTRO()
	Local aArea   := GetArea()
	Local oBrowse

	//Instânciando FWMBrowse - Somente com dicionário de dados
	oBrowse := FWMBrowse():New()

	oBrowse:SetAlias("ZZ1")
	//Setando a descrição da rotina
	oBrowse:SetDescription(cTitulo)

	//Ativa a Browse
	oBrowse:Activate()

	RestArea(aArea)
Return Nil

Static Function MenuDef()
	Local aRot := {}

	//Adicionando opções
	ADD OPTION aRot TITLE 'Visualizar' ACTION 'VIEWDEF.GRIDCADASTRO' OPERATION MODEL_OPERATION_VIEW   ACCESS 0 //OPERATION 1
	ADD OPTION aRot TITLE 'Incluir'    ACTION 'VIEWDEF.GRIDCADASTRO' OPERATION MODEL_OPERATION_INSERT ACCESS 0 //OPERATION 3
	ADD OPTION aRot TITLE 'Alterar'    ACTION 'VIEWDEF.GRIDCADASTRO' OPERATION MODEL_OPERATION_UPDATE ACCESS 0 //OPERATION 4
	ADD OPTION aRot TITLE 'Excluir'    ACTION 'VIEWDEF.GRIDCADASTRO' OPERATION MODEL_OPERATION_DELETE ACCESS 0 //OPERATION 5
	ADD OPTION aRot TITLE 'Faturar'    ACTION 'u_FATURAR'      OPERATION 6                      ACCESS 0

Return aRot

Static Function ModelDef()
	Local oModel 		:= Nil
	Local oStPai 		:= FWFormStruct(1, 'ZZ1')
	Local oStFilho 	    := FWFormStruct(1, 'ZZ2')
	Local aZZ2Rel		:= {}

	//Definições dos campos
    /*
	oStPai:SetProperty('ZZ2_CODCD',    MODEL_FIELD_WHEN,    FwBuildFeature(STRUCT_FEATURE_WHEN,    '.F.'))                                 //Modo de Edição
	oStPai:SetProperty('ZZ2_CODCD',    MODEL_FIELD_INIT,    FwBuildFeature(STRUCT_FEATURE_INIPAD,  'GetSXENum("ZZ2", "ZZ2_CODCD")'))       //Ini Padrão
	oStPai:SetProperty('ZZ2_CODART',   MODEL_FIELD_VALID,   FwBuildFeature(STRUCT_FEATURE_VALID,   'ExistCpo("ZZ1", M->ZZ2_CODART)'))      //Validação de Campo

	                               //Modo de Edição
	oStFilho:SetProperty('ZZ3_CODCD',  MODEL_FIELD_OBRIGAT, .F. )                                                                          //Campo Obrigatório
	oStFilho:SetProperty('ZZ3_CODART', MODEL_FIELD_OBRIGAT, .F. )                                                                          //Campo Obrigatório
	*/
	//oStFilho:SetProperty('ZZ2_CPJ',  MODEL_FIELD_WHEN,    FwBuildFeature(STRUCT_FEATURE_WHEN,    '.F.'))
	//oStFilho:SetProperty('ZZ2_CPJ',    MODEL_FIELD_INIT,    FwBuildFeature(STRUCT_FEATURE_INIPAD,  'M->ZZ1_COD'))
	//oStFilho:SetProperty('ZZ2_CODAN', MODEL_FIELD_INIT,    FwBuildFeature(STRUCT_FEATURE_INIPAD,  'u_zIniAn()'))                         //Ini Padrão


	//Criando o modelo e os relacionamentos
	oModel := MPFormModel():New('GRIDCADM')
	oModel:AddFields('ZZ1MASTER',/*cOwner*/,oStPai)
	oModel:AddGrid('ZZ2DETAIL','ZZ1MASTER',oStFilho,/*bLinePre*/, /*bLinePost*/,/*bPre - Grid Inteiro*/,/*bPos - Grid Inteiro*/,/*bLoad - Carga do modelo manualmente*/)  //cOwner é para quem pertence

	//Fazendo o relacionamento entre o Pai e Filho
	aAdd(aZZ2Rel, {'ZZ2_CPJ',	'ZZ1_COD'})


	oModel:SetRelation('ZZ2DETAIL', aZZ2Rel, ZZ2->(IndexKey(1))) //IndexKey -> quero a ordenação e depois filtrado
	oModel:GetModel('ZZ2DETAIL'):SetUniqueLine({"ZZ2_CODAN", "ZZ2_NOMEAN"})	//Não repetir informações ou combinações {"CAMPO1","CAMPO2","CAMPOX"}
	oModel:SetPrimaryKey({})

	//Setando as descrições
	oModel:SetDescription("Grupo de Analistas - Modelo 3")
	oModel:GetModel('ZZ1MASTER'):SetDescription('Cadastro')
	oModel:GetModel('ZZ2DETAIL'):SetDescription('Analistas')
Return oModel

Static Function ViewDef()
	Local oView		:= Nil
	Local oModel		:= FWLoadModel('GRIDCADASTRO')
	Local oStPai		:= FWFormStruct(2, 'ZZ1')
	Local oStFilho	:= FWFormStruct(2, 'ZZ2')

	//Criando a View
	oView := FWFormView():New()
	oView:SetModel(oModel)

	//Adicionando os campos do cabeçalho e o grid dos filhos
	oView:AddField('VIEW_ZZ1',oStPai,'ZZ1MASTER')
	oView:AddGrid('VIEW_ZZ2',oStFilho,'ZZ2DETAIL')

	//Setando o dimensionamento de tamanho
	oView:CreateHorizontalBox('CABEC',30)
	oView:CreateHorizontalBox('GRID',70)

	//Amarrando a view com as box
	oView:SetOwnerView('VIEW_ZZ1','CABEC')
	oView:SetOwnerView('VIEW_ZZ2','GRID')

	//Habilitando título
	oView:EnableTitleView('VIEW_ZZ1','Cabeçalho - Cadastro')
	oView:EnableTitleView('VIEW_ZZ2','Grid - Analistas')

	//Força o fechamento da janela na confirmação
	oView:SetCloseOnOk({||.T.})

Return oView


User Function zIniAn()
	Local aArea := GetArea()
	Local cCod  := StrTran(Space(TamSX3('ZZ2_CODAN')[1]), ' ', '0')
	Local oModelPad  := FWModelActive()
	Local oModelGrid := oModelPad:GetModel('ZZ2DETAIL')
	Local nOperacao  := oModelPad:nOperation
	Local nLinAtu    := oModelGrid:nLine
	Local nPosCod    := aScan(oModelGrid:aHeader, {|x| AllTrim(x[2]) == AllTrim("ZZ2_CODAN")})

	//Se for a primeira linha
	If nLinAtu < 1
		cCod := Soma1(cCod)

		//Senão, pega o valor da última linha
	Else
		cCod := oModelGrid:aCols[nLinAtu][nPosCod]
		cCod := Soma1(cCod)
	EndIf

	RestArea(aArea)
Return cCod

User Function FATURAR()
	Private oMark
	oMark := FWMarkBrowse():New()

	oMark:SetOnlyFields( { 'ZZ1_COD', 'ZZ1_NOME','ZZ1_STATUS', 'ZZ1_VALOR' } )

	//tabela que sera utilizada
	oMark:SetAlias("ZZ1")

	oMark:SetProfileID("4")
	oMark:SetMenuDef("")
	oMark:SetDoubleClick({|| nil })
	//oMark:SetFilterDefault("A1_PESSOA == 'J'")

	oMark:SetDescription( "Rotina de Faturar projetos" )
	oMark:AddButton("Faturar",{||,Processa({ || FConfirma()}, "Selecionando registros","Processando...", .T.)},,,)
	oMark:SetFieldMark("ZZ1_FILIAL")
	oMark:Activate()
return

Static function FConfirma(cGet1,cDia)
	Local cMarcad:= ""
	Local aArray := {}
	PRIVATE lMsErroAuto := .F.

	ZZ1->(DbGoTop("ZZ1"))
	WHILE !ZZ1->(EOF())
		//alert(Alltrim(oMark:Mark()))
		If Alltrim(ZZ1->ZZ1_FILIAL) == Alltrim(oMark:Mark())
			cMarcad+= alltrim(ZZ1->ZZ1_NOME)+"/"+chr(13)+chr(10)
		Endif
		ZZ1->(DbSkip())
	ENDDO
	MsgInfo("Marcados: "+ cMarcad)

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
		alert("Financeiro incluído com sucesso!")
	Endif

	oMark:GoTop(.T.)
return


