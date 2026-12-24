%L2VIEW ; VT220 OR PC               [ 22.04.07 20:36 ] [ 19.02.07 13:04 ] [ 20.11.06 13:55 ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,MAC,%L2VIEW,%I,%L2VIN,%L2VNM,%L2VTO,%L1OS,%PATH) D ^%L1C
 ;-----------------------------------------------------------------
 ;INPUT: %L2VIEW("X1") - LEFT, %L2VIEW("Y1") - TOP
 ;       %L2VIEW("H") - HEIGHT,%L2VIEW("LAST") - INDEX ON LAST LINE
 ;       %L2VIEW("T1") - HEADER
 ;       %L2VIEW("TN") - BOTTOM HEADER
 ;       %L2VIEW("SH") - COUNTER IN  FILE
 ;       %L2VIEW("I") - COUNTER IN SCREEN
 ;       %L2VIEW("LAST") - CURSOR TO END OF FILE
 ;       %L2VIEW("IND") - DISPLAY INDEX
 ;       %L2VIEW("FIND") - COLUMN NUMBER FOR AL-BET FINDING
 ;       %L2VIEW("DO") - DO MUMPS-COMMAND IF CR WAS PRESSED
 ;       %L2VIEW("PREPROG") - PRE-MUMPS-COMMAND
 ;       %L2VIEW("PROG") - DO MUMPS-COMMAND IF OTHER KEY (NO FUNCTION) WAS PRESSED
 ;       %L2VIEW("PROGF9") - DO MUMPS-COMMAND IF F9 WAS PRESSED
 ;       %L2VIEW("PROGT") - DO MUMPS-COMMAND IF CTRL+T WAS PRESSED
 ;       %L2VIEW("SORT") - COLUMN NUMBER FOR SORTING
 ;       %L2VIEW("SORT","MASTER") - ALTERNATIVE COLUMN NUMBER FOR SORTING
 ;       %L2VIEW("SORT","HEADER") - SCREEN HEADER FOR SORTING
 ;       %L2VIEW("SP") - <ENTER> = <SPACE>
 ;       %L2VIEW("VAR") - VARIABLES
 ;       %L1OS - CALL FROM %L1OS , %PATH
 ;
 ;       ^L2VMSH($J,%SH)=IND  ;-- %SH - POR. NOM ; IND - IND V GLOV
 ;       ^L2VMSH1($J,%SH)    - SPISOK OTMECH. INDEXOV
 ;
 ;OUTPUT : %I,%L2VIN,%L2VNM,%PATH
 ;------------------------------------------------------------------
 D USE K ^L2VMSH($J),^L2VMSH1($J),^L2VMSH2($J),%SH,^L2VMM($J),%PRFND
 N %FIND,%LL,%SH,%SH0,%SHOLD,%JJ,%N,%IOLD,%J,%I1,%SM,%SMY,%SMX,%A,%A1,%JJ,%L2VMAC
 N X1,Y1,X2,Y2
 I $D(%L2VIEW("Y1")) S %SMY=%L2VIEW("Y1")
 I $D(%L2VIEW("X1")) S %SM=%L2VIEW("X1")
 S N="" F  S N=$O(%L2VIEW("VAR",N)) Q:N=""  I N?."%"1U.E S @N=%L2VIEW("VAR",N)
 W %ENG S %CLEAR=""
 I '$D(MAC) W *7,!!?5,"*** HASN'T NAME ARRAY !" Q
 I $D(@MAC)<10 S %SAY="!  mipezp oi` " X %XMSGV(1) Q
 I '$D(%POSIC) D ^%L1C
 S %MOUSE=$$INIT^%L2MOUSE,%PORT=$$PORT^%L2MOUSE
 I %MOUSE S %L1("RB")=1
 I '%MOUSE K %L2VIEW("+-")
 S %L2VMAC=MAC
 I MAC'["(" S MAC=MAC_"("
 I $E(MAC,$L(MAC))=")" S $E(MAC,$L(MAC))=","
 S %M=MAC_"^L2VMSH($J,%SH))" S %LL=$L($G(%L2VIEW("T1"))),%SH=0
 S %N="",%SH=0 F  S %N=$O(@(MAC_"%N)")) Q:%N=""  S %SH=%SH+1,^L2VMSH($J,%SH)=%N I $L($G(@%M))>%LL S %LL=$L($G(@%M))
 I '$D(^L2VMSH($J,1)) S %SAY=" mipezp oi` !" X %XMSGV(1) Q
 I %LL>75 S %LL=75
 S %I1=%SH
 I $G(%L2VIEW("H")),%I1>%L2VIEW("H") S %I1=%L2VIEW("H")
 I %I1>16 S %I1=16 ;--- SCREEN SIZE
 I $D(%L1("RB")),%I1>5 S %I1=5,%SMY=3,%L2VIEW("Y2")=23
 S %SH=0
 I '$D(%SM) S %SM=80-%LL\2
 I %SM<1!(%SM>70) S %SM=80-%LL\2
 S:%SM<3 %SM=3
 S %SMX=%SM I '$D(%SMY),'$D(%L1("RB")) S %SMY=22-%I1\2
 I '$D(%SMY),$D(%L1("RB")) S %SMY=22-(%I1*3)\2
 I %SMY>22,'$D(%L1("RB")) S %SMY=22-%I1\2
 I %SMY>22,$D(%L1("RB")) S %SMY=22-(%I1*3)\2
 S:%SMY<4 %SMY=4
 I %I1>(22-%SMY) S %I1=22-%SMY
 X:'$D(%CLEAR) %chista
 N %H0 S %H0=$P($H,",",2)
 ;------------------------------- BODY ----------------
