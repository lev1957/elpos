W4ZMRK(DAT1,DAT2) ; [ 18.11.26 10:54 ] [ 14.04.26 02:43 ] [ 17.12.25 14:43 ] 
 N (JB,%ARG,%REM,DAT1,DAT2)
 D ^W4IN Q:$G(%ARG("SHOW"))=0
 N $ZT S $ZT="S $ZGBLDIR=$$^W3MAIN ZG "_$ZL_":SVER^%L1X"
 S MSD=$$GETP^%W1PRM("MSD")
 I 'MSD S MSD=1000
 S UCI=$$^W4GFUCI Q:UCI=""
 S $ZGBLDIR=UCI
 ;
 S %ARG("NORKZ")=1
 D ^W4GFILTR
 ;
 D MMRKZ^W4MRKG($G(%ARG("MRKZ")))
 ;
 S DT1=$$^%L1DC(DAT1,3)
 S DT2=$$^%L1DC(DAT2,3)
 D PROT(DAT1,DAT2)
 W "<br>",!
 S SH=0,SHD=0,PRKBL=0
 D ^%L1TS
 ;
 S V("F")="onefn",V("G")="d`gnd",V("H")="dtwd",V("T")=$$TIPPS
 N AA,JJ S AA="IJKLMNOPQ"
 F JJ=1:1:$L(AA) D
 .N LET S LET=$E(AA,JJ) Q:LET=""
 .S V(LET)=$$U^W4VT(LET)
 S V("V")="`""k k""dq"
 S V("Z")="yelz",V("A")="oeict",V("MAM")="n""rn"
 ;
