%L1ED ; [ 24.12.26 13:54 ] [ 28.12.23 17:57 ]
 N L1EDZDIR S L1EDZDIR=$ZDIR
 N %L1DIR
 I $L($G(%NAM)) S %S=%NAM D:%S'="$"&(%S'="-") RED1(%S) D ERG G END
CYC F  S %NONAME=0 D RED Q:%NONAME
END S $ZDIR=L1EDZDIR Q
 ;
RED U $P W ! S %GET="ROUTINE NAME :++24,2,EE,,,C#++8,E,I"
 D ^%L1GET I %S=""!(%TO="END") S %NONAME=1 Q
 I %S="-"!(%S="$") G ERG
 D RED1(%S)
ERG K ^S222($J) M ^S222($J)=^S000($P)
 I '$D(%NAM) K U,L,R
 u $P s $ZT="",%TIP="R" d ^%S2ERG
 S $ZT="" X %chista
 K %Q S %Q("Z")=" SAVE ",%Q("X")=1,%Q("Y")=0 D ^%S1ASK I 'YES G ERED
ERGN S %GET="NAME :++0,20,EE#"_$P($TR($ZPARSE($G(%PR),"NAME"),"_","%"),".")_"++8,E,I"
 D ^%L1GET Q:%S=""
 S %PROG=%S
 s %PR=$TR(%S,"%","_")_".m"
 I $L($G(%L1DIR)) S %PR=%L1DIR_%PR
 S %CMM=$P(^S000($P,1)," ;",2,90) D  S %CMM=$P(%CMM," [ ")_" [ "_$ZD($H,"DD.MM.YY 24:60")_" ] [ "_$P(%CMM,"[ ",2+%DFR,3+%DFR) S ^(1)=$P($G(^S000($P,1))," ;")_" ;"_%CMM
 .S %DFR=0 S %DTOLD=$P($P(%CMM,"[ ",2)," ",1) I $$^%L1DC($H,1)=%DTOLD S %DFR=1
 S $ZT="g WNOOPEN"
 o %PR:(newversion)
 s $ZT=""
 f I=1:1 q:'$D(^S000($P,I))  u %PR w $$STW(^(I)),!
 c %PR u $P
 K ^UTILITY($J),^TMPS111($J)
 M ^UTILITY($J,1,"[ NEW ]")=^S000($P)
 M ^UTILITY($J,2,"[ OLD ]")=^S222($J)
 S ^UTILITY($J,1)="[ NEW ]"
 S ^UTILITY($J,2)="[ OLD ]" D ^%L2RCMP
 S DIR=$ZGBLDIR I %L1DIR="/usr/local/mumps/" S DIR="/usr/local/mumps/mumps.gld"
 M ^[DIR]%ERGS(+$H,%PROG,$P($H,",",2))=^TMPS111($J)
 S ^[DIR]%ERGS(+$H,%PROG)=$$^%L1ZU(0)
 W !,"COMMENT :",! S %S="" D ^%ZMSL S ^[DIR]%ERGS(+$H,%PROG,$P($H,",",2))=%S
 S ^[DIR]%ERGS(+$H,%PROG)=$ZROU
 W ! ZLINK %PR
 ;
 I $G(^P1PRM("CODEX")) D
 .N PROG S PROG=%PR
 .ZSY "cp /home/gtmuser/app/mumps/"_PROG_" /home/gtmuser/codex-project/gtm/"
 .ZSY "git -C /home/gtmuser/codex-project add gtm/"_PROG
 .ZSY "git -C /home/gtmuser/codex-project commit -m """_PROG_" updated""" 
 .ZSY "git -C /home/gtmuser/codex-project push"
 ;
ERED k ^S000($P),^TMPS111($J),^S222($J)
 Q
RNOOPEN U $P W *7,"  NO PROGRAMM ! " q
WNOOPEN U $P W *7," ERROR !" G ERGN
 ;
RED1(%S) s %PR=$TR(%S,"%","_")_".m"
 K ^S000($P)
 S $ZT="g RNOOPEN"
 S %L1DIR=$$DIR(%PR)
 I $L(%L1DIR) D
 .I $E(%L1DIR,$L(%L1DIR))'="/" S %L1DIR=%L1DIR_"/"
 .S %PR=%L1DIR_%PR
 c %PR
 o %PR:(readonly:record=2048:rewind)
 S $ZT="g REOF"
 N I,X S I=0
 f  u %PR r X S I=I+1,^S000($P,I)=$TR(X,$C(9)," ")
REOF ;
 c %PR Q
DIR(%PR) ;
 N %DIR S %DIR=""
 I '$$EXIST^%L1ZOS(%PR) D
 .N OK S OK=0
 .F ND=1:1:$L($ZROU," ") D  Q:OK
 ..N ZD S ZD=$P($ZROU," ",ND) I $E(ZD,$L(ZD))'="/" S ZD=ZD_"/"
 ..I $$EXIST^%L1ZOS(ZD_%PR) S %DIR=ZD,OK=1 Q
 Q %DIR
 ;
STW(ST)
 N ST0,J,SMB
 S ST0=""
 F J=1:1:$L(ST) D
 .S SMB=$E(ST,J)
 .I $A(SMB)>127&($A(SMB)<155) S SMB=$C($A(SMB)-32) ;;,SMB=$TR(SMB,%TES2,%TES1)
 .S ST0=ST0_SMB
 Q ST0
 
 
 
 




