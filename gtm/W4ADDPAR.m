W4ADDPAR(HZM,CD,QN,MH,TSF,CMNT) ; [ 29.09.15 15:37 ] [ 28.09.15 13:03 ] [
 I $$CLOSE^W4HZMST(HZM) Q
 I $G(CD)="" S CD=0
 N L S L=$O(@$$^W4ORD@(HZM,9999),-1)+1
 N SUM S SUM=$J($G(QN)*$G(MH)+$G(TSF),2,2)
 S @$$^W4ORD@(HZM,L)=CD_"\\"_$$SHEM^W4P(CD)_"\"_$G(MH)_"\"_$G(QN)_"\"_$G(TSF)_"\"_SUM_"\"_$G(CMNT)
 S $P(^(L),"\",10)="@@!"
 D ^W4CALC(HZM)
 Q
