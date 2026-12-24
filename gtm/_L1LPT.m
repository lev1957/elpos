%L1LPT ; PTIHAT MADPESET REHAVA           [ 28.10.08 14:30 ] [ 30.07.08 16:26 ] [ 02.07.08 12:22 ]
 ; %L1LPT("FILE") - FILE NAME FOR PRINT (IF %DEV=54 ) .
 ;                    IF NOT DEFINED - #PRINT_$P
 ; %L1LPT("NODEL") - NO DELETE FILE %L1LPT("FILE") AFTER PRINT
 ; %L1LPT("DEV") - DEVICE FOR PRINT
 ;                (IF YOU WANT TO PRINT TO DEVICE DIFFERENT FROM STANDART)
 ; %L1LPT("TO") - IF DEVICE FOR PRINT  = (54>6) - PRINT TO PORT 6
 ; %L1LPT("NOFF") - WITHOUT FORM FEED IN DEVICE CLOSING
 ;--------------------------------------------------------------------
 I '$D(%POSIC) D ^%L1C
 N $ZT S $ZT="S zr=$R X ^ZT ZG "_$ZL_":SVER^%L1X"
 I $P($$^%L1ZU(0),",")="MLY" D OPEN G END
 S:'$D(%DEV) %DEV="USTR" D OPEN G END
END Q
 ;
OPEN ;
 I $P($$^%L1ZU(0),",")="MLY" S:'$D(%DEV) %DEV="DEV"
 S %EROP=0 D DEF
 I @(%DEV_"<0") U 0 S %SAY=" ! z`f dcnrn qitcdl ozip `l " X %XMSGV(1) S %EROP=2 Q
OP1 S %EROP=0
 D ODEV(%DEV) Q:%EROP
 I $$MDPNET(@%DEV) S @%DEV="SCK$"_$J
 D USE1 Q:%EROP
 W %L1OUT("MDP","NOCOND") I $D(%L1LPT("SMALL")) W %L1OUT("MDP","COND")
 I $G(^PL("2MG"))="?" D  Q
 .F  U 0 S %GET="2 - 2 dxibn ,1 - 1 dxibn" D N^%L1GET  Q:%S=1!(%S=2)
 .D USE1
 .I %S=1 W $C(27),"&l1H" Q
 .I %S=2 W $C(27),"&l5H" Q
 I $G(^PL("2MG")) D  K %L1LPT("2MG"),%L1SCPC("2MG"),%L1OUT("2MG")
 .I $G(%L1LPT("2MG"))=2!($G(%L1SCPC("2MG"))=2)!($G(%L1OUT("2MG"))=2) W $C(27),"&l5H" Q
 .W $C(27),"&l1H"
 Q
USE(%DEV) D USE1 Q
USE1 N %DV S %DV=@%DEV
USE2 I $$MDPNET(%DV) U "SCK$"_$J Q
 U %DV:(NOWRAP)
 Q
UDEV(%DV) G USE2
CLOSE ;
 I '$D(%DEV) S %DEV="USTR"
 D DEF I $G(%EROP) G EC
 D USE1 I $G(%EROP) G EC
 N %DV S @("%DV="_%DEV) G CDEV1
 ; -- ?
CDEV(%DV) ;
CDEV1 G:'$D(%DV) EC
 S:'$D(%DEV) %DEV="USTR"
 I '$D(%MDPSUG) D DEF
 D
 .I %MDPSUG=5!(%MDPSUG=7) W:'$D(%L1LPT("NOFF"))&(+$G(@%DEV)'=54) $C(13,12) Q
 .I %MDPSUG=6 W $C(10,10,10,10,10) I $D(%MDP("CUT")) W %MDP("CUT")_$C(10,10,10,10,10)
 .I %MDPSUG'=7 W $C(13,27),"@"
 .W $C(27),"E"
 ;
 I $$MDPNET(%DV) D CNET G EC
 ;
 C:%L3MYDV'=%DV %DV
