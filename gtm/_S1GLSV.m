%S1GLSV ;     [ 22.12.21 07:57 ] [ 03.02.21 14:19 ] [ 20.01.21 20:57 ] 
 N %PR,%MAC1,%MAC2,%ORD
 S %ORD=1 I $G(%S3G)<0 S %ORD=-1
 S %PR=0,FLAG=0 I ($D(@MAC)#10)'=0 S %PR=1 W !,MAC,"=",@MAC
 S %MAC2=$E($R,1,$L($R)-1)_$S($E(MAC,$L(MAC))=")":",",1:"")
 S ^S000($P,1)=MAC_"=<<<<<UNDEF>>>>>"
 I %PR S ^S000($P,1)=MAC_"="_@MAC
 S %MAC1=MAC I $E(%MAC1,$L(%MAC1))=")" S %MAC1=$E(%MAC1,1,$L(%MAC1)-1)_","""")"
 I $E(%MAC1,$L(%MAC1))'=")" S %MAC1=%MAC1_"("""")"
 S %MAC1=$Q(@%MAC1) I %MAC1="" W:%PR=0 *7,!?15,"*** ARRAY ",MAC," HASN'T DESCENDANTS !" H 2 Q
PR F I=2:1:1000000 Q:%MAC1'[%MAC2  Q:%MAC1=""  S ^S000($P,I)=%MAC1_"="_$G(@%MAC1) S %MAC1=$Q(@%MAC1)
 I I=1000000 S FLAG=1
END K %MAC1,%MAC2,%PR,%ZE,%IND,%IND1,%IND2 Q
 
 
 
