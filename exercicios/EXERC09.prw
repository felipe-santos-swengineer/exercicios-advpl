#Include "rwmake.ch"

//Percorrendo tabelas do sistema
User Function EXERC09()
  Local aArea:= getArea()
  Local nQtdReg:= 0
  dbSelectArea("SB1")
  SB1->(dbGotop())
  SB1->(dbSetOrder(1))
  while SB1->(!eof())
    nQtdReg+=1
    nReg:= SB1->(recno())
    SB1->(dbSkip())
  enddo
  alert("quantidade de registros da SB1 "+cValtochar(nQtdReg))
  RestArea(aArea)

  //Posicionando pelo recno
  SB1->(dbGoto(nReg))

  //Atualiando informação
  Reclock("SB1",.F.)
    SB1->B1_DESC := "PRODUTO ATUALIZADO A "+time()
  MsUnlock()
  

  //Buscando informação
  //SB1->(dbseek())

  //Incluindo informação
  //reclock("SB1",.T.)

  //Posicionando por outro indice de busca

Return
