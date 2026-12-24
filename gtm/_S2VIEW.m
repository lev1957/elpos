%S2VIEW ;DJM;MAIN EDITOR;                         [ 03.03.21 10:19 ] [ 20.06.07 08:13 ] [ 08.03.07 08:00 ] 
 ; INPUT: ^TMPS111($J,
 ;        %S2V("TXT"),%S2V("TXT1") - HEADER
 ;        %S2V("TXTN") - BOTTOM HEADER
 ;        %S2V("VGR") - TOP SCREEN MARGIN
 ;        %S2V("NGR") - BOTTOM SCREEN MARGIN
 ;        %S2V("LEFT") - LEFT MARGIN
 ;        %S2V("LAB") - ROUTINE LABEL(%TIP="R") OR LINE NUMBER (%TIP="G")
 ;        %S2V("PRINT") - ASK FOR PRINT
 ;        %S2V("PROG") - PROGRAMM NAME IF <F9> WAS PRESSED
 ;        %S2V("IND") - LINE INDEX ON(=1) OR OFF (=0)
 ;        %S2V("HBR") - VIEW DROM RIGHT SIDE
 ;----------------------------------------------------------------
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%S2V,%TIP,%Z,%JSP) D ^%L1C
 N $ZT,%ECHO
 S %HBRY="" I $D(%S2V("NOHB")) K %HBRY
BEG ;
 S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ER^%L1X"
 S %BG=1 I $D(%S2V("FIFO")) O "S2VFIFO":FIFO
 I '$D(^TMPS111($J,1)) S %SAY=" ! mipezp oi` " X %XMSGV(1) Q
 S %BEG=1
 S %MOUSE=$$INIT^%L2MOUSE K %screen
M1 D INIT
M11 S:'$D(U) U=1 S:'$D(^TMPS111($J,U)) ^TMPS111($J,U)=""
 S:'$D(L) L=0 S:'$D(R) R=L+%S2GW
 S %XX=0,%YY=%S2V("VGR") I %S2V("VGR")=1!(%TYPCRT="PC") X %POSIC W %chists
 I $D(%S2V("FIFO")),$L($G(%S2V("ZPOS"))) U "S2VFIFO":(EXCEPTION="G M12") D  I $L(%STROKA) G 1110
 .S %ZPOS=%S2V("ZPOS"),%STROKA=""
 .S %RNAME=$P(%ZPOS,"^",2) Q:%RNAME=""
 .I %RNAME'=$G(%S2V("RNAME")) S %S2V("RNAME")=%RNAME D GETS1^%L1RV(%RNAME)
 .S %STROKA=$P(%ZPOS,"^")
 ;
M12 S %X=0,%Y=%S2V("VGR"),RL=R-L+1,%K=L D USE
 I $D(%S2V("HBR")),%BG S %BG=0 G HOME
 D:'$D(%S2V("LAB")) P
 I $$HZGTOUCH^%L2MOUSE,'$$KB^%L2MOUSE!$D(%S2V("TOUCH")),%BEG S %BEG=0 G VNIZE
M13 S:$D(U1) U=U1 S:$D(Y1) %Y=Y1 S:$D(X1) %X=X1 S %K=L+%X K U1,Y1,X1
M2 I $G(TXT)'="" D STR1
 I $G(TXT1)'="" D STR21
 I $G(%S2V("TXTN"))'="" D STRN
 ;I $G(TXT)="" S %SAY=" <ESC> - d`ivi , <PGUP> - mcew sc , <PGDW> - `ad sc " X %XMSGV
 I '$D(^TMPS111($J,U)) S ^(U)=""
 S %SS=^(U) D USE
3 K HOME,ENDS
 D USE
 I %FLI=1 W %vverxe,%CLI,"+",U,":",$L(^TMPS111($J,U)),":",%K+1,":",%Y,":",%X+1,%CCL ;,%chists ;X %XCL ;W !
 I %FLI=2 W %vverxe,%LIGHT1,$S(%CVET&(%TYPCRT="PC"):%CV("CF"),%CVET:%CV("YF"),1:""),"LINE:",$J(U,3) W:$G(%S2V("IND"))'["." "  POS:",$J(%K+1,3)," " W %CCL
 S %YY=%Y,%XX=%X X %POSIC
