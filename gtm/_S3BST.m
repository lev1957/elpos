%S3BST ; HEBREW [ 15.03.19 08:18 ] [ 15.02.04 14:21 ] [ 16.01.04 11:30 ] 
 ;INP: %MBS("Z",I) - QUEST
 ;     %MBS("O",I) - ANS
 ;     %MBS("D",I,1) - MAX LENGTH OF ANS
 ;     %MBS("D",I,2) - MAX LENGTH AFTER DOT
 ;     %MBS("S",I) - SIMBOL COLLECTION
 ;     %MBS("RGS",I) - TYPE ("E","H")
 ;     %MBS("C",I) - TEST COMMAND (%FLOSH =1 - ERROR)
 ;     %MBS("B",I) - TOP BOUND
 ;     %MBS("N") - KOTERET
 ;     %MBS("DO") - COMMAND FOR AZAGA OR FOR INIT
 ;     %MBS("DZ",I) - ZAPR - DLINA ZAPR
 Q:'$D(%MBS("Z"))
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,%MBS) D ^%L1C
 U $P:(NOECHO:NOWRAP) D:'$D(%POSIC) ^%L1C W %HBR
 S:'$D(%MBS("B")) %MBS("B")=0 S:%MBS("B")>15 %MBS("B")=15 S %MBS("F")=0
 S:'$D(%MBS("DZ")) %MBS("DZ")=30 S %30V=%MBS("DZ")
 S:'$D(%RGR) %RGR=78 S %FL0=%RGR-%30V
 S %SH=0,%RST=20-%MBS("B") ;
 G VIV
 ;-
OBRVV ;
 D BEGS I $D(%TO) D:%TO="UP" VVERX,VVERX K %TO Q
 U $P:(NOECHO:NOWRAP) ;R *%C
VVOD S %S=$G(%MBS("O",%SH)) K CIST,%LS
 S %LS=%FL0-2 S:$D(%MBS("D",%SH,1))#10 %LS=%MBS("D",%SH,1)
 S:$D(%MBS("S",%SH))#10 CIST=%MBS("S",%SH)
VIZ ;
 S $X=%XX,$Y=%YY;,%FLL=""
 K %FLINSO I $D(%FLINS) S %FLINSO=%FLINS
 I $D(%MBS("RGS",%SH)),%MBS("RGS",%SH)="E" S %XX=%XX-%LS+1 S:%XX<0 %XX=0 X %POSIC D ^%ZMSL U $P:(NOECHO:NOWRAP) G CONTR
 D ^%L1ZMS U $P:(NOECHO:NOWRAP)
 I $D(%FLINSO) S %FLINS=%FLINSO
