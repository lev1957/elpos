%L1X ;  [ 27.12.26 09:17 ] [ 24.12.26 14:21 ] [ 03.11.26 11:50 ] 
 N (MCOM,I000,%UPRCOD,%XMSG,%XMSGV,%XMSGN,%Z,%S2ERG,SYSMAN,%W1JSP)
 I $P'["/vc/2" K ^zcmd($P) ;;D ^%L1DEFWS
 D ^%L1C
 I $ZDIR'="/opt/appsrv/envs/corp/app/mumps/",$G(^W4RLD)=""!($$DIF^%L1TIME($H,$G(^W4RLD))>1200) D ^W4RLD
 K %HBRY S %FLENG="" W %ENG x %chista
XX ;
 S GLD=$$^%L1GLD
 S $ZT="S zr=$R X ^ZT ZG "_$ZL_":XX^%L1X"
 I '$D(%POSIC)!('$D(%OPT)) D ^%L1C
 S (%PDS,%PDS1)=$P($$FUNC^%UCASE($P($zg,"/",$L($zg,"/"))),".")_" "_$$^%L1MRK_" "_$P($p,"/dev/",2)_" <"_%L3MYDVN_">>"
 I $D(^%L1X($P_">")) D
 .S (%PDS,%PDS1)=($zg_" "_$P($p,"/",3,6)_">>")
 I %CVET S %PDS=%LIGHT1_%CV("CF")_%PDS_%CCL
 U $p W !,%PDS S %S="" S %ECHO=""