PRINT ;
 I $G(@%DEV)[".LP" D  G EC
 .I $$^%L1ZOS(10,@%DEV)<0 Q
 .ZSY "unix2dos -q "_@%DEV
 .N %DVLPT S %DVLPT=$G(^DEV($$^%L3MYDVN,"LP"))
 .N %OK S %OK=0
 .I %DVLPT D
 ..N N S N="" F  S N=$O(^devi3(N)) Q:N=""  D  Q:%OK
 ...I ^(N)=%DVLPT,N["rempr" S %OK=1
 .I %OK ZSY "lpr -P rempr "_@%DEV
 .I '%OK ZSY "lpr "_@%DEV
 .ZSY "rm -f "_@%DEV
 ;
 I +(@%DEV)=54 D
 .I '$D(%L1LPT("FILE")) S %L1LPT("FILE")="54#PRINT"_%L3MYDVN
 .I $$^%L1ZOS(10,%L1LPT("FILE"))<0 Q
 .C %L1LPT("FILE") O %L1LPT("FILE"):(READONLY:REWIND)
 .I $$CMDS^%L3MYLPT'="",$$^%L1T2P($$CMDS^%L3MYLPT)
 .N TS0,TSS,I,J,A,EOF D ^%L1TS
 .U 0 S %SAY=" CTRL/E - dqtcd wiqtdl " X %XMSGV
 .K ^print($J) N ZT S ZT=$ZT S I=0
 .I $$^%L1ZOS(10,%L1LPT("FILE"))>0 F  U %L1LPT("FILE") R A S EOF=$ZEOF Q:EOF  D
 ..S I=I+1
 ..S ^print($J,I)=$E($$TR(A),1,255)
 ..I EOF<0 S ^print($J,I)=$P(^print($J,I),$C(12)) Q
 ..I $E(A,256,512)'="" S I=I+1,^print($J,I)=$E($$TR(A),256,512)
 .C %L1LPT("FILE") I '$D(%L1LPT("NODEL")),$$^%L1ZOS(10,%L1LPT("FILE"))>0 O %L1LPT("FILE") C %L1LPT("FILE"):DELETE
 .I $D(%L1LPT("ARX")) D  Q
 ..N MAC1,MAC2,%NMB,%MRK
 ..S %MRK=$$^%L1MRK("")
 ..S %NMB=$O(^SPOOL(%MRK,999999),-1)+1
 ..S ^SPOOL(%MRK,%NMB)=$H_"\"_%L3MYDV_"\"_%L1LPT("ARX")
 ..N %ST,%N,I
 ..F I=1:1:10 Q:'$D(^print($J,I))  S %ST=$$CL($G(^(I))) S ^SPOOL(%MRK,%NMB,"KOT",I)=%ST
 ..S MAC1="^print($J)",MAC2="^SPOOL(%MRK,%NMB,""PC"")" D ^%S1GC1
 ..K ^print($J)
 .;
 .I $G(%L1LPT("SND")) D  Q
 ..N MAC1,MAC2,%NMB,%MRK
 ..S %MRK=$$^%L1MRK("")
 ..S %NMB=$O(^SPOOLSND(%L1LPT("SND"),%MRK,999999),-1)+1
 ..S ^SPOOLSND(%L1LPT("SND"),%MRK,%NMB)=$H_"\"_%L3MYDV_"\"_%L1LPT("SND","ARX")
 ..N %ST,%N,I
 ..F I=1:1:10 Q:'$D(^print($J,I))  S %ST=$$CL($G(^(I))) S ^SPOOLSND(%L1LPT("SND"),%MRK,%NMB,"KOT",I)=%ST
 ..S MAC1="^print($J)",MAC2="^SPOOLSND(%L1LPT(""SND""),%MRK,%NMB,""PC"")" D ^%S1GC1
 ..K ^print($J)
 .N %N S %L1LPT("TO")="" I $P(@%DEV,">",2) S %L1LPT("TO")=$P(@%DEV,">",2)
 .S I=0
P2 .S %N=$O(^print($J,"")),I=I+1 I $G(%L1LPT("DELAY"))=1
 .I %N="" D  K ^print($J) Q
 ..I '%L1LPT("TO") X "N %L1T2P S %L1T2P(""EOL"")="""" I '$D(%L1LPT(""NOFF"")),$$^%L1T2P($C(12,13,13),0)" Q
 ..I %L1LPT("TO") U %L1LPT("TO") W:'$D(%L1LPT("NOFF")) $C(12,13,13) C %L1LPT("TO")
 .;;I $P'=$G(^PL("MDPORT")),%N>60,'(%N#2) H 1 I '(%N#10) H 1
 .I '%L1LPT("TO") I $$^%L1T2P(^print($J,%N)) K ^print($J,%N) D  U 0 R *%A:0 K:%A=5 ^print($J) G P2
 ..;;N %I,%OKMER S %OKMER=0 F %I=1:1 Q:$ZU(%I)=""  I $P($ZU(%I),",")="MER" S %OKMER=1 Q
 ..I %L3MYDVN=$$MDPORT^%L1PORT H 1
 .Q:'%L1LPT("TO")
 .U %L1LPT("TO") W !,^print($J,%N) K ^print($J,%N) U 0 R *%A:0 K:%A=5 ^print($J) G P2
 I +@%DEV=54,$$CMDF^%L3MYLPT'="",$$^%L1T2P($$CMDF^%L3MYLPT)
 I +@%DEV=54 U 0 S %SAY="" X %XMSGV
EC K %L1LPT Q
 ;
CLOSE1 D DEF I $G(%EROP) G EC
 D NORM I $G(%EROP) G EC
 N %DV S @("%DV="_%DEV)
 C:%DV'=%L3MYDV @%DEV K %L1LPT
 Q
DEF N %A I '$D(P1PC) U 0
 I $G(%L1LPT("SUG")) S %MDPSUG=%L1LPT("SUG")
 E  S @("%MDPSUG="_%L1SUG)
 K %L1OUT("MDP") D DEFMDP^%L1OUT(%MDPSUG)
 I $G(%L1LPT("DEV")),%L1LPT("DEV")=54 D DEF54 Q
 I $G(%L1LPT("DEV")) S @%DEV=^[$$^%L1GLD]dev(%L1LPT("DEV")) Q
 I $G(%L1OUT("PRINTER")) S %L1DEV=%L1OUT("PRINTER")
 S @("%A="_%L1DEV)
 I %A=54 D DEF54 Q
 S @%DEV=^[$$^%L1GLD]dev(%A)
 I @%DEV["/lp" S @%DEV=$TR(%L3MYDV,"/","")_".LP"
 I @%DEV["/LP" S @%DEV=$TR(%L3MYDV,"/","")_".LP"
 Q
DEF54 ;
 D  Q:%EROP  S %EROP=0 S @%DEV=%L1LPT("FILE")
 .I '$D(%L1LPT("FILE")) S %L1LPT("FILE")="54#PRINT"_%L3MYDVN Q
 .Q:'$P(@%DEV,">",2)  S %EROP=0 S %L1LPT("FILE")=$P(@%DEV,">",2)
 Q
NORM W $G(^LPT($P,"N"))
 Q
ER Q  I $ZS["SYSTM" U 0 S %SAY=" dlerta `l zqtcn " X %XMSGV(1) G ERN
 S %SAY=$ZS U 0 X %XMSGV(1)
ERN S %EROP=1 D CDEV(@%DEV) U 0 W ! Q
 Q
S D S1
 G %L1LPT
S1 S %EROP=0 U 0 S %GET=" d`ivil <ESC> e` <ENTER> ywde zqtcnd okd" D N^%L1GET
 I $G(%TO)="END" S %EROP=1 X "I 0" Q
 Q
S2 U 0 S %GET=" <ENTER> ywde zqtcnd okd" D N^%L1GET
 Q
S3 G S2
TR(A) ;
 I '$D(TS0) D ^%L1TS N T S T=TSS N TSS S TSS=T
 ;;I %TYPCRT="VT510" S TSS=TS1
 I %MDPSUG'=7 Q $TR(A,TS0,TSS)
 S A=$$RPL^%L1FRM(A,%L1OUT("MDP","COND"),"<<<<<")
 S A=$$RPL^%L1FRM(A,%L1OUT("MDP","NOCOND"),">>>>>")
 S A=$$RPL^%L1FRM(A,%L1OUT("MDP","B"),"[[[[[")
 S A=$$RPL^%L1FRM(A,%L1OUT("MDP","N"),"]]]]]")
 S A=$TR(A,TS0,TSS)
 S A=$$RPL^%L1FRM(A,"[[[[[",%L1OUT("MDP","B"))
 S A=$$RPL^%L1FRM(A,"]]]]]",%L1OUT("MDP","N"))
 S A=$$RPL^%L1FRM(A,"<<<<<",%L1OUT("MDP","COND"))
 S A=$$RPL^%L1FRM(A,">>>>>",%L1OUT("MDP","NOCOND"))
 Q A
CL(%ST) ;
 N %N
 I $L($P(%ST,$C(13,12),2))>1 S %ST=$P(%ST,$C(13,12))_$C(10,10,10,10,10)_"#"_$P(%ST,$C(13,12),2)
 S %N="" F  S %N=$O(%L1OUT("MDP",%N)) Q:%N=""  I %N'="GWPC",%ST[%L1OUT("MDP",%N) D
 .I %N="B" S %ST=$$RPL^%L1FRM(%ST,%L1OUT("MDP","B"),%LIGHT1) Q
 .I %N="N" S %ST=$$RPL^%L1FRM(%ST,%L1OUT("MDP","N"),%CCL) Q
 .S %ST=$$RPL^%L1FRM(%ST,%L1OUT("MDP",%N),"")
 S %ST=$$RPL^%L1FRM(%ST,$C(27)_2,"")
 S %ST=$$RPL^%L1FRM(%ST,$C(27)_"CB","")
 I $L($P(%ST,$C(13),2))>1 S %ST=%LIGHT1_$P(%ST,$C(13))_%CCL
 I '$D(TSS) D ^%L1TS
 S %ST=$TR(%ST,TSS,TS0)
 Q %ST
CL1(%ST) ;
 N %N
 S %ST=$TR(%ST,$C(13,10),"")
 S %ST=$TR(%ST,$C(12),"#")
 S %N="" F  S %N=$O(%L1OUT("MDP",%N)) Q:%N=""  I %N'="GWPC",%ST[%L1OUT("MDP",%N) D
 .S %ST=$$RPL^%L1FRM(%ST,%L1OUT("MDP",%N),"")
 S %ST=$$RPL^%L1FRM(%ST,$C(27)_2,"")
 S %ST=$$RPL^%L1FRM(%ST,$C(27)_"W1","")
 S %ST=$$RPL^%L1FRM(%ST,$C(27)_"W0","")
 S %ST=$$RPL^%L1FRM(%ST,"W1","")
 S %ST=$$RPL^%L1FRM(%ST,"W0","")
 I '$D(TSS) D ^%L1TS
 S %ST=$TR(%ST,TSS,TS0)
 Q %ST
ODEV(%DEV) ;
 S %EROP=0
 N %DV,%ER
 S %DV=@%DEV
 I $$MDPNET(%DV) D  Q
 .N PORT D CNET
 .F %J=1:1:5 S %ER=$$^%L2NALAN(%DV,9100) Q:'%ER  H 1
 .I %ER D  G OPNE
 ..S %SAY=$J_": PRINT ERROR "_%DV_" "_$$FUNC^%UCASE(%ER) X %XMSGV(1) Q
 ;
 O %DV:(WRITE:NEWVERSION:EXCEPTION="G OPNE^%L1LPT"):2 E  S %SAY="  ! dqetz zqtcn  " X %XMSGV(1) G OPNE
 Q
OPNE S %EROP=1 Q
 ;
MDPNET(%DV) ;
 I %DV?1N.N1".".E Q 1
 Q 0
CNET C "SCK$"_$J
 Q