BD I $G(%CVET) N %CL0 S %CL0=$C(27,91)_"45;37m"
 S X1=%SM-1,X2=%SM+%LL+3-$G(%L1("RB")),Y1=%SMY+1,Y2=%SMY+(%I1*$S($D(%L1("RB")):3,1:1))+1+'$G(%L1("RB"))
 I %TYPCRT="PC" D GET^%VIDEO("L2VWVD",X1-1,Y1-2-$D(%L2VIEW("T1")),X2,$$YD(Y2),2)
 I $E(%TYPCRT,1,3)="VT5" W $C(27,91)_(Y1-2-$D(%L2VIEW("T1")))_";"_(X1-1)_";"_Y2_";"_X2_";;"_(Y1-2-$D(%L2VIEW("T1")))_";"_(X1-1)_";2$v"
 D PHON
 I $D(%L2VIEW("T1")) D  S %SAY=$G(%L2VIEW("T1"))_"++"_(%SMY-1)_","_(%SMX+%LL)_",HH++MB,YF L" X %XMSG
 .N %L1RBCL S %L1RBCL=%CV("MB")
 .D CLEAR^%L1RBUA(Y1-1,X1-1,Y1+1,X2)
 .D RBUA(X1,X2,Y1-2,Y1)
 I $D(%L2VIEW("T2")) X %L2VIEW("T2")
 S %I=1,%SH=1
 I $D(%L2VIEW("SH")) S %SH=%L2VIEW("SH")
 I $D(%L2VIEW("I")) S %I=%L2VIEW("I")
 I $D(%L2VIEW("LAST")) S %SH=$O(^L2VMSH($J,999999),-1),%I=%I1
 I %I>%I1 S %I=%I1
 I $D(^L2VMSH($J,%SH+%I1)) S %L1("MENU")=""
 D PC(%SH-%I)
 I '$D(%L1("RB")) D
 .I $D(%L2VIEW("SORT","HEAD")),'$D(%L2VIEW("TN")) D  S %SAY=" <F8> - oein zepyl ++"_Y2_","_(%SMX+%LL)_",HH" X %XMSG
 ..S %L1RBCL="" D RBUA(X1,X2,Y2,Y2+2)
 .I $D(%L2VIEW("TN")) D  S %SAY=%L2VIEW("TN")_"++"_Y2_","_(%SMX+%LL)_",HH" X %XMSG
 ..S %L1RBCL="" D RBUA(X1,X2,Y2,Y2+2)
CYC0 D INV
CYC D ^%L1MSGBR
 G RDS ;;R *%A:1 G:$T READ G CYC
 I $G(%L2VIEW("TIME")),'$D(^L2VMSH1($J)) D RTIME(%L2VIEW("TIME")) E  S %L2VTO="TIME" G ENDPR
 ;
READ G:%TYPCRT="PC" CYC1 S ZB="",ZB0=$ZB
 F %JJ=2:1:$L($ZB) S ZB=ZB_$A($E($ZB,%JJ))
 I ZB=9191 R *C1:0 I C1>0 S ZB=ZB_C1 S %A=ZB
 I $D(%UPRCOD(ZB)),$A($E(ZB0))=27,$T(@%UPRCOD(ZB))'="" G @%UPRCOD(ZB)
 I $D(%UPRCOD(ZB)),$A($E(ZB0))=27,$T(@%UPRCOD(ZB))="" S %A=ZB
 I $A($E(ZB0))=27,ZB=113 G ESC
 I $L($ZB)>3,$D(%UPRCOD($ZB))#2,$T(@%UPRCOD($ZB))'="" K %FLL G @%UPRCOD($ZB)
 ;