READ ;
 I '$D(^TMPS111($J,1)) S ^(1)=""
 D ^%L1MSGBR
 I $D(%S2V("FIFO")) U "S2VFIFO":(EXCEPTION="G READ1") R %ZPOS:0 I $T D  I $L(%STROKA) G 1110
 .S %RNAME=$P(%ZPOS,"^",2) Q:%RNAME=""
 .I %RNAME'=$G(%S2V("RNAME")) S %S2V("RNAME")=%RNAME D GETS1^%L1RV(%RNAME)
 .S %STROKA=$P(%ZPOS,"^")
READ1 D USE S C="" K C1,C2,C3,C4
 G:$G(%PRKB) READ2
 I $$HZGTOUCH^%L2MOUSE,'$$KB^%L2MOUSE!$D(%S2V("TOUCH")) D  G:C="ENTER"!(C="") 13 G:$A(C)<33 READ1 G:C'?1U.E READ G:$T(@C)="" READ G @C
 .S %L1NMB("VIEW")="" K %PRKB
 .W *27,7 S C=$$^%L1NMB("") W *27,8
 .I $D(^TMPS111($J,1)) Q
READ2 R *C:1 E  K %PRKB G READ
READ21 G:%TYPCRT="PC" C27 S ZB="",ZB0=$ZB
 F %JJ=2:1:$L($ZB) S ZB=ZB_$A($E($ZB,%JJ))
 I ZB=9191 R *C1:0 I C1>0 S ZB=ZB_C1
 I $D(%UPRCOD(ZB)),$A($E(ZB0))=27 G:$T(@%UPRCOD(ZB))="" READ G @%UPRCOD(ZB)
 I $A($E(ZB0))=27,ZB=113 G ESC
 ;
C27 I C=27 D DELAY R:'$D(%FLL) *C1:%WAIT G:C1<0 ESC D  I CC,$D(%UPRCOD(CC)),$T(@%UPRCOD(CC))'="" K %FLL G @%UPRCOD(CC)
 .S CC="" Q:C1=27  D DELAY R:'$D(%FLL) *C2:%WAIT Q:C2<0  Q:C2=27  S:C2>0 CC=C1_C2 Q:$D(%UPRCOD(CC))
 .R:'$D(%FLL) *C3:%WAIT Q:C3<0  Q:C3=27  S:C3>0 CC=CC_C3 Q:$D(%UPRCOD(CC))
 .R:'$D(%FLL) *C4:%WAIT Q:C4=27  S:C4>0 CC=CC_C4
 I $G(C1)=27 K C1 S C=27 G C27
 I $G(C2)=27 K C2 S C=27 G C27
 I $G(C3)=27 K C3 S C=27 G C27
 I $G(C4)=27 K C4 S C=27 G C27
 I $G(C)=27 G C27
 ;
 I C=0 R *C1:%WAIT I C1>0 S C="0"_C1
 I C=2,$D(^%dbg)#2 S ^%dbg(+^%dbg,"B",U)="+"_U_"^"_$P(^%dbg(+^%dbg),"^",2) I $D(^TMPS111($J,1)) S ^(U)=%CLI_^(U) G M12
COM I $D(%UPRCOD(C)),$T(@%UPRCOD(C))'="" G @%UPRCOD(C)
 I $C($E(C))="=" G ESC
 I C<127,C>31 G READ
 G ERCOM:C<32&(C-31)&(C-29)
 G READ
PRAVO I %X<(RL-1) S %K=%K+1,%X=%X+1 G:%FLI 3 W %pravo G READ
 S SDV=1 D SPRAVO S SDV=60,%K=%K+1,RL=1+R-L,%Y=%S2V("VGR") D P G M13
