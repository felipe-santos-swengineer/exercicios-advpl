#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'

Static cTitulo := "Cadastro Analista x Projetos"

//Exemplo em MVC
User Function PROJXANALIMVC()
	Local aArea   := GetArea()
	Local oBrowse
	Local cFunBkp := FunName()
	
	SetFunName("PROJXANALIMVC")
	
	//Instânciando FWMBrowse - Somente com dicionário de dados
	oBrowse := FWMBrowse():New()
	
	//Setando a tabela de cadastro
	oBrowse:SetAlias("ZZ2")

	//Setando a descrição da rotina
	oBrowse:SetDescription(cTitulo)
	
	//Legendas
	/*
	oBrowse:AddLegend( "ZZ2_STATUS == A", "GREEN",	"Ativo" )
	oBrowse:AddLegend( "ZZ2_STATUS == I", "RED" ,	"Inativo" )
	oBrowse:AddLegend( "ZZ2_STATUS == F", "BLUE" ,	"Faturado" )
	*/
	//Filtrando
	//oBrowse:SetFilterDefault("SB1->SB1_COD >= '000000' .And. SB1->SB1_COD <= 'ZZZZZZ'")
	
	//Ativa a Browse
	oBrowse:Activate()
	
	SetFunName(cFunBkp)
	RestArea(aArea)
Return Nil


Static Function MenuDef()
	Local aRot := {}
	
	//Adicionando opções
	ADD OPTION aRot TITLE 'Visualizar' ACTION 'VIEWDEF.PROJXANALIMVC' OPERATION MODEL_OPERATION_VIEW   ACCESS 0 //OPERATION 1
	ADD OPTION aRot TITLE 'Incluir'    ACTION 'VIEWDEF.PROJXANALIMVC' OPERATION MODEL_OPERATION_INSERT ACCESS 0 //OPERATION 3
	ADD OPTION aRot TITLE 'Alterar'    ACTION 'VIEWDEF.PROJXANALIMVC' OPERATION MODEL_OPERATION_UPDATE ACCESS 0 //OPERATION 4
	ADD OPTION aRot TITLE 'Excluir'    ACTION 'VIEWDEF.PROJXANALIMVC' OPERATION MODEL_OPERATION_DELETE ACCESS 0 //OPERATION 5
	//ADD OPTION aRot TITLE 'Legenda'    ACTION 'u_desAnfiozMod1Leg'      OPERATION 6                      ACCESS 0 //OPERATION X

Return aRot


Static Function ModelDef()
	//Criação do objeto do modelo de dados
	Local oModel := Nil
	
	//Criação da estrutura de dados utilizada na interface
	Local oStZZ2 := FWFormStruct(1, "ZZ2")
	
	//Editando características do dicionário
	//oStZZ2:SetProperty('ZZ2_COD',   MODEL_FIELD_WHEN,    FwBuildFeature(STRUCT_FEATURE_WHEN,    '.F.'))                                 //Modo de Edição
	//oStSB1:SetProperty('B1_COD',   MODEL_FIELD_INIT,    FwBuildFeature(STRUCT_FEATURE_INIPAD,  'GetSXENum("SB1", "SB1_COD")'))         //Ini Padrão
	//oStSB1:SetProperty('B1_DESC',  MODEL_FIELD_VALID,   FwBuildFeature(STRUCT_FEATURE_VALID,   'Iif(Empty(M->SB1_DESC), .F., .T.)'))   //Validação de Campo
	//oStSB1:SetProperty('B1_DESC',  MODEL_FIELD_OBRIGAT, Iif(RetCodUsr()!='000000', .T., .F.) )                                         //Campo Obrigatório
	
	//Instanciando o modelo, não é recomendado colocar nome da user function (por causa do u_), respeitando 10 caracteres
	oModel := MPFormModel():New("PACADMVCM",/*bPre*/, /*bPos*/,/*bCommit*/,/*bCancel*/) 
	
	//Atribuindo formulários para o modelo
	oModel:AddFields("FORMSZZ2",/*cOwner*/,oStZZ2)
	
	//Setando a chave primária da rotina
	oModel:SetPrimaryKey({'ZZ2_FILIAL','ZZ2_COD'})
	
	//Adicionando descrição ao modelo
	oModel:SetDescription("Modelo de Dados do Cadastro "+cTitulo)
	
	//Setando a descrição do formulário
	oModel:GetModel("FORMSZZ2"):SetDescription("Formulário do Cadastro "+cTitulo)
Return oModel


Static Function ViewDef()

	//Criação do objeto do modelo de dados da Interface do Cadastro de Autor/Interprete
	Local oModel := FWLoadModel("PROJXANALIMVC")
	
	//Criação da estrutura de dados utilizada na interface do cadastro de Autor
	Local oStZZ2 := FWFormStruct(2, "ZZ2")  //pode se usar um terceiro parâmetro para filtrar os campos exibidos { |cCampo| cCampo $ 'SSB1_NOME|SSB1_DTAFAL|'}
	
	//Criando oView como nulo
	Local oView := Nil

	//Criando a view que será o retorno da função e setando o modelo da rotina
	oView := FWFormView():New()
	oView:SetModel(oModel)
	
	//Atribuindo formulários para interface
	oView:AddField("VIEW_ZZ2", oStZZ2, "FORMSZZ2")
	
	//Criando um container com nome tela com 100%
	oView:CreateHorizontalBox("TELA",100)
	
	//Colocando título do formulário
	oView:EnableTitleView('VIEW_ZZ2', 'Dados - '+cTitulo )  
	
	//Força o fechamento da janela na confirmação
	//oView:SetCloseOnOk({||.T.})
	
	//O formulário da interface será colocado dentro do container
	oView:SetOwnerView("VIEW_ZZ2","TELA")
		
Return oView

User Function desAnzMod1Leg()
	Local aLegenda := {}
	
	//Monta as cores
	AADD(aLegenda,{"BR_VERDE",		"Ativo"  })
	AADD(aLegenda,{"BR_VERMELHO",	"Inativo"})
	AADD(aLegenda,{"BR_AZUL",	"Faturado"})
	
	BrwLegenda(cTitulo, "Status", aLegenda)
Return