CYC1 ;
 I %A=61 G 27
 ;I %A=27 R *%A1:%WAIT G:%A1=-1 27 R *%A:%WAIT G:%A=-1 27 S %A=%A1_%A G COM
 I %A=27 D DELAY R:'$D(%FLL) *%A1:%WAIT G:%A1<0 ESC D  G COM
 .S %A="" D DELAY R:'$D(%FLL) *%A2:%WAIT S:%A2>0 %A=%A1_%A2
 .R:'$D(%FLL) *%A3:%WAIT S:%A3>0 %A=%A_%A3
 .R:'$D(%FLL) *%A4:%WAIT S:%A4>0 %A=%A_%A4
 I %A=0 R *%A1:%WAIT I %A1>0 S %A="0"_%A1 G COM
 I %A=13,$D(%L1OS),@%M'?.P,$E(@%M,18,22)'["<",%L1OS'["6" S %A=$A("V")
 I %A=13,$D(%L2VIEW("SP")) G:$D(^L2VMSH1($J,%SH)) CYC S %A=32
 I %A=13 G:'$D(%L2VIEW("DO")) ENDPR D PROG("DO") G:%L2VIEW("DO")="Q" ENDPR G BD
 I %A=16 D PRINT G 27
COM I $D(%UPRCOD(%A)),$T(@%UPRCOD(%A))'="" G @%UPRCOD(%A)
 I $D(%L2VIEW("PROG"))#2 D  G:%L2VIEW("PROG")="Q" ENDPR
 .S %L2VIEW("PROG","%A")=%A
 .D PROG("PROG") D RESTORE
 I %A=32,'$D(^L2VMSH1($J,%SH)),$G(^L2VMSH($J,%SH))'="",$G(@%M)'["<"!'$D(%L1OS) S ^L2VMSH1($J,%SH)="" D PC1 G:$D(%L2VIEW("SP"))&'$D(%L1("RB")) VNIZ G CYC
 I %A=32,'$D(%L2VIEW("+-")),$D(^L2VMSH1($J,%SH)) K ^L2VMSH1($J,%SH) D PC1 G:$D(%L2VIEW("SP")) VNIZ G CYC
 I %A>32,%A<127,$G(%L2VIEW("FIND")) D  G CYC
 .N %S,%SHOLD,%IOLD,%FIND
 .S %S=$C(%A),$X=%SMX+%LL-1,$Y=Y2,%LS=20,%BE="E" D ^%L1ZMS Q:%S=""  S %NAME=%S
 .D FND(%NAME)
 I %A>255 G CYC
 I $D(%L1OS) D ^%L2VWOS(%A,%M,%L1OS) D RESTORE
 I $C(%A)="=" G 27
 G CYC
FND(%NAME) ;
 N %FIND,%SHOLD,%IOLD
 S %FIND=0,%SHOLD=%SH,%IOLD=%I
 F %SH=%SHOLD+1:1 Q:'$D(^L2VMSH($J,%SH))  S %A=$$HBR^%L1FRM($$SPA^%L1FRM($P($G(@%M),"|",$L(@%M,"|")-%L2VIEW("FIND")+1)),$L(%NAME)) I %A=%NAME S %FIND=1 Q
 I '%FIND W *7 S %SAY="NOT FOUND" X %XMSGV(1) S %SH=%SHOLD,%I=%IOLD D RESTORE Q
 I %IOLD+%SH-%SHOLD'>%I1 S %I=%IOLD+%SH-%SHOLD D RESTORE Q
 S %I=1 K %SHOLD,%IOLD D RESTORE
 Q
RESTORE S %SH0=%SH S:%SH<%I %I=%I-1 S %SH=%SH-%I I $D(%L1OS) X %chista
 I $D(%L1OS) D SPACE^%L1OS
 D PHON,PC(%SH) S %SH=%SH0 D INV
 Q
ESC ;
27 S %I="",%L2VIN="",%L2VNM=""
ENDPR S %L2VNM="",%L2VIN="" I $D(^L2VMSH($J,%SH)) S %L2VIN=^L2VMSH($J,%SH),%L2VNM=$G(@%M)
 S N="" F %JJ=1:1 S N=$O(^L2VMSH1($J,N)) Q:N=""  S %SH=N I $D(^L2VMSH($J,%SH))#2,$D(@%M)#2 S %SH=N,^L2VMM($J,^L2VMSH($J,%SH))=@%M
 K ^L2VMSH($J),^L2VMSH1($J),^L2VMSH2($J) K %A,%B,%M,%LL,%I1,%B1,%B2
 D ^%L1C X %XCL
 K %SM,%SMX,%SMY W:$D(%HBRY) %HBR
 I %TYPCRT="PC" D PUT^%VIDEO("L2VWVD",X1-1,Y1-2-$D(%L2VIEW("T1")),X2,$$YD(Y2),2) Q
 I $E(%TYPCRT,1,3)="VT5" W $C(27,91)_(Y1-2-$D(%L2VIEW("T1")))_";"_(X1-1)_";"_Y2_";"_X2_";2;"_(Y1-2-$D(%L2VIEW("T1")))_";"_(X1-1)_";$v" Q
 W $C(27,91),"?25h" W %HBR
 K %L2VIEW Q
 ;-
SERV ;
VVERX G:%I=1 VVM D CL S %I=%I-1,%SH=%SH-1 W %vverx D INV G CYC
VNIZ G:'$D(^L2VMSH($J,%SH+1)) CYC
 G:%I=%I1 VNM D CL S %I=%I+1,%SH=%SH+1 W %vniz D INV G CYC
PGDN G:'$D(^L2VMSH($J,%SH+%I1-%I-1)) CYC S %SH=%SH+%I1-%I,%I=1 D CLEAR,PC(%SH) S %SH=%SH+1 G CYC0
PGUP I %SH-%I1-%I<1 S %SH=0,%I=1 G PGUP1
 S %SH=%SH-%I1-%I,%I=1
PGUP1 D CLEAR,PC(%SH) S %SH=%SH+1 G CYC0
MIN N %A S %A=$A("-"),%L2VIEW("PROG","%A")=%A D PROG("PROG") G CYC0
PLUS N %A S %A=$A("+"),%L2VIEW("PROG","%A")=%A D PROG("PROG") G CYC0
END G:'$D(^L2VMSH($J,%SH+%I1-%I)) CYC
 F %J=1:1 Q:'$D(^L2VMSH($J,%J))
 S %SH=%J-%I1-1,%I=1 G PGUP1
HOME S %SH=0,%I=1 G PGUP1
FIND I '$D(%L1OS),$D(%L2VIEW("SORT")) G SORT
 S %FIND=0 S %SHOLD=%SH,%IOLD=%I S %GET="NAME-<N> ,DATE - <D> ++23,10,EE,,,C#N++1,E,I++DN" D ^%L1GET S:%S="" %S="N" S %PRFND=%S S %YY=23,%XX=0 X %POSIC W %chists
FD0 G:%PRFND="N" FN0 S %XX=20 D ^%L1DAT G:%S="" NF
FD F %SH=%SHOLD+1:1 Q:'$D(^L2VMSH($J,%SH))  I $TR(@%M," ","")[(+$E(%L1DAT1,4,5)_"-"_$E(%L1DAT1,1,2)_$S($E(%L1DAT1,7,8)<50:"-20",1:"-19")_$E(%L1DAT1,7,8)) S %FIND=1 Q
 G NF
FN0 S %GET="BEGIN OF NAME:++23,20,EE,I,R#++10,E,I" D ^%L1GET I %S="" S %SH=%SHOLD,%I=%IOLD D RESTORE G CYC
 S %NAME=%S
FN F %SH=%SHOLD+1:1 Q:'$D(^L2VMSH($J,%SH))  I $E($TR(@%M," ",""),1,$L(%NAME))=%NAME S %FIND=1 Q
NF I '%FIND W *7 S %SAY="NOT FOUND" X %XMSGV H 2 S %SH=%SHOLD,%I=%IOLD K %SHOLD,%IOLD D RESTORE G CYC
 S %I=1 K %SHOLD,%IOLD D RESTORE G CYC
TAB I $D(%PRFND) S %S=%PRFND,%SHOLD=%SH,%IOLD=%I,%FIND=0 G @("F"_%PRFND) G CYC
 I $L($G(%NAME)) D FND(%NAME)
 G CYC
SORT ;
 D SORT1 G BD
SORT1 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,MAC,%L2VIEW) D ^%L1C
 S GLB=MAC N MAC Q:'$D(%L2VIEW("SORT","HEAD"))
 S STG=%L2VIEW("SORT","HEAD")
 I $G(%L2VIEW("SORT")) D  G SORT2
 .S %I=%L2VIEW("SORT")
 .I $G(%L2VIEW("SORT","MASTER")) D
 ..N A S A=%L2VIEW("SORT","MASTER")
 ..S %L2VIEW("SORT","MASTER")=%L2VIEW("SORT")
 ..S %L2VIEW("SORT")=A
 S M(0)=" : oeinl oezp xegal `p "
 S M(1)=" d ` i v i "
 S J=1 K MI
 F I=1:1:$L(STG,"|") D
 .S J=J+1
 .S M(J)=$$SPA^%L1FRM($P(STG,"|",$L(STG,"|")-I+1))
 S MAC="M",%L2MN("NOCLB")=1
 D ^%L2MENU Q:%I=1
 S %I=%I-1
