W4NMB(NMB) ; [ 17.01.18 17:42 ] [ 
 S NMB=$TR(NMB," ","")
 S NMB=$TR(NMB,"-","")
 N J,NMB1,A S NMB1="" 
 F J=1:1:$L(NMB) S A=$E(NMB,J) Q:A'?1N&(A'=".")  D
 .S NMB1=NMB1_A
 I $L(NMB1)<4 S NMB1=+NMB1
 Q NMB1
 ;
NMB(STAM) ;
 Q $$W4NMB($$GETP^%W1PRM("NMB"))
