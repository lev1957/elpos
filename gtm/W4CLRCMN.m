W4CLRCMN(CMNT,FL) ; [ 21.06.21 06:48 ] [ 17.06.21 16:48 ] [ 21.08.20 13:56 ] 
 I $G(CMNT)="" Q ""
 S CMNT=$$RPL^%L1FRM(CMNT,"%20"," ")
 I CMNT["{{" S CMNT=$P(CMNT,"{{",1)
 S CMNT=$$SPA^%L1FRM(CMNT)
 S CMNT=$$CNWEB^%L1FRM(CMNT)
 ;;I $$MV(CMNT) S CMNT=$P(CMNT,"<",1,$L(CMNT,"<")-1)
 I CMNT?.E1"<"1N.N.E S CMNT=$$^W4CLHRMV(CMNT,$G(FL))
 Q $TR(CMNT,"{}_","   ")
 ;
MV(CMNT) I CMNT?.E1"<"1N.N.E1" "." "1N.N Q 1
 Q 0
 
 
 
 
 
 
 