SORT2 K ^L2VMSH2($J)
 N N S N="" F  S N=$O(^L2VMSH1($J,N)) Q:N=""  S ^L2VMSH2($J,^L2VMSH($J,N))=N
 K ^L2VMSH($J),^L2VMSH1($J)
 S TYPS=$G(%L2VIEW("SORT",%I),"E")
 K ^vrm($J)
 S N="" F J=1:1 S N=$O(@(GLB_"N)")) Q:N=""  D
 .S A=$G(^(N))
 .S IND=$$SPA^%L1FRM($P(A,"|",$L(STG,"|")-%I+1))
 .I TYPS="H" S IND=$$INV^%L1FRM($$HBR^%L1FRM(IND,10))_$TR($J(J,5)," ",0)
 .I TYPS="D"!(IND?2N1"."2N1"."2N)!(IND?2N1"."2N1"."4N)!(IND?2N1"/"2N1"/"2N)!(IND?2N1"/"2N1"/"4N) D  G SORTV
 ..S IND=$J($$^%L1DC(IND,3),10)_$TR($J(J,5)," ",0)
 .I TYPS="E"!(TYPS="N") S IND=$J(IND,10)_$TR($J(J,5)," ",0)
SORTV .S ^vrm($J,IND)=N
 S N="",SH=0 F  S N=$O(^vrm($J,N)) Q:N=""  S SH=SH+1,^L2VMSH($J,SH)=^vrm($J,N) D
 .I $D(^L2VMSH2($J,^L2VMSH($J,SH))) S ^L2VMSH1($J,SH)=""
 K ^vrm($J),^L2VMSH2($J)
 Q
 ;-
