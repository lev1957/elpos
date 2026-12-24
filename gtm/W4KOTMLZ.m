W4KOTMLZ(STAM) ; [ 30.05.24 11:10 ] [ 27.09.16 22:06 ] [ 07.07.16 18:41 ] 
 N MLZR,KOTMLZ S MLZR=$$GET^%W1PRM("MLZR")
 I $$MGR(MLZR) S KOTMLZ=$$^%W1DICT("MANAGER") Q KOTMLZ
 S KOTMLZ=$$SHOW(MLZR,10)
 Q KOTMLZ
 ;
MGR(WAITER) ;
 I '$G(WAITER) S WAITER=$$GET^%W1PRM("MLZR")
 I +$G(@$$^W4PRM@("PSW"))=0 S @$$^W4PRM@("PSW")=99999
 I +WAITER=+$G(@$$^W4PRM@("PSW")) Q 1
 Q 0
 ;
SHOW(MLZR,SZ) ;
 I '$G(SZ) S SZ=10
 N ST S ST="<span style=""color:black;font-size:"_$$^W3FSZ(+SZ)
 I SZ["B" S ST=ST_";font-weight:bold"
 S ST=ST_""">"_$$^W4WAITER_"</span> "_$$H2U^%L1FRM($$^W4NAME(MLZR))
 Q ST
 ;
SG(WAITER) ;
 I $$MGR($G(WAITER)) Q 1
 N DV S DV=$$^W4MYDVN
 I $$DELIS^W4PRM,DV=20!(DV=22) Q 1
 I $G(@$$^W4PRM@("SGYOMMLZ")) Q 1
 Q 0
 
 
 
