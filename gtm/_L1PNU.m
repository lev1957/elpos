%L1PNU ; [ 11/18/92  7:50 AM ]
 I '$D(MAC) W *7,!,"*** HASN'T GLOBAL !" Q
 K STEC S FLAG="",%UR=1 S GLOB=MAC D FKOD S UROV=%I-1
 S %VETKA=$P(MAC,"""",2),RSTR=20 G PROV
PSTR ;
 I %SHS+2>RSTR S %PRFIN=1 Q
 I '($D(^(%NXN))#2) W !?3,%NXN,?5," ",?9,"<",%MAC11_$S(%PRS:",""",1:"""")_%NXN_""") >" S %SHS=%SHS+1 Q
 S %CHAST=^(%NXN)
 S %LASTP=60-$L(%MAC11)-$L(%NXN) W !?3,%NXN,?5," ",?9,%MAC11_$S(%PRS:",""",1:"""")_%NXN_""")  ",$E(%CHAST,1,%LASTP) S %SHS=%SHS+1
 S %CHAST=$E(%CHAST,%LASTP+1,255)
 F I=0:1 S %CH1=$E(%CHAST,I*60+1,(I+1)*60) Q:%CH1=""  W !?19,%CH1 S %SHS=%SHS+1
 K %CHAST,%CH1 Q
PROV ;
 I $D(@MAC)=0 W !,*7,"*** HASN'T DATA !" S FLAG="ND" H 2 Q
 S %MAC1=$S($F(MAC,"("):$E(MAC,1,$L(MAC)-1)_","""")",1:MAC_"("""")"),FLAG="",%PRS=$F(%MAC1,",")
BEGP ;
 S %K=0,TOP(%UR)=1,STEC(%UR,TOP(%UR))=%MAC1_"!"_"0"
CYC S %SHS=0 S %MAC11=$S(%PRS:$P(%MAC1,",",1,UROV),1:MAC_"(") W #
 S %PRFIN=0 S %NXN=$O(@%MAC1) F %I=1:1 S %K=%K+1 Q:%NXN=""  D PSTR Q:%PRFIN  S %IND(%I)=%NXN S %NXN=$O(^(%NXN))
 I %I=1&(%NXN="") W !," *** LAST LEVEL !" H 2 Q
ZN K %P G:'%PRFIN&(TOP(%UR)=1) END
 D
 .N (%UPRCOD,%XMSG,%XMSGV,%TO) S %GET="NEXT SCREEN- <PGDW>, PREVIOS SCREEN - <PGUP>, EXIT - <ESC>++23,3,EE,,,C#++1,E,I" D ^%L1GET
 I $G(%TO)="PGDW" G PRAVO
 I $G(%TO)="PGUP" G LEVO
 I $G(%TO)="END" G END
 W *7 G ZN
END ;
 I $D(%ECHO) U $P:(ECHO:WRAP)
 K %MAC1,%MACF,%K,%I,%J,%IND,%NXN,%SIMB,%YES,%NOM,%SIMB,%SUB Q
LEVO ;
 I TOP(%UR)=1 W *7 S %SAY="*** BEGIN OF LEVEL !" X %XMSGV H 1 G ZN
 K STEC(%UR,TOP(%UR)) S TOP(%UR)=TOP(%UR)-1,%MAC1=$P(STEC(%UR,TOP(%UR)),"!",1)
 S %K=$P(STEC(%UR,TOP(%UR)),"!",2) G CYC
PRAVO ;
 I %NXN="" W *7 S %SAY="*** END OF LEVEL !" X %XMSGV H 1 G ZN
 X %chiste S TOP(%UR)=TOP(%UR)+1
 S %MAC1=%MAC11_$S(%PRS:",""",1:"""")_%IND(%I-1)_""")"
 S STEC(%UR,TOP(%UR))=%MAC1_"!"_(%K-1) S %K=%K-1 G CYC
FKOD ;
 F %I=2:1 Q:$P(GLOB,",",%I)=""
 Q