VVM ;
 I $G(%L1("RB")) G CYC
 G:%SH'>1 CYC D  S %SH=%SH-1 G CYC0
 .I %TYPCRT="PC" D CL H .3 D  Q
 ..D GET^%VIDEO("L2VWVD1",X1,Y1,X2-X1,Y2-Y1-2,2)
 ..D PUT^%VIDEO("L2VWVD1",X1,Y1+1,X2-X1,Y2-Y1-2,2)
 .I $E(%TYPCRT,1,3)="VT5" D CL D  Q
 ..W $C(27,91),(Y1+1)_";"_X1_";"_(Y2-2)_";"_X2_";;"_(Y1+2)_";"_X1_";$v"
 .D CLEAR,PC(%SH-2)
VNM G:'$D(^L2VMSH($J,%SH+1)) CYC
 I $G(%L1("RB")) G CYC
 D CL H .3
 S %SH00=%SH,%SH0=%SH+1,%SH=%SH-%I+1 D  S %SH=%SH0 K %SH0 G CYC0
 .I %TYPCRT="PC" D  Q
 ..D GET^%VIDEO("L2VWVD1",X1,Y1+1,X2-X1,Y2-Y1-2,2)
 ..D PUT^%VIDEO("L2VWVD1",X1,Y1,X2-X1,Y2-Y1-2,2)
 .
 .I $E(%TYPCRT,1,3)="VT5" D  Q
 ..W $C(27,91),(Y1+2)_";"_X1_";"_(Y2-1)_";"_X2_";;"_(Y1+1)_";"_X1_";$v"
 .
 .D CLEAR,PC(%SH)
 ;-
CL X %XCL D PC1
 Q
 ;-
INV X %XCL W %CLI D  D PC1
 .N %I Q:'$G(%SH)  Q:'$D(^L2VMSH($J,%SH))
 .I $D(%L2VIEW("PREPROG")) X %L2VIEW("PREPROG")
 Q
 ;-
PHON ;
 X %XCL S %L1RBCL=""
 I '$D(%L1("RB")) D RBUA(X1,X2,Y1,Y2)
 I $D(%L1("RB")) D
 .N %L1RBCL S %L1RBCL=%CV("MB") ; "BB"
 .D CLEAR^%L1RBUA(Y1,X1-1,Y2+1,X2+1) ; Y2+1
 Q
 ;-
