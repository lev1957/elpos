%S2ERGP ; [ 02/20/94 11:58 AM ]
 X %chista
 D HELP
B U $P:(ECHO:WRAP:WIDTH=80) R !!,"COD SIMBOL (?,?? - HELP)> ",%KODSMB G:%KODSMB="" END
 I %KODSMB="?" D HELP G B
 I %KODSMB="??" D HELP1 G B
 W $C(%KODSMB)
 R "  PRESS KEY > ",*%KEY G:%KEY=13 B
 I %KEY>31&(%KEY<160) W !,*7,"*** COD (",%KEY,") IS THE SIMBOL KOD ",$C(%KEY) S %Q("Z")="DO" D ^%S1ASK G:'YES B
 I $D(%UPRCOD(%KEY))#2 W !,*7,"*** COD (",%KEY,") USE IN EDITOR COMMAND ",%UPRCOD(%KEY) S %Q("Z")="DO" D ^%S1ASK G:'YES B
 S ^%MKOD(%KEY)=%KODSMB
 G B
END S %Q("Z")="ERASE ALL UPDATE COD",%Q("U")="N" D ^%S1ASK
 I YES K ^%MKOD
 U $P:(NOECHO:NOWRAP)
 Q
HELP ;
 W !! F I=176:1:191 W "   ",$C(I)
 W ! F I=176:1:191 W $J(I,4)
 W !! F I=192:1:207 W "   ",$C(I)
 W ! F I=192:1:207 W $J(I,4)
 W !! F I=208:1:223 W "   ",$C(I)
 W ! F I=208:1:223 W $J(I,4)
 X %XCL Q
HELP1 N N S N="" W !!
 F I=1:1 S N=$O(^%MKOD(N)) Q:N=""  W:'(I#6) !! W $C(N)," ",$C(^(N)),"      "
 W !
 Q
