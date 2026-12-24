W4SINIT ; [ 24.11.08 10:53 ] [
 I '$G(MUTAG) S MUTAG=0
 S COMP=$J($E(COMP,1,2),2)
 S MG=$TR($$GET(STRIN,"A"),"=",$C(13))
 S MG=MG_$TR($J("",37-$L(MG))," ",0)
 S MG=$E(MG,1,37) ;*** LEV
 S SUGA=$J($$GET(STRIN,"D",3,3),1)
 S SUGI=$J($$GET(STRIN,"D",5,6),2)
 S FIRST=$TR($J($$GET(STRIN,"F"),8)," ",0)
 S NEXT=$TR($J($$GET(STRIN,"G"),8)," ",0)
 S NUMT=$TR($J($$GET(STRIN,"H"),2)," ",0)
 S KUP=$TR($J($$GET(STRIN,"I"),3)," ",0)
 S:'$G(MMYY) MMYY=1010
 S YYMM=$E(MMYY,3,4)_$E(MMYY,1,2)
 S SUM=$TR($J($$GET(STRIN,"C","*",1),8)," ",0)
 S KOH=$TR($J($$GET(STRIN,"C","*",2),8)," ",0)
 S NS=$TR($J($E($G(@$$^W4SG("TOTAL")),23,24)+1,3)," ",0)
 ;
 S CVV2=$TR($$GET(STRIN,"U")," ","")
 S ASHTZ=$TR($$GET(STRIN,"Y")," ","")
 ;
 S MASOF=$E(@$$^W4SG("START"),1,7)
 Q
 ;
GET(STR,LIM,P1,P2) ;
 N A,I S A=$P(STR,LIM,2)
 F I=1:1:$L(A) Q:$E(A,I)?1U
 I $E(A,I)?1U S I=I-1
 I '$D(P1),'$D(P2) Q $E(A,1,I)
 I $G(P1),$G(P2) S:P2>I P2=I Q $E(A,P1,P2)
 I P1?1P,$G(P2) S A=$P($E(A,1,I),P1,P2)
 Q A