ZD D KILLS
 ;
 S GLOB=$$GLREP_"(DT)"
 ; --------------------- ^Z1 --> Z() ( LOCAL ARRAY FOR DAY'S Z )
 ;
 ;
 F DT=DT1:1:DT2 I $$IFDAY(DT) D  I DT2>DT1,IM>2 D S2D
 .K SD
 .S DAT=$ZD(DT,"YYMMDD")
 .S MRK=1000 F IM=1:1 S MRK=$O(@GLOB@(MRK)) Q:MRK=""  D
 ..I '$D(MMRKZ(MRK)) Q
 ..S N1="" F  S N1=$O(@GLOB@(MRK,N1)) Q:N1=""  K Z D  ; -- N1 - NP OF ^Z1
 ...S N2="" F  S N2=$O(@GLOB@(MRK,N1,N2)) Q:N2=""  D  ; -- N2 - SUG TS
 ....I N2'="MTB" S Z(N2)=$G(^(N2,1))
 ....I N2="MTB" D
 .....S N3="" F  S N3=$O(@GLOB@(MRK,N1,N2,N3)) Q:N3=""  S Z("MTB",N3)=$G(^(N3))
 ...;
 ...S Z("V")=0 F J=1:1:9 D
 ....;;I J=$$GFC^W4VT,$$PAPJ^W4PRM Q
 ....S Z("V")=Z("V")+$G(@("Z(""V"_J_""")"))
 ...
 ...S Z("A")=$G(Z("F"))+$G(Z("G"))+$G(Z("V"))
 ...
 ...I '$$^W4TIPPD(DT) D
 ....S Z("A")=Z("A")-$G(Z("T"))
 ...I $$TIPNO^W4TIPPD(DT) S Z("F")=$G(Z("F"))-$G(Z("T"))
 ...
 ...S N2="" F  S N2=$O(Z(N2)) Q:N2=""  D
 ....I N2'="MTB" S Z(N2)=$S(Z(N2):$J(Z(N2),2,2),1:"")
 ...N LINKZ S LINKZ=DT_";"_N1
 ...D S2 ; --> ^S222,^S333,^S444,SZ()
 ;
 ;
 S N2="" F  S N2=$O(SZ(N2)) Q:N2=""  D
 .S SZ(N2)=$J($G(SZ(N2)),2,2)
 S N2="" F  S N2=$O(SD(N2)) Q:N2=""  D
 .S SD(N2)=$J($G(SD(N2)),2,2)
 ;
 D REPORT
 ;
 D ^W4ZMRKEX("Z2WEB",DAT1,DAT2)
 ;
 D KILLS
 S ZGBLDIR=$$^W3MAIN
 Q
 ;
 ;
S2D ;
 ;------------------------ DATE TOTAL ----------------------
 N N,N2,ST,I,S2
 S SH=SH+1
 I '$$SHOWTIP S SD("T")=""
 S S2=($G(SD("H"))+$G(SD("A")))_"\"_$G(SD("H"))_"\"_$G(SD("A"))_"\"_$S($G(SD("V")):$J($G(SD("V")),2,2),1:"")_"\"
 S S2=S2_$G(SD("G"))_"\"_$G(SD("T"))_"\"
 S S2=S2_$G(SD("F"))
 S S2=S2_"\"_MRK_"\"_$$TRH(DAT)
 ;
 S @$$^W4MAIN("S222")@(SH)="!"_S2
 ;
 D
 . I '$G(SD("VD")),'$G(SD("BD")),'$G(SD("GD")),'$G(SD("FD")) Q
 . S PRKBL=1
 . N K F K="VD","BD","GD","FD" D
 . .S SD(K)=$G(SD(K)) I SD(K) S SD(K)=$J(SD(K),2,2)
 . S SHD=SHD+1
 . S SD("AD")=SD("VD")+SD("BD")+SD("GD")+SD("FD")
 .
 . S S5=SD("AD")_"\"
 . S S5=S5_SD("VD")_"\"_SD("BD")_"\"_SD("GD")_"\"
 . S S5=S5_SD("FD")_"\"_MRK_"\"_$$TRH(DAT)
 . S @$$^W4MAIN("S555")@(SHD)="!"_S5
 ;
 ;----------------- CREDIT CARDS ---------------------
 S ST=$S($G(SD("V")):$J($G(SD("V")),2,2),1:"")_"\"
 F I=9:-1:1 D
 .I $$USNO^W4Z(I) Q
 .S ST=ST_$S($G(SD("V"_I)):$J($G(SD("V"_I)),2,2),1:"")_"\"
 S ST=ST_MRK_"\"_$$TRH(DAT)
 S @$$^W4MAIN("S333")@(SH)="!"_ST
 ;
 S ST=$S($G(SD("VD")):$J($G(SD("VD")),2,2),1:"")_"\"
 F I=9:-1:1 D
 .I $$USNO^W4Z(I) Q
 .S ST=ST_$S($G(SD("V"_I_"D")):$J($G(SD("V"_I_"D")),2,2),1:"")_"\"
 S ST=ST_MRK_"\"_$$TRH(DAT)
 S @$$^W4MAIN("S666")@(SH)="!"_ST
 ;
 S SD("AA")=$G(SD("V"))+$G(SD("VD"))+$G(SD("G"))+$G(SD("GD"))
 S SD("AA")=SD("AA")+$G(SD("F"))+$G(SD("FD"))
 ;
 S ST=$J($G(SD("AA")),2,2)_"\"_$J($G(SD("V"))+$G(SD("VD")),2,2)_"\"
 S ST=ST_$J($G(SD("G"))+$G(SD("GD")),2,2)_"\"
 S ST=ST_$J($G(SD("F"))+$G(SD("FD")),2,2)_"\"_MRK_"\"_$$TRH(DAT)
 ;
 S @$$^W4MAIN("S777")@(SH)="!"_ST
 ;
 S ST=$J($G(SD("V"))+$G(SD("VD")),2,2)_"\"
 F I=9:-1:1 D
 .I $$USNO^W4Z(I) Q
 .S ST=ST_$J($G(SD("V"_I))+$G(SD("V"_I_"D")),2,2)_"\"
 S ST=ST_MRK_"\"_$$TRH(DAT)
 S @$$^W4MAIN("S888")@(SH)="!"_ST
 ;
 ;---------- MATBEOT -----------
 S N="",ST="",SD("MTB")=""
 F  S N=$O(SD("MTB",N)) Q:N=""  D
 .S SD("MTB")=SD("MTB")+$P($G(SD("MTB",N)),"!",2)
 .N SHAAR S SHAAR=1
 .I SD("MTB",N) S SHAAR=$P(SD("MTB",N),"!",2)/SD("MTB",N)
 .S ST=ST_$J($P(SD("MTB",N),"!",2),8,2)_"="_$J(SHAAR,7,3)_"*"_$J(+SD("MTB",N),7,2)_"\"
 .
 .S $P(SD("MTB",N),"!")=$G(SD("MTB",N))+$G(SD("MTB",N))
 .S $P(SD("MTB",N),"!",2)=$P($G(SD("MTB",N)),"!",2)+$P($G(SD("MTB",N)),"!",2)
 .S SD("MTB")=$G(SD("MTB"))+$P($G(SD("MTB",N)),"!",2)
 ;
 S ST=ST_$J($G(SD("F"))-$G(SD("MTB")),2,2)
 S @$$^W4MAIN("S444")@(SH)="!"_$G(SD("F"))_" \"_ST_"\"_MRK_"\"_$$TRH(DAT)
 Q
 ;
 ;
REPORT ;
 ; ------------------------- CREATE REPORT ---------------
 ;--------- ----------  HEADER
 W "<div align=""center"" dir="""_$$^%W1DIR_""" >",!
  D BASICREP
  D CAREP("S333")
  I PRKBL D KBLREP D CAREP("S666") D MGREP D CAREP("S888")
  I $G(@$$^W4PL@("MATB")) D MATB
 W "</div>",!
 Q
 ;
 ;
BASICREP ;
 N ST,STP,TIPK,I,N
 D DIVEXC("Z2WEB")
 D KOT("mi Z- fekix")
 D KOT(DAT2_" jix`z cr "_DAT1_" jix`zn")
 W "<br><br>",!
 ;
 D OPTBL
 ;
 D KOTREP
 D ST2TH(ST)
 ;
 ;-----------  BODY
 S STP="B\B\B\\\\\B\BC"
 ;
 S N="" F  S N=$O(@$$^W4MAIN("S222")@(N)) Q:N=""  S ST=^(N) D
 .D ST2TD(ST,STP,$G(@$$^W4MAIN("S222")@(N,"LINKZ")))
 ;
 ;----------- TOTALS
 D STTOT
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
 I GL="S666" S TXT="(zelaw)"_TXT
 I GL="S888" S TXT="(dxibn)"_TXT
 ;
 D KOT(TXT)
 D KOT(DAT2_" jix`z cr "_DAT1_" jix`zn")
 W "<br><br>",!
 ;
 D OPTBL
 D KOTCA
 D ST2TH(ST)
 ;
 S STP="B\\\\\\\B\BC"
 S N="" F  S N=$O(@$$^W4MAIN(GL)@(N)) Q:N=""  S ST=$G(^(N)) D
 .D ST2TD(ST,STP)
 ;
 D STTOTCA(GL)
 D ST2TOT(ST)
 ;
 W "</table>",!
 Q
 ;
 ;
KBLREP ;
 N TXT,ST,STP,I,N
 W "<br>",!
 I DAT1'=DAT2 W "<p style=""page-break-before:always"">",!
 D KOT("zelaw g""ec")
 D KOT(DAT2_" jix`z cr "_DAT1_" jix`zn")
 W "<br><br>",!
 ;
 D OPTBL
 ;
 D KOTKBL
 D ST2TH(ST)
 ;
 ;-----------  BODY
 S STP="B\\\\\BC"
 ;
 S N="" F  S N=$O(@$$^W4MAIN("S555")@(N)) Q:N=""  S ST=$G(^(N)) D
 .D ST2TD(ST,STP)
 ;
 ;----------- TOTALS
 D STTOTKBL
 ;
 D ST2TOT(ST)
 W "</table>",!
 ;
 Q
 ;
 ;
MGREP ;
 N TXT,ST,STP,I,N
 W "<br>",!
 I DAT1'=DAT2 W "<p style=""page-break-before:always"">",!
 D KOT("dxibn g""ec")
 D KOT(DAT2_" jix`z cr "_DAT1_" jix`zn")
 W "<br><br>",!
 ;
 D OPTBL
 ;
 D KOTMG
 D ST2TH(ST)
 ;
 ;-----------  BODY
 S STP="\\\\BC"
 ;
 S N="" F  S N=$O(@$$^W4MAIN("S777")@(N)) Q:N=""  S ST=$G(^(N)) D
 .D ST2TD(ST,STP)
 ;
 ;----------- TOTALS
 ;
 D STTOTMG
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
 W "<br>",!
 ;
 D OPTBL
 S N="",ST=":   k""dq  :",STP="B\"
 F  S N=$O(Z("MTB",N)) Q:N=""  D
 .S ST=ST_$J($P($G(@$$^W4GL("P1SUGM")@(N)),"\",2),8)_":"
 .S STP=STP_"\"
 S ST=ST_"   g""y   : fkxn :  jix`z  :"
 S STP=STP_"\B\BC"
 D ST2TH(ST)
 ;
 S N="" F  S N=$O(@$$^W4MAIN("S444")@(N)) Q:N=""  S ST=^(N) D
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
 S S2=($G(Z("H"))+$G(Z("A")))_"\"_$G(Z("H"))_"\"_$G(Z("A"))_"\"
 S S2=S2_$S($G(Z("V")):$J($G(Z("V")),2,2),1:"")_"\"
 S S2=S2_$G(Z("G"))_"\"_$G(Z("T"))_"\"
 S S2=S2_$G(Z("F"))
 S S2=S2_"\"_$$MRK(MRK)_"\"_$$TRH(DAT)
 ;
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
 . S S5=S5_Z("FD")_"\"_$$MRK(MRK)_"\"_$$TRH(DAT)
 . S @$$^W4MAIN("S555")@(SHD)=S5
 ;
 S N2="" F  S N2=$O(Z(N2)) Q:N2=""  D
 .S SZ(N2)=$G(SZ(N2))+$G(Z(N2))
 .S SD(N2)=$G(SD(N2))+$G(Z(N2))
 ;
 ;----------------- CREDIT CARDS ---------------------
 S ST=$S($G(Z("V")):$J($G(Z("V")),2,2),1:"")_"\"
 F I=9:-1:1 D
 .I $$USNO^W4Z(I) Q
 .S ST=ST_$S($G(Z("V"_I)):$J($G(Z("V"_I)),2,2),1:"")_"\"
 S ST=ST_$$MRK(MRK)_"\"_$$TRH(DAT)
 S @$$^W4MAIN("S333")@(SH)=ST
 ;
 S ST=$S($G(Z("VD")):$J($G(Z("VD")),2,2),1:"")_"\"
 F I=9:-1:1 D
 .I $$USNO^W4Z(I) Q
 .S ST=ST_$S($G(Z("V"_I_"D")):$J($G(Z("V"_I_"D")),2,2),1:"")_"\"
 S ST=ST_$$MRK(MRK)_"\"_$$TRH(DAT)
 S @$$^W4MAIN("S666")@(SH)=ST
 ;
 S Z("AA")=$G(Z("V"))+$G(Z("VD"))+$G(Z("G"))+$G(Z("GD"))
 S Z("AA")=Z("AA")+$G(Z("F"))+$G(Z("FD"))
 ;;I '$$TIPPD S Z("AA")=Z("AA")-$G(Z("T"))
 ;
 S ST=$J($G(Z("AA")),2,2)_"\"_$J($G(Z("V"))+$G(Z("VD")),2,2)_"\"
 S ST=ST_$J($G(Z("G"))+$G(Z("GD")),2,2)_"\"
 S ST=ST_$J($G(Z("F"))+$G(Z("FD")),2,2)_"\"_$$MRK(MRK)_"\"_$$TRH(DAT)
 ;
 S @$$^W4MAIN("S777")@(SH)=ST
 I $G(LINKZ) S @$$^W4MAIN("S777")@(SH,"LINKZ")=LINKZ
 ;
 S ST=$J($G(Z("V"))+$G(Z("VD")),2,2)_"\"
 F I=9:-1:1 D
 .I $$USNO^W4Z(I) Q
 .S ST=ST_$J($G(Z("V"_I))+$G(Z("V"_I_"D")),2,2)_"\"
 S ST=ST_$$MRK(MRK)_"\"_$$TRH(DAT)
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
 .
 .S $P(SD("MTB",N),"!")=$G(SD("MTB",N))+$G(Z("MTB",N))
 .S $P(SD("MTB",N),"!",2)=$P($G(SD("MTB",N)),"!",2)+$P($G(Z("MTB",N)),"!",2)
 .S SD("MTB")=$G(SD("MTB"))+$P($G(Z("MTB",N)),"!",2)
 ;
 S ST=ST_$J($G(Z("F"))-$G(Z("MTB")),2,2)
 S @$$^W4MAIN("S444")@(SH)=$G(Z("F"))_" \"_ST_"\"_$$MRK(MRK)_"\"_$$TRH(DAT)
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
 N PRIT S PRIT=0 I $E(ST)="!" S PRIT=1,ST=$E(ST,2,255)
 ;
 F J=$L(ST,"\")-1:-1:1 D
 .S FLD=$$SPA^%L1FRM($P(ST,"\",J))
 .I FLD S OK=1
 Q:'OK
 I 'PRIT,$G(%ARG("SIK")) Q
 ;
 W "<tr"
 I PRIT W " style=""background-color:#E5FFEE"" "
 W ">"
 F J=$L(ST,"\"):-1:1 D
 .S FLD=$$SPA^%L1FRM($P(ST,"\",J))
 .W "<td "
 .W " style="""
 .I $P(STP,"\",J)["B" W "font-weight:bold;"
 .I $P(STP,"\",J)["C" W "text-align:center;"
 .I $P(STP,"\",J)["Z" W "cursor:pointer;"
 .W """"
 .;;I $P(STP,"\",J)["Z",$G(LINK) D
 ..W " onClick=""ShowZ('"_LINK_"')"" "
 .W ">"_$$SHOW(FLD,$S(J<($L(ST,"\")-1):"N",1:""))_"</td>"
 W "</tr>",!
 Q
 ;
STTOT ;
 S ST=($G(SZ("H"))+$G(SZ("A")))_"\"_$G(SZ("H"))_"\"_$G(SZ("A"))_"\"
 S ST=ST_$G(SZ("V"))_"\"
 S ST=ST_$G(SZ("G"))_"\"_$G(SZ("T"))_"\"
 S ST=ST_$G(SZ("F"))_"\\"_$$^%W1DICT("TOTAL")
 Q
 ;
ST2TOT(ST,BGCOLOR) ;
 N GL
 W "<tr>"
 F J=$L(ST,"\"):-1:1 D
 .S FLD=$$SPA^%L1FRM($P(ST,"\",J))
 .W "<td "
 .W " style=""background-color:"_$S($L($G(BGCOLOR)):BGCOLOR,1:"yellow")_";font-weight:bold;border:solid 1px brown"
 .I J=$L(ST,"\") W ";text-align:center"
 .W """ "
 .W ">"_$$SHOW(FLD,$S(J<($L(ST,"\")-1):"N",1:""))_"</td>"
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
 N DD S DD="" I $G(DAT) S DD=$$^%L1DC(DAT,4)
 I '$G(DAT),$G(DT1) S DD=DT1
 I '$$TIPNO^W4TIPPD(DD) Q 1
 Q 0
 ;
TIPPD(STAM)
 Q $$^W4TIPPD($$^%L1DC($G(DAT),1))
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
 K @$$^W4MAIN("VRM")
 K @$$^W4MAIN("VRMEX")
 K @$$^W4MAIN("VRMPROT")
 Q
 ;
TIPPS(STAM) ;
 N TIPPS
 S TIPPS=$G(@$$^W4PRM@("TIPPS"))
 I $L(TIPPS) Q TIPPS
 Q "mitih"
 ;
PROT(MEDAT,ADDAT) ;
 S GLREP=$$GLREP
 D PROT^W4MRKG(MEDAT,ADDAT)
 Q
 ;
GLREP(STAM) ;
 Q "^Z2WEB"
 ;
DIVEXC(COD) ;
 D DIVEXC^W4MRKG(COD)
 Q
 ;
KOTREP ;
 S ST=": zexikn k""dq :  dtwd  :  oeict  :"
 S ST=ST_" i`xy` iqihxk  :   wiy  :"
 S TIPK=$$TIPPS
 S ST=ST_" "_TIPK_" :"
 S ST=ST_"  onefn  : fkxn : jix`z :"
 Q
 ;
KOTCA ;
 S ST=": `""k k""dq :"_$$ST^W4VT_": fkxn :  jix`z :"
 Q
 ;
KOTKBL ;
 S ST=":  k""dq  : i`xy` iqihxk  : zi`wpa dxard :   wiy   :  onefn  : fkxn :  jix`z :"
 Q
 ;
KOTMG ;
 S ST=":  k""dq   : i`xy` iqihxk  :   wiy  :"
 S ST=ST_" onefn  : fkxn :  jix`z :"
 Q
 ;
STTOTCA(GL)
 I GL="S333" D
 .N I S ST=$J($G(SZ("V")),2,2)_"\"
 .F I=9:-1:1 D
 ..I $$USNO^W4Z(I) Q
 ..S ST=ST_$J($G(SZ("V"_I)),2,2)_"\"
 .S ST=ST_"\"_$$^%W1DICT("TOTAL")
 ;
 I GL="S666" D
 .N I S ST=$J($G(SZ("VD")),2,2)_"\"
 .F I=9:-1:1 D
 ..I $$USNO^W4Z(I) Q
 ..S ST=ST_$J($G(SZ("V"_I_"D")),2,2)_"\"
 .S ST=ST_"\"_$$^%W1DICT("TOTAL")
 ;
 I GL="S888" D
 .N I S ST=$J($G(SZ("V"))+$G(SZ("VD")),2,2)_"\"
 .F I=9:-1:1 D
 ..I $$USNO^W4Z(I) Q
 ..S ST=ST_$J($G(SZ("V"_I))+$G(SZ("V"_I_"D")),2,2)_"\"
 .S ST=ST_"\"_$$^%W1DICT("TOTAL")
 Q
 ;
STTOTKBL ;
 S SZ("AD")=$G(SZ("VD"))+$G(SZ("BD"))+$G(SZ("GD"))+$G(SZ("FD"))
 ;
 S ST=$J(SZ("AD"),2,2)_"\"_$J($G(SZ("VD")),2,2)_"\"
 S ST=ST_$J($G(SZ("BD")),2,2)_"\"_$J($G(SZ("GD")),2,2)_"\"_$J($G(SZ("FD")),2,2)_"\\"
 S ST=ST_$$^%W1DICT("TOTAL")
 Q
 ;
STTOTMG ;
 S SZ("AA")=$G(SZ("V"))+$G(SZ("VD"))+$G(SZ("G"))+$G(SZ("GD"))+$G(SZ("F"))+$G(SZ("FD"))
 S ST=$J(SZ("AA"),2,2)_"\"_$J($G(SZ("V"))+$G(SZ("VD")),2,2)_"\"
 S ST=ST_$J($G(SZ("G"))+$G(SZ("GD")),2,2)_"\"
 S ST=ST_$J($G(SZ("F"))+$G(SZ("FD")),2,2)_"\\"
 S ST=ST_$$^%W1DICT("TOTAL")
 Q
 ;
MRK(MRK) ;
 I '$G(MRK) Q ""
 Q $G(^MRKZ(MRK))_" "_MRK
 ;
TRH(DAT) ;
 N TRH S TRH=$$^%L1DC(DAT,1)
 Q $TR(TRH,".","/")_" "_$$H2U^%L1FRM($$^%L1DC(TRH,9))
 ;
IFDAY(DT) ;
 Q $$IFDAY^W4MRKG(DT)
 
 
 
 
 
 
 

