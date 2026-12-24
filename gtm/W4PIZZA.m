W4PIZZA(PRT) ; [ 31.10.23 16:27 ] [ 19.10.20 19:43 ] [ 12.07.20 17:40 ] 
 N SHEM S SHEM=$$SHEM^W4P(PRT)
 Q $$SUG(SHEM)
 ;
SUG(SHEM) ;
 I SHEM["[]" Q 4
 I SHEM["()"!(SHEM[")(") Q 2
 Q 0
 ;
SUGST(STPAR) ;
 N CD S CD=$$CD^W3HZMST(STPAR)
 Q $$W4PIZZA(CD)
 ;
QN(QN) ;
 I QN[":" Q $P(QN,":",2)
 I QN["|" Q $P(QN,"|",2)
 Q ""
 ;
QNG(QN)
 I QN="++" Q "()"
 I QN="+-" Q "(_"
 I QN="-+" Q "_)"
 Q ""
 ;
QNPLUS(QN) ;
 N QNT S QNT=0
 N END S END=0
 N J F J=1:1:$L(QN) D  Q:END
 .I $E(QN,J)="+" S QNT=QNT+1
 .I QNT,$E(QN,J)="|"!($E(QN,J)=":") S END=1
 Q QNT
 ;
QNP(QN) ;
 N QNPZ,Q S QNPZ=""
 S QN=$G(QN)
 I $$^W4QNR(QN)<0 Q $P($P(QN,":"),"|")  ; -- 06/09/19
 ;
 I QN[":" D  Q QNPZ
 .S Q=$P(QN,":",2) F J=1:1:4 S QNPZ=QNPZ_$S($E(Q,J)="+":$E(Q,J),1:"-")
 I QN["|" D  Q QNPZ
 .S Q=$P(QN,"|",2) F J=1:1:2 S QNPZ=QNPZ_$S($E(Q,J)="+":$E(Q,J),1:"-")
 Q QN
 ;
 ;
DOP(QN) ;
 I QN[":" Q ":"_$P(QN,":",2)
 I QN["|" Q "|"_$P(QN,"|",2)
 Q ""
 ;
QNPZ(QN) ;
 I QN[":" Q 4
 I QN["|" Q 2
 Q 0
 ;
PCQN(QN) ;
 I QN'[":",QN'["|" Q ""
 Q "<br>"_$$^W4SHOWPZ(QN)
 ;
ITEMSHOW(ITEMSHOW) ; 
 I $G(ITEMSHOW)="" Q 0
 N CD S CD=$S(ITEMSHOW["%7E":$P(ITEMSHOW,"%7E",1),1:$P(ITEMSHOW,"~",1))
 I $$W4PIZZA(CD)=2 Q 1  
 Q 0
 
 
 
 
 
 
