%L4NU ;   [ 08.08.01  5:33 PM ] [ 06/15/98 11:34 AM ] [ 06/13/98  9:30 AM ]
 K %STEC,%L4,KOD,INDEX,%TOP,NOMER,%PRTCH,%ORD S:'$D(L4("EU")) L4("EU")=99
 S %ORD=1 I $G(%S3G)<0 S %ORD=-1
 S:'$D(L4("BE")) L4("BE")=0 S:'($D(L4("FIRST"))#2) L4("FIRST")=""
 S:'($D(L4("US"))#2) L4("US")=1
 K %MM S FLAG="",%UR=1,%PRZPT=0,%PRV=0,%PREND=0,INDEX="",NOMER=""
 S %VETKA=$P(MAC,"""",2),%RSTR=20,%KAV="""""",%KAV1=""""
 S %GLOB=MAC D FKOD S %UROV=%I-1
 S %XF="S %FIRST=%KAV1_%L4(""FIRST"")_%KAV1"
 S %XL="S %LASTI=0 I $D(%L4(""LAST""))#2 I @%L4(""LAST"") S %LASTI=1"
 S %XU="X:$D(%L4(""US0""))#2 %L4(""US0"") S %USL=$S($D(%L4(""US""))#2:%L4(""US""),1:1)"
 G PROV
CYC1 S %V=%MAC1,%SS="" S:$D(^(%NXN))#2 %SS=^(%NXN)
 I $D(%L4("SET"))#2 X %L4("SET") S %V=$O(@%V) S %V=%MAC1
 X %XU I @%USL S %V=$O(@%V) S %K=%K+1 D PSTR I '%PRFIN S %IND(%K)=%NXN
 I $E(%V,1,2)?1"^"1U S %V=$O(@%V)
 S %V=%MAC1
 Q
PSTR ;
 I %SHS+2>%RSTR S %PRFIN=1 Q
 W !?3 I '$D(L4("PR")),'$D(%L4("NOM")) W %K,?5,";"
 I $D(%L4("TXT"))#2 S %V=%MAC1 X %L4("TXT") S %V=$O(@%V) S %SHS=%SHS+1 Q
 S %KODL4=$S($D(%L4("TX"))#2:%L4("TX"),1:"")_$S($D(%L4("CD"))#2:$S(%L4("CD")=" ":"",%L4("CD")="":KOD_%NXN,1:%NXN),1:%NXN)
 I '($D(^(%NXN))#2) W ?10," <",%NXN,"> " S %SHS=%SHS+1 Q
 S %CHAST=$S($D(%L4("SS"))#2:$P(^(%NXN),%L4("SS"),$S($D(%L4("NR"))#2:%L4("NR"),1:1)),1:^(%NXN))
 W ?9,%KODL4 ; X %XCL S $X=$L(%KODL4)+9
 I $D(%L4("CD")),%L4("CD")="I" S %SHS=%SHS+1 Q
 S %LASTP=69-$L(%KODL4) W " ",$E(%CHAST,1,%LASTP) S %SHS=%SHS+1
 F %II=1:1 S %CHASTL4=$E(%CHAST,%LASTP*%II+1,%LASTP*(%II+1)) Q:%CHASTL4=""  W !?$L(%KODL4)+9," ",%CHASTL4 S %SHS=%SHS+1
 K %CHAST,%KODL4,%CHASTL4 Q
 ;___
PRV S %PRV=1
PROV U $P:(NOECHO:NOWRAP:NOESC)
 I $D(@MAC)=0 W:'$D(L4("ND")) !!,"*** HASN'T DESCENDANTS !" S FLAG="ND" H 2 G END1
 S FLAG="" S %MAC1=$S($F(MAC,"("):$E(MAC,1,$L(MAC)-1)_",",1:MAC_"(")
 S %PRS=$F(%MAC1,",")
BEGP ;
 S %INUR=%UROV+(%PRS>0)
 F %I=1:1 Q:$P($T(PAR+1),",",%I)=""  S PAR=$P($T(PAR+1)," ;",2),%L4I=$P(PAR,",",%I) I $D(L4(%L4I))>0 S %L4(%L4I)=$S($D(L4(%L4I,%INUR)):L4(%L4I,%INUR),1:L4(%L4I))
 X %XF S %MAC1=%MAC1_%FIRST_")"
 S %K=0,%TOP(%UR)=1,%STEC(%UR,%TOP(%UR))=%MAC1_"!"_"0"
CYC S %PRS=$F(%MAC1,","),%RSTR=20-%L4("BE")
 S %XX=0,%YY=%L4("BE") X %POSIC X %chiste
 S %SHS=0 I %PRS S %MAC11=$P(%MAC1,",",1,%UROV)
 I '%PRS S %MAC11=MAC_"("
 W ?10,$S($D(%L4("T1"))#2:%L4("T1"),1:""),!,%chists S %SHS=%SHS+1
 I $D(%L4("T2"))#2 X %L4("T2") S %SHS=%SHS+1
 X %XCL
 S %PRFIN=0 S %NXN=$O(@%MAC1,%ORD) K %IND
 F %I=1:1 Q:%NXN=""  X %XL Q:%LASTI  D CYC1 Q:%PRFIN  S %NXN=$O(^(%NXN),%ORD)
 I %K=0 W:L4("EU")'=98 !," *** LAST LEVEL !" X %XCL G:L4("EU")=98 END H 2 G:%UR>1 VVERX S FLAG="ND" G END1
 I %K=1,$D(L4(1)),L4("EU")'=%INUR G:%PRV VVERX S %NOM=1 G NOM
 S %PRV=0 I %PRFIN W !?30," *** LOOK AT ""-->""" X %XCL
 S %LAST=$S($D(%IND(%K-%PRFIN)):%IND(%K-%PRFIN),1:"")
 G ZN
END S MAC=$P(%MAC1,",",1,%UROV)_")"
END01 I $E(NOMER,$L(NOMER))="," S NOMER=$E(NOMER,1,$L(NOMER)-1)
END1 ;;S %CL0=44 X %XCL U $P:(ECHO:WRAP)
 K %GLOB,%L4I,%MAC1,%L4,%MACF,%K,%KOD,%I,%J,%IND,%NXN,%SIMB
 K %YES,%NOM,%SIMB,%SUB,%XF,%XL,%XU,%FIRST,%GLOB,%LASTI,%USL
 K %LAB,%LAST,%LASTP,%MAC11,%PRFIN,%PRS,%RSTR,%SHS,%VETKA,%KAV,%KAV1,%MACN
 Q
 ;*
FKOD ;
 S KOD="" S KOD1=$P($P(%GLOB,"(",2),")") S:$E(KOD1)="""" KOD1=$P(KOD1,"""",2)
 F %I=2:1 Q:$P(%GLOB,",",%I)=""  S %KOD=$P(%GLOB,",",%I) S:%KOD["""" %KOD=$P(%KOD,"""",2) S KOD=KOD_%KOD
 S:%UR>1 INDEX=%KOD I $E(KOD,$L(KOD))=")" S KOD=$E(KOD,1,$L(KOD)-1)
 S KOD1=KOD1_KOD
 Q
PAR ;
 ;T1,T2,TXT,FIRST,LAST,BU,TX,SS,NR,US,US0,US1,CD,BE,SET,NOM
 Q
%L4NU4 ;
ZN I $D(L4("PR")) G ZNP
 K %P S %XX=0,%YY=22 X %POSIC,%chiste W " NUMBER (? - HELP > "
 X %XCL W %chists R *%SIMB X %XCL
 I $D(%UPRCOD($ZB)),$T(@%UPRCOD($ZB))'="" G @%UPRCOD($ZB)
 I %SIMB>31,%SIMB<192 W $C(%SIMB) X %XCL
 I %UROV+(%PRS'=0)=L4("EU"),$D(L4(",")) S %PRZPT=1
 ;;I %SIMB=0 D ^%S1CALC S %K=$P(%STEC(%UR,%TOP(%UR)),"!",2) G CYC
 G SERV:%SIMB=27!'%SIMB,AVAR^%L4NU3:%SIMB=13&('%PRZPT!(NOMER="")),END1:%SIMB=13&%PRZPT
 S %SIMB=$C(%SIMB) G INSTR^%L4NU3:%SIMB="?"
NOMER ;
 S %NOM=%SIMB,%PREND=0
VVOD R *%SIMB G:%SIMB=27!(%SIMB>191) VVOD
 I %SIMB>31 W $C(%SIMB) X %XCL
 I $C(%SIMB)?1N S %NOM=%NOM_$C(%SIMB) I '%PRZPT S:$L(%NOM)>3 %SIMB=8 G:$L(%NOM)>3 VVOD+1
 I $C(%SIMB)?1N G VVOD
 I %SIMB=8 G:$L(%NOM)=0 VVOD S:$L(%NOM)=1 %NOM="" S:$L(%NOM)>1 %NOM=$E(%NOM,1,$L(%NOM)-1) W %levo," ",%levo G VVOD
 I '$D(%L4("NOM")),%SIMB'=13&(%SIMB'=46)&(%SIMB'=44)&(%SIMB'=45)!((%SIMB=44!(%SIMB=45))&'%PRZPT) S %NOM=%NOM_$C(%SIMB) S %SIMB=8 G VVOD+1
 I %SIMB=46 S %PREND=1,%PRTCH=""
 I %SIMB=44,%PRZPT S %NOM=%NOM_"," G VVOD
 I %SIMB=45,%PRZPT S %NOM=%NOM_"-" G VVOD
 I %NOM="",NOMER="" G AVAR^%L4NU3
 I %PRZPT G ZNZ
 I %NOM="." S FLAG="." S MAC=$S($P(%MAC11,"(",2)'="":%MAC11_")",1:MAC) G END1
NOM I '$D(%L4("NOM")),'$D(%IND(+%NOM)) W *7,?63,"*** ERROR !!" X PEREX G ZN
 I $D(%L4("NOM")),'$D(^(%NOM)) W *7,?63,"*** ERROR !!" X PEREX G ZN
NOM1 S %UR=%UR+1 S:%PRS %UROV=%UROV+1 S:%UROV'<L4("EU") %PREND=1
 S %NOMMENU=$S($D(%L4("NOM")):"%NOM",1:"%IND(+%NOM)")
 S %MAC1=%MAC11_$S(%PRS:",""",1:"""")_@%NOMMENU_"""," S %PRS=1
 S KOD=KOD_@%NOMMENU,INDEX=@%NOMMENU
 I $D(%L4("US1"))#2 X %L4("US1")
 G:'%PREND BEGP
 G END
ZNP K %P X %chiste G:'%PRFIN&(%TOP(%UR)=1) END1
 R !!?15,"NEXT- '-->',PREVIOS - '<--', EXIT - <ENTER> ",*%SIMB
 X %XCL
 G SERV:%SIMB=27,END1:%SIMB=13
 W *7 X PEREX G ZNP
ZNZ ;
 S %S=%NOM,%FLE=0
 I %S["-" F %JJ=1:1 S %NOM=$P(%S,",",%JJ) Q:%NOM=""  D DO1
 G EN1
DO1 ;
 I %NOM?1"-"1N.N S %NOM=$E(%NOM,2,10) K:$D(@%NOMMENU) %MM(@%NOMMENU) S %S=$P(%S,",",1,%JJ-1)_$P(%S,",",%JJ+1,255) K %NOM Q
 I %NOM?1"-"1N.N1"-"1N.N S %NOM1=$P(%NOM,"-",2),%NOM2=$P(%NOM,"-",3) F %NOM=%NOM1:1:%NOM2 K:$D(@%NOMMENU) %MM(@%NOMMENU) S %S=$P(%S,",",1,%JJ-1)_$P(%S,",",%JJ+1,255)
 I  K %NOM,%NOM1,%NOM2 Q
 I %NOM?1N.N1"-"1N.N S %NOM1=$P(%NOM,"-",1),%NOM2=$P(%NOM,"-",2) S %NOM="" F %JJ2=%NOM1:1:%NOM2 S:$D(^(%JJ2)) %NOM=%NOM_%JJ2_","
 I  S $P(%S,",",%JJ)=$E(%NOM,1,$L(%NOM)-1) K %NOM,%NOM1,%NOM2,%JJ1,%JJ2
 Q
EN1 ;
 S %FLE=0 F %JJ=1:1 S %NOM=$P(%S,",",%JJ) Q:%NOM=""  I '$D(@%NOMMENU) W !,%NOM," - Ž˜ˆŠ€ !" S %FLE=1
 G:%FLE ZN S %JE=%JJ-1 S %PREND=1
 F %JJ=1:1:%JE S %NOM=$P(%S,",",%JJ),%MM(@%NOMMENU)=%MAC11_$S(%PRS:",""",1:"""")_@%NOMMENU_""")",NOMER=NOMER_$S(NOMER'="":",",1:"")_@%NOMMENU
 S %NOM1="" F %JJ=1:1:$L(NOMER,",") S %JJ1=$P(NOMER,",",%JJ) I %JJ1'="",$D(%MM(%JJ1)) S %NOM1=%NOM1_%JJ1_","
 S NOMER=$E(%NOM1,1,$L(%NOM1)-1)
 I %L4("US")=1 S %SAY=" ***  "_NOMER X %soob
 G ZN
SERV R *%P1:0,*%P:0 G LEVO:%P=%LEVO,PRAVO:%P=%PRAVO,VVERX:%P=%VVERX
 W *7,?63,"*** ERROR !" X PEREX G ZN
LEVO ;
 I %TOP(%UR)=1 W *7,?43,"*** BEGIN OF LEVEL!" H 2 X PEREX,%XCL G ZN
 K %STEC(%UR,%TOP(%UR)) S %TOP(%UR)=%TOP(%UR)-1,%MAC1=$P(%STEC(%UR,%TOP(%UR)),"!",1) S %K=$P(%STEC(%UR,%TOP(%UR)),"!",2) G CYC
PRAVO ;
 I %NXN=""!%LASTI W *7,?33,"*** END OF LEVEL !" H 2 X PEREX,%XCL G ZN
 X %chiste S %TOP(%UR)=%TOP(%UR)+1
 S %MAC1=%MAC11_$S(%PRS:",""",1:"""")_%LAST_""")"
 S %STEC(%UR,%TOP(%UR))=%MAC1_"!"_(%K-1) S %K=%K-1 G CYC
VVERX ;
 N A R *A:0
 I '$D(L4("BU")),%UR=1 S FLAG="^" G END01
 S %PRZPT=0 S %GLOB=%MAC1 D FKOD S %UROV=%I-1
 I %UROV=1 S FLAG="^" G END1
 I $D(L4("BU")) I %UROV-1=L4("BU") S FLAG="^" G END1
 K %STEC(%UR) S %UR=%UR-1,%UROV=%UROV-1 I %UROV>1 S %UROV=%UROV-1
 S %MAC1=$P(%STEC(%UR,%TOP(%UR)),"!",1) S %K=$P(%STEC(%UR,%TOP(%UR)),"!",2) G CYC
 Q
