W4COUR(COD,KV) ; [ 04.03.25 15:41 ] [ 
 ;;S ^AA("W4COUR","KV")=$G(KV)
 N KVZ,SL 
 S COD=$$DOP^W4NAME(COD)
 I $G(KV) S KVZ=KV
 E  S KVZ=$$KVZ(COD)
 ;;S ^AA("W4COUR","KVZ")=KVZ
 S SL=$$SLKV^W4LEVPR($G(KVZ))
 ;;S ^AA("W4COUR","SL")=SL
 I SL Q 1
 N TFK S TFK=$$GET1^W4LEVPR(COD,"TFK")
 I $$COUR(TFK) Q 1
 Q 0
 ;
COUR(TX) ; 
 I TX["gily" Q 1
 I TX["COURIER" Q 1
 Q 0
 ;
KVZ(OVED) ;
 S OVED=$$DOP^W4NAME(OVED)
 Q $P($G(@$$^W4GNAME@(OVED)),"\")
 
 
 
 
 
 
 
 
 
 
 
 