MET G 1
27 ;
ESC S %XX=22,%YY=23 X %POSIC W:'$D(%S2V("PRINT")) !
 I $D(%S2V("PRINT")),@(%L1DEV_">2") S %GET=" 99 - qitcdl , 96 - xenyl , 95 - xeciyl oikdl " D N^%L1GET I %S>94 D
 .X %chista S PRT=$J S USTR=3,%DEV="USTR",%L1OUT("PRINTER")="",%L1OUT("KOT")=$G(%S2V("TXT1")),%L1OUT("S2V")=""
 .I $D(%S2V("PRINT","KOT"))#2 S %L1OUT("KOT")=%S2V("PRINT","KOT")
 .N N S N="" F  S N=$O(%S2V("PRINT","KOT",N)) Q:N=""  S %L1OUT("KOT",N)=%S2V("PRINT","KOT",N)
 .S %L1OUT("DAF")="" S:$D(%S2V("PRINT","SMALL")) %L1OUT("PRINTER","SMALL")=""
 .I $D(%S2V("PRINT","SM"))#2 S %L1OUT("SM")=%S2V("PRINT","SM")
 .I %S=96!(%S=95) D
 ..N OTB S OTB=%S
 ..F  S %GETHB="" S %GET=": dxrd #30" D N^%L1GET S HEARA=%S Q:$L(HEARA)
 ..K %GETHB
 ..N SUGM S @("SUGM="_%L1SUG)
 ..I OTB=95 K %L1LPT("SND") D  Q:'$G(%L1LPT("SND"))
