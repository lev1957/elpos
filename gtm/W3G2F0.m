W3G2F(GL,FL) ; [ 18.12.17 10:39 ] [ 20.11.16 20:08 ] [ 27.08.14 18:55 ] 
 O FL::1 E  Q 0
 I $$EXIST^%L1ZOS(FL) C FL:DELETE
 O FL:(WRITE:NEWVERSION)
 U FL
 D WR(GL) ;ZWR @GL
 C FL
 Q 1
GR(FL,UCI) ;
 I $$^%L1ZOS(10,FL)<0 Q 0
 O FL:(REWIND:READONLY:EXCEPT="G ER")
 K ^AA
GR1 F  U FL R A Q:$ZEOF  I $E(A)="^" D
 .;;S ^AA($O(^AA(999999),-1)+1)="FL="_FL_"  A="_A
 .S J=$$FND(A) I 'J Q
 .S A3=$E(A,1,J-1)
 .;;S A2=""""_$TR(A2,"""","'")_""""
 .S A2=$E(A,J+1,1200)
 .I A3["^[",A3["]" S A3=$P(A3,"[")_$P(A3,"]",2,200)
 .I A3["^|" S A3=$P(A3,"|")_$P(A3,"|",3,20)
 .I $L($G(UCI)) S A3="^|"""_UCI_"""|"_$P(A3,"^",2,200)
 .S @A3=A2
EOF C FL
 Q 1
ER U $P
 I $P($ZS,",",3)["EOF" G EOF
 S $ZT=""
 S ^W3G2FER($O(^W3G2FER(9999999),-1)+1)="A3="_$G(A3)_"  A2="_$G(A2)
 D SVER^%L1X
 H 1 G GR1
 Q 0
WR(MAC) ;
 N %PR,%MAC1,%MAC2,%ORD
 S %ORD=1
 S %PR=0,FLAG=0 I ($D(@MAC)#10)'=0 S %PR=1
 S %MAC2=$E($R,1,$L($R)-1)_$S($E(MAC,$L(MAC))=")":",",1:"")
 I %PR W MAC_"="_@MAC,!
 S %MAC1=MAC I $E(%MAC1,$L(%MAC1))=")" S %MAC1=$E(%MAC1,1,$L(%MAC1)-1)_","""")"
 I $E(%MAC1,$L(%MAC1))'=")" S %MAC1=%MAC1_"("""")"
 S %MAC1=$Q(@%MAC1) I %MAC1="" Q
 F  Q:%MAC1'[%MAC2  Q:%MAC1=""  W %MAC1_"="_@%MAC1,! S %MAC1=$Q(@%MAC1)
 K %MAC1,%MAC2,%PR,%ZE,%IND,%IND1,%IND2
 Q
FND(A) ;
 N J,FL
 S J=0,FL=0
FND1 S J=J+1 I J>$L(A) Q 0
 I $E(A,J)="(" S FL=1
 I $E(A,J)=")" S FL=0
 I $E(A,J)="=",'FL Q J
 G FND1
 
 
 
