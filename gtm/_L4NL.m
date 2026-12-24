L4NL ;
 K %STEC,%L4,KOD,INDEX,%TOP S:'$D(L4("EU")) L4("EU")=99
 S:'$D(L4("BE")) L4("BE")=0 S:'($D(L4("FIRST"))#2) L4("FIRST")=""
 S:'($D(L4("US"))#2) L4("US")=1
 K %MM S FLAG="",%UR=1,%PRZPT=0,%PRV=0,%PREND=0,INDEX="",NOMER=""
 S %RSTR=20,%KAV="""""",%KAV1=""""
 S %GLOB=MAC D FKOD S %UROV=%I-1
 S %XF="S %FIRST=%KAV1_%L4(""FIRST"")_%KAV1"
 S %XL="S %LASTI=0 I $D(%L4(""LAST""))#2 I @%L4(""LAST"") S %LASTI=1"
 S %XU="X:$D(%L4(""US0""))#2 %L4(""US0"") S %USL=$S($D(%L4(""US""))#2:%L4(""US""),1:1)"
 G PROV
CYC1 S %V=%MAC1,%V1=%MAC11,%V2=%PRS
 I $D(%L4("SET"))#2 X %L4("SET")
 S %MAC1=%V,%MAC11=%V1,%PRS=%V2
 S %V=%MAC1,%V1=%MAC11,%V2=%PRS
 X %XU I @%USL S %K=%K+1 S %MAC1=%V,%MAC11=%V1,%PRS=%V2 D PSTR I '%PRFIN S %IND(%K)=%NXN
 Q
PSTR ;
 I %SHS+2>%RSTR S %PRFIN=1 Q
 W !,%K,?2,";"
 I $D(%L4("TXT"))#2 S %VP=%MAC1,%VP1=%MAC11,%VP2=%PRS X %L4("TXT") S %SHS=%SHS+1 S %MAC1=%VP,%MAC11=%VP1,%PRS=%VP2 K %VP,%VP1,VP2 Q
 W ?9,$S($D(%L4("TX"))#2:%L4("TX"),1:""),$S($D(%L4("CD"))#2:$S(%L4("CD")=" ":"",%L4("CD")="":KOD_%NXN,1:%NXN),1:%NXN)
 I $D(%L4("CD")),%L4("CD")="à" S %SHS=%SHS+1 Q
 I '($D(@%MAC1)#2) W ?10," <",%NXN,"> " S %SHS=%SHS+1 Q
 S %CHAST=$S($D(%L4("SS"))#2:$P(@%MAC1,%L4("SS"),$S($D(%L4("NR"))#2:%L4("NR"),1:1)),1:@%MAC1)
 S %LASTP=60-$L(%MAC11)-$L(%NXN) W ?20," ",$E(%CHAST,1,%LASTP) S %SHS=%SHS+1
 F I=1:1 Q:$L(%CHAST)<%LASTP  W !?19,$E(%CHAST,%LASTP+1,%LASTP+60) S %LASTP=%LASTP+60,%SHS=%SHS+1
 K %CHAST Q
 ;____
PRV S %PRV=1 U $P:(NOECHO:NOWRAP)
PROV ;
 I $D(@MAC)=0 W !,"*** HASN'T DATA !" S FLAG="ND" H 2 G END1
 S FLAG="" S %MAC1=$S($F(MAC,"("):$E(MAC,1,$L(MAC)-1)_",",1:MAC_"(")
 S %PRS=$F(%MAC1,",")
BEGP ;   èÖêÖïéÑ çÄ çàÜçàâ ìêéÇÖçú
 S %INUR=%UROV+(%PRS>0)
 F %I=1:1 Q:$P($T(PAR+1),",",%I)=""  S PAR=$P($T(PAR+1)," ",2),%L4I=$P(PAR,",",%I) I $D(L4(%L4I))>0 S %L4(%L4I)=$S($D(L4(%L4I,%INUR)):L4(%L4I,%INUR),1:L4(%L4I))
 X %XF S %MAC1=%MAC1_%FIRST_")"
 S %K=0,%TOP(%UR)=1,%STEC(%UR,%TOP(%UR))=%MAC1_"!"_"0"
CYC S %PRS=$F(%MAC1,","),%RSTR=20-%L4("BE")
 S %XX=0,%YY=%L4("BE") X %POSIC W #
 S %SHS=0 I %PRS S %MAC11=$P(%MAC1,",",1,%UROV)
 I '%PRS S %MAC11=MAC_"("
 W ?10,$S($D(%L4("T1"))#2:%L4("T1"),1:""),!,%chists S %SHS=%SHS+1
 S %V=%MAC1,%V1=%MAC11,%V2=%PRS I $D(%L4("T2"))#2 X %L4("T2") S %SHS=%SHS+1
 S %MAC1=%V,%MAC11=%V1,%PRS=%V2 K %V,%V1,%V2
 S %PRFIN=0 S %NXN=$O(@%MAC1) K %IND
 S %MAC1=%MAC11_$S(%PRS:",",1:"")_"%NXN)"
 F %I=1:1 Q:%NXN=""  X %XL Q:%LASTI  D CYC1 Q:%PRFIN  S %NXN=$O(@%MAC1)
 I %K=0 W !," *** LAST LEVEL !" G:L4("EU")=98 END H 2 G VVERX^%L4NL2
 I %K=1,$D(L4(1)),L4("EU")'=(%UROV+(%PRS'=0)) G:%PRV VVERX^%L4NL2 S %NOM=1 G NOM
 S %PRV=0 I %PRFIN W !?30," *** Ñãü èêéÑéãÜÖçàü çÄÅÖêàíÖ ""-->"""
 S %LAST=$S($D(%IND(%K-%PRFIN)):%IND(%K-%PRFIN),1:"")
ZN I $D(L4("PR")) G ZNP
 K %P X %chiste R !," çéåÖê (? - àçëíêìäñàü) > ",*%SIMB
 I %SIMB=0 D ^%S1CALC G CYC
 G SERV^%L4NL2:%SIMB=27,AVAR^%L4NL2:%SIMB=13&'%PRZPT,END1:%SIMB=13&%PRZPT
 W $C(%SIMB)
 S %SIMB=$C(%SIMB) G INSTR^%L4NL2:%SIMB="?"
NOMER ;
 S %NOM=%SIMB,%PREND=0 G:%PRZPT ZNZ^%L4NL2
VVOD R *%SIMB I %SIMB>31 W $C(%SIMB)
 I $C(%SIMB)?1N S %NOM=%NOM_$C(%SIMB) S:$L(%NOM)>3 %SIMB=8 G:$L(%NOM)>3 VVOD+1 G VVOD
 I %SIMB=8 G:$L(%NOM)=0 VVOD S:$L(%NOM)=1 %NOM="" S:$L(%NOM)>1 %NOM=$E(%NOM,1,$L(%NOM)-1) W %levo G VVOD
 I %SIMB'=13&(%SIMB'=46)&(%SIMB'=44) S %NOM=%NOM_$C(%SIMB) S %SIMB=8 G VVOD+1
 I %SIMB=46 S %PREND=1
 I %SIMB=44,%UROV+(%PRS'=0)=L4("EU") S %PRZPT=1,%NOM=%NOM_"," G ZNZ^%L4NL2
 I %NOM="" G AVAR^%L4NL2
 I %NOM="." S FLAG="." S MAC=$S($P(%MAC11,"(",2)'="":%MAC11_")",1:MAC) G END1
NOM I '$D(%IND(%NOM)) W *7,?63,"*** éòàÅäÄ !!" X PEREX G ZN
 S %UR=%UR+1 S:%PRS %UROV=%UROV+1 S:%UROV=L4("EU") %PREND=1
 S %MAC1=%MAC11_$S(%PRS:",""",1:"""")_%IND(%NOM)_"""," S %PRS=1
 X %XF S %MAC1=%MAC1_%FIRST_")" S KOD=KOD_%IND(%NOM),INDEX=%IND(%NOM)
 G:'%PREND BEGP
END S MAC=$P(%MAC1,",",1,%UROV)_")"
 I $E(NOMER,$L(NOMER))="," S NOMER=$E(NOMER,1,$L(NOMER)-1)
 S %UR=%UR+1 S:%PRS %UROV=%UROV+1 S:%UROV'<L4("EU") %PREND=1
 S %MAC1=%MAC11_$S(%PRS:",""",1:"""")_%IND(%NOM)_"""," S %PRS=1
 S KOD=KOD_%IND(%NOM),INDEX=%IND(%NOM)
 I $D(%L4("US1"))#2 X %L4("US1")
 G:'%PREND BEGP
END1 U $P:(ECHO:WRAP:WIDTH=80) K %GLOB,%MAC1,%L4,%L4I,%MACF,%K,%I,%J,%IND,%NXN,%SIMB,%YES,%NOM,%SIMB,%SUB,%XF,%XL,%XU,%FIRST,%GLOB,%LASTI,%USL,%LAB,%LAST,%LASTP,%MAC11,%PRFIN,%PRS,%RSTR,%SHS,%KAV,%KAV1,%MACN Q
ZNP G ZNP^%L4NL2
 ;*****
FKOD ;
 S KOD="",%KOD="" F %I=2:1 Q:$P(%GLOB,",",%I)=""  S %KOD=$P(%GLOB,",",%I) S:%KOD["""" %KOD=$P(%KOD,"""",2) S KOD=KOD_%KOD
 S:%UR>1 INDEX=%KOD
 Q
PAR ;
 T1,T2,TXT,FIRST,LAST,BU,TX,SS,NR,US,US0,CD,BE,SET
 Q
