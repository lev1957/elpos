%L1G2F(GL,FL) ; [ 27.10.09 17:29 ] [ 30.04.07 12:48 ] [ 07.12.05 21:36 ]
 O FL::1 E  Q 0
 I $$EXIST^%L1ZOS(FL) C FL:DELETE
 O FL:(WRITE:NEWVERSION)
 U FL
 D WR(GL) ;ZWR @GL
 C FL
 Q 1
GR(FL) ;
 I $$^%L1ZOS(10,FL)<0 Q 0
 O FL:(REWIND:READONLY:EXCEPT="G ER")
 U FL F  R A Q:$ZEOF  I $E(A)="^" D
 .N A2,A3 S J=$$FND(A) Q:'J
 .S A2=$E(A2,J+1,1200)
 .S A3=$E(A2,1,J-1)
 .S @A3=A2
EOF C FL
 Q 1
ER U $P
 I $P($ZS,",",3)["EOF" G EOF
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
 ;
FND(A) ;
 N J,FL
 S J=0,FL=0
FND1 S J=J+1 I J>$L(A) Q 0
 I $E(A,J)="(" S FL=1
 I $E(A,J)=")" S FL=0
 I $E(A,J)="=",'FL Q J
 G FND1
