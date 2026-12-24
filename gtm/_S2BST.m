%S2BST ; [ 04/13/92 11:51 AM ]
 S:'$D(%MBS("B")) %MBS("B")=0 S:%MBS("B")>15 %MBS("B")=15 S %MBS("F")=0
 S:'$D(%MBS("DZ")) %MBS("DZ")=30 S %30V=%MBS("DZ")
 S %SH=0,%RST=20-%MBS("B") ;,$ZS="ER^%S2BST" ;
 D:'$D(%LEVO) ^%L1C G VIV
ZAPR ;
 W !,$E(%MBS("Z",%SH),1,%30V-1),?%30V,":" S:'$D(%MBS("O",%SH)) %MBS("O",%SH)="" X %XCL W %MBS("O",%SH) X %XCL
 Q
OBRVV ;
 D BEGS R *%C
 I %C=27 R *%C1:0,*%D:0 I %D>0 D VVERX:%D=%VVERX,VNIZ:%D=%VNIZ,VVOD:%D'=%VNIZ&(%D'=%VVERX) Q
VVOD S %S=%MBS("O",%SH),%FLL=1 K CIST,%LS
 I %C>31&(%C<127) S %S=$C(%C)_$E(%MBS("O",%SH),2,$L(%MBS("O",%SH)))
 S:$D(%MBS("D",%SH,1))#10 %LS=%MBS("D",%SH,1) S:$D(%MBS("S",%SH))#10 CIST=%MBS("S",%SH)
 I %C=13 S %FLL=0 G CONTR
 I $D(CIST)&(%C>31)&(%C<160) G:(CIST'[$C(%C)) OBRVV
VIZ ;
 S %PRVX=0 S:'$D(%S) %S="" S %I=$L(%S)+1 I '$D(%LS) S %LS=255
 S:'$D(%FLL) %FLL=0 S %BEG=1
 W %S D BEGS S %I=1
CYC S:'%BEG %FLL=0 S %L=$L(%S) S %A=$S(%I>%L:" ",1:$E(%S,%I))
 R:'%FLL *%C S %BEG=0 G:%C=27 SERV S %FLL=0 G TAB:%C=2,TAB:%C=9,FIN:%C=13,IC:%C=23,DC:%C=8!(%C=127),SYM:%C>31&(%C<127),CYC
SYM I $D(CIST)'=0 I '(CIST[$C(%C)) W *7 G CYC
 G:%I>%LS CYC W *%C S %S=$E(%S,1,%I-1)_$C(%C)_$E(%S,%I+1,%L),%I=%I+1 G CYC
FIN D KOH+1 G CONTR
SERV R *%C1:0,*%D:0 I %D>0 S %FLL=0 G DC:%D=216 G LEFT:%D=%LEVO,RIGHT:%D=%PRAVO,UP:%D=%VVERX,DOWN:%D=%VNIZ,ERL:%D=%CHISTS,CYC
RIGHT G:%I>%LS CYC W %pravo S %S=$E(%S,1,%I-1)_%A_$E(%S,%I+1,%L),%I=%I+1 G CYC
LEFT G:%I=1 CYC W %levo S %I=%I-1 G CYC
IC G:%L=%LS CYC S %S=$E(%S,1,%I-1)_" "_$E(%S,%I,%L) W $E(%S,%I,%L+1) X "F %NP=1:1:(%L+2-%I) W %levo" G CYC
DC I %I'>%L S %S=$E(%S,1,%I-1)_$E(%S,%I+1,%L) W $E(%S,%I,%L-1)_" " X "F %NP=1:1:%L-%I+1 W %levo" G CYC
 G:%L=0 CYC S %S=$E(%S,1,%I-2),%I=%I-1 W %levo," ",%levo G CYC
ERL G:%I>%L CYC S %S=$E(%S,1,%I-1) W $J("",%L-%I+1) X "F %NP=1:1:%L-%I+1 W %levo" G CYC
KOH D KOH+1 G CYC
 X "F %NP=1:1:$L(%S)+1-%I W %pravo" S %I=$L(%S)+1 Q
TAB S %J=%I-(%C=2*2)\10+(%C=9)*10+1 S:%J>%L %J=%L+1 S:%J<1 %J=1
 X:%J>%I "F %NP=1:1:%J-%I W %pravo" X:%J<%I "F %NP=1:1:%I-%J W %levo" S %I=%J G CYC
UP G:%I=1 CYC
 S %J=%I-80 S:%J<1 %J=1 G TAB+1
DOWN G:%I>%L CYC S %J=%I+80 S:%J>%L %J=%L+1 G TAB+1
 ;-
CONTR ;
 I %S=".",$D(%MBS(".")) S %TXT="DO YOU MASN'T ENTER DOT !" D SOOB,BEGS G VIZ
 I %S="."!(%S="&") S %MBS("O",%SH)="",%SH=%SH+%KOLS+1-%SCH,%SCH=%KOLS+1 G ENDC
 S %SOLD=%S
 I $D(%MBS("D",%SH,2)) I ($L(%S)<%LS)&(%MBS("D",%SH,2)=1) S %TXT="*** FORMAT !" D SOOB,BEGS G VIZ
 S %MC=$S($D(%MBS("C",%SH))#2:%MBS("C",%SH),$D(%MBS("C"))#2:%MBS("C"),1:"")
 I %MC'=""&(%S'="&") X "S %FLOSH=0,%TXT="""" "_%MC I %FLOSH D SOOB,BEGS K %MC G VIZ
 S %MBS("O",%SH)=%S
 S %MP=$S($D(%MBS("P",%SH))#2:%MBS("P",%SH),$D(%MBS("P"))#2:%MBS("P"),1:"")
 I %MP'="",%S'="&" X "S %FLOSH=0 S %XX=0,%YY=%MBS(""B"") X %POSIC x %chiste D @%MP" S:'$D(%SCH) %SCH=0 S %SH1=%SH,%SCH1=%SCH,%SH=%SH-%SCH D P S %SH=%SH1,%SCH=%SCH1,%MP="" K %SH1,%SCH1 D BEGS
 S %SH=%SH+1,%SCH=%SCH+1
ENDC S:%S="&" %MBS("F")=1
 K %FLL,%BEG,%I,%NP,%MC,%MP,%L,%C,%D,%LS,%J
 Q  ; ********************************** €—€‹Ž Ž‘. —€‘’ˆ *********
 ;-
VIV ;
 D P
 S %SH=%SH-%SCH+1,%SCH=1
 I $D(%MBS("LOOK")) G ZR
CVV ;
 D OBRVV G CVV:%SCH'>%KOLS
 I %MBS("F") K %MBS("O") G END
ZR S %XX=0,%YY=21 X %POSIC
 I '$D(%MBS("LOOK")) W "MODIFY - 1,"_$S($D(%MBS("O",%SH-%RST-1)):"PREVIOS SCREEN - 2 ,",1:"")_$S('%PRFIN:"NEXT SCREEN",1:"TERMINATE")_" INPUT - <Enter> " X %XCL W %chists U $P:(ECHO:WRAP) R %REG  X %XCL
 E  R "PRESS <Enter> ",Y S %REG="" S %SH=%SH+%KOLS+1-%SCH,%SCH=%KOLS+1
 I %REG="" G:%PRFIN END S %SH=%SH-1 G VIV
 I %REG=2&($D(%MBS("Z",%SH-%RST-1))) S %SH=%SH-1.1\%RST-1*%RST G VIV
 I %REG'=1 W *7,%vverx x %chiste G ZR
 S %SH=%SH-%SCH+1,%SCH=1
 ; W %vverx x %chiste w !,%vverxE,%vniz D BEGS G CVV
 D BEGS G CVV
END S %XX=0,%YY=23 X %POSIC
 K %SH,%SCH,CIST,%FLL,%LS,%C,%D,%REG,%KOLS,%I,%I1,%J,%30V
 K %XX,%YY X %XCL U $P:(ECHO:WRAP:WIDTH=80)
 Q  ; ********************
VVERX ;
 I %SCH>1 W %vverx S %SCH=%SCH-1,%SH=%SH-1
 Q
VNIZ ;
 W %vniz S %SCH=%SCH+1,%SH=%SH+1
 Q
BEGS ;
 S %XX=%30V+1,%YY=%SCH+%MBS("B") X %POSIC
 Q
SOOB W %vverxe,%chists S %XX=10,%YY=0 X %POSIC W %TXT,%chists H 3 W *13,%chists
 Q
SOOB1 W %vverxe,%chists S %XX=10,%YY=0 X %POSIC W %TXT,%chists
 X %XCL
 Q
ER S %TXT="*** ERROR IN CHECK COMMAND ! " K %MBS("C") D SOOB,BEGS S $ZS="ER^%S2BST" G VIV
 Q
P ;
 I $D(%MBS("N")) S %TXT=%MBS("N") D SOOB1 S:%MBS("B")=0 %MBS("B")=1
 S %XX=0,%YY=%MBS("B") X %POSIC X %chiste F %SCH=1:1:%RST S %SH=%SH+1 Q:'$D(%MBS("Z",%SH))  D ZAPR
 S %KOLS=%SCH-'$D(%MBS("Z",%SH)) S %PRFIN='$D(%MBS("Z",%SH+1))
 Q
