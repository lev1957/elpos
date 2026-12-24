%RCMP ;JWC;COMPARE ROUNTINES {BETWEEN UCI'S} [ 09/16/93  3:16 PM ]
 ;Copyright Micronetics Design Corp. @1986
 U 0 N $ZT S $ZT="" ;;S $ZT="G ERR^%RCMP" U 0
 W !?10,$P($P($ZV,","),"-")," - ","Routine Compare Utility"
DOIT D SET,BG
 D COMP
 U 0 W !!,"**** DONE ****" G EXIT
SET S:'$D(%SP) %SP=.55
 S %SCR="Y",%SEL="Y"
 Q
ERR ;
 I $F($ZS,"CTRAP") U 0 W !!,"...Aborted." D EXIT
 Q
EXIT ;I $D(%HI) V 2:$J:%HI:2
 I $D(%DEV),%DEV'=$I C %DEV
 K %LCT,%LPP,%SCR,%WH,%DAT,%DAT1,%LY,%N,%TIM,%V,%ZA,%LD,%LF,%DN,%HI,%LD,%LF,%LM,%LX,%Q,%RUM,%SP,%UCI,%UI,%,%D,%S,%ED,%ES,%DD,%T,%X,%Y,%TTL,%TAD,%TMD,%TDL,%TSM,%I,%LL,%SEL,%TIM1,%DAY1,%YY,%TY,%DEV,%FN,%TP,%P,%CL,QUIT,VIEW
 K ^UTILITY($J,1),^(2)
 Q
BG S %SEL="Y"
GDEV2 R !!,"Line per page <16>: ",%LPP S:%LPP="" %LPP=16
 I %LPP="?" W !!,"Enter a positive integer for line per page",!,"Enter '^' for Scroll question" G GDEV2
 I %LPP'>0 W "Must be a positive interger" G GDEV2
 ;
GDEV3 W !!,"Line width <80> :" R %WH S:%WH="" %WH=80 I %WH="^" G GDEV2
 I %WH="?" W !!,"Enter number of characters per line" G GDEV3
 I %WH'>0 W "Must be a positive integer" G GDEV3
 S %WH=%WH-20\2
 ;
GLST R !!,"Listing level (S/D/B) <B>: ",%LL S:%LL="" %LL="B"
 S:$A(%LL)>96 %LL=$C($A(%LL)-32)
 S %Q=$S(%LL="^":-1,%LL="^Q":1,1:0) I %Q Q
 I %LL="?" D GLST1 G GLST
 G:%LL'="D"&(%LL'="S")&(%LL'="B") GLST QUIT
GLST1 W !!,"Enter 'B' for a brief listing (identical code is not listed).",!
 W "      'D' for a detailed listing (all source code is listed).",!,"      'S' for a statistics listing (counts only).",!,"Enter '^' return to previous question",!,"Enter '^Q' to exit the utility." QUIT
HIUI W !!,"     Enter the name of the routine to be compared, or"
 W !,"         <RETURN> to accept the default routine name"
 W !,"     '-' to skip the compare of this routine.",!,"     '^' or '^Q' to exit the utility." QUIT
 ;
COMP U 0
 W !!,"Compare : " R %N Q:%N=""
 D RED1^%L1ED(%N)
 I '$D(^S000($P)) W !,%N,"   ...  Routine not found",! G COMP
 S %ES=$O(^S000($P,99999),-1)
 M ^UTILITY($J,1,%N)=^S000($P)
 W " To : " R %DN Q:%DN=""
 S:%DN="" %DN=%N I %N=%DN W *7,"   ...  same routine" G COMP
 D RED1^%L1ED(%DN)
 I '$D(^S000($P)) W !,%N,"   ...  Routine not found",! G COMP
 S %ED=$O(^S000($P,99999),-1)
 M ^UTILITY($J,2,%DN)=^S000($P)
NOE ;
 S %DEV=$P
 U %DEV ;;W !!,"REPORT AT: ",%TIM1," ",%DAT1
 W !!,"= STATUS = === LINES FROM ",%N," ===",?%WH+14,"=== LINES FROM ",%DN," ===",!
 S (%Q,%LCT,%TTL,%TAD,%TSM,%TMD,%TDL)=0,%D=1
 F %S=1:1:%ES S %DD=%D D RATE,FRMT Q:%Q
 Q:%Q  G:%D>%ED STA
 S %DD=%D,%D=%ED+1 D DLT Q:%Q
STA U %DEV W !!,"STATISTICS: ",$S(%TSM:%TSM,1:"Zero"),?16," LINE",$S(%TSM'=1:"S ARE",1:" IS")," THE SAME"
 W !?12,$S(%TMD:%TMD,1:"Zero"),?16," LINE",$S(%TMD'=1:"S",1:"")," MODIFIED IN SOURCE ROUTINE"
 W !?12,$S(%TAD:%TAD,1:"Zero"),?16," LINE",$S(%TAD'=1:"S",1:"")," ADDED TO SOURCE ROUTINE"
 W !?12,$S(%TDL:%TDL,1:"Zero"),?16," LINE",$S(%TDL'=1:"S",1:"")," DELETED FROM SOURCE ROUTINE",!
 K ^UTILITY($J,1),^(2) Q
 ;
RATE S %X=^UTILITY($J,1,%N,%S)
 I %D>%ED S %P=0 Q
 D LRT Q:%P>%SP
 K %T S %TP=0
 F %=2:1:$L(%X," ") S %LX=$P(%X," ",%) D:(%LX'="") RAT1
RAT0 I %TP>2 X "F %=1:1:%TP S %P=%P+(%Y[%T(%))" S %P=%P/%TP
 Q:%P>%SP!(%D=%ED)!(%D=(%DD+7))
 S %D=%D+1 D LRT Q:%P>%SP
 G RAT0
RAT1 I %LX'="" S %TP=%TP+1,%T(%TP)=" "_%LX
 Q:%T(%TP)'[","
 S %T=%T(%TP),%TP=%TP-1
 F %I=1:1:$L(%T,",") S %TP=%TP+1,%T(%TP)=$P(%T,",",%I)
 Q
LRT S %Y=^UTILITY($J,2,%DN,%D)
 I %X=%Y S %P=2 QUIT
 S %LX=$P(%X," ",1),%LY=$P(%Y," ",1)
 S %P=(%LX'="")&(%LY'="")&(%LX=%LY)
 Q
FRMT G:%P>%SP FMT1 S %Y="" D DSP S %D=%DD Q
FMT1 G:%D=%DD FMT2
 S %T=%X,%TY=%Y D DLT S %X=%T,%Y=%TY
FMT2 D DSP S %D=%D+1 Q
DLT S %X="" F %DD=%DD:1:%D-1 S %Y=^UTILITY($J,2,%DN,%DD) D DSP Q:%Q
 Q
DSP S %V=$S(%X="":"%TDL",%Y="":"%TAD",%P=2:"%TSM",1:"%TMD")
 S @%V=@%V+1,%Q=0,%TTL=%TTL+1
 Q:(%LL="B"&(%P=2))!(%LL="S")
 U %DEV W !,"[",$S(%X="":"DELETED ",%Y="":"  ADDED ",%P=2:"  SAME  ",1:"MODIFIED"),"]",$E(%X,1,%WH+2),?%WH+12," <> ",$E(%Y,1,%WH+2) D PSS Q:%Q
 S %LX=$L(%X),%LY=$L(%Y),%LM=$S(%LX>%LY:%LX,1:%LY)
 F %=%WH+3:%WH:%LM D
 .W !,?12,$E(%X,%,%+%WH-1),?%WH+12," <>   ",$E(%Y,%,%+%WH-1) D PSS Q:%Q
 Q
PSS Q:%SCR="N"!(%SCR="n")  S %LCT=%LCT+1 Q:%LCT<%LPP
PSS1 U 0 R !,"<>",%Q#1
 I %Q="?" W !,"Enter <RETURN> to display next page",!,"      ^ to quit the process" G PSS1
 I %Q="^"!(%Q="")  S %LCT=1,%Q=(%Q="^")
 Q