CONTR ;
 I %S=".",$D(%MBS(".")) S %TXT=" WITHOUT DOT !" D SOOB,BEGS G VIZ
 I %S="."!(%S="&") S %MBS("O",%SH)="",%SH=%SH+%KOLS+1-%SCH,%SCH=%KOLS+1 G ENDC
 I $G(%TO)="END" S %SH=%SH+%KOLS+1-%SCH,%SCH=%KOLS+1 G ENDC
 S %SOLD=%S
 I $D(%MBS("D",%SH,2)) I ($L(%S)<%LS)&(%MBS("D",%SH,2)=1) S %TXT="*** FORMAT !" D SOOB,BEGS G VIZ
 S %MC=$S($D(%MBS("C",%SH))#2:%MBS("C",%SH),$D(%MBS("C"))#2:%MBS("C"),1:"")
 I %MC'=""&(%S'="&") X "S %FLOSH=0,%TXT="""" "_%MC I %FLOSH D SOOB,BEGS K %MC G VIZ
 S %MBS("O",%SH)=%S
 S %MP=$S($D(%MBS("P",%SH))#2:%MBS("P",%SH),$D(%MBS("P"))#2:%MBS("P"),1:"")
 I %MP'="",%S'="&" X "S %FLOSH=0 S %XX=0,%YY=%MBS(""B"") X %POSIC x %chiste D @%MP" S:'$D(%SCH) %SCH=0 S %SH1=%SH,%SCH1=%SCH,%SH=%SH-%SCH D P S %SH=%SH1,%SCH=%SCH1,%MP="" K %SH1,%SCH1 D BEGS
 S %SH=%SH+1,%SCH=%SCH+1
ENDC S:%S="&" %MBS("F")=1 X %XCL
 K %FLL,%BEG,%I,%NP,%MC,%MP,%L,%C,%D,%LS,%J
 Q
VIV ;
 D P
 S %SH=%SH-%SCH+1,%SCH=1
 I $D(%MBS("LOOK")) G ZR
CVV ;
 D OBRVV G CVV:%SCH'>%KOLS
 I %MBS("F") K %MBS("O") G END
ZR S %XX=0,%YY=22 X %POSIC W %chists S %XX=5,%YY=22 X %POSIC W %HBR
 I '$D(%MBS("LOOK")) S %GET=" : 1 - oewiz ,"_$S($D(%MBS("O",%SH-%RST-1)):"2 - mcew jqn ,",1:"")_" <ENTER> "_$S('%PRFIN:"`ad jqn",1:"d`ivi") D N^%L1GET S %REG=%S
 I $D(%MBS("LOOK")) S %GET=" <ENTER> ywd",%REG="" D N^%L1GET S %SH=%SH+%KOLS+1-%SCH,%SCH=%KOLS+1
 I %REG="" G:%PRFIN END S %SH=%SH-1 G VIV
 I %REG=2&($D(%MBS("Z",%SH-%RST-1))) S %SH=%SH-1.1\%RST-1*%RST G VIV
 I %REG'=1 W *7,%vverx x %chiste G ZR
 S %SH=%SH-%SCH+1,%SCH=1
 D BEGS G CVV
END S %XX=0,%YY=23 X %POSIC
 K %SH,%SCH,CIST,%FLL,%LS,%C,%D,%REG,%KOLS,%I,%I1,%J,%30V
 K %XX,%YY X %XCL ;I $D(%ECHO) U $P:(ECHO:WRAP:WIDTH=80)
 Q
VVERX ;
 I %SCH>1 W %vverx S %SCH=%SCH-1,%SH=%SH-1
 Q
VNIZ ;
 W %vniz S %SCH=%SCH+1,%SH=%SH+1
 Q
BEGS ;
 S %XX=%RGR-%30V-2,%YY=%SCH+%MBS("B") X %POSIC
 Q
SOOB S %SAY=TXT X %XMSGV(1) K TXT,%SAY
 Q
SOOB1 W %vverxe,%chists S %XX=10,%YY=0 X %POSIC W $$W^%L1C(%TXT),%chists
 K %TXT
 Q
ER S %TXT="*** CHECK COMMAND ERROR ! " K %MBS("C") D SOOB,BEGS S $ZS="ER^%S2BST" G VIV
 Q
P ;
 I $D(%MBS("N")) S %SAY=%MBS("N") X %XMSGV S:%MBS("B")=0 %MBS("B")=1
 S %YY=%MBS("B"),%XX=0 X %POSIC X %chiste
 F %SCH=1:1:%RST S %SH=%SH+1 Q:$D(%MBS("Z",%SH))=0  D
 .S %XX=1
 .S %YY=%MBS("B")+%SCH X %POSIC
 .S:'$D(%MBS("O",%SH)) %MBS("O",%SH)="" W $J($$W^%L1C(%MBS("O",%SH)),%FL0-2)
 .S %XX=%RGR-%30V-1 X %POSIC W ":",$$HBR^%L1FRM($$W^%L1C(%MBS("Z",%SH)),%30V-1)
 S %KOLS=%SCH-'$D(%MBS("Z",%SH)) S %PRFIN='$D(%MBS("Z",%SH+1)) ;   äéã-Çé ëíêéä çÄ ùäêÄçÖ
 I $D(%MBS("DO")) X %MBS("DO")
 Q
 