PC(%SH) ;
 N %PC S %PC=""
 X %XCL N %I S %SHOLD=%SH
 F %I=1:1:%I1 S %SH=%SH+1 Q:'$D(^L2VMSH($J,%SH))  Q:'$D(@%M)  W:$G(%CVET) %CV("MB") D PC1
 S %SH=%SHOLD ;;K %SHOLD
 I $D(%L1OS) S %SAY="F8 - FIND "_$S($G(%L1OS)'[2:", D - DELETE",1:"")_"  V - VIEW  L - LIST "_$S($G(%L1OS)'[5:" C - COPY ",1:"")_$S($G(%L1OS)'[3:"  R - ^%RR",1:"")_$S($G(%L1OS)'[4:"  G - ^%GR ",1:"") X %XMSGN
 Q
PC1 Q:'$D(^L2VMSH($J,%SH))  Q:'($D(@%M)#2)
 S %LL1=$L(^L2VMSH($J,%SH))+1
 ;;S %XX=%SMX,%YY=%I+%SMY X %POSIC
 I $D(%L1("RB")) W $C(27,91),"?25l"
 S %YY=%SMY+(%I*$S($D(%L1("RB")):3,1:1)) S:$D(%L1("RB")) %YY=%YY-1
 I $D(%L1("RB")) D
 .N X1,X2,Y1,Y2
 .S X1=%SM-1,X2=X1+%LL+3
 .S Y1=%YY,Y2=%YY+2
 .I %I=%I1,$D(%L1("MENU")),$D(%PC) D  ; KAMA DAPIM
 ..N X10,X20 S X10=X1,X20=X2 N X1,X2,Y1,Y2
 ..N Y0 S Y0=%YY+4
 ..S X1=X10,X2=X1+7,Y1=Y0,Y2=Y1+2
 ..W %CV("YF"),%LIGHT1 D RBUA(X1,X2,Y1,Y2)
 ..S X1=X20-7,X2=X1+7,Y1=Y0,Y2=Y1+2
 ..W %CV("YF"),%LIGHT1 D RBUA(X1,X2,Y1,Y2) N %XX,%YY
 ..X %XCL W %CV("MB"),%CV("YF"),%LIGHT1
 ..S %XX=X10+1,%YY=Y1 X %POSIC W "PGUP"
 ..S %XX=X20-6 X %POSIC W "PGDN"
 ..I '$D(%L2VIEW("+-")) D
 ...S X1=X10+8,X2=X20-8 Q:X2'>X1  D RBUA(X1,X2,Y1,Y2)
 ...X %XCL W %CV("MB"),%CV("YF"),%LIGHT1
 ...S %XX=X1+((X2-X1-3)\2),%YY=Y1 X %POSIC W "E S C"
 ..I $D(%L2VIEW("+-")),X20-X10>25 D
 ...S X1=X10+8,X2=X10+15 D RBUA(X1,X2,Y1,Y2)
 ...X %XCL W %CV("MB"),%CV("YF"),%LIGHT1
 ...S %XX=X1+((X2-X1-3)\2),%YY=Y1 X %POSIC W "ESC"
 ...S X1=X2+1,X2=X1+((X20-X10-24)\2) D RBUA(X1,X2,Y1,Y2)
 ...X %XCL W %CV("MB"),%CV("YF"),%LIGHT1
 ...S %XX=X1+((X2-X1-3)\2)+1,%YY=Y1 X %POSIC W "-"
 ...S X1=X2+1,X2=X20-8 D RBUA(X1,X2,Y1,Y2)
 ...X %XCL W %CV("MB"),%CV("YF"),%LIGHT1
 ...S %XX=X1+((X2-X1-2)\2),%YY=Y1 X %POSIC W "+"
 .
 .W %CV("YF"),%LIGHT1 D RBUA(X1,X2,Y1,Y2)
 ;
 S %XX=%SMX X %POSIC
 I $D(^L2VMSH1($J,%SH)) W %CLI
 I $D(%L2VIEW("IND")) W $J($E($$W(@%M),1,%LL-5),%LL-5),"|",$J(^L2VMSH($J,%SH),3) W %ENG X %XCL
 I '$D(%L2VIEW("IND")) W $J($E($$W(@%M),1,%LL),%LL) X %XCL
 I $D(^L2VMSH1($J,%SH)) W "*"
 E  W " "
 ;
 S %L3VINV=0
 I %I=%I1,'$D(%L1("MENU")),$D(%L1("RB")) D
 .N X10,X20 S X10=X1,X20=X2 N X1,X2,Y1,Y2
 .S Y1=%YY+4,Y2=Y1+2
 .I '$D(%L2VIEW("+-")) D
 ..S X1=X10,X2=X20 Q:X2'>X1  D RBUA(X1,X2,Y1,Y2)
 ..X %XCL W %CV("MB"),%CV("YF"),%LIGHT1
 ..S %XX=X1+((X2-X1-3)\2),%YY=Y1 X %POSIC W "E S C"
 .I $D(%L2VIEW("+-")) D
 ..S X1=X10,X2=X10+12 Q:X2'>X1  D RBUA(X1,X2,Y1,Y2)
 ..X %XCL W %CV("MB"),%CV("YF"),%LIGHT1
 ..S %XX=X1+((X2-X1-3)\2)-1,%YY=Y1 X %POSIC W "E S C"
 ..S X1=X2+1,X2=X1+(X20-X10-9\2) D RBUA(X1,X2,Y1,Y2)
 ..X %XCL W %CV("MB"),%CV("YF"),%LIGHT1
 ..S %XX=X1+((X2-X1-3)\2),%YY=Y1 X %POSIC W "-"
 ..S X1=X2+1,X2=X20 D RBUA(X1,X2,Y1,Y2)
 ..X %XCL W %CV("MB"),%CV("YF"),%LIGHT1
 ..S %XX=X1+((X2-X1-3)\2),%YY=Y1 X %POSIC W "+"
 Q
W(%TX) I $D(%L2VIEW("NOHB")) Q %TX
 Q $TR($TR(%TX,%TES1,%TES2),%TEN,%THB)
 ;-
CLEAR ;
 I $G(%CVET) W %CV("MB")
 X %XCL N %I S %SHOLD=%SH
 N %KF S %KF=$S($G(%L1("RB")):3,1:1)
 F %I=1:1:%I1*%KF S %XX=%SM-1-$G(%L1("RB")),%YY=%I+%SMY X %POSIC W $J("",%LL+3+$G(%L1("RB")))
 S %SH=%SHOLD K %SHOLD
 Q
 ;-
CVET W $J("",%LL+4)
 I $D(%CL0) W *27,*91,%CL0,"m"
 E  X %XCL
 Q
 ;-
RBUA(X1,X2,Y1,Y2) ; INPUT X1,X2,Y1,Y2
 N %I,SH
 S:$G(%CVET) %L1RBCL="" D ^%L1RBUA  K %L1RBCL
 Q
SAVE ;
 I $D(%L2VIEW("PROGF9"))#2 D PROG("PROGF9") G:%L2VIEW("PROGF9")="Q" ENDPR G BD
 G ENDPR
 Q
VNIZE ;
 I $D(%L2VIEW("PROGT"))#2 D PROG("PROGT") G:%L2VIEW("PROGT")="Q" ENDPR G BD
 G BD
PRSC ;
 D ^%L1PRSC
 G ENDPR
PROG(DO) ;
 S %L2VIEW("SH")=%SH,%L2VIEW("I")=%I
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%SH,%L2VIEW,DO,%M) D ^%L1C
 S MAC1="%L2VIEW",MAC2="%L2VIEWO" D ^%S1GC1
 S N="" F  S N=$O(%L2VIEW(DO,N)) Q:N=""  I N?."%"1U.E S @N=%L2VIEW(DO,N)
 D
 .N %L2VIEWO X %XCL X %L2VIEW(DO)
 X:$D(%L2VIEW("C")) %chista K %L2VIEW S MAC1="%L2VIEWO",MAC2="%L2VIEW" D ^%S1GC1
 Q
PRINT ;
 N %L2VWDEV,%L2VWPRN,%L2VWSHL,%NN1 S %NN1=0,%L2VWSHL=0
 S %L2VWDEV=3 S %DEV="%L2VWDEV" D OPEN^%L1LPT Q:%EROP
 S %L2VWPRN("SM")=80-%LL\2 D ^%L1TS
 I $D(%L2VIEW("PRINT","PROG")) X %L2VIEW("PRINT","PROG") G CLPRINT
 D KOT
 U %L2VWDEV S %NN=""
 F  S %NN=$O(@(MAC_"%NN)")) Q:%NN=""  D
 .W !?%L2VWPRN("SM"),$TR($G(@(MAC_"%NN)")),TS0,TSS) S %NN1=%NN1+1 I %NN1>52 D KOT
 U %L2VWDEV D:$D(%L2VIEW("T1")) KAV
CLPRINT S %DEV="%L2VWDEV" D CLOSE^%L1LPT
 U 0 S %GET=" <ENTER> . dnlyed dqtcd " D N^%L1GET
 Q
KOT ;
 S %NN1=0 S %L2VWSHL=%L2VWSHL+1 W:%L2VWSHL>1 #
 U %L2VWDEV S %TIM=$ZD($H,"24:60") W !,%L2VWSHL,$TR(" sc ",TS0,TSS),?10,%TIM_$TR(" :dry  ",TS0,TSS)_$$^%L1DC($H,1)_$TR(" :g""ec zwtd jix`z",TS0,TSS),! I $D(%L2VIEW("T3")) X %L2VIEW("T3")
 I $D(%L2VIEW("T1")) D KAV W !?$G(%L2VWPRN("SM"))+1,$TR(%L2VIEW("T1"),TS0,TSS) D KAV W !
 Q
 ;*
KAV ;
 W !?$G(%L2VWPRN("SM"))+1,$TR($J("",$L(%L2VIEW("T1")))," ","-")
 Q
DELAY Q  H .05
USE ;
 I %TYPCRT="PC" U $P:(NOWRAP:NOECHO:NOESC) Q
 U $P:(NOWRAP:NOECHO:ESC)
 Q
RTIME(%TM) ;
 N %JJ F %JJ=1:1:%TM D ^%L1MSGBR R *%A:1 Q:$T
 Q
RDS ;
 I '$G(%MOUSE),$G(%L2VIEW("TIME")),$P($H,",",2)-%H0>%L2VIEW("TIME") S %L2VTO="TIME" G ENDPR
 H .1
 R *%A:0 E  G MOUSE:%MOUSE,CYC
 G READ
MOUSE ;
 S %CRD=$$REPORT^%L2MOUSE($G(%PORT),%XMIN,%XMAX,%YMIN,%YMAX) I '%CRD G CYC
 S LAB=""
 ;;S %SAY="%CRD="_%CRD_",  Y2="_Y2_",X1="_X1_",  X2="_X2_" ,%SH="_%SH_", %I="_%I_",%I1="_%I1 X %XMSGV
 I $P(%CRD,",",2)=(Y2+1) S $P(%CRD,",",2)=Y2-1
 I $P(%CRD,",",2)=Y2 S $P(%CRD,",",2)=Y2-1
 I $P(%CRD,",",2)'<(Y2+1),($P(%CRD,",",2)'>(Y2+4)) D  G:LAB="" CYC G @LAB
 .N X10,X20 S X10=X1,X20=X2 N X1,X2,%XX,%YY
 .I $D(%L1("MENU")) D  Q
 ..I $P(%CRD,",")'>(X10+7)&($P(%CRD,",")'<X10) S LAB="PGUP" Q
 ..I '$D(%L2VIEW("+-"))!(X20-X10'>25),$P(%CRD,",")<(X20-7)&($P(%CRD,",")'<(X10+8)) S LAB="ESC" Q
 ..I $D(%L2VIEW("+-")),$P(%CRD,",")'>(X10+15)&($P(%CRD,",")'<(X10+8)) S LAB="ESC" Q
 ..I $P(%CRD,",")'>X20&($P(%CRD,",")'<(X20-7)) S LAB="PGDN" Q
 ..I $D(%L2VIEW("+-")),X20-X10>25 D
 ...I $P(%CRD,",")'<(X10+16)&($P(%CRD,",")'>(X10+16+(X20-X10-24\2))) S LAB="MIN" Q
 ...I $P(%CRD,",")'<(X10+16+(X20-X10-24\2)+1),$P(%CRD,",")'>(X20-8) S LAB="PLUS" Q
 .
 .I '$D(%L2VIEW("+-")) S LAB="ESC" Q
 .I $P(%CRD,",")'<X10&($P(%CRD,",")'>(X10+12)) S LAB="ESC" Q
 .I $P(%CRD,",")'<(X10+13)&($P(%CRD,",")'>(X10+13+((X20-X10-9)\2))) S LAB="MIN" Q
 .I $P(%CRD,",")'<(X10+13+((X20-X10-9)\2)),$P(%CRD,",")'>X20 S LAB="PLUS" Q
 .S LAB="ESC"
 ;
 I $P(%CRD,",")<(X1-1)!($P(%CRD,",")>(X2+1)) G RDS
 I $P(%CRD,",",2)<(Y1-1)!($P(%CRD,",",2)>(Y2+1)) G RDS
 S %IN=$P(%CRD,",",2)-%SMY-1+$G(^SMXY(%L3MYDVN))\3+1
 ;;I '$D(@%L2VMAC@(^L2VMSH($J,%IN))) G CYC
 ;
 D
 .D CL
 .S %SH=$G(%SHOLD)+%IN,%I=%IN D INV
 ;
 S %A=13 S %A=32 G CYC1
YD(Y2) ;
 N Y23
 I $G(%L1("RB")) D  Q Y23
 .I Y2<22 S Y23=Y2+3
 .I Y2<23 S Y23=Y2+2
 .I Y2<24 S Y23=Y2
 .S Y23=24
 I Y2<22 S Y23=Y2+2
 I Y2<23 S Y23=Y2+1
 I Y2<24 S Y23=Y2
 Q 23
