%L1LIST ;DJM;LIST HFS FILE; [ 11/10/91  2:53 PM ]
 ;COPYRIGHT MICRONETICS DESIGN CORP. (c) 1986
 S %DEV="",%OFN="",%VM=$V($V(44),-3,2)#16=0,%PRM2="" I $D(%HBRY) W %HBR
START ;
 S $ZT="ZG "_$ZL_":ERR^%L1LIST"
 ;W !?10,$P($P($ZV,","),"-")," - Host File Lister Utility",!
FILE I $D(%FN),%FN'?.P G OPEN
 I $D(%FN),%FN="" G EXIT
 R !,"File Name: ",%FN
 I %FN="^L" D DIR^%SDEV U 0 W ! G FILE
 I %FN="." S %FN=%OFN W "..>  ",%FN
 I %FN=""!(%FN="^")!(%FN="^Q")!(%FN="^q") G EXIT
 I %FN="?" W !!,%ENG,"Enter name of host file to be displayed.",!,"The default path name is the one from which MSM was started.",!,"Enter '^L' to list the contents of a directory." W:$D(%HBRY) %HBR
 I %FN="?" W:$ZV["PC" %ENG,!,"To list a file on drive A, enter 'A:FILENAME'." W:%OFN'="" !,"Enter '.' to redisplay file '",%OFN,"'" W ! G FILE W:$D(%HBRY) %HBR
 G OPEN
VMFILE ;
 R !,"File identifier: ",%FN
 I %FN="." S %FN=%OFN W "..>  ",%FN
 I %FN=""!(%FN="^")!(%FN="^Q")!(%FN="^q") G EXIT
 I %FN="?" W !!,"Enter file identifier (i.e., spool id) of the CMS file to be displayed." W:%OFN'="" !,"Enter '.' to redisplay file '",%OFN,"'."
 I  W !,"The file must have been previously spooled to MUMPS from CMS."
 I  W !,"Enter ^L to see a list of the CMS files that have been spooled.",! G VMFILE
 I %FN="^L" D INT^%RDRLIST G VMFILE
 I %FN'=+%FN W *7,"  ... must be numeric" G VMFILE
 G:'$ZB($V(0,-4,2),128,1) OPEN
OPEN S %OFN=%FN F %DEV=54:-1:51 O %DEV:(%FN:%PRM2):0 G:$T GOTDEV
 W %ENG,!,*7,"*** All HFS devices (#51-54) are in use.. retry later ***",*7,! W:$D(%HBRY) %HBR G EXIT
GOTDEV ;
 U %DEV I $ZA<0 U 0 C %DEV W %ENG,*7," ...File not found" W:$D(%HBRY) %HBR G FILE
 I %VM S %SIZE=0 U 0 G SCROLL
 U %DEV:(::0:2) S %SIZE=$ZB U %DEV:(::0:0),0
SCROLL ;
 S %LAST=1
 W !," <"_$G(%LPP0,23)_">: dxey " R %LPP S:%LPP="" %LPP=$G(%LPP0,23) I %LPP="^" C %DEV G FILE
 I %LPP="^Q"!(%LPP="^q") C %DEV G EXIT
 I %LPP'?1.N W ! W:%LPP'="?" *7 W %ENG,"   Please enter number of lines per output page, 0 means no paging" W:$D(%HBRY) %HBR D RULES G SCROLL
 I %LPP>0 G PAGING
 W !!,"------Start of file: ",%FN," ----------------------------------"
 F %I=1:1 U %DEV R %LINE Q:$ZC  U 0 W !,%LINE
 U 0 W !,"------End of file: ",%FN," ----------------------------------",!
%EOF ;
 C %DEV S %FN="" G FILE
PAGING ;
 K %LINES,%PG S %PG=%LPP+%LPP
 U 0 W !! S $Y=0 ;W "------Start of file: ",%FN," "
 F %I=$X:1:79 W "-"
 W ! S %EOF=0
 F %I=1:1 D:$Y>(%LPP-1) PAGE G:%EOF=2 CLOSE Q:%EOF  U %DEV S:+$E(%I,2,99)=0 %LINES(%I)=$ZB S %PG(%I)=$ZB K %PG(%I-%PG) R %LINE Q:$ZC  U 0 W %LINE,!
 U 0 ;W "------End of file: ",%FN," "
 F %I=$X:1:79 W "-"
 W ! C %DEV S %FN="" G FILE
PAGE ;
 U %DEV S %OFST=$ZB U 0
 W "<",%FN,"> @line#",%I W:%SIZE " (",$J(%OFST/%SIZE*100,0,0),"%) " R %LINE S %X=$X W *13 F %J=0:1:%X W " "
 W $C(13) S $Y=0 I %LINE="" S %LAST=%I Q
 I %LINE="^" S %EOF=1 Q
 I %LINE=" " S $Y=%LPP-1 Q
 I %LINE="^Q"!(%LINE="^q") S %EOF=2 Q
 G:%LINE?1"-"1.N BACKUP I %LINE="?" D RULES W ! G PAGE
 I %LINE="-" S %LINE="-"_$G(%LPP0,23) G BACKUP
 I %LINE?1"+"1.N S $Y=$S(%LINE>%LPP:0,1:%LPP-%LINE) S %LAST=%LAST+%LPP-$Y Q
 I %LINE'?1.N D RULES W ! G PAGE
 W %ENG,"<...skipping ",%LINE," line",$S(%LINE=1:"",1:"s"),"...>",! W:$D(%HBRY) %HBR
 U %DEV F %I=%I+1:1:%I+%LINE S:+$E(%I,2,99)=0 %LINES(%I)=$ZB S %PG(%I)=$ZB K %PG(%I-%PG) R %LINE I $ZC S %EOF=1 Q
 S %LAST=%I Q
BACKUP ;
 S %I=%LAST+%LINE,%LINE=%I
 I %I<1 S %I=1
 W %ENG,!,"Resuming display at line #" W:$D(%HBRY) %HBR
 I $D(%PG(%I)) U %DEV:(::%PG(%I))
 E  S %J=+($E(%I)_$E("00000000",1,$L(%I)-1)) U %DEV:(::%LINES(%J)) F %J=%J:1:%I-1 R %X
 U 0 W %I,! S $Y=$Y-2 U %DEV S %LAST=%I
 F %J=0:0 S %J=$N(%PG(%I)) Q:%J<0  K %PG(%J)
 Q
CLOSE C %DEV
EXIT K %DEV,%EOF,%FLIST,%FN,%I,%J,%KN,%LINE,%LAST,%LINES,%LPP,%OFST,%OFN,%PG,%PRM2,%SIZE,%X,%VM Q
ERR ;
 C:%DEV'="" %DEV U 0
 I $F($ZS,"<INRPT>") U 0 W !!,"...Aborted." D EXIT V 0:$J:$ZB($V(0,$J,2),#0400,7):2
 Q
RULES ;
 W %ENG,!!,"At the end of every page, the file name will be displayed in angle brackets,"
 W !,"the current line number in the file"
 W:'%VM " and the amount of data above the current",!,"line (expressed as a percentage of the file size)"
 W " will be displayed,"
 W !,"and the output will pause.",!
 W !,"When the output pauses, choose one of the following:"
 W !,?5,"To proceed in the normal fashion press return."
 W !,?5,"To proceed after skipping a set number of lines enter the number."
 W !,?5,"To backup several lines, enter a '-' then the number of lines to backup"
 W !,?5,"To display several more lines, enter a '+' then the number of lines"
 W !,?5,"To choose another host file enter '^'."
 W !,?5,"To exit this routine enter '^Q'." W:$D(%HBRY) %HBR
 ;W !,"Hit any key to begin displaying ",%FN S %X=$X R *%LINE W *13 F %J=0:1:%X W " "
 Q
