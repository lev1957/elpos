%L1FL2P ; FIL2 -> PORT; [ 03.05.00  1:32 PM ] [ 08/19/2000  8:29 AM ] [
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY)
BG K  D ^%L1C
FL U 0:(0::::0) X %chista S %SAY=" FILE --> PORT " X %XMSGV
 S %GET="ENTER FILE NAME :++3,5,EE#"_$G(%FILE)_"++30,E,I++++ FIND - F7 " D ^%L1GET
 I %TO="F7" D  G FL
 .S %L1OS="1,2,3,4,5,6"
 .D O13^%L1OS Q:'$D(%L2VNM)  Q:%L2VNM=""  Q:%L2VNM["<DIR"  X %chista
 .S %FILE=%PATH_"\"_$TR($E(%L2VNM,1,8)_"."_$E(%L2VNM,11,13)," ","")
 Q:%S=""!(%TO="END")
 S %FILE=%S
PO S %GET="ENTER PORT NUMBER :++5,5,EE#"_$G(%PORT)_"++2,E,I" D ^%L1GET I %S=""!(%TO="END") G FL
 S %PORT=%S
DLM S %GET="ENTER END-LINE DELIMITER :++7,5,EE#"_$G(%DLM,"13,10")_"++9,E,I"
 D ^%L1GET I %S=""!(%TO="END") G PO
 S %DLM=%S
 G BODY
TV(%FILE,%PORT) ;
BODY I $$^%L1ZOS(10,%FILE)<0 S %SAY=" FILE IS NOT EXIST ! " X %XMSGV(1) G FL
 C 51 O 51:(%FILE:"R":::"S":$C(13,10)):2 E  S %SAY=" PORT 51 BUSY ! " X %XMSGV(1) Q
 O %PORT:(0::::1):2 E  S %SAY=" PORT "_%PORT_" BUSY ! " X %XMSGV(1) G PO
 F  U 51 R %A S ZC=$ZC U 0 W !,%A U %PORT W %A W @("$C("_%DLM_")") Q:ZC
 C 51 I %PORT'=$P,%PORT>1 C %PORT
 U 0 S %GET="DONE . PRESS <ENTER> " D N^%L1GET
INT S %XX=0,%YY=9 X %POSIC X %chiste U $P:(ECHO:WIDTH=80)
 F  U 0 R !!,"ENTER COMMAND TO PORT : ",%COM Q:%COM=""!(%TO="END")  ZU %PORT W %COM W @("$C("_%DLM_")")
ZP R !!,"CREATE MUMPS ROUTINE (Y/N) : ",YES S:YES="y"!(YES="k") YES="Y" I YES'="Y",YES'="N" G ZP
 S KV=""""
 I YES="Y" D
 .R !!,"ROUTINE NAME : ",RNAME Q:RNAME=""
 .C 51 O 51:(%FILE:"R":::"S":$C(13,10)):2 E  S %SAY=" PORT 51 BUSY ! " X %XMSGV(1) Q
 .S X(1)="ZR  ZI RNAME_"" ; CREATED FROM FILE ""_%FILE ZI "" N PORT S PORT=""_%PORT_"" O PORT U PORT"" X X(2),X(3)"
 .S X(2)="F  U 51 R %A S ZC=$ZC X X(20) ZI "" W ""_%B_KV_"",!"" Q:ZC"
 .S X(3)="ZI "" C PORT"" ZI "" Q  ;"" X X(4)"
 .S X(4)="ZS @RNAME"
 .S X(20)="S %B=KV F %I=1:1:$L(%A) S %B=%B_$S($A(%A,%I)<32!($A(%A,%I)>154):KV_""_$C(""_$A(%A,%I)_"")_""_KV,1:$E(%A,%I))"
 .X X(1)
 .C 51 U 0 S %GET="DONE . PRESS <ENTER> " D N^%L1GET
 G FL
