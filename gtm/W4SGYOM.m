W4SGYOM(DOCH,DISP) ; [ 18.01.26 20:22 ] [ 17.09.25 05:54 ] [ 09.09.25 09:26 ] 
 ; SGIRAT KUPA
 N (JB,%ARG,%REM,DOCH,DISP,P1X)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 I $G(DISP)="AUTO" S ZAUTO=""
 I $G(DISP)'?1N S DISP=$S($E($G(DOCH))="X":1,1:0)
 I $$^W4SMALL S DISP=1
 ;
 S A=$P($G(@$$^W4GL("w4zact")),"\")
 I $G(DOCH)="Z",$$DIF^%L1TIME($H,A)>30 K @$$^W4GL("w4zact") S A=""
 I $G(DOCH)="Z",A'="" Q -4
 ;
 D PUT^%W3DEB("W4SGYOM","DOCH=DOCH & DISP=DISP")
 D ^W4IN
 ;
 N FLAGZ S FLAGZ=$G(@$$^W4GL("FLAG")@("Z"))
 I DOCH="Z",FLAGZ,FLAGZ'=$$^W4MYDVN E  Q "-2;"_FLAGZ
 I DOCH="Z",'$$Z24^W4PRM D BUSYTEST D:BUSY  I $L(BUSY),BUSY,'$G(@$$^W4PRM@("ZAUTOALW")) Q "-3;"_BUSY  ; -- OPENORDERS
 .I '$$ZOPNDEL^W4PRM Q
 .N A,HZ,J,ER S ER=0
 .F J=1:1:$L(BUSY,",") S HZ=$P(BUSY,",",J) I HZ'<1 D 
 ..I $G(@$$^W4ORD@(HZ,"S")) Q
 ..I $$^W4HZMH(HZ) Q
 ..I $$DEL^W4DEL(HZ) Q
 ..N TSHL0 S TSHL0=$$TSHL^W4HZMST(HZ) Q:'TSHL0
 ..S A=$$^W4HZDEL(HZ) I A'="OK" S ER=1 Q
 ..N NZ S NZ=$G(@$$^W4GL("Z"))+1
 ..S @$$^W4GL("W4ZOPND")@(P1DZ,NZ,HZ)=TSHL0_"\"_A_"\"_$H
 ..S $P(BUSY,",",J)=""
 .
 .N BUSY1 S BUSY1=""
 .F J=1:1:$L(BUSY,",") D
 ..I $P(BUSY,",",J) S BUSY1=BUSY1_","_$P(BUSY,",",J)
 .I $E(BUSY1,$L(BUSY1))="," S BUSY1=$E(BUSY1,1,$L(BUSY1)-1)
 .S BUSY=BUSY1
 ;
 I $G(DOCH)="Z",$$PAPJ^W4PRM D ^W4MPCHZ ; -- 08/01/24
 I $G(DOCH)="Z",$$TIPCB^W4PRM D ^W4TIPCBZ ; -- 27/11/24
 ;
 S @$$^W4GL("FLAG")@("Z")=$$^W4MYDVN
 S (DAT,DATJ)=$$^%L1DC(P1DZ,2),DAT1=$$^%L1DC(P1DZ,1)
 S P1X=""
 I $E(DOCH)="X" S P1X=$E(DOCH,2,20) I 'P1X S P1X=1
 ;;W "DOCH="_DOCH_"  P1X="_P1X,! ;
 ;
 I P1X?1N.N.P.N1U.E D
 .N I,IND S IND=""
 .F I=2:1:$L(P1X) Q:$E(P1X,I)?1U
 .N I1 F I1=I:1:$L(P1X) Q:$E(P1X,I1)'?1U  S IND=IND_$E(P1X,I1)
 .Q:'$L(IND)
 .S P1X(IND)=$E(P1X,I1,20),P1X=+P1X
 ;;ZWR P1X ;
 ;;W "REP="_$$REPORT ;
 ;
 I $E(DOCH)="X" S DOCH="X"
 D PUT^%W3DEB("W4SGYOM","P1X=P1X & P1X=[P1X")
 ;
 K @$$^W4MAIN("VRMS")
 K @$$^W4MAIN("TMPS111")
 ;
 S DATH=$$^%L1DC(DAT,4)
 S NZ=$G(@$$^W4GL("Z"))+1
 ;
 ;--------------------------- PRINT REPORT HEADER
 D PUT^%W1PRM("NOPC",0)
 I DOCH="Z",$D(ZAUTO),$$SF^W4PRM!$G(@$$^W4PRM@("NOPCAUTO")) D PUT^%W1PRM("NOPC",1)
 I DOCH="Z",$G(@$$^W4PRM@("NOPCZ")) D PUT^%W1PRM("NOPC",1)
 ;
 K PRINT S STZ="" D ^W4PCST(STZ,DISP)
 I $G(DISP)!'$D(%MDB("B"))!'$D(%MDP("N")) S (%MDP("B"),%MDP("N"))=""
 S STZ=$J("",10)_%MDP("B")_$S(DOCH="Z":"- Z - ",DOCH="Y":"- Y -",1:"- X -")_%MDP("N") D ^W4PCST(STZ,DISP)
 ;
 I DOCH="Z" D
 .I $$HB S STZ=$$^%L1DC(P1DZ,1)_" jix`zl mei zxibq g""ec"
 .I '$$HB S STZ=$$PCTX("REPORTZ2DATE","S")_" "_$$^%L1DC(P1DZ,1)
 .D ^W4PCST(STZ,DISP)
 ;
 D TMAKOR
 ;
 I DOCH="Z" D
 .I $$HB S STZ=NZ_" ixeciq xtqn"
 .I '$$HB S STZ=$$PCTX("NPP","S")_" "_NZ
 .D ^W4PCST(STZ,DISP)
 .S STZ="" D ^W4PCST(STZ,DISP)
 ;
 S STZ="" D ^W4PCST(STZ,DISP)
 S STZ=$$CENTR^%L1FRM($TR(@$$^W4GL("PL")@("ESEK",1),"#_",""),32) D ^W4PCST(STZ,DISP)
 I $$HB D
 .S STZ=$J($TR(@$$^W4GL("PL")@("ESEK",2),"#_",""),32) D ^W4PCST(STZ,DISP)
 .S STZ=$J($TR(@$$^W4GL("PL")@("ESEK",4)_" "_$$NESEK,"#_",""),32) D ^W4PCST(STZ,DISP)
 I '$$HB D
 .S STZ=$$ENG^%L1FRM($TR(@$$^W4GL("PL")@("ESEK",2),"#_",""),32) D ^W4PCST(STZ,DISP)
 .S STZ=$$ENG^%L1FRM($$NESEK_" "_$TR(@$$^W4GL("PL")@("ESEK",4),"#_",""),32) D ^W4PCST(STZ,DISP)
 S STZ="" D ^W4PCST(STZ,DISP)
 ;
P10 ;
 S SGIRATJOM=""
 ;
 I $$NODLVORD^W4PRM D
 .D ^W4ETHB2(JB,P1DZ,P1DZ)
 ;
 D DJ ; ------------- HAHANAT KVAZIM LE DOCH
 K SGIRATJOM
 ;
 I $G(DISP) D VIEW L  D:$G(DOCH)="Z" CLEARALL^W4KLFL,CLRFLAGZ Q 1
 ;
 ;-------------------- GIBUY DOCH YOMI
 I DOCH="Y" D
 .S @$$^W4GL("Y")@(P1DZ)=$H
 .D ^%S3GLSV($$^W4GL("Y")_"("_P1DZ_")",$$^W4FGIB)
 ;
 I DOCH="Z" D
 .D ^%S3GLSV($$^W4GL("Z")_"("_P1DZ_")",$$^W4FGIB)
 .D ^%S3GLSV($$^W4GL("Z1")_"("""_$$^%L1DC(P1DZ,2)_""")",$$^W4FGIB)
 .D ^%S3GLSV($$^W4GL("TIPMZ")_"("""_P1DZ_"^"_NZ_""")",$$^W4FGIB)
 .N DATZ S DATZ=$$^%L1DC(P1DZ,2)
 .L +@$$^W4GL("MSHM")@(DATZ,901):1
 .S @$$^W4GL("MSHM")@(DATZ,901)=$G(@$$^W4GL("MSHM")@(DATZ,901))+1
 .D ^%S3GLSV($$^W4GL("MSHM")_"("""_DATZ_""")",$$^W4FGIB)
 .L -@$$^W4GL("MSHM")@(DATZ,901)
 .
 .K @$$^W4GL("P1DZ")
 .;; -- TO COMMENT -- 13/11/23
 .I $G(@$$^W4PRM@("ZNXTDAY")) D
 ..I +$H=P1DZ,$D(@$$^W4GL("P1H")@($H+1))>9 S @$$^W4GL("P1DZ")=$H+1 Q
 ..I +$H=(P1DZ+1),$D(@$$^W4GL("P1H")@(+$H))>9 S @$$^W4GL("P1DZ")=+$H Q
 .S @$$^W4GL("Z")=$G(@$$^W4GL("Z"))+1
 .
 .H 2
 .I $D(ZAUTO) H 25
 .D ^W4ZACT(JB,P1DZ)
 .
 .I $$PAPJ^W4PRM,'$D(ZAUTO) D  ; -- 18.02.25
 ..D ^W4MDPPC
 ..I $L(PRINT),'$$MZSM^W4PRM,'$G(@$$^W4PRM@("NOPTMGZ")) D ^W4SETPC(PRINT,$G(%MDP("P"))) D ^W4PTHDLY
 .
 .I $D(ZAUTO),$$CAJ^W4PRM'=1,$$Z2SHVA^W4PRM D
 ..S RES=$$SHVTRN^W4CRTRN Q:RES
 ..D REP^W4CRTRN(RES)
 .
 .K SGIRATJOM D ^W4IN
 .D KILL^%W1PRM("NOPC")
 .D INIT^W4MYDVN
 L  Q 1
 ;
 ;
TMAKOR S %TIM=$ZD($H,"24:60")
 I $$HB S STZ=%TIM_" "_$$^%L1DC($H,1)_" xewn zwtd jix`z"
 I '$$HB S STZ=$$PCTX("ISSUEORIGTIME","S")_" "_$$^%L1DC($H,1)_" "_%TIM
 D ^W4PCST(STZ,DISP)
 Q
 ;
 ;
ZACTIONS ;
 D ^W4ZACT(JB,P1DZ)
 Q
 ;
 ;
CLEAR ; 
 N N S N="" F  S N=$O(@$$^W4GL("WCGP")@(N)) Q:N=""  D
 .I N<($H-30) K ^(N)
 K @$$^W4MAIN("TMPS111")
 K @$$^W4MAIN("VRM")
 K @$$^W4MAIN("VRM1")
 K @$$^W4MAIN("TEMP")
 K @$$^W4MAIN("TMP")
 ;
 ;;D ^W4CLRAEM
 Q
 ;
DJ ;-------------------- DOCH JOMI
 I '$D(MISHL) D ^W4IN
 N DATJOM S DATJOM=DAT1 K LKHZ
 K @$$^W4MAIN("TMPS111")
 K %Q,LKHZ
 I ($G(DOCH)="X"&($G(P1X)<3))!($G(DOCH)="Y")!($G(DOCH)="Z"),$G(@$$^W4PRM@("DOCHL"),1) S LKHZ=""
 ;
 D ^W4SUMZRO
 ;
 S %SCRN=$S($G(@$$^W4PL@("MATB")):"P1TOTMT",$G(@$$^W4PRM@("TOTNA")):"P1TOTNA",1:"P1TOT")
 S %L1SCPC("SHP")=$E(%SCRN,1,6)_1
 S %L1SCPC(3)=$S($G(NZ)&($G(DOCH)="Z"):NZ_" 'qn",1:"")
 S %L1SCPC(7)=DOCH
 ;
 D ^W4SUM
 ;
 D GLBL^W4SUM($G(DOCH),DAT)
 ;
 D 100^W4TOT,1011^W4TOT
 I '$$^W4LKH,$G(DOCH)'="X" D
 .I $$HB S STZ=$G(HZ0)_" - "_$G(HZ1)_" zepnfd "
 .I '$$HB S STZ=$$PCTX("ORDERS","S")_" "_$G(HZ0)_" - "_$G(HZ1)
 .D ^W4PCST(STZ,DISP)
 ;
 S PCPROG="W4PCTOT" D ^W4PCPRM D PC
 ;
 K @$$^W4MAIN("TEMP"),@$$^W4MAIN("VRM")
 ;
 I $G(DOCH)="X",$G(P1X)'=1 G DJ1
 ;
 I $$^W4LKH!$$KZR G DJ1
 ;
 I '$$^W4CIBLKH G DM
 ;
 I $G(DOCH)="Z"!($G(P1X)=1) D ^W4DCIBZ
 I $G(DOCH)="Z"!($G(P1X)=1),$G(@$$^W4PRM@("ZDTLM")) D ^W4DTLM(P1DZ)
 ;
DM
 I '$D(LKHZ) D
 .I $$^W4TBLKH D DCMPN($$^W4TBLKH,"qia oz")
 .I $$COUPPH^W4PRM D DCMPN($$COUPPH^W4PRM,"oetpetew")
 ;
 I $$KSHCSH^W4PRM D
 .D DCMPKC
 ;
 I $$SF^W4PRM,$$ZBIG^W4PRM G DJE
 ;
DJ1 K @$$^W4MAIN("TEMP"),@$$^W4MAIN("VRM")
 ;
 I $$^W4LKH!$$KZR G DJE
 ;
 I $G(@$$^W4PRM@("NOMLZZ")),$G(DOCH)="Z"!($G(DOCH)="Y") G DLKHZ
 ;
 I $G(DOCH)="Y"!($G(DOCH)="Z")!($G(DOCH)="X"&(P1X=1!(P1X=3)!(P1X=4))) D
 .S PRMSD=1
 .S PCPROG="W4PCMLZ" D PC
 ;
 I MISHL,$G(DOCH)="Y"!($G(DOCH)="Z")!($G(DOCH)="X"&(P1X=1!(P1X=5)!(P1X=6))) D
 .S PRMSD=0
 .S PCPROG="W4PCMLZ" D PC
 ;
 I MISHL,$G(DOCH)="Y"!($G(DOCH)="X"&(+P1X=6.2!(+P1X=6.4))) D
 .S PRMSD=0
 .I $G(DISP)=0 S %ARG("PRINT")=1
 .S PCPROG="W4HZHC2" D PC
 ;
DLKHZ ;
 K @$$^W4MAIN("TEMP"),@$$^W4MAIN("VRM"),P1JOM
DPARZ ;
 I $G(DOCH)="Z"!($G(P1X)=1) D
 .I $D(LKHZ),$G(DOCH)="Z"!($G(P1X)=1) D
 ..S PCPROG="W4LKHZ" D PC
 .;
 .I $G(@$$^W4PRM@("DOCHP")) D PARZ
 .
 .;;I $$NEWMLY^W4PRM,$G(DOCH)="Z" D PARMLY
 .
 .I $G(@$$^W4PRM@("ZXBIT")),'$G(@$$^W4PRM@("ZXBIT2TOT")) D
 ..I $G(DOCH)="X",$G(@$$^W4PRM@("ZXBIT"))=1 Q
 ..D ZXBIT(P1DZ),ZXHNH(P1DZ)
 .
 ;
DJE ;
 Q:$G(DISP)
 I $L($G(PRINT)) D ^W4CUT(PRINT,$G(%MDP("CUT"))) Q
 I $G(P1X),P1X'=1 Q
 Q
 ;
PC ;
  I $G(PCPROG)="W4PCTOT",$G(P1X),+P1X'=1,+P1X'=2,+P1X'=7,+P1X'=8,+P1X'=9 Q
  ;
  I $L($G(PCPROG)) D @("^"_PCPROG)
  Q
 ;
 ;
PREPPAR(DT) ;
 N (JB,%ARG,%REM,DT)
 K @$$^W4MAIN("TEMP"),@$$^W4MAIN("TEMP1"),@$$^W4MAIN("VRM")
 N DAT,DAT01,DAT02,DAT1,DAT2,MEDAT,ADDAT,SET,NS
 S DAT=$$^%L1DC(DT,2)
 S (MEDAT,ADDAT)=$$^%L1DC(DAT,1)
 S GLB=$$^W4GL("PLUTOT")
 S %ARG("MEDAT")=MEDAT
 S %ARG("ADDAT")=ADDAT
 S %ARG("MIUN")=1
 I $G(@$$^W4PRM@("DOCHP","SORT")) S %ARG("MIUN")=^("SORT")
 S SET="",NS=""
 I $G(@$$^W4PRM@("DOCHP","NSET")) S SET=1,NS=^("NSET")
 S %ARG("SET")=SET 
 S %ARG("NS")=NS
 ;;S %ARG("NZ")=NZ
 ;
 D TV^W4DP1
 Q
 ;
 ;
PARZ ;
 D PREPPAR(P1DZ)
 ;
 I $$SGKVZ^W4PRM D  Q  ;-- DOCH KVUZOT
 .D ^W4SGKVZ(P1DZ,$G(DISP))
 ;
 I $$SGDEP^W4PRM D  Q  ;-- DOCH MAHLAKOT
 .D ^W4SGDEP(P1DZ,$G(DISP))
 ;
 S PCPROG="W4PARZ" D PC
 ;
 Q
 ;
 ;
VIEW ;
 Q:+$G(P1X)["6."
 W "<div align=""center"">",!
 D BACKBUT
 W "<br><br>",!
 W "<table dir="""_$$^%W1DIR_""" border=""0"" "
 W " style=""font-size:"_$$^W3FSZ(11)_""" "
 W ">",!
 N I F I=1:1 Q:'$D(@$$^W4MAIN("TMPS111")@(I))  D
 .W "<tr "
 . I $$^%W1LNG'="H" W " dir=""LTR"" "
 .W ">"
 . D ^W4S1VW(I)
 .W "</tr></td>"
 W "</table>",!
 ;
 W "<br><br>",!
 D BACKBUT
 W "<br><br>",!
 W "</div>",!
 Q
 ;
 ;
REPORT(STAM) ;
 N REP S REP=$$GET^%W1PRM("REPORT")
 S REP=$P(REP,"::")
 I '$L(REP) Q ""
 ;
 I REP="X" D  Q REP
 .I $$^W4LKH S SUGREP=2,REP=REP_SUGREP Q
 .N SUGREP S SUGREP=+$$GET^W4TMPANS($$XMENU,"KINDOFREPORTX")
 .I SUGREP=4 S SUGREP=SUGREP_"MLZ"_$$GET^W4TMPANS($$XMENU,"CHOICEWAITER")
 .I SUGREP=6!(SUGREP=6.4) S SUGREP=SUGREP_"MSH"_$$GET^W4TMPANS($$XMENU,"CHOICEMESSENGER")
 .I SUGREP=7 S SUGREP=SUGREP_"SHUL"_$$GET^W4TMPANS($$XMENU,"CHOICETABLE")
 .I SUGREP=8 S SUGREP=SUGREP_"PART"_$$GET^W4TMPANS($$XMENU,"CHOICEPOSITION")
 .I SUGREP=9 S SUGREP=SUGREP_"ULAM"_$$GET^W4TMPANS($$XMENU,"CHOICEATAR")
 .S REP=REP_SUGREP
 Q REP
 ;
 ;
DISP(STAM) ;
 N REP S REP=$$GET^%W1PRM("REPORT")
 S REP=$P(REP,"::")
 I '$L(REP) Q ""
 N DISP I $E(REP)="X" D  S:$G(DISP)="" DISP=1
 .I $$^W4LKH S DISP=$$GET^W4TMPANS("XMENULK","KINDOFSHOW") Q
 .S DISP=$$GET^W4TMPANS($$XMENU,"KINDOFSHOW")
 ;
 I $E(REP)="X" Q DISP
 Q 0
 ;
 ;
TBL ;
 D NOZERO^W4SCASK Q:$D(%SC("ER"))
 ;
 I '$D(@$$^W4GL("LKH")@(VL)) D
 .S %SC("ER")=1
 .S %SC("ER","MSG")="TABLENOTEXIST"
 Q
 ;
 ;
BUSYTEST ;
 N N,HZ S BUSY=""
 S HZ="" F  S HZ=$O(@$$^W4GL("P1H")@(P1DZ,HZ)) Q:HZ=""  D
 .I $$DEL^W4DEL(HZ) Q
 .I $$^W4HZMH(HZ) Q
 .I HZ>0,'$$^W4CLOSE(HZ),'$$ITRA^W4HZMST(HZ),'$$NOCLDLVZ^W4PRM D ^W4SGHB(HZ) Q
 .I HZ>0,'$$^W4CLOSE(HZ),$$^W4MSD($$NMB^W4HZMST(HZ)) S BUSY=BUSY_HZ_"," Q
 .I HZ>0,'$$^W4CLOSE(HZ),$$^W4MSL($$NMB^W4HZMST(HZ)) D
 ..N TODATE S TODATE=$$TRH^W4HZMST(HZ)
 ..I $$^%L1DC(TODATE,3)=P1DZ S BUSY=BUSY_HZ_"," Q
 ..I $$^%L1DC(TODATE,3)=(P1DZ+1),$$SHAA^W4HZMST(HZ)<6 S BUSY=BUSY_HZ_"," Q
 ;
 S BUSY=$E(BUSY,1,$L(BUSY)-1)
 Q:$L(BUSY)&BUSY
 D SETALL^W4KLFL
 Q
 ;
CLRFLAGZ ;
 K @$$^W4GL("FLAG")@("Z")
 Q
 ;
BACKBUT ;
 W "<input type=""button"" value="""_$$^%W1DICT("BACK")_""" "
 W " onClick=""Back()"" "
 W " style=""color:red;"_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(12)_""" "
 W " />"
 Q
 ;
WTD(ST) ;
 ; N A S A=$$H2U^%L1FRM(ST) W A,!
 ; Q
 S ST=$$SPA^%L1FRM(ST)
  W "<td "
  I ST'[":" D  W "</td>" Q
  .W "colspan=""2"" >"
  .I ST?1"----"."-" W "<hr>" Q
  .I ST["g""ec" W "<br><br>"
  .W $$H2U^%L1FRM($$SPA^%L1FRM(ST))
  ;
  W ">"
  W $$H2U^%L1FRM($$SPA^%L1FRM($P(ST,":",2)))
 W "</td><td>"
  W $$H2U^%L1FRM($$SPA^%L1FRM($P(ST,":",1)))
 W "</td>",!
 Q
 ;
DCMPN(LKCMPN,HD) ;
 N DT,HZ,N,ST,STB
 S DT=P1DZ D
 .S HZ="" F  S HZ=$O(@$$^W4GL("P1H")@(DT,HZ)) Q:HZ=""  I $D(@$$^W4ORD@(HZ,"CB","ASR")) D
 ..I $G(^(HZ))["^" K STB ; -- 22/04/25
 ..S N="" F  S N=$O(@$$^W4ORD@(HZ,"CB","ASR",N)) Q:N=""  D
 ...S A=$G(^(N)),LKHN=$P(A,"*") Q:LKHN'=LKCMPN
 ...D ^W4GTVCH(A,"ASR")
 ...S STB("Q")=$G(STB("Q"))+1
 ...S STB("S")=$G(STB("S"))+ASR
 ;
 I '$$ZBIG^W4PRM D
 .S ST="" D W
 .N ST0
 .I $$HB S (ST0,ST)="   "_$$^%L1DC(P1DZ,1)_" - l "_HD_" zegewl g""ec" D W
 .I '$$HB S (ST0,ST)=$$PCTX("COMPANYZREPORT","S",HD_"<>"_$$^%L1DC(P1DZ,1)) D W
 .S ST=$TR($J("",$L(ST0))," ","-") D W
 .I $$HB S ST=" "_$J($G(STB("S")),7,2)_" k""dq "_$J($G(STB("Q")),5,0)_" miqihxk 'qn" D W
 .I '$$HB S ST=" "_$$PCTX("CARDAMOUNT",12)_" "_$J($G(STB("Q")),5,0)_" "_$$PCTX("TOTAL",6)_" "_$J($G(STB("S")),7,2) D W
 .S ST="" D W
 .I +$G(P1X)'=2,'$G(DISP) D ^W4CUT(PRINT,$G(%MDP("CUT")))
 .Q
 ;
 I $$ZBIG^W4PRM D
 .W "<br>",!
 .W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 .W "<br>"
 .
 .W "<table >",!
 . W "<tr><td colspan=""3"" style=""font-size"_$$^W3FSZ(12)_""" >"
 .  W $$H2U^%L1FRM($$^%L1DC(P1DZ,1)_" - l "_HD_" zegewl g""ec")
 . W "</td></tr>",!
 . D HR
 . W "<tr>"
 .  W "<td>"
 .    W $$H2U^%L1FRM("miqihxk 'qn")
 .  W "</td>"
 .  W "<td>"
 .    W $G(STB("Q"))
 .  W "</td>"
 .  W "<td>"
 .    W $J($G(STB("S")),2,2)
 .  W "</td>"
 . W "</tr>",!
 . D HR
 .W "</table>",!
 Q
 ;
W N SM1 S:'$D(NZ) NZ=0 S SM1=1 D ^W4PCST(ST,$G(DISP))
 Q
 ;
 ;
HR W "<tr><td colspan=""3""><hr></td></tr>",!
 Q
 ;
DCMPKC ;
 N DT,HZ,N,ST,STB
 S DT=P1DZ D
 .S HZ="" F  S HZ=$O(@$$^W4GL("P1H")@(DT,HZ)) Q:HZ=""  I $D(@$$^W4ORD@(HZ,"CB","CH")) D
 ..I $G(^(HZ))["^" K STB ; -- 22/04/25
 ..S N="" F  S N=$O(@$$^W4ORD@(HZ,"CB","CH",N)) Q:N=""  D
 ...S A=$G(^(N)),TZ=$P(A,"*",3) Q:TZ'="KC"
 ...D ^W4GTVCH(A,"CH")
 ...S STB("Q")=$G(STB("Q"))+$S(CHS<0:-1,1:1)
 ...S STB("S")=$G(STB("S"))+CHS
 ;
 I '$$ZBIG^W4PRM D
 .S ST="" D W
 .N ST0
 .I $$HB S (ST0,ST)="   "_$$^%L1DC(P1DZ,1)_" - l "_$G(HD)_" y`w yw g""ec" D W
 .I '$$HB S (ST0,ST)=$$PCTX("KSHCSHREPORT","S",HD_"<>"_$$^%L1DC(P1DZ,1)) D W
 .S ST=$TR($J("",$L(ST0))," ","-") D W
 .I $$HB S ST=" "_$J($G(STB("S")),7,2)_" k""dq "_$J($G(STB("Q")),5,0)_" zeipw 'qn" D W
 .I '$$HB S ST=" "_$$PCTX("SALESAMOUNT",12)_" "_$J($G(STB("Q")),5,0)_" "_$$PCTX("TOTAL",6)_" "_$J($G(STB("S")),7,2) D W
 .S ST="" D W
 .I +$G(P1X)'=2,'$G(DISP) D ^W4CUT(PRINT,$G(%MDP("CUT")))
 .Q
 ;
 I $$ZBIG^W4PRM D
 .W "<br>",!
 .W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 .W "<br>"
 .
 .W "<table >",!
 . W "<tr><td colspan=""3"" style=""font-size"_$$^W3FSZ(12)_""" >"
 .  W $$H2U^%L1FRM($$^%L1DC(P1DZ,1)_" - l "_HD_" y`w yw g""ec")
 . W "</td></tr>",!
 . D HR
 . W "<tr>"
 .  W "<td>"
 .    W $$H2U^%L1FRM("zeipw 'qn")
 .  W "</td>"
 .  W "<td>"
 .    W $G(STB("Q"))
 .  W "</td>"
 .  W "<td>"
 .    W $J($G(STB("S")),2,2)
 .  W "</td>"
 . W "</tr>",!
 . D HR
 .W "</table>",!
 Q
 ;
 ;
CLRVIP ;
 N GLDEV S GLDEV=$$^W4DEV
 N N,IP S N="" F  S N=$O(@GLDEV@(N)) Q:N=""  D
 .S IP=$G(^(N))
 .I $G(^(N,"H"))="VIP" D
 ..K @$$^W4PLUK@(N)
 ..K @GLDEV@(N)
 ..I IP K @$$^W4DEVI@(IP)
 Q
 ;
 ;
ZXBIT(DT) ;
 D CRVRM^W4MAILZB(DT) ; --> VRM
 ;
 N SM1 ;;S SM1=6
 S ST=$C(10,10) D W
 I $$HB S ST=$J("",6)_$ZD(DT,"DD.MM.YY")_" jix`zl milehia g""ec" D W
 I '$$HB S ST=$$PCTX("REPORTZDEL","S")_" "_$ZD(DT,"DD.MM.YY") D W
 ;
 S ST=" mekq : zenk :`vi:         daiq      "
 I '$$HB S ST="   "_$$PCTX("CAUSE","S")_"    : "_$$PCTX("OUT","S")_" : "_$$PCTX("QN","S")_" : "_$$PCTX("SUM","S")_" "
 N L S L=$L(ST)
 D KAV(L)
 S PRKOT=1 D W K PRKOT
 D KAV(L)
 ;
 K SKAM,SSUM
 S (SKAM,SSUM)=0
 S SIBA="" F  S SIBA=$O(@VRM@(SIBA)) Q:SIBA=""  D
 .S SIBA1="" F  S SIBA1=$O(@VRM@(SIBA,SIBA1)) Q:SIBA1=""  D
 ..S EXIT="" F  S EXIT=$O(@VRM@(SIBA,SIBA1,EXIT)) Q:EXIT=""  D
 ...S A=$G(^(EXIT))
 ...S KAM=-$P(A,"*") S SKAM=SKAM+KAM
 ...S SUM=-$P(A,"*",2) S SSUM=SSUM+SUM
 ...I $$HB D
 ....S ST=$J(SUM,5,1)_" :"_$J(KAM,4)_" : "
 ....S ST=ST_$S(EXIT:"ok",1:"`l")_":"
 ....S ST=ST_$$HBR^%L1FRM(SIBA1,20) D W
 ...I '$$HB D
 ....S ST=ST_$$ENG^%L1FRM(SIBA1,20) D W
 ....S ST=ST_$S(EXIT:"Yes",1:"No")_":"
 ....S ST=$J(KAM,4)_" :"_$J(SUM,5,1)_" : "
 ...S SKAM(EXIT)=$G(SKAM(EXIT))+KAM
 ...S SSUM(EXIT)=$G(SSUM(EXIT))+SUM
 ;
 D KAV(L)
  I $$HB S ST=$J(+SSUM,6,1)_" : "_$J(+SKAM,4)_" ::  k""dq" D W
  I '$$HB S ST=$$PCTX("TOTAL",5)_" :: "_$J(+SKAM,4)_" : "_$J(+SSUM,6,1) D W
 D KAV(L)
 I $$HB D
  .S ST=$J(+$G(SSUM(1)),6,1)_" : "_$J(+$G(SKAM(1)),4)_" :: `vi k""dq" D W
  .S ST=$J(+$G(SSUM(0)),6,1)_" : "_$J(+$G(SKAM(0)),4)_" :: `vi `l k""dq" D W
 I '$$HB D
  .S ST=$$PCTX("TOTALEX","S")_" :: "_$J(+$G(SKAM(1)),4)_" : "_$J(+$G(SSUM(1)),6,1) D W
  .S ST=$$PCTX("TOTALNOEX","S")_" :: "_$J(+$G(SKAM(0)),4)_" : "_$J(+$G(SSUM(0)),6,1) D W
 K @VRM
 Q
 ;
KAV(L) ;
 I '$G(L) S L=38
 N ST S ST=$TR($J("",L)," ","-")
 D W
 Q
 ;
ZXHNH(DT) ;
 N (JB,%ARG,DT,DOCH,DISP)
 ;
 S METRH=$$^%L1DC(DT,1)
 S ADTRH=$$^%L1DC(DT,1)
 ;
 D TRH^W4DHNHA ; --> VRM
 ;
 S VRM1=$$^W4MAIN("VRM1")
 ;
 ;;S SM1=7
 S ST=$C(10,10) D W
 I $$HB S ST=$J("",5)_$ZD(DT,"DD.MM.YY")_" jix`zl zegpd g""ec" D W
 I '$$HB S ST=$$PCTX("REPORTZDISCOUNTS","S")_" "_$ZD(DT,"DD.MM.YY") D W
 ;
 G RKZHNH
 ;
 I $$HB S ST0=" oeayg :hixtl zegpd: dpnfd "
 I '$$HB S ST0=$$PCTX("ORDER","S")_":"_$$PCTX("ITEMDISCOUNTS","S")_":"_$$PCTX("BILL","S")
 N L S L=$L(ST0)
 I $$HB S ST="---------- daiq ----------- " D W
 I $$HB S ST="--------- "_$$PCTX("CAUSE","S")_"  ----------- " D W
 S ST=ST0,PRKOT=1 D W K PRKOT
 D KAV(L)
 ;
 S (SHNP,SHNH)=0
 S SIBA="" F  S SIBA=$O(@VRM1@(DT,SIBA)) Q:SIBA=""  D
 .S SIBA1="" F  S SIBA1=$O(@VRM1@(DT,SIBA,SIBA1)) Q:SIBA1=""  D
 ..S ST="" D W
 ..I $$HB S ST=$$HBR^%L1FRM(SIBA1,26)_" -------" D W
 ..I '$$HB S ST="------- "_$$ENG^%L1FRM(SIBA1,26) D W
 ..S HZM="" F  S HZM=$O(@VRM1@(DT,SIBA,SIBA1,HZM)) Q:HZM=""  D
 ...S A=$G(^(HZM))
 ...S HNP=$P(A,"*") S SHNP=SHNP+HNP
 ...S HNH=$P(A,"*",2) S SHNH=SHNH+HNH
 ...I $$HB S ST=$J(HNH,6,1)_" : "_$J(HNP,9,2)_" :"_$J(HZM,6) D W
 ...I $$HB S ST=$J(HZM,6)_" : "_$J(HNP,9,2)_" :"_$J(HNH,6,1) D W
 ;
 D KAV(L)
  I $$HB S ST=$J(SHNH,6,1)_" : "_$J(SHNP,9,2)_" : k""dq" D W
  I '$$HB S ST=$$PCTX("TOTAL","S")_" : "_$J(SHNP,9,2)_" : "_$J(SHNH,6,1) D W
  K @VRM1
 Q
 ;
RKZHNH ;
 I $$HB S ST=" oeaygl :hixtl zegpd:       daiq       "
 I '$$HB S ST="    "_$$PCTX("CAUSE","S")_"      :"_$$PCTX("ITEMDISCOUNTS","S")_":"_$$PCTX("BILL","S")
 ;
 S L=$L(ST)
 D KAV(L)
 S PRKOT=1 D W K PRKOT
 D KAV(L)
 ;
 D RKZVRM1^W4MAILZH
 ;
 S (SHNP,SHNH)=0
 S SIBA="" F  S SIBA=$O(@VRM1@(DT,SIBA)) Q:SIBA=""  D
 .S SIBA1="" F  S SIBA1=$O(@VRM1@(DT,SIBA,SIBA1)) Q:SIBA1=""  D
 ..S A=$G(^(SIBA1))
 ..S ST="" D W
 ..S HNP=$P(A,"*") S SHNP=SHNP+HNP
 ..S HNH=$P(A,"*",2) S SHNH=SHNH+HNH
 ..I $$HB S ST=$J(HNH,7,1)_" : "_$J(HNP,9,1)_" :"_$$HBR^%L1FRM(SIBA1,17) D W
 ..I '$$HB S ST=$$ENG^%L1FRM(SIBA1,17)_": "_$J(HNP,9,1)_" : "_$J(HNH,7,1) D W
 ;
 D KAV(L)
  I $$HB S ST=$J(SHNH,7,1)_" : "_$J(SHNP,9,1)_" : k""dq" D W
  I '$$HB S ST=$$PCTX("TOTAL","S")_" : "_$J(SHNP,9,1)_" : "_$J(SHNH,7,1) D W
  K @VRM1
 Q
 ;
NOREPY(STAM) ;
 Q $G(@$$^W4PRM@("NODOCHY"))
 ;
NESEK(STAM) ; 
 N NESEK S NESEK=$$SPA^%L1FRM($TR($G(@$$^W4PL@("ESEK",1)),"#_",""))
 I $$HB Q $S(NESEK["n""ra":".t.g",1:".n.r")
 Q "BsID"
 ;
PCTX(KEY,L,PRM) ; 
 Q $$^W4PCTX(KEY,$G(L),$G(PRM)) 
 ;
HB(STAM) ; 
 Q $$^%W1HB 
 ;
XMENU(STAM) ; 
 I $$SUPER^W3PRM Q "XMENU1"
 Q "XMENU" 
 ;
PARMLY ; 
 N SGYOM,P1DZ,%ARG
 S P1DZ=$$^W4DZ
 S %ARG("MEDAT")=$ZD(P1DZ,"DD.MM.YY")
 S %ARG("ADDAT")=$ZD(P1DZ,"DD.MM.YY")
 S %ARG("PCCSR")=1
 ;;S SGYOM=""
 ;
 D ^W4REPEZM 
 Q 
 ;
 ; 
KZR() ; 
 Q $$KZR^W4PCTOT 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