VC W $C(27,91),"?25h" ;  CURSOR VISIBLE
 S:$Y>23 $Y=23
 U $p:(NOWRAP:NOECHO:NOESC)
 W *13,%PDS,%chists K %L1NMB
 ;;I $E(%TYPCRT,1,3)="VT5" W $C(27)," F"
 K %L1GET S %BE="E",%FLINS=1 K %INV,CIST S %TO=""
 S:'$D(%L1XLN) %LS=79-$L(%PDS1)
 W:$D(%L1XLN) !!!,%PDS,! ;;I $E(%TYPCRT,1,3)="VT5" W $C(17)
 I %TYPCRT["PC",$D(%FLENG) K %HBRY,%GETHB W %ENG
 K %HBRY,%FHBR D ^%ZMSL:'$D(%L1XLN),^%L1WE:$D(%L1XLN)
 I %S="",$G(%TO)="" K %L1XLN
 ;;I %TO="END" S %TO="UP" ; -- 08/03/19 
 G LL:%TO="UP",RGHT:%TO="DW",SV:%TO="F7",XX:%S="" S COM=%S
 G:(%S="."!(%S="u")!(%S="/")!(%S="Q")!(%S="q")!(%S="H")!(%S="i")!(%S="I")!(%S="h")!(%S="EXIT")!(%S="exit"))&$D(SYSMAN) END
 I %S="."!(%S="u")!(%S="/") W ! G END
 I (%S="Q")!(%S="q")!(%S="H")!(%S="i")!(%S="I")!(%S="h")!(%S="EXIT")!(%S="exit") W !! H
 I COM="=?" D  G:FLAG'="" VC S COM="="_INDEX
 .N %ECHO S %CLEAR=2 K %L1 S MAC="^%L1X",%L1("EU")=1,%L1("TXT")="S %L1NS(%I)=^(%NXN)_$J("""",8-$L(%NXN))_""<""_%NXN_"">""" D ^%L1NU
 I COM?1"=".E,$L(COM)>1 S COM=$E(COM,2,255) I $D(^%L1X(COM)) S %S=^%L1X(COM) G VC
 I COM=">" S ^%L1X($P_">")="" G XX
 I COM="<" K ^%L1X($P_">") G XX
 S:'$D(I000) I000=0
 F I000=1:1 Q:'$D(^TMPCOM($P,I000))
 S ^TMPCOM($P,I000)=COM
XE U $p W ! D XEC G XX
ER ;
 I $ZS["CTRAP" Q
 I $L($P)<3 G SVER
 D SVER
 I $D(^ZT)=11 G ER1
 I $D(%NOASKEXIT) X %chista
 U $p X:$Y>23 %chista W *7,!,"  *** ERROR: " W $P($ZS,",",2)," ",$P($ZS,",",4) ;;W !,"$R=",$R,!
ER1 U $p D:'$D(%chista) ^%L1C R !!,"<>",%A X %chista W !,$ZS,!!?2,$TR($J("",50)," ","-"),!!,$J($TR($TR("!!! zkxrna d`iby",%TES1,%TES2),%TEN,%THB),34),! W %ENG
 W !,?2,$J($TR($TR("03-5225075 .lh ""cyx""-l dlwzd lr ricedl `p",%TES1,%TES2),%TEN,%THB),45)
 W !!?2,$TR($J("",50)," ","-"),!
 S %L1XER="" I $D(%NOASKEXIT) W !!,$J("<ENTER> PRESS",40) R KUKU H
 R !!,"EXIT ? (Y/N/V) <N> ",QQ
 I QQ="Y"!(QQ="y")!(QQ="h")!(QQ="k")!(QQ=".") Q
 I QQ="V" D W G XX
 D ^%L1C G XX
 ;
ERWB ;
 I $ZS["CTRAP" Q
 I $L($P)<3 G SVER
 D SVER
 U $p W !,"  *** ERROR: " W $P($ZS,",",2)," ",$P($ZS,",",4),!
 Q
 ;
SVER Q:$ZS["CTRAP"  N zp,ZR,PRT
 S PRT=$P I PRT?.P!(PRT=0) S PRT=0
 S zp=$O(^er(+$H,PRT,"")) I +zp=0 S zp=1000
 S (^ZE(PRT),^er(+$H,PRT,zp-1))=$P($ZS,",",2)_"~"_$P($ZS,",",3)_"~"_$H_"~"_$J
 Q
 ;-
XEC N I000,MCOM,%ECHO
 ;S:COM="i" COM="H"
 ;I COM="OFF"!(COM="off")!(COM="mkk") S %L1XOFF="" X %chista G EN01
 ;I COM="ON" K %L1XOFF G EN01
 I COM="CA"!(COM="ca")!(COM="ay") X %chista G EN01
 I COM="AW"!(COM="aw")!(COM="y'") D ^%L1DOS("aw","aw") X %chista G EN01
 I COM="LN"!(COM="ln")!(COM="jn") S %L1XLN="" G EN01
 I COM="KR" K %L1XLN G EN01
 ;;I COM="UCI"!(COM="uci")!(COM="eao") W $$^%L1ZU(0) G EN01
 I COM="EN"!(COM="wn") K %HBRY W %ENG S %FLENG="" G EN01
 I $E(COM,1,3)="HB(" D  X "W $$W^%L1C("_%TX_")" G EN01
 .S %TX=$E(COM,4,$L(COM)-1)
 ;
 I $E(COM,1,3)="HI(" D  X "W $$W^%L1C($$INVH^%L1FRM("_%TX_"))" G EN01
 .S %TX=$E(COM,4,$L(COM)-1)
 ;
 I COM="HB"!(COM="hb") K %FLENG S %HBRY="" W %HBR G EN01
 ;I COM="PS"!(COM="ps")!(COM="tc") D ^%PARTSIZE G EN01
 I COM="SS"!(COM="ss")!(COM="cc") D ^%L1SS G EN01
 I COM?1"R "."%"1a.e!(COM?1"r "."%"1a.e) D R G EN01
 I COM?1"E "."%"1a.e!(COM?1"e "."%"1a.e)!(COM="E")!(COM="e")!(COM="R")!(COM="r") D E G EN01
 I COM?1"EW "1a.e!(COM?1"ew "1a.e)!(COM="EW")!(COM="ew") D EW G EN01
 I COM?1"ED ".e!(COM="ED")!(COM="ed")!(COM?1"ed ".e) D ED G EN01
 I COM="FN"!(COM="fn")!(COM="nk") D ^%L1FND G EN01
 I (COM?1"VI "."%"1a.e!(COM?1"vi "."%"1a.e)) D  G EN01
 .zsy "vi "_$E(COM,4,200)
 I COM?1"E $"!(COM?1"e $")!(COM="E -")!(COM="e -") D E G EN01
 I COM?1"E ".E!(COM?1"e ".E) S COM="E" D E G EN01
 I COM="EB"!(COM="eb")!(COM="wp") D EB G EN01
 I $E(COM)="G"!($E(COM)="g"),$E(COM,2)=" "!($E(COM,2)="") D G G EN01
 I COM="GN"!(COM="gn")!(COM="rn") D GN G EN01
 I $E(COM,1,2)="GL"!($E(COM,1,2)="rj")!($E(COM,1,2)="gl"),$E(COM,3)=" "!($E(COM,3)="") D GL G EN01
 ;I COM="LG"!(COM="jr")!(COM="lg") D ^%LOGON Q
 ;I COM="RL"!(COM="xj")!(COM="rl") D RL G EN01
 I $E(COM)="V"!($E(COM)="v")!($E(COM)="d"),$E(COM,2)?." " D V G EN01
 I COM="GITD" D  G EN01
 .W !,"HOW MANY DAYS :" S %S=1 D ^%L1ZMSL Q:%S="" 
 .ZSY "git -C /home/gtmuser/codex-project --no-pager log --since="""_%S_" days ago"" -p"
 I COM="RR"!(COM="xx")!(COM="rr") D RR G EN01
 I COM="RSE"!(COM="xcw")!(COM="rse") D ^%L1RSE G EN01
 I COM="RSJ"!(COM="xcg")!(COM="rsj") D JSP^%L1RSE G EN01
 I COM="RSA"!(COM="xcy")!(COM="rsa") D ^%L1RSAND G EN01
 I COM="GSE"!(COM="rcw")!(COM="gse") D ^%GSE G EN01
 I COM="FL"!(COM="fl")!(COM="kj") D ^%L1FL G EN01
 I COM="RS"!(COM="xc")!(COM="rs") D RS G EN01
 I COM="OS"!(COM="os") D ^%L1OS G EN01
 I COM="mc"!(COM="MC") ZSY "mc" G EN01
 I COM="RC"!(COM="xa")!(COM="rc") D RC G EN01
 I COM="RCJ"!(COM="xag")!(COM="rcj") D RCJ G EN01
 I COM="RD"!(COM="xb")!(COM="rd") D RD G EN01
 I COM="GR"!(COM="rx")!(COM="gr") D GR G EN01
 I COM="GS"!(COM="rc")!(COM="gs") D GS G EN01
 I COM="GC"!(COM="ra")!(COM="gs") D GC G EN01
 I COM="GD"!(COM="rb")!(COM="gd") D GD G EN01
 I COM="GDEL"!(COM="gdel") D ^%L1GDEL G EN01
 I COM="HF"!(COM="ik")!(COM="hf") D H G EN01
 I COM="RCMP"!(COM="rcmp") D ^%L1RCMP G EN01
 I COM="WW"!(COM="''")!(COM="ff") D W G EN01
 I COM="SF"!(COM="ck")!(COM="sf") D ^%L1SF G EN01
 I COM="CV"!(COM="cv")!(COM="ad") D ^%L1SFCV G EN01
 I COM="RM"!(COM="xv")!(COM="rm") D ^%L1RM G EN01
 I COM="GM"!(COM="rv")!(COM="gm") D ^%L1GM G EN01
 I COM="TG"!(COM="`r")!(COM="tg") D ^%L1TG G EN01
 I COM="ER"!(COM="wx")!(COM="er") D ^%L1ER G EN01
 I COM="ED"!(COM="wb")!(COM="ed") D ^%L1MSGED G EN01
 I COM="MS"!(COM="ms")!(COM="vc") D ^%L1MSG G EN01
 I COM="TR"!(COM="tr")!(COM="'x") D ^%L1TRP G EN01
 I COM="VB"!(COM="vb")!(COM="dp") D ^%S2VDB G EN01
 I COM="XM"!(COM="xm")!(COM="qv") D ^%L1TS,^%L1XM G EN01
 I COM="TB"!(COM="tb")!(COM="`p") D ^P1TBLAK G EN01
 I COM="TRG"!(COM="trg")!(COM="'xr") D  G EN01
 .N %L1TRG S %L1TRG="" D ^%L1TRP
 I COM="TCH"!(COM="tch")!(COM="`ai") D ^%L1TSTCH G EN01
 I COM="SP"!(COM="sp")!(COM="cti") D ^%FREECNT G EN01
 I COM="SRV"!(COM="srv") D ^%L2SRV G EN01
 I COM="NC"!(COM="nc")!(COM="na") D ^%L1DOS("nc","nc") G EN01
 I COM="DOS"!(COM="dos")!(COM="bmc") G:$$TERMINAL^%HOSTCMD("dosemu -k") EN01 G EN01
 I COM="tomstop"!(COM="TOMSTOP") G:$$TERMINAL^%HOSTCMD("tomstop") EN01 G EN01
 I COM="tomstart"!(COM="TOMSTART") G:$$TERMINAL^%HOSTCMD("tomstart") EN01 G EN01
 ;I COM="ASH"!(COM="ash")!(COM="yci") G:$$TERMINAL^%HOSTCMD("ASH") EN01 G EN01
 I $E(COM)="!" ZSY $E(COM,2,255) G EN01
 I COM=77 D ^%S277 G EN01
 I COM=88 D ^%S288 G EN01
 I COM="?" D  G EN01
 .W !,"********************************************",!
 .W !,"LG - D ^%LOGON"
 .W !,"R - ROUTINES FULL SCREEN EDITOR"
 .W !,"RS - D ^%RS"
 .W !,"RR - D ^%RR"
 .W !,"V - ROUTINE'S VIEW"
 .W !,"RD - D ^%RD"
 .W !,"RC - D ^%L1RCE"
 .W !,"FL - D ^%FL"
 .W !,"G - GLOBALS FULL SCREEN EDITOR"
 .W !,"GS - D ^%GS"
 .W !,"GR - D ^%GR"
 .W !,"GL - GLOBAL'S LIST ( ISN'T %GL)"
 .W !,"HF - HFS-FILE'S FULL SCREEN EDITOR"
 .W !,"WW - VARIABLE'S LIST"
 .W !,"OS - D ^%OS"
 .W !,"SS - D ^%SS"
 .W !,"EN - ENGLISH"
 .W !,"HB - HEBREW"
 .W !,"CA - CLEAR SCREEN"
 .W !,"TR - SEND PROGRAMM UPDATE"
 .W !,"!... - DOS COMMAND"
 I COM'[" ",COM'="H",COM'="h",COM'="W",COM'="w",COM'="ZW",COM'="zw",COM'="K",COM'="k" D  G EN01
 .N %FLENG
 .;;I $D(%HBRY),%TYPCRT["PC" S COM=$TR(COM,%THB,%TEN1)
 .D @("^"_$TR(COM,%TSMALL,%TBIG)) G EN01
 I $E(COM)="/"!($E(COM)=".")!($E(COM)="u"),$L(COM)>1 D  G EN01
 .S COM=$P($E(COM,2,255)," ")
 .N %FLENG,%HBRY
 .I $T(@COM)="" D @("^"_COM) Q
 .D @COM
 D
 .N SYSMAN,%FLENG X COM
EN01 ;
 Q
END I $D(^ZE($P,"%ERG")),$D(%L1XER),$ZV["2.0" D ^%L1C S %TIP=^ZE($P,"%ERG") G 241^%S2ERG
 N PORTN S PORTN=$$PORT^%L2MOUSE
 I PORTN C PORTN D CLOSE^%L1MDLCK(PORTN)
 Q
LL ;S I000=I000-1 I I000<1 U 0 W *7,"  *** BEGIN " S I000=0 G XX
 I '$D(I000) S I000=$O(^TMPCOM($P,99999),-1)
 I I000>0 S %S=^TMPCOM($P,I000)
 S I000=I000-1 I I000<0 U $p W *7,"  *** BEGIN " S I000=0 G XX
 G VC
RGHT S I000=I000+1 I '$D(^TMPCOM($P,I000)) U $p W *7,"  *** END" S I000=I000-1 S:I000<1 I000=0 G XX
R1 S %S=^TMPCOM($P,I000) G VC
R S %NAM=$tr($P(COM," ",2),"%","_") ZED %NAM ZLINK $P(%NAM,".") Q
E I $D(%S2ERG) W *7 S %SAY="YOU ARE INTO EDITOR ALREADY" X %XMSGV W *7 Q
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,COM,%Z) D ^%L1C
 S %NAM=$P(COM," ",2) K U,L,R
 D ^%L1ED Q
EB I $D(%S2ERG) W *7 S %SAY="YOU ARE INTO EDITOR ALREADY" X %XMSGV W *7 Q
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,COM,%Z) D ^%L1C
 D POISK^%L1ER($P($ZS,",",2))
 Q
EW I $D(%S2ERG) W *7 S %SAY="YOU ARE INTO EDITOR ALREADY" X %XMSGV W *7 Q
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,COM,%Z) D ^%L1C
 S %NAM=$P(COM," ",2) K U,L,R
EWZ I %NAM="" R !!,"JSP FILE NAME : ",%NAM
 I %NAM="" Q
 I %NAM'["." S %NAM=$$FUNC^%LCASE(%NAM)_".jsp"
 D ED^%W1JSP(%NAM)
 Q
 ;
ED I $D(%S2ERG) W *7 S %SAY="YOU ARE INTO EDITOR ALREADY" X %XMSGV W *7 Q
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,COM,%Z) D ^%L1C
 S %NAM=$P(COM," ",2) K U,L,R
EDZ I %NAM="" R !!,"LINUX FILE NAME : ",%NAM
 I %NAM="" Q
 D ED^%W1ED(%NAM)
 Q
 ;
V S %NAM=$P(COM," ",2)
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%NAM,%Z,%HBRY,%W1JSP) D ^%L1C
 I %NAM'="" S %RNAME=%NAM N %NAM D M1^%L1RV Q  ; ----- VIEW PROG
 D ^%L1RV Q
G D B^%S3GLKR Q  N %s1gedv D ^%S1GED Q
GN S %S3G=-1 D B^%S3GLKR Q
GL S %S1GL("MAC")=$P(COM," ",2) D ^%S1GL Q
RL D ^%L1RL Q
RS N %FORMAT
 D FORMAT
 I %FORMAT="" Q
 I %FORMAT=1 D ^%L1RSDOS Q
 D ^%L1RS Q
RR N %FORMAT
 D FORMAT
 I %FORMAT="" Q
 I %FORMAT=1 D ^%L1RI Q
 D ^%L2RI Q
RD D ^%L1RM Q
RC D ^%L1RCE Q
RCJ N %JSP D JSPDIR^%L1RSE G RC
GS D ^%L1GS Q
GR N %FORMAT U $P:(ECHO) W !?10,"GLOBAL RESTORING"
 D ^%L1GI Q
 ;
 D FORMAT
 Q:%FORMAT=""
 I %FORMAT=1 D ^%L1GI Q
 D ^%GI Q
GC D ^%S1GC Q
GD D ^%GD Q
H D ^%L1HFS Q
W D ^%L1OW Q
SV D
 .N COM,COD S COM=%S N %S W !!!!,"COD: " S %S="" D ^%ZMSL Q:%S=""!($G(%TO)="END")
 .S COD=%S S ^%L1X(COD)=COM
 G VC
FORMAT ;
 F  R !!,"MSM-FORMAT - 1, GTM-FORMAT - 2 : ",%FORMAT Q:%FORMAT=1!(%FORMAT=2)!(%FORMAT="")  W *7," ???"
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 





