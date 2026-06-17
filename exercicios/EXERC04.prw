//Tipos de Dados e conversão
User Function EXERC04
    Local cNum:= 10.5
    Local dDataDe:= date()
    Local dDataDB:= dDataBase
    Local cValTeste:= "109"

    //Convertendo numérico para string
    cNum:= cValTochar(cNum)
    msgInfo("Convertido para string "+cNum)

    //Conversões de datas
    dDataDe:= dtoc(dDataDe)
    msgInfo("Tipo da variavel "+valtype(dDatade))
    dDataDe:= ctod(dDataDe)
    msgInfo("Tipo da variavel dDataDe "+valtype(dDatade))
    a:= stod("20220715")

    //Converte de string para numerico
    cValTeste:= val(cValTeste)


Return
