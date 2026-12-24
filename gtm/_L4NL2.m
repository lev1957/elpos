%L4NL2 ;
AVAR ;
 R !,"  EXIT ? (Y/N) <Y> ",%YES
 I %YES="D"!(%YES="Y")!(%YES="") S FLAG="AB" G END1^%L4NL
 G:%YES="N" ZN^%L4NL
 G AVAR
INSTR W !!,ZWEZD,!
 W !,"->  "
 W !,"<-  "
 W !,"^",!,"!   "
 W !,"<Enter>- ",!,ZWEZD,! R !?40," <Enter>",YES
 S %K=$P(%STEC(%UR,%TOP(%UR)),"!",2) G CYC^%L4NL
SERV R *%P1:0,*%P:0 I %P>0 G LEVO:%P=%LEVO,PRAVO:%P=%PRAVO,VVERX:%P=%VVERX W *7,?63,"*** ERROR !" X PEREX G ZN^%L4NL
LEVO ;
 I %TOP(%UR)=1 W *7,?43,"*** BEGIN OF LEVEL!" X PEREX G ZN^%L4NL
 K %STEC(%UR,%TOP(%UR)) S %TOP(%UR)=%TOP(%UR)-1,%MAC1=$P(%STEC(%UR,%TOP(%UR)),"!",1) S %K=$P(%STEC(%UR,%TOP(%UR)),"!",2) G CYC^%L4NL
PRAVO ;
 I %NXN="" W *7,?33,"*** END OF LEVEL !" X PEREX G ZN^%L4NL
 X %chiste S %TOP(%UR)=%TOP(%UR)+1 S %MAC1=%MAC11_$S(%PRS:",""",1:"""")_%LAST_""")" S %STEC(%UR,%TOP(%UR))=%MAC1_"!"_(%K-1) S %K=%K-1 G CYC^%L4NL
VVERX ;
 I '$D(L4("BU")),%UR=1 S FLAG="^" G END1^%L4NL
 S %PRZPT=0 S %GLOB=%MAC1 D FKOD^%L4NL S %UROV=%I-1 I %UROV=1 S FLAG="^" G END1^%L4NL
 I $D(L4("BU")) I %UROV-1=L4("BU") S FLAG="^" G END1^%L4NL
 K %STEC(%UR) S %UR=%UR-1,%UROV=%UROV-2
 S:%UROV=0 MAC=$P(MAC,"(",1),%PRS=0,KOD="" S %GLOB=$P(%MAC1,",",1,%UROV) D FKOD^%L4NL S %K=0 S:'%PRS %UROV=1 S:%PRS MAC=%GLOB_")" G PRV^%L4NL
 Q
ZNP K %P X %chiste G:'%PRFIN&(%TOP(%UR)=1) END1^%L4NL
 R !!?15,"NEXT SCREEN.- '-->',PREVIOS SCREEN - '<--', EXIT - <Enter> ",*%SIMB
 G SERV:%SIMB=27,END1^%L4NL:%SIMB=13
 W *7 X PEREX G ZNP
ZNZ R %S S %S=%NOM_%S I '$D(NOMER) S NOMER=""
 S %FLE=0 F %JJ=1:1 S %NOM=$P(%S,",",%JJ) Q:%NOM=""  I '$D(%IND(%NOM)) W !,%NOM," - éòàÅäÄ !" S %FLE=1
 G:%FLE ZN^%L4NL S %JE=%JJ-1 S %PREND=1
 F %JJ=1:1:%JE S %NOM=$P(%S,",",%JJ),%MM(%IND(%NOM))=%MAC11_$S(%PRS:",""",1:"""")_%IND(%NOM)_""")" S NOMER=NOMER_%IND(%NOM)_","
 G ZN^%L4NL
