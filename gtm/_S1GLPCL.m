%S1GLPCL ; [ 08/23/91  9:36 AM ]
 ; èÖóÄíú
 S %PR=0,FLAG=0 I ($D(@MAC)#10)'=0 S %PR=1 W !,MAC,"=",@MAC
 S %MAC2=$S($F(MAC,"("):$E(MAC,1,$L(MAC)-1)_",",1:MAC_"(")
 S %MAC1=%MAC2_""""")" S %IND1=$O(@%MAC1) G:%IND1="" END
VN1 S %IND1=$O(@%MAC1)
 I %IND1="" G VV
 S %MAC1=%MAC2_""""_%IND1_""")"
VN ;
 D PC
 S %MAC2=$E(%MAC1,1,$L(%MAC1)-1)_","
 S %MAC1=%MAC2_""""")"
 G VN1
VV ;
VV1 ;
 I $L(%MAC1,",")<3 S %MAC2=$P(MAC,"(")_"("
 E  S %MAC2=$P(%MAC1,",",1,$L(%MAC1,",")-2)_","
 S %MAC1=$P(%MAC1,",",1,$L(%MAC1,",")-1)_")"
 I $L(%MAC1,",")<$L(MAC,",")!($L(%MAC1,",")=$L(MAC,",")&(MAC["("))!(%MAC1=")") G END
 G VN1
PC ;
 I %IND1'="",($D(@%MAC1)#10)'=0 W !,%MAC1,"=",@%MAC1
 Q
END ;K %MAC1,%MAC2,MAC,%IND1 Q
 Q
