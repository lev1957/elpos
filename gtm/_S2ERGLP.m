%S2ERGLP ; [ 02/24/93  6:13 PM ]
 N (%G,%UPRCOD,%XMSGV,%XMSGN,%XMSG) D ^%L1C N $ZT S ZT=$ZT S $ZT="ZG "_$ZL_":ER^%S2ERGLP"
GB K %G S %GET="GLOBAL:^++0,1,EE,,,C#++20,E,I" D ^%L1GET Q:%S=""!($G(%TO)="END")
 I $E(%S)'="^" S %S="^"_%S
 S %S2GLB=%S S %S2LB="GB" I $D(@%S2GLB)
GB1 I %S2GLB'["(" S %S2GLB=%S2GLB_"("
 I $E(%S2GLB,$L(%S2GLB))=")" S %S2GLB=$E(%S2GLB,1,$L(%S2GLB)-1)_","
IN S %GET="INDEXES:++0,32,EE#++20,E,I" D ^%L1GET G:%S=""!($G(%TO)="END") GB
 S %S2IND=%S S %S2LB="IN" I $D(@(%S2GLB_%S2IND_")"))
IN1 F %S2UR=1:1:$L(%S2IND,",") D
 .S %S2GLBU=%S2GLB_$P(%S2IND,",",1,%S2UR)_")"
 .S %S2INDU=$P(%S2IND,",",%S2UR)
 .S %G(%S2UR)=" "_$TR($J("",%S2UR-1)," ",".")_"S "_%S2INDU_"="""" F  S "_%S2INDU_"=$O("_%S2GLBU_") Q:"_%S2INDU_"=""""  D"
 S %G=$L(%S2IND,",")
 S $ZT=ZT Q
ER I $ZS["SYNTX"!($ZS["INDER") S $ZT="ZG "_$ZL_":ER" D  G @%S2LB
 .S %SAY=" ERROR !++0,70,EE,I" W *7 X %XMSG H 2 S %SAY="        ++0,70,EE,I" W *7 X %XMSG
 S $ZT="ZG "_$ZL_":ER" G @(%S2LB_1)
