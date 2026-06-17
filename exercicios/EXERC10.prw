#Include "rwmake.ch"
/*/{Protheus.doc} EXERC10
Criando campo na SB1 de cor do produto
Criar indice com o novo campo
Posicionar e percorrer toda a SB1 com COR = VERMELHO
@type function
/*/
User Function EXERC10()

    DbSelectArea("SA1")
    SA1->(dbGotop())
    SA1->(dbSetOrder(14))
    SA1->(dbSeek('VERMELHO'))


    //posicione("SA1",14,'VERMELHO',"A1_COD")

    while SA1->(!eof())
        //SA1->(dbDelete())
        SA1->(dbSkip())
    enddo
Return
