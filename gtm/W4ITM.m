W4ITM(ST,LI) ; [ 14.03.14 10:22 ] [ 13.03.14 18:43 ] [ 12.03.14 04:23 ]
 N ITM S ITM=$TR(ST,"~","^")
 I $G(LI) D
 .N CMNT0 S CMNT0=$P($$CMST0^W3HZMST(JB,LI),"~",3)
 .D SETMAIN("ITM","CMNT",CMNT0)
 Q ITM
 ;
SET(%AAA,ITM) ;
 I $G(%AAA)="" Q
 I $G(ITM)="" Q
 S $P(@%AAA,"~",15)=ITM
 Q
 ;
MAIN(A) ;
 Q $P(A,"~",15)
 ;
CDM(A) ;
 Q $P($$MAIN(A),"^",2)
 ;
NMM(A) ;
 Q $P($$MAIN(A),"^",3)
 ;
MHM(A) ;
 Q $P($$MAIN(A),"^",4)
 ;
QNM(A) ;
 Q $P($$MAIN(A),"^",5)
 ;
PUT(RKV,VL,%A) ;
 N MAIN S MAIN=$$MAIN(@%A)
 D SETMAIN("MAIN",RKV,VL)
 S $P(@%A,"~",15)=MAIN
 Q
 ;
SETMAIN(%MN,RKV,VL)
 I $G(%MN)="" Q ""
 I RKV="CDM" S $P(@%MN,"^",2)=VL
 I RKV="NMM" S $P(@%MN,"^",3)=VL
 I RKV="MHM" S $P(@%MN,"^",4)=VL
 I RKV="QNM" S $P(@%MN,"^",5)=VL
 I RKV="CMNT" S $P(@%MN,"^",7)=VL
 Q