ZM ...S %GET=": fkxnl xeciyl oikdl ++13,60,HH,,R#++4,E,I++++++^MRKZ\\\\VP" D ^%L1GET Q:%S=""!(%TO="END")
 ...S %L1LPT("SND")=%S I %L1LPT("SND")=$$^%L1MRK S %SAY=" ! jnvrl xcyl mrh oi` " X %XMSGV(1) G ZM
 ...S %L1LPT("SND","ARX")=$G(%S2V("TXT1"))_"\"_SUGM_"\"_HEARA
 ..I OTB=96 K %L1("ARX") S %L1LPT("ARX")=$G(%S2V("TXT1"))_"\"_SUGM_"\"_HEARA
 ..S %L1LPT("DEV")=54,USTR=3
 .N %S2V D Z31^%L1OUT
 .U 0 S %GET="<DONE>" D N^%L1GET
 ;;U 0 W $C(27,91),"1;1;24;80w"
 ;;W $C(27,91),"1;24r" I %TYPCRT'="PC" S %XX=1,%YY=%S2V("NGR") X %POSIC W !
 X %XCL ;;I $D(%ECHO) U $P:(ECHO)
 I %TYPCRT["VT5" U 0 W $C(27),"[?3l"
 I $$HZGTOUCH^%L2MOUSE S %XX=0,%YY=22 X %POSIC,%chiste H .5 I $D(^TMPS111($J,1))
 K %S2V,%L1NMB C:$D(%S2V("FIFO")) "S2VFIFO" Q
HBR I '$D(%HBRY) S TXT="HEBREW" D STR1 S %HBRY="" S X1=%X,Y1=%Y,U1=U S U=U-(%Y-%S2V("VGR")+1)+1 G M12
 I $D(%HBRY) K %HBRY S TXT="ENGLISH" D STR1 S X1=%X,Y1=%Y,U1=U S U=U-(%Y-%S2V("VGR")+1)+1 G M12
MOD G 3
FIND G 6
IND I %FLI S %FLI=0 S TXT="INDEX OUT" D STR1 H 1 G 3
 S %FLI=1 G 3
TABN G:'$D(%SIMB) 810 S %KK=%K F I=U:-1:1 S %OPOZ=0 S:U'=I %KK=$L(^TMPS111($J,I)) D 801 Q:%OPOZ>0&(%KK>0)
 G 802
801 F JJ=0:0 S J=$F(^TMPS111($J,I),%SIMB,%OPOZ) Q:J>%KK!(J=0)!(%KK=0)  S %OPOZ=J
 Q
802 ;
 S TXT="" S:I=1&'%OPOZ TXT=" NOT" S TXT=TXT_" FOUND" D STR1 H 1 G 3:'%OPOZ
 S %OPOZ=%OPOZ-$L(%SIMB)-1
 S %Y=I-U+%Y,%X=%OPOZ-%K+%X,U=I,%K=%OPOZ I %X<RL,%X'<0,%Y<%S2V("NGR"),%Y>0 G 3
 S L=%OPOZ,R=L+RL-1 G M12
810 G READ:'%K S C=%K-%X,%K=%K-.1\10*10,%X=%K-C G:%K'<L 3
 S SDV=L-%K D SLEVO S SDV=60 G M12
TAB I '$D(%SIMB) G 910
 S RAZ=%SIMB,J=%K+2 F I=U:1 Q:'$D(^TMPS111($J,I))  S J=$F(^(I),RAZ,J) Q:J
 S TXT="" S:'J TXT=" NOT " S TXT=TXT_" FOUND" D STR1 G 3:'J S J=J-$L(RAZ)-1
 S %Y=I-U+%Y,%X=J-%K+%X,U=I,%K=J I %X<RL,%X'<0,%Y<%S2V("NGR") G 3
 S L=J,R=L+RL-1 G M12
910 G READ:%K>230 S C=%K-%X,%K=%K\10+1*10,%X=%K-C G:%K'>R 3
 S SDV=%K-R D SPRAVO S SDV=60,RL=1+R-L,%Y=%S2V("VGR") D P S %X=R-L,%K=R G M13
END S S=$L(^TMPS111($J,U)),%K=$S(S<L:L,S>R:R,1:S),%X=%K-L G 3
ENDS ;
ENDL S ENDS="" I $D(%S2V("HBR")),'$D(HOME) G HOME
 S S=$L(^TMPS111($J,U)) I S>R S SDV=S-R D SPRAVO S %X=0,%Y=%S2V("VGR"),RL=1+R-L,%K=L D P
 S %X=0,%Y=%S2V("VGR"),RL=1+R-L,%K=L D P ;?
 S:$D(U1) U=U1 S:$D(Y1) %Y=Y1 K U1,Y1 S %K=S,%X=%K-L S SDV=60
 G 3
PGLN G 3:'L D SLEVO G M12
COR S %L1WE="" S %YY=19,%XX=0 X %POSIC W %chists,"<<LINE ",U,">>" S %S=^TMPS111($J,U),%6=20
 D ^%L2ERSTR R YYY S U1=U,U=U-(%Y-%S2V("VGR")+1)+1,Y1=%Y S:U<1 U=1 G M12
 ;;D P G 3
13 ;
BK S %K=L,%X=0 G VNIZ
HOME S HOME="" I $D(%S2V("HBR"))&'$D(ENDS) G ENDL
 I L>0 S SDV=L D SLEVO S SDV=60 G M12
 S %K=0,%X=0 G M12 ;;3
PGUP I U'>(%Y-%S2V("VGR")+1) S %SAY=" ! mipezp zligz " X %XMSGV(1) G 3
  S U=U-(%Y-%S2V("VGR")+1)-%S2V("RSTR")+1 S:U'>0 U=1 G M12
PGRG G 3:L>195 D SPRAVO G M12
SPRAVO S L=L+SDV,U1=U,Y1=%Y,U=U-(%Y-%S2V("VGR")+1)+1,R=R+SDV Q
VNIZE D VNIZE1 G M2
VNIZE1 W %vverxe F I=1:1:%S2V("NGR")-1 Q:'$D(^TMPS111($J,U-(%Y-%S2V("VGR")+1)+I))  W %vniz
 S:'$D(^TMPS111($J,U-(%Y-%S2V("VGR")+1)+I)) I=I-1
 S U=U-(%Y-%S2V("VGR")+1)+I,%Y=I,%K=L,%X=0
 Q
PRSC ;
 D ^%L1PRSC
 G M2
PGDW ;
PGDN ;
 I '$D(^TMPS111($J,U-(%Y-%S2V("VGR")+1)+%S2V("RSTR")+1)) S %SAY=" ! mipezpd seq " X %XMSGV(1) G 3
 S U=U-(%Y-%S2V("VGR")+1)+%S2V("RSTR")+1 G BEG+2
VVERX G:%Y=%S2V("VGR1") VIRA S U=U-1,%Y=%Y-1 G M2
VNIZ S U=U+1,%Y=%Y+1 G MAINA:(%Y+1)'<%S2V("NGR"),M2
LEVO G READ:'%K I %X>0 S %K=%K-1,%X=%X-1 G 3
 S SDV=1 D SLEVO S SDV=60 G M12
SLEVO S R=R-$S(L>SDV:SDV,1:L),L=$S(L>SDV:L-SDV,1:0) S U1=U,U=U-(%Y-%S2V("VGR")+1)+1,Y1=%Y Q
SBROS G:^TMPS111($J,U)=%SS 13 S ^(U)=%SS D V G 13
V S %YY=%Y,%XX=$S(%TYPCRT="PC":0,1:%S2V("LEFT")) S:%XX<0 %XX=0 X %POSIC W %chists D W(U,L+1,R) Q
VVERXE S %K=L,U=U-(%Y-%S2V("VGR1")+1)+1,%X=0,%Y=%S2V("VGR1") G M2
P S %XX=%S2V("LEFT") D  I $O(^TMPS111($J,1))
 .I $O(^TMPS111($J,1))
 .;I %S2V("NGR")>23 S %XX=%S2V("LEFT"),%YY=%S2V("VGR") X %POSIC,%chiste Q
 .F I=%Y:1:%S2V("NGR") S %YY=I X %POSIC W $J("",%S2V("RIGHT")-%S2V("LEFT"))
 F I=0:1:%S2V("RSTR")-1 Q:'$D(^TMPS111($J,I+U))  S %YY=I+%Y,%XX=$S(%TYPCRT="PC":0,1:%S2V("LEFT")) X %POSIC D W(I+U,L+1,R) X %XCL W %chists
 ;W %vverxe,%chists Q
 Q
MAINA G:'$D(^TMPS111($J,1)) 3
 S:'$D(^TMPS111($J,U)) ^(U)="" X %XCL W ! S %XX=0,%YY=%S2V("VGR")-1 X %POSIC W %chists S %Y=%S2V("NGR")-1 D V G M2
 ;;S U1=U,U=U-%S2V("RSTR")+1,Y1=%S2V("NGR") G M12
VIRA ;
 G:U<(%S2V("U1")+1) 3 S U=U-1
 X %XCL
 I %TYPCRT="PC",%S2V("RIGHT")-%S2V("LEFT")<80 D  D V G M2
 .D GET^%VIDEO("%s2view",%S2V("LEFT"),%S2V("VGR1"),%S2V("RIGHT")-%S2V("LEFT")+1,%S2V("NGR1")-%S2V("VGR1")-1,2)
 .D PUT^%VIDEO("%s2view",%S2V("LEFT"),%S2V("VGR1")+1,%S2V("RIGHT")-%S2V("LEFT")+1,%S2V("NGR1")-%S2V("VGR1")-1,2)
 .k %s2view
 I $E(%TYPCRT,1,3)="VT5" D  D V G M2
 .W $C(27,91),(%S2V("VGR1")+1)_";"_%S2V("LEFT")_";"_(%S2V("NGR1")-1)_";"_%S2V("RIGHT")_";;"_(%S2V("VGR1")+2)_";"_%S2V("LEFT")_";$v"
 S:C=164 S=$L(^TMPS111($J,U)),%K=$S(S<L:L,S>R:R,1:S),%X=%K-L ;G M2
 D P G M2
 Q
ERCOM S TXT="ISN'T FUNCTION" D STR1 G 3
STR1 ;I $D(TXT) S %SAY=TXT X %XMSGV(1) K TXT Q  ;W %vverxe,%chists S %YY=0,%XX=19 X %POSIC W %CLI,TXT K:'$D(TXT(1)) TXT X %XCL Q
 I $D(TXT) W %vverxe,%chists S %YY=0,%XX=19 X %POSIC W %CLI,$$^%L1HB(TXT)," " K:'$D(TXT(1)) TXT X %XCL Q
STR21 S %SAY=$$^%L1HB(TXT1) X %XMSGV Q
STRN S %SAY=$$^%L1HB(%S2V("TXTN")) X %XMSGN Q
FINDS K %SIMB S TXT="SEARCH KEY <TAB>. INPUT SIMBOL (<ENTER> - END SEARCH):" D STR1
 U $P:(ECHO) R %SIMB D USE I %SIMB="" K %SIMB G 3
 I $A(%SIMB)<32 W *7,"  *** ERROR !" H 2 G FINDS
 G 3
ER W "   ???"
 Q
1 W %vverxe,%chists
 G:%TIP'="R" 1111 S TXT="    LABEL <"_$P(^TMPS111($J,1)," ",1)_"> " D STR1
 U $P:(ECHO) R %STROKA
1110 D USE
 I %STROKA="-" W %vverxe,%chists G 3
 I $D(^TMPS111($J,1))
 S:%STROKA="" %STROKA=$P(^TMPS111($J,1)," ",1) S %STROKA1=$P(%STROKA,":",1)
 S %=$S(%STROKA1["+":"+",%STROKA1["-":"-",1:" ") S %LAB=$P(%STROKA1,%,1)
 I %LAB="",%="+" S I=0,%SM=+$P(%STROKA,"^") G 11101
 S:%LAB="" %LAB=$P(^TMPS111($J,1)," ",1)
 S %LAB=$P(%LAB,"(")
 S %E='(%LAB?1"%".UN!(%LAB?.UN))
 I '%E S %SM=$P(%STROKA1,%,2) S:%SM="" %SM=0 S:%'=" " %SM=%_%SM S %E='(%SM?1"+"1N.N!(%SM?1"-"1N.N)!(%SM?1N.N))
 I %E W *7,"     LABEL ISN'T RIGHT !" H 2 G 1
 F I=1:1 Q:'$D(^TMPS111($J,I))  Q:$P($P(^(I)," ",1),"(")=%LAB
 I '$D(^(I)) W *7,"   LABEL NOT !" H 2 G 1
11101 I '$D(^TMPS111($J,I+%SM)) W *7,"   OFFSET TOO LARGE !" H 2 G 1
 S U=I+%SM,L=0,R=L+%S2GW K %STROKA,%STROKA1,%LAB,%SM,%E,% G M12
 ;
1111 U $P:(ECHO) R "    LINE NUMBER <1> ",%STROKA D USE
 S:%STROKA="" %STROKA="1"
 I %STROKA="-" G 3
 S %LAB=$P(%STROKA,":",1) S:%LAB="" %LAB=1
 S %E='(%LAB?1"+"1N.N!(%LAB?1N.N))
 I %E W *7,"   NUMBER ISN'T RIGHT !" H 2 G 1
 I '$D(^TMPS111($J,%LAB)) W *7,"   NUMBER TOO LARGE !" H 2 G 1
 S U=%LAB,L=0,R=L+%S2GW K %STROKA,%STROKA1,%LAB,%E G M1+2
 Q
6 S TXT="FIND : " D STR1 U $P:(ECHO) S %LS=20,%S="" D ^%ZMSL S C=%S D USE
 I $D(^TMPS111($J,1))
 I C="" G ERCOM:'$D(RAZ) S C=RAZ
 S RAZ=C,J=%K+2 F C=U:1 Q:'$D(^TMPS111($J,C))  S J=$F(^TMPS111($J,C),RAZ,J) Q:J
 W:'J *7," NOT" W " FOUND" G 3:'J S J=J-$L(RAZ)-1
 S %Y=C-U+%Y,%X=J-%K+%X,U=C,%K=J I %X<RL,%X'<0,%Y<%S2V("NGR") G 3
 I %X'<RL!(%X<0&(J-RL>0)) S L=J,R=L+RL-1 G M12
 I %X<0,J-RL<0 S L=0,R=L+RL-1,X1=J,Y1=1 G M12
 S %Y=%S2V("VGR"),X1=%X G M12
 ;;STR1 W %vverxe,%chists,! S %YY=0,%XX=5 X %POSIC W TXT K TXT Q
ENDF F I=U+1:1 Q:'$D(^TMPS111($J,I))
 S U=I-%S2V("RSTR") S:U<1 U=1 S L=0 G M11
BEGF S U=1,L=0 G M11
SAVE ;
 I $D(%S2V("PROG")) S U1=U,Y1=%Y,X1=%X D  S U=U1-$S($G(%MET)="M2":0,1:Y1-$G(%S2V("VGR"))) K:%MET="M2" U1,Y1,X1 G @%MET
 .N U S U=U1 N U1
 .I $D(%S2V("SV")) D SV
 .U 0 I %S2V("VGR")>1!(%S2V("NGR")<24) W $C(27,91),"1;1;24;80w"
 .X %XCL
 .N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,%S2V,s2view,U,%MET) D ^%L1C ;;S %OPT=65
 .I $D(%S2V("JSP")) S %JSP=%S2V("JSP")
 .S %N="" F  S %N=$O(%S2V("PROG",%N)) Q:%N=""  S @%N=%S2V("PROG",%N)
 .K ^S2VTMPS111($J,$ZL) M ^S2VTMPS111($J,$ZL)=^TMPS111($J)
 .I $O(^TMPS111($J,U)) S zl=$ZL
 .D @%S2V("PROG") X:'$D(%S2V("PROGNCA")) %chista
 .S %MET="BEG" D INIT
 .D:$D(%S2V("SV")) REST
 .K ^TMPS111($J) M ^TMPS111($J)=^S2VTMPS111($J,$ZL) K ^S2VTMPS111($J,$ZL)
 .I $O(^TMPS111($J,1))
 S %GET=" SAVE LINE[,COLUMN] <1> #6" D VE^%L1GET S C=%S
 S:C="" C=1 G:C="-" 3 G SAVE:C'?.N.",".N
 G:C'=0 260 W " ERASE OLD ARRAY (Y/N) :"
 R "?",*I G 3:I=%S2GW,SAVE+2:I-89 W *I K %Z G 3
260 I $D(%Z) S YES=0 F %J=0:0 Q:"123"[YES&($L(YES)=1)  W %vverxe,%chists U $P:(ECHO) R "    OLD ARRAY: ERASE - 1,LOOK  - 2,TO ADD - 3 <1> ",YES D USE S:YES="" YES=1
 I $D(%Z) K:YES=1 %Z I YES=2 W # X "F J=1:1 Q:'$D(%Z(J))  W !,%Z(J)" R !!?40,"PRESS <ENTER>",YES S U1=U,Y1=%Y,X1=%X,U=U-(%Y-%S2V("VGR")+1)+1,%Y=%S2V("VGR"),%X=0 D P S U=U1,%Y=Y1,%X=X1 K U1,Y1,X1 G 260
 S:'$D(%Z) %Z=0 S I=999.3 S:C["," I=+$P(C,",",2) S C=+C
 F J=1:1:C Q:'$D(^TMPS111($J,U+J-1))  S %S=$E(^TMPS111($J,U+J-1),%K,%K+I) S:I'=999.3 %S=%S_$J("",I-$L(%S)) S %Z(%Z+J)=$TR(%S,$C(9)," ")
 S %Z=%Z+J-'$D(%Z(%Z+J)) K:'%Z %Z G 3
 Q
INIT S %FLV=1 S:$D(%S2V("IND")) %FLI=+%S2V("IND")
 I $D(^TMPS111($J,1))
 S:'$D(%FLI) %FLI=0 S SDV=60 S:'$D(%TIP) %TIP="G"
 I '$D(%S2V("U1")) S %S2V("U1")=1
 I $G(%S2V("U"))>1 S U=%S2V("U")
 I '$D(%S2V("NGR")) S %S2V("NGR")=24
 I '$D(%S2V("VGR")) S %S2V("VGR")=1
 I '$D(%S2V("LEFT")) S %S2V("LEFT")=0
 I '$D(%S2V("RIGHT")) S %S2V("RIGHT")=79
 ;;S %HBRY="" I $D(%S2V("NOHB")) K %HBRY
 I $E(%TYPCRT,1,3)="VT5",$D(%S2V("SMALL")) S %S2V("RIGHT")=132 W $C(27),"[?3h"
 I %S2V("VGR")<1 S %S2V("VGR")=1
 I %S2V("NGR")>24 S %S2V("NGR")=24
 I %S2V("NGR")>21,$$HZGTOUCH^%L2MOUSE,'$$KB^%L2MOUSE!$D(%S2V("TOUCH")) S %S2V("NGR")=21 I $D(^TMPS111($J,1))
 S TXT=$G(%S2V("TXT"))
 S TXT1=$G(%S2V("TXT1"))
 S %S2V("RSTR")=%S2V("NGR")-%S2V("VGR")
 S %S2GW=%S2V("RIGHT")-%S2V("LEFT")
 D USE
 W *27,"["_%S2V("VGR")_";"_%S2V("LEFT")_";"_%S2V("NGR")_";"_%S2V("RIGHT")_"w"
 S:'$D(%S2V("VGR1")) %S2V("VGR1")=%S2V("VGR") S:'$D(%S2V("NGR1")) %S2V("NGR1")=%S2V("NGR")
 W *27,"["_%S2V("VGR1")_";"_%S2V("NGR1")_"r"
 Q
XEC ;
 D ^%L1CLC
 D USE G 3
 ;
SV D:'$D(%TYPCRT) ^%L1C I %TYPCRT="PC" D GET^%VIDEO("s2view",0,0,80,24,2) Q
 I $E(%TYPCRT,1,3)="VT5",'$D(%NOVIDEO) W $C(27,91),";;;;;;;2$v" Q
 Q
REST D:'$D(%TYPCRT) ^%L1C ;
 I %TYPCRT="PC" D PUT^%VIDEO("s2view",0,0,80,24,2) K s2view S %MET="M2" Q
 I $E(%TYPCRT,1,3)="VT5",'$D(%NOVIDEO) W $C(27,91),";;;;2;;;$v" S %MET="M2" Q
 S %MET="BEG" Q
W(U,L,R) I '$D(%HBRY) W $E(^TMPS111($J,U),L,R) Q
 N %A S %A=^TMPS111($J,U)
 S %A=$$RPL^%L1FRM(%A,%CLI,"<%CLI>")
 S %A=$$RPL^%L1FRM(%A,%CCL,"<%CCL>")
 ;;S %A=$TR($TR($E(%A,L,R),%TES1,%TES2),%TEN,%THB)
 S %A=$$W^%L1C(%A)
 S %A=$$RPL^%L1FRM(%A,"<%CLI>",%CLI)
 S %A=$$RPL^%L1FRM(%A,"<%CCL>",%CCL)
 W %A
 Q
MDRG G HBR
USE ;
 I %TYPCRT="PC" U $P:(NOWRAP:NOECHO:NOESC) Q
 U $P:(NOWRAP:NOECHO:ESC)
 Q
DELAY ;
 N %II I %TYPCRT="PC1" F %II=1:1:6000
 Q
 
