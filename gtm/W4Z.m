W4Z(DAT1,DAT2) ;   [ 26.11.26 12:32 ] [ 25.11.26 14:51 ] [ 23.11.26 14:12 ] 
 N (JB,%ARG,%REM,DAT1,DAT2)
 Q:$G(%ARG("SHOW"))=0
 ;
 D PREP(DAT1,DAT2)
 ;
 D REPORT
 ;
 D KILLS
 Q
 ;
 ;
PREP(DAT1,DAT2) ;
 D ^W4IN
 ;
 S DT1=$$^%L1DC(DAT1,3)
 S DT2=$$^%L1DC(DAT2,3)
 S SH=0,SHD=0,PRKBL=0
 D ^%L1TS
 ;
 S V("F")="onefn",V("G")="d`gnd",V("H")="dtwd",V("T")=$$TIPPS
 S V("GFC")="cw`x htib"
 N AA,JJ S AA="IJKLMNOPQ"
 F JJ=1:1:$L(AA) D
 .N LET S LET=$E(AA,JJ) Q:LET=""
 .S V(LET)=$$U^W4VT(LET)
 S V("V")="`""k k""dq"
 S V("Z")="yelz",V("A")="oeict",V("MAM")="n""rn"
 ;
ZD D KILLS
 ;
 S GLOB=$$^W4GL("Z1")_"(DAT)"
 ; --------------------- ^Z1 --> Z() ( LOCAL ARRAY FOR DAY'S Z )
 ;
 K SZ
 F N=DT1:1:DT2 D
 .I $G(%ARG("REPDAYS")),'$E(%ARG("REPDAYS"),$$^%L1DC(N,8)) Q 
 .S DAT=$$^%L1DC(N,2)
 .K ZZ
 .S N1="" F  S N1=$O(@GLOB@(N1)) Q:N1=""  K Z D  ; -- N1 - NP OF ^Z1
 ..S NZ=N1
 ..S N2="" F  S N2=$O(@GLOB@(N1,N2)) Q:N2=""  D  ; -- N2 - SUG TS
 ...I N2'="MTB",N2'="GFC" S Z(N2)=$G(^(N2,1)),ZZ(N2)=$G(ZZ(N2))+Z(N2)
 ...
 ...I N2="MTB" D
 ....S N3="" F  S N3=$O(@GLOB@(N1,N2,N3)) Q:N3=""  D
 .....S Z("MTB",N3)=$G(^(N3)),ZZ("MTB",N3)=$G(ZZ("MTB",N3))+Z("MTB",N3)
 ...
 ...I N2="GFCA" D
 ....S N3="" F  S N3=$O(@GLOB@(N1,N2,1,N3)) Q:N3=""  D
 .....S Z("GFC",N3)=$G(^(N3))
 .....S ZZ("GFC",N3)=$G(ZZ("GFC",N3))+Z("GFC",N3)
 .....S Z("GFC")=$G(Z("GFC"))+Z("GFC",N3)
 ..
 ..S Z("CMAM")=$G(@GLOB@(N1,"F","CMAM"))+$G(@GLOB@(N1,"G","CMAM"))+$G(@GLOB@(N1,"V","CMAM"))
 ..S ZZ("CMAM")=$G(ZZ("CMAM"))+Z("CMAM")
 ..
 ..N KK S KK=0
 ..S Z("V")=0 F J=1:1:9 D
 ...;;I J=$$GFC^W4VT,$$PAPJ^W4PRM S KK=$G(@("Z(""V"_J_""")")) Q
 ...S Z("V")=Z("V")+$G(@("Z(""V"_J_""")"))
 ..F J=1:1:9 D
 ...;;I J=$$GFC^W4VT,$$PAPJ^W4PRM Q
 ...S ZZ("V")=$G(ZZ("V"))+$G(@("Z(""V"_J_""")"))
 ..S Z("A")=$G(Z("F"))+$G(Z("G"))+$G(Z("V"))+$G(Z("MP"))+$G(Z("GFC"))
 ..
 ..I '$$SHOWTIP S Z("T")=""
 ..I '$$^W4TIPPD(N) D
 ...S Z("A")=Z("A")-$G(Z("T"))
 ..
 ..S ZZ("A")=$G(ZZ("A"))+Z("A"),ZZ("T")=$G(ZZ("T"))+$G(Z("T"))
 ..
 ..S N2="" F  S N2=$O(Z(N2)) Q:N2=""  D
 ...I N2'="MTB",N2'="GFC" D
 ....S Z(N2)=$S($G(Z(N2)):$J(Z(N2),2,2),1:"")
 ..
 ..N LINKZ S LINKZ=N_";"_N1
 ..;
 ..I '$D(W4MAAZAN) D S2 ; --> ^S222,^S333,^S444,SZ()
 ..I $D(W4MAAZAN) D S2^W4MAAZAN
 ;
 S N2="" F  S N2=$O(SZ(N2)) Q:N2=""  S SZ(N2)=$J($G(SZ(N2)),2,2)
 ;;M ^AA("W4Z","Z")=Z
 ;;M ^AA("W4Z","ZZ")=ZZ
 ;;M ^AA("W4Z","SZ")=SZ
 Q
 ;
 ;
REPORT ;
 ; ------------------------- CREATE REPORT ---------------
 ;--------- ----------  HEADER
 W "<div align=""center"" dir="""_$$^%W1DIR_""" >",!
  I $G(%ARG("WIN"))="IFR" D ^W4BCK
  I $G(%ARG("WIN"))'="IFR" D SHOWDAYS
  D BASICREP
  D CAREP("S333")
  I PRKBL D KBLREP D CAREP("S666") D MGREP D CAREP("S888")
  I $G(@$$^W4PL@("MATB")) D MATB
  D GFCREP("S999")
 W "</div>",!
 Q
 ;
 ;
BASICREP ;
 N ST,STP,TIPK,I,N,TX1,TX2
 S TX1="mi Z- fekix"
 ;;D KOT(TX1)
 S TX2=DAT2_" jix`z cr "_DAT1_" jix`zn"
 ;;D KOT(TX2)
 S @$$^W4MAIN("S222")@("HD0",1)=TX1
 S @$$^W4MAIN("S222")@("HD0",2)=TX2
 S ST=""
 I $$NOMAM^W4PRM S ST=":n""rn"
 S ST=ST_": cx`w htib: i`xy` iqihxk  :   wiy  :"
 S TIPK=$$TIPPS
 S ST=ST_" "_TIPK_" :"
 S ST=ST_"  onefn  : zexikn k""dq :  dtwd  :  oeict  : hf 'qn :  jix`z :"
 ;
 S @$$^W4MAIN("S222")=ST
 D ^W4ZEX("S222")
 D DIVEXC^W4SVEX("S222")
 D KOT(TX1),KOT(TX2)
 W "<br><br>",!
 ;
 D OPTBL
 D ST2TH(ST)
 ;
 ;-----------  BODY
 S STP="\\\\BZ\B\BZ\CZ\BCZ\BCZ\BCZ"
 ;
 S N="" F  S N=$O(@$$^W4MAIN("S222")@(N)) Q:N=""  I N S ST=^(N) D
 .D ST2TD(ST,STP,$G(@$$^W4MAIN("S222")@(N,"LINKZ")))
 ;
 ;----------- TOTALS
 S ST=""
 I $$NOMAM^W4PRM S ST=$J($G(SZ("MAM")),2,2)_"\"
 S ST=ST_$G(SZ("GFC"))_"\"_$G(SZ("V"))_"\"
 S ST=ST_$G(SZ("G"))_"\"_$G(SZ("T"))_"\"
 S ST=ST_$G(SZ("F"))_"\"_($G(SZ("H"))+$G(SZ("A")))_"\"_$G(SZ("H"))_"\"_$G(SZ("A"))_"\\"_$$^%W1DICT("TOTAL")
 ;
 D ST2TOT(ST)
 ;
 W "</table>",!
 Q
 ;
 ;
CAREP(GL) ;
 I $D(@$$^W4MAIN(GL))<10 Q
 N TXT,ST,STP,I,N
 W "<br>",!
 I DAT1'=DAT2 W "<p style=""page-break-before:always"">",!
 S TXT=" i`xy` iqihxk hexit "
 ;
 I GL="S666" S TXT="(zelaw)"_TXT
 I GL="S888" S TXT="(dxibn)"_TXT
 ;
 D KOT(TXT)
 N TX1,TX2 S TX1=TXT
 S TX2=DAT2_" jix`z cr "_DAT1_" jix`zn"
 D KOT(TX2)
 ;
 S @$$^W4MAIN(GL)@("HD0",1)=TX1
 S @$$^W4MAIN(GL)@("HD0",2)=TX2
 ;
 W "<br><br>",!
 ;
 S ST=": `""k k""dq :"_$$ST^W4VT_": hf 'qn : jix`z :"
 S @$$^W4MAIN(GL)=ST
 D ^W4ZEX(GL)
 D DIVEXC^W4SVEX(GL)
 D OPTBL
 D ST2TH(ST)
 ;
 S STP="B\\\\\\\\C\BC"
 S N="" F  S N=$O(@$$^W4MAIN(GL)@(N)) Q:N=""  I N S ST=$G(^(N)) D
 .D ST2TD(ST,STP)
 ;
 I GL="S333" D
 .N I S ST=$J($G(SZ("V")),2,2)_"\"
 .F I=9:-1:1 D
 ..I $$USNO(I) Q
 ..S ST=ST_$J($G(SZ("V"_I)),2,2)_"\"
 .S ST=ST_"\"_$$^%W1DICT("TOTAL")
 ;
 I GL="S666" D
 .N I S ST=$J($G(SZ("VD")),2,2)_"\"
 .F I=9:-1:1 D
 ..I $$USNO(I) Q
 ..S ST=ST_$J($G(SZ("V"_I_"D")),2,2)_"\"
 .S ST=ST_"\"_$$^%W1DICT("TOTAL")
 ;
 I GL="S888" D
 .N I S ST=$J($G(SZ("V"))+$G(SZ("VD")),2,2)_"\"
 .F I=9:-1:1 D
 ..I $$USNO(I) Q
 ..S ST=ST_$J($G(SZ("V"_I))+$G(SZ("V"_I_"D")),2,2)_"\"
 .S ST=ST_"\"_$$^%W1DICT("TOTAL")
 ;
 D ST2TOT(ST)
 W "</table>",!
 Q
 ;
 ;
KBLREP ;
 N TXT,ST,STP,I,N,TX1,TX2
 W "<br>",!
 I DAT1'=DAT2 W "<p style=""page-break-before:always"">",!
 S TX1="zelaw g""ec"
 D KOT(TX1)
 S TX2=DAT2_" jix`z cr "_DAT1_" jix`zn"
 D KOT(TX2)
 W "<br><br>",!
 ;
 S @$$^W4MAIN("S555")@("HD0",1)=TX1
 S @$$^W4MAIN("S555")@("HD0",2)=TX2
 ;
 S ST=":  k""dq  : i`xy` iqihxk  : zi`wpa dxard :   wiy   :  onefn  : hf 'qn : jix`z :"
 S @$$^W4MAIN("S555")=ST
 ;
 D ^W4ZEX("S555")
 D DIVEXC^W4SVEX("S555")
 D OPTBL
 ;
 D ST2TH(ST)
 ;-----------  BODY
 S STP="B\\\\\C\BC"
 ;
 S N="" F  S N=$O(@$$^W4MAIN("S555")@(N)) Q:N=""  I N S ST=$G(^(N)) D
 .D ST2TD(ST,STP)
 ;
 ;----------- TOTALS
 S SZ("AD")=$G(SZ("VD"))+$G(SZ("BD"))+$G(SZ("GD"))+$G(SZ("FD"))
 ;
 S ST=$J(SZ("AD"),2,2)_"\"_$J($G(SZ("VD")),2,2)_"\"
 S ST=ST_$J($G(SZ("BD")),2,2)_"\"_$J($G(SZ("GD")),2,2)_"\"_$J($G(SZ("FD")),2,2)_"\"
 S ST=ST_"\"_$$^%W1DICT("TOTAL")
 ;
 D ST2TOT(ST)
 W "</table>",!
 ;
 Q
 ;
 ;
GFCREP(GL) ;
 I $D(@$$^W4MAIN(GL))<10 Q
 N TXT,ST,STP,I,N
 W "<br>",!
 I DAT1'=DAT2 W "<p style=""page-break-before:always"">",!
 S TXT=" cx`w htib iqihxk hexit "
 ;
 D KOT(TXT)
 N TX1,TX2 S TX1=TXT
 S TX2=DAT2_" jix`z cr "_DAT1_" jix`zn"
 D KOT(TX2)
 ;
 S @$$^W4MAIN(GL)@("HD0",1)=TX1
 S @$$^W4MAIN(GL)@("HD0",2)=TX2
 ;
 W "<br><br>",!
 ;
 S ST=": cx`w htib k""dq :"_$$STGFC^W4VT_": hf 'qn : jix`z :"
 S @$$^W4MAIN(GL)=ST
 D ^W4ZEX(GL)
 D DIVEXC^W4SVEX(GL)
 D OPTBL
 D ST2TH(ST)
 ;
 S STP="B\\\\C\BC"
 S N="" F  S N=$O(@$$^W4MAIN(GL)@(N)) Q:N=""  I N S ST=$G(^(N)) D
 .D ST2TD(ST,STP)
 ;
 N I S ST=$J($G(SZ("GFC")),2,2)_"\"
 F  S N=$O(@$$^W4GL("W4SLK")@(N),-1) Q:N=""  I N>50 D
 .S ST=ST_$J($G(SZ("GFC",N)),2,2)_"\"
 S ST=ST_"\"_$$^%W1DICT("TOTAL")
 ;
 D ST2TOT(ST)
 W "</table>",!
 Q
 ; 
 ;
MGREP ;
 N TXT,ST,STP,I,N,TX1,TX2
 W "<br>",!
 I DAT1'=DAT2 W "<p style=""page-break-before:always"">",!
 S TX1="dxibn g""ec"
 D KOT(TX1)
 S TX2=DAT2_" jix`z cr "_DAT1_" jix`zn"
 D KOT(TX2)
 W "<br><br>",!
 ;
 S @$$^W4MAIN("S777")@("HD0",1)=TX1
 S @$$^W4MAIN("S777")@("HD0",2)=TX2
 ;
 S ST=":  k""dq   : i`xy` iqihxk  :   wiy  :"
 S ST=ST_" onefn  : hf 'qn : jix`z :"
 ;
 S @$$^W4MAIN("S777")=ST
 D ^W4ZEX("S777")
 D DIVEXC^W4SVEX("S777")
 D OPTBL
 D ST2TH(ST)
 ;
 ;-----------  BODY
 S STP="\\\\C\BCZ"
 ;
 S N="" F  S N=$O(@$$^W4MAIN("S777")@(N)) Q:N=""  I N S ST=$G(^(N)) D
 .D ST2TD(ST,STP)
 ;
 ;----------- TOTALS
 S SZ("AA")=$G(SZ("V"))+$G(SZ("VD"))+$G(SZ("G"))+$G(SZ("GD"))+$G(SZ("F"))+$G(SZ("FD"))
 ;
 ;;I '$$TIPPD S SZ("F")=$G(SZ("F"))-$G(SZ("T"))
 ;
 S ST=$J(SZ("AA"),2,2)_"\"_$J($G(SZ("V"))+$G(SZ("VD")),2,2)_"\"
 S ST=ST_$J($G(SZ("G"))+$G(SZ("GD")),2,2)_"\"
 S ST=ST_$J($G(SZ("F"))+$G(SZ("FD")),2,2)_"\"
 S ST=ST_"\"_$$^%W1DICT("TOTAL")
 ;
 D ST2TOT(ST)
 W "</table>",!
 ;
 Q
 ;
 ;
MATB ;
 N I,N,TXT,ST,MK,KAV
 ;
 W "<br>",!
 I DAT1'=DAT2 W "<p style=""page-break-before:always"">",!
 S TXT=" zerahn hexit " D KOT(TXT)
 S @$$^W4MAIN("S444")@("HD0",1)=TXT
 W "<br>",!
 ;
 S N="",ST=":   k""dq  :",STP="B\"
 F  S N=$O(Z("MTB",N)) Q:N=""  D
 .S ST=ST_$J($P($G(@$$^W4GL("P1SUGM")@(N)),"\",2),8)_":"
 .S STP=STP_"\"
 S ST=ST_"   g""y   : hf 'qn : jix`z  :"
 S STP=STP_"\B\C\BC"
 ;
 S @$$^W4MAIN("S444")=ST
 D ^W4ZEX("S444")
 D DIVEXC^W4SVEX("S444")
 D OPTBL
 D ST2TH(ST)
 ;
 S N="" F  S N=$O(@$$^W4MAIN("S444")@(N)) Q:N=""  I N S ST=^(N) D
 .D ST2TD(ST,STP)
 ;
 N ST,I S ST=$J($G(SZ("F")),2,2)_" \"
 S N="" F  S N=$O(SZ("MTB",N)) Q:N=""  S ST=ST_$J($P($G(SZ("MTB",N)),"!",2),2,2)_$J("",9)_$J($G(SZ("MTB",N)),2,2)_"\"
 S ST=ST_$J($G(SZ("F"))-$G(SZ("MTB")),2,2)_"\"
 D ST2TOT(ST)
 W "</table>",!
 Q
 ;
 ;
OPTBL W "<table border=""1"" cellspacing=""0"" cellpadding=""3"" width=""80%"" >",!
 Q
 ;
 ;
S2 ;------ Z() --> ^S222
 ; ------- Z() --> SZ()
 ; ------- Z("V...") --> ^S333
 ; ------- Z("MTB",...") --> ^S444, SZ("MTB")
 ;------------------------------------------------------------
 ;------------------------ BASIC REPORT ----------------------
 N N,N2,ST,I,S2
 S SH=SH+1
 I '$$SHOWTIP S Z("T")=""
 S S2=""
 I $$NOMAM^W4PRM S S2=$J($G(Z("MAM")),2,2)_"\"
 S S2=S2_$J($G(Z("GFC")),2,2)_"\"_$S($G(Z("V")):$J($G(Z("V")),2,2),1:"")_"\"
 S S2=S2_$G(Z("G"))_"\"_$G(Z("T"))_"\"
 S S2=S2_$G(Z("F"))_"\"_($G(Z("H"))+$G(Z("A")))_"\"_$G(Z("H"))_"\"_$G(Z("A"))_"\"_NZ_"\"_$$VWDAT(DAT)
 S @$$^W4MAIN("S222")@(SH)=S2
 I $G(LINKZ) S @$$^W4MAIN("S222")@(SH,"LINKZ")=LINKZ
 ;
 D
 . I '$G(Z("VD")),'$G(Z("BD")),'$G(Z("GD")),'$G(Z("FD")) Q
 . S PRKBL=1
 . N K F K="VD","BD","GD","FD" D
 . .S Z(K)=$G(Z(K)) I Z(K) S Z(K)=$J(Z(K),2,2)
 . S SHD=SHD+1
 . S Z("AD")=Z("VD")+Z("BD")+Z("GD")+Z("FD")
 . S S5=Z("AD")_"\"
 . S S5=S5_Z("VD")_"\"_Z("BD")_"\"_Z("GD")_"\"
 . S S5=S5_Z("FD")_"\"_NZ_"\"_$$VWDAT(DAT)
 . S @$$^W4MAIN("S555")@(SHD)=S5
 ;
 S N2="" F  S N2=$O(Z(N2)) Q:N2=""  S SZ(N2)=$G(SZ(N2))+$G(Z(N2))
 ;
 ;----------------- CREDIT CARDS ---------------------
 S ST=$S($G(Z("V")):$J($G(Z("V")),2,2),1:"")_"\"
 F I=9:-1:1 D
 .I $$USNO(I) Q
 .S ST=ST_$S($G(Z("V"_I)):$J($G(Z("V"_I)),2,2),1:"")_"\"
 S ST=ST_NZ_"\"_$$VWDAT(DAT)
 S @$$^W4MAIN("S333")@(SH)=ST
 ;
 S ST=$S($G(Z("VD")):$J($G(Z("VD")),2,2),1:"")_"\"
 F I=9:-1:1 D
 .I $$USNO(I) Q
 .S ST=ST_$S($G(Z("V"_I_"D")):$J($G(Z("V"_I_"D")),2,2),1:"")_"\"
 S ST=ST_NZ_"\"_$$VWDAT(DAT)
 S @$$^W4MAIN("S666")@(SH)=ST
 ;
 S Z("AA")=$G(Z("V"))+$G(Z("VD"))+$G(Z("G"))+$G(Z("GD"))
 S Z("AA")=Z("AA")+$G(Z("F"))+$G(Z("FD"))+$G(Z("GFC"))
 ;;I '$$TIPPD S Z("AA")=Z("AA")-$G(Z("T"))
 ;
 S ST=$J($G(Z("GFC")),2,2)_"\"_$J($G(Z("AA")),2,2)_"\"_$J($G(Z("V"))+$G(Z("VD")),2,2)_"\"
 S ST=ST_$J($G(Z("G"))+$G(Z("GD")),2,2)_"\"
 S ST=ST_$J($G(Z("F"))+$G(Z("FD")),2,2)_"\"_NZ_"\"_$$VWDAT(DAT)
 ;
 S @$$^W4MAIN("S777")@(SH)=ST
 I $G(LINKZ) S @$$^W4MAIN("S777")@(SH,"LINKZ")=LINKZ
 ;
 S ST=$J($G(Z("GFC")),2,2)_"\"_$J($G(Z("V"))+$G(Z("VD")),2,2)_"\"
 ;
 F I=9:-1:1 D
 .I $$USNO(I) Q
 .S ST=ST_$J($G(Z("V"_I))+$G(Z("V"_I_"D")),2,2)_"\"
 S ST=ST_NZ_"\"_$$VWDAT(DAT)
 S @$$^W4MAIN("S888")@(SH)=ST
 ;
 ;---------- MATBEOT -----------
 S N="",ST="",Z("MTB")=""
 F  S N=$O(Z("MTB",N)) Q:N=""  D
 .S Z("MTB")=Z("MTB")+$P($G(Z("MTB",N)),"!",2)
 .N SHAAR S SHAAR=1
 .I Z("MTB",N) S SHAAR=$P(Z("MTB",N),"!",2)/Z("MTB",N)
 .S ST=ST_$J($P(Z("MTB",N),"!",2),8,2)_"="_$J(SHAAR,7,3)_"*"_$J(+Z("MTB",N),7,2)_"\"
 .S $P(SZ("MTB",N),"!")=$G(SZ("MTB",N))+$G(Z("MTB",N))
 .S $P(SZ("MTB",N),"!",2)=$P($G(SZ("MTB",N)),"!",2)+$P($G(Z("MTB",N)),"!",2)
 .S SZ("MTB")=$G(SZ("MTB"))+$P($G(Z("MTB",N)),"!",2)
 ;
 S ST=ST_$J($G(Z("F"))-$G(Z("MTB")),2,2)
 S @$$^W4MAIN("S444")@(SH)=$G(Z("F"))_" \"_ST_"\"_NZ_"\"_$$VWDAT(DAT)
 ;
 ;---------- GIFT CARDS -----------
 ;;M ^AA("W4Z","GFC")=Z("GFC")
 D PREPGFC
 Q
 ;
 ;
ST2TH(ST) ;
 N GL
 W "<tr>" N FLD1
 F J=$L(ST,":")-1:-1:2 D
 .S FLD=$P(ST,":",J)
 .I FLD="" S FLD1="&nbsp;"
 .E  S FLD1=$$H2U^%L1FRM(FLD)
 .W "<th "
 .W ">"_FLD1_"</th>"
 W "</tr>",!
 Q
 ;
ST2TD(ST,STP,LINK) ;
 N J,OK,FLD,GL S OK=0
 F J=$L(ST,"\")-1:-1:1 D
 .S FLD=$$SPA^%L1FRM($P(ST,"\",J))
 .I FLD S OK=1
 ;;Q:'OK
 ;
 W "<tr>"
 F J=$L(ST,"\"):-1:1 D
 .S FLD=$$SPA^%L1FRM($P(ST,"\",J))
 .W "<td "
 .W " style="""
 .I $P(STP,"\",J)["B" W "font-weight:bold;"
 .I $P(STP,"\",J)["C" W "text-align:center;"
 .I $P(STP,"\",J)["Z" W "cursor:pointer;"
 .W """"
 .I $P(STP,"\",J)["Z",$G(LINK) D
 ..W " onClick=""ShowZ('"_LINK_"')"" "
 .
 .N PR S PR="" I J<($L(ST,"\")-1) S PR="N"
 .W ">"_$$SHOW(FLD,PR)_"</td>"
 W "</tr>",!
 Q
 ;
ST2TOT(ST) ;
 N GL
 W "<tr>"
 F J=$L(ST,"\"):-1:1 D
 .S FLD=$$SPA^%L1FRM($P(ST,"\",J))
 .W "<td "
 .W " style=""background-color:yellow;font-weight:bold;border:solid 1px brown"
 .I J=$L(ST,"\") W ";text-align:center"
 .W """ "
 .W ">"_$$SHOW(FLD,"N")_"</td>"
 W "</tr>",!
 Q
 ;
KOT(TXT) ;
 W "<span "
 W " style=""font-size:"_$$^W3FSZ(14)_""""
 W ">"
 I TXT'="",TXT'="&nbsp;" W $$H2U^%L1FRM(TXT)
 W "</span>",!
 Q
 ;
SHOW(FLD,PR) ;
 I $$SPA^%L1FRM(FLD)="" Q "&nbsp;"
 I PR="N",$G(FLD),$$NUM(FLD) S FLD=$J(FLD,2,2)
 I '$$NUM(FLD),FLD'="",FLD'="&nbsp;" Q $$H2U^%L1FRM(FLD)
 I FLD<0 Q "<span style=""color:red;text-align:right"" dir=""LTR"" >"_FLD_"</span>"
 Q FLD
 ;
NUM(FLD) ;
 I FLD?."-"1N.N.".".N Q 1
 Q 0
 ;
SHOWTIP(STAM) ;
 I $$NOTIPALL^W4PRM Q 0
 N DD S DD="" I $G(DAT) S DD=$$^%L1DC(DAT,4)
 I '$G(DAT),$G(DT1) S DD=DT1
 I '$$TIPNO^W4TIPPD(DD) Q 1
 Q 0
 ;
TIPPD(STAM)
 Q $$^W4TIPPD($$^%L1DC($G(DAT),1))
 ;
VWDAT(VL) ;
 I $TR(VL,"./","")'?4N.N Q ""
 S VL=$$^%L1DC(VL,4)
 Q $$^%L1DC(VL,1)_" "_$$H2U^%L1FRM($$^%L1DC(VL,9))_"'"
 ;
 ;
KILLS ;
 K @$$^W4MAIN("TMPS111") ; --- TO SHOW
 K @$$^W4MAIN("S222") ; --- NORMAL LINES
 K @$$^W4MAIN("S333") ; --- CREDIT CARD
 K @$$^W4MAIN("S444") ; --- MATBEOT
 K @$$^W4MAIN("S555") ; --- KABALOT
 K @$$^W4MAIN("S666") ; --- CR.CARDS KABALOT
 K @$$^W4MAIN("S777") ; --- MEGIRA
 K @$$^W4MAIN("S888") ; --- CR.CARDS MEGIRA
 K @$$^W4MAIN("S999") ; --- GIFT CARDS
 Q
 ;
TIPPS(STAM) ;
 N TIPPS
 S TIPPS=$G(@$$^W4PRM@("TIPPS"))
 I $L(TIPPS) Q TIPPS
 Q "mitih"
 ;
SHOWDAYS ;
 N DAYS S DAYS=$G(%ARG("REPDAYS"))
 N J F J=1:1:7 D
 .W $$^%W1DICT("DAY"_J)
 .W "<input type=""checkbox"" name=""days"" id=""day"_J_""" "
 .I $E(DAYS,J)'=0 W "checked=""checked"" "
 .W " disabled=""disabled"" "
 .W "/>"
 Q
 ;
USNO(I) ; 
 I I=5!(I=8) Q 1  
 Q 0 
 ;
INIT ; 
 D ^%W1ARG,^W3CSS,^W4IN
 S DTZ=$S($$GET^%W1PRM("W4LKH"):+$H,1:P1DZ)
 S MEDAT=$G(%ARG("MEDAT")) 
 S ADDAT=$G(%ARG("ADDAT")) 
 I 'MEDAT S MEDAT=$$^%L1DC("01."_$ZD(DTZ,"MM.YY"),3)
 I 'ADDAT S ADDAT=DTZ 
 Q 
 ;
PREPGFC ; 
 N N,ST S N="",ST=""
 F  S N=$O(@$$^W4GL("W4SLK")@(N),-1) Q:N=""  I N>50 D
 .S ST=ST_$J($G(Z("GFC",N)),2,2)_"\"
 .S SZ("GFC",N)=$G(SZ("GFC",N))+$G(Z("GFC",N))
 S @$$^W4MAIN("S999")@(SH)=$J($G(Z("GFC")),2,2)_"\"_ST_NZ_"\"_$$VWDAT(DAT)
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
