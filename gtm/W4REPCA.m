W4REPCA ; [ 27.11.26 12:07 ] [ 25.11.26 14:57 ] [ 18.11.26 10:53 ] 
 ;-- DOCH CA LEFI MUTAGIM
 D INIT
 ;
 W $$^W4PRESEK
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
  w "<span style=""font-size:"_$$^W3FSZ(12)_";font-weight:bold"">"
   W $$^%W1DICT("REPCADT",DAT1_"<>"_DAT2)
  W "</span>",!
  w "<br><br>",!
  ;
  S SM=2
  D S1($$HBD(" "_DAT2_" cr "_DAT1_" -n i`xy` iqihxk g""ec"))
  D S1("")
  W "<table width="""_$$WD_""" border=""1"" cellspacing=""0"">"
   W "<tr>"
    W "<th>"
     W $$^%W1DICT("DATE")
    W "</th>"
    W "<th>"
     W $$^%W1DICT("SOLEK")
    W "</th>"
    W "<th>"
     W $$^%W1DICT("MUTAG")
    W "</th>"
    W "<th>"
     W $$^%W1DICT("HOVA")
    W "</th>"
    W "<th>"
     W $$^%W1DICT("ZHUT")
    W "</th>"
    W "<th>"
     W $$^%W1DICT("TOTAL")
    W "</th>"
   w "</tr>",! 
   ;
   K SUM,SSUM,MSUM,MNP
   ;
   S DT="" F II=1:1 S DT=$O(@VRM@(DT)) Q:DT=""  D
   .S SOLEK="" F  S SOLEK=$O(@VRM@(DT,SOLEK)) Q:SOLEK=""  Q:SOLEK>49  D
   ..;;I $$PAPJ^W4PRM,SOLEK=$$GFC^W4VT Q
   ..I II>1 D TRSP
   ..W "<tr style font-weight:bold"">" 
   ..W " <td>"_$ZD(DT,"DD.MM.YY")_"</td>"
   ..S VS=$G(V(SOLEK))
   ..W " <td>"_$$HB(VS)_"</td>"
   ..W " <td colspan=""4"">&nbsp;</td></tr>"
   ..D S1($$HBD($$HBR^%L1FRM(VS,10)_" : wleq "_$ZD(DT,"DD.MM.YY")_" jix`z"))
   ..D S1($TR($J("",38)," ","-"))
   ..D S1("   zekf  :  daeg  :    witpn  ")
   ..S MUTAG="" F  S MUTAG=$O(@VRM@(DT,SOLEK,MUTAG)) Q:MUTAG=""  Q:MUTAG>49  D
   ...S VM=$G(V1(MUTAG)) 
   ...W "<tr>"
   ...W " <td colspan=""2"" >&nbsp;</td>"
   ...W " <td>"_$$HB(VM)_"</td>"
   ...S SUMH=$G(@VRM@(DT,SOLEK,MUTAG,"H"))
   ...S SUMZ=$G(@VRM@(DT,SOLEK,MUTAG,"Z"))
   ...W " <td>"_$J(SUMH,2,2)_"</td>"
   ...W " <td>"_$J(SUMZ,2,2)_"</td>"
   ...W " <td>"_$J(SUMH-SUMZ,2,2)_"</td>"
   ...W "</tr>",!
   ...D S1($J(SUMZ,8,2)_" "_$J(SUMH,8,2)_" "_$$HBD(VM,10))
   ...S $P(SUM(DT,SOLEK),"\")=$P($G(SUM(DT,SOLEK)),"\")+SUMH
   ...S $P(SUM(DT,SOLEK),"\",2)=$P($G(SUM(DT,SOLEK)),"\",2)+SUMZ
   ...S $P(SUM(DT),"\")=$P($G(SUM(DT)),"\")+SUMH
   ...S $P(SUM(DT),"\",2)=$P($G(SUM(DT)),"\",2)+SUMZ
   ...S $P(SUM,"\")=$P($G(SUM),"\")+SUMH
   ...S $P(SUM,"\",2)=$P($G(SUM),"\",2)+SUMZ
   ...S $P(SSUM(SOLEK),"\")=$P($G(SSUM(SOLEK)),"\")+SUMH
   ...S $P(SSUM(SOLEK),"\",2)=$P($G(SSUM(SOLEK)),"\",2)+SUMZ
   ...S $P(MSUM(MUTAG),"\")=$P($G(MSUM(MUTAG)),"\")+SUMH
   ...S $P(MSUM(MUTAG),"\",2)=$P($G(MSUM(MUTAG)),"\",2)+SUMZ
   ..
   ..W "<tr style=""background-color:lightgrey;font-weight:bold"" >"
   ..W " <td>"_$$^%W1DICT("TOTALSOLEK")_"</td>"
   ..W " <td>"_$$HB(VS)_"</td>"
   ..W " <td>&nbsp;</td>"
   ..S SUMH=$P($G(SUM(DT,SOLEK)),"\",1) 
   ..S SUMZ=$P($G(SUM(DT,SOLEK)),"\",2) 
   ..W " <td>"_$J(SUMH,2,2)_"</td>"
   ..W " <td>"_$J(SUMZ,2,2)_"</td>"
   ..W " <td>"_$J(SUMH-SUMZ,2,2)_"</td>"
   ..W "</tr>",!
   ..I $O(@VRM@(DT,SOLEK)) D TRSP
   ..D S1($TR($J("",38)," ","-"))
   ..D S1($J(SUMZ,8,2)_" "_$J(SUMH,8,2)_" "_$$HBD(VS,10)_" "_$$HBD("wleq k""dq"))
   .W "<tr style=""background-color:orange;font-weight:bold"">"
   .W " <td>"_$$^%W1DICT("TOTALDATE")_"</td>"
   .W " <td>"_$ZD(DT,"DD.MM.YY")_"</td>"
   .W " <td>&nbsp;</td>"
   .S SUMH=$P($G(SUM(DT)),"\",1)
   .S SUMZ=$P($G(SUM(DT)),"\",2)
   .W " <td>"_$J(SUMH,2,2)_"</td>"
   .W " <td>"_$J(SUMZ,2,2)_"</td>"
   .W " <td>"_$J(SUMH-SUMZ,2,2)_"</td>"
   .W "</tr>",!
   .W "<tr>" 
   .D S1($J(SUMZ,8,2)_" "_$J(SUMH,8,2)_" "_$ZD(DT,"DD.MM.YY")_" "_$$HBD("jix`z k""dq"))
   .D S1("")
   ;
   S N="" F  S N=$O(V1(N)) Q:N=""  Q:N>49  D
   .W "<tr style=""font-weight:bold;background-color:lightblue;color:black;font-size:"_$$^W3FSZ(12)_""">"
   .W " <td>"_$$^%W1DICT("TOTALMUTAG")_"</td>"
   .S VS=$G(V1(N))
   .W " <td>"_$$HB(VS)_"</td>"
   .W " <td>&nbsp;</td>"
   .S SUMH=$P($G(MSUM(N)),"\",1)
   .S SUMZ=$P($G(MSUM(N)),"\",2)
   .W " <td>"_$J(SUMH,2,2)_"</td>"
   .W " <td>"_$J(SUMZ,2,2)_"</td>"
   .W " <td>"_$J(SUMH-SUMZ,2,2)_"</td>"
   .W "</tr>",!
   .D S1($J(SUMZ,8,2)_" "_$J(SUMH,8,2)_" "_$$HBD(VS,10)_" "_$$HBD("witpn k""dq"))
   ;
   D S1("")
   S N="" F  S N=$O(V(N)) Q:N=""  Q:N>49  D
   .;;I N=$$GFC^W4VT,$$PAPJ^W4PRM Q
   .;;I N=8,$$PAPJ^W4PRM Q
   .W "<tr style=""font-weight:bold;background-color:lightyellow;color:green;font-size:"_$$^W3FSZ(12)_""">"
   .W " <td>"_$$^%W1DICT("TOTALSOLEK")_"</td>"
   .S VS=$G(V(N))
   .W " <td>"_$$HB(VS)_"</td>"
   .W " <td>&nbsp;</td>"
   .S SUMH=$P($G(SSUM(N)),"\",1)
   .S SUMZ=$P($G(SSUM(N)),"\",2)
   .W " <td>"_$J(SUMH,2,2)_"</td>"
   .W " <td>"_$J(SUMZ,2,2)_"</td>"
   .W " <td>"_$J(SUMH-SUMZ,2,2)_"</td>"
   .W "</tr>",!
   .D S1($J(SUMZ,8,2)_" "_$J(SUMH,8,2)_" "_$$HBD(VS,10)_" "_$$HBD("wleq k""dq"))
   ;
   D S1("")
   W "<tr style=""font-weight:bold;background-color:yellow;font-size:"_$$^W3FSZ(14)_""">"
   W " <td>"_$$^%W1DICT("TOTAL")_"</td>"
   W " <td colspan=""2"">&nbsp;</td>"
   S SUMH=$P($G(SUM),"\",1)
   S SUMZ=$P($G(SUM),"\",2)
   W " <td>"_$J(SUMH,2,2)_"</td>"
   W " <td>"_$J(SUMZ,2,2)_"</td>"
   W " <td>"_$J(SUMH-SUMZ,2,2)_"</td>"
   W "</tr>",!
  W "</table>",!
  D S1($J(SUMZ,8,2)_" "_$J(SUMH,8,2)_" "_$$HBD("k""dq"))
 W "</div>",!
 ;
 Q
 ;
 ;
PREP(DAT1,DAT2,JB) ;
 N (JB,%ARG,%REM,DAT1,DAT2)
 ;
 D INIT
 K @VRM
 ;
 ;;S ^AA("W4REPCA-PREP","DAT1")=DAT1
 ;;S ^AA("W4REPCA-PREP","DAT2")=DAT2
 S DT1=$$^%L1DC(DAT1,3),DT2=$$^%L1DC(DAT2,3)
 D FRMHZ(DT1,DT2)
 D FRMCB(DT1,DT2)
 ;;S ^AA("W4REPCA-PREP","REPCA")=1
 D PUT^%W1PRM("REPCA",1)
 Q
 ;
 ;
CHKPRM(STAM) ;
 D PUT^%W3DEB("W4REPCA-CHKPRM","DAT1=DAT1 & DAT2=DAT2")
 I '$$DATVLD(DAT1) Q "0;DATENOTVALID;;DAT1ID"_$$DATVLD(DAT1)
 I '$$DATVLD(DAT2) Q "0;DATENOTVALID;;DAT2ID"_$$DATVLD(DAT2)
 I $$^%L1DC(DAT2,3)<$$^%L1DC(DAT1,3) Q "0;RANGENOTVALID;;DAT1IDdd"
 Q 1
 ;
DATVLD(DAT) ;
 Q $$DATVLD^W4REPSCR(DAT)
 ;
 ;
FRMHZ(DT1,DT2) ;
 N (JB,%ARG,%REM,DT1,DT2)
 D VRM
 N HZ,DAT,N1,TRH,SHAA,ISKA,CA,SUM,SUG,I
 S I=0
 S HZ="" F DT=DT1:1:DT2 I $D(@$$^W4GL("P1H")@(DT)) D
 .S HZ="" F  S HZ=$O(@$$^W4GL("P1H")@(DT,HZ)) Q:HZ=""  D
 ..I $D(@$$^W4ORD@(HZ,"CB","V")) D
 ...S N1="" F  S N1=$O(@$$^W4ORD@(HZ,"CB","V",N1)) Q:N1=""  D
 ....S A=$G(^(N1)) I $$GIFT^W4VT(A) Q
 ....S SUM=$P(A,"*",7)
 ....S OU=$G(@$$^W4ORD@(HZ,"CB","V",N1,"STROU"))
 ....S SUG=$$SUGC(A)
 ....S MUTAG=$$MUTAG(OU) S:MUTAG="" MUTAG=0
 ....S SUGI="H"
 ....I SUM<0 S SUGI="Z",SUM=-SUM
 ....S DTC=+$P(A,"*",29) I 'DTC S DTC=DT
 ....I SUG=""!(MUTAG="")!(SUGI="") Q
 ....;;S @VRM@(DTC,SUG,MUTAG,SUGI)=$G(@VRM@(DTC,SUG,MUTAG,SUGI))+SUM
 ....S @VRM@(DT,SUG,MUTAG,SUGI)=$G(@VRM@(DT,SUG,MUTAG,SUGI))+SUM
 Q
 ;
 ;
FRMCB(DT1,DT2)
 N (JB,%ARG,%REM,DT1,DT2)
 D VRM
 N CB,GLCB,CUST,DAT,DT,ISKA,CA,SUM,SUG,SUG1,STRING,I
 S GLCB=$$^W4GL("KLIN")_"(""CB"")"
 N CUST S I=0
 ;
 S CB="" F  S CB=$O(@GLCB@(CB)) Q:CB=""  D
 .S CUST=$G(^(CB)) Q:CUST=""
 .S STRING=CUST Q:'STRING
 .N GLCBV S GLCBV=$$GLCBV^W4LCBCR(CB)
 .I '$D(@GLCBV) Q
 .
 .S DAT=$$DAT^W4LCBCR(CB)
 .S DT=$$^%L1DC(DAT,4)
 .I DT<DT1!(DT>DT2) Q
 .
 .I $D(@GLCBV)=1 D 
 ..S SUM=$$CA^W4LCBCR(CB)
 ..N A S A=$G(@$$GLCBV^W4LCBCR(CB))
 ..S OU=$G(@$$^W4GL("KLF")@(STRING,"CBV",CB,"SOUT"))
 ..S SUG=$$SUGC(A)
 ..S MUTAG=$$MUTAG(OU) I MUTAG="" S MUTAG=0
 ..S SUGI="H"
 ..I SUM<0 S SUGI="Z",SUM=-SUM
 ..I SUG=""!(MUTAG="")!(SUGI="") Q
 ..S @$$^W4MAIN("VRM")@(DT,SUG,MUTAG,SUGI)=$G(@$$^W4MAIN("VRM")@(DT,SUG,MUTAG,SUGI))+SUM
 .
 .I $D(@GLCBV)>9 D 
 ..N K F K=1:1 Q:'$D(@GLCBV@(K))  D
 ...S SUM=$$CA^W4LCBCR(CB,K)
 ...N A S A=$G(@GLCBV@(K))
 ...S OU=$G(@$$^W4GL("KLF")@(STRING,"CBV",CB,K,"SOUT"))
 ...S SUG=$$SUGC(A)
 ...S MUTAG=$$MUTAG(OU) I MUTAG="" S MUTAG=0
 ...S SUGI="H"
 ...I SUM<0 S SUGI="Z",SUM=-SUM
 ...I SUG=""!(MUTAG="")!(SUGI="") Q
 ...S @$$^W4MAIN("VRM")@(DT,SUG,MUTAG,SUGI)=$G(@$$^W4MAIN("VRM")@(DT,SUG,MUTAG,SUGI))+SUM
 Q
 ;
 ;
SUGC(A) ;
 Q $$VT^W4VT(A)
 ;
MUTAG(OU) ;
 Q $E(OU,24)
 ;
VRM ;
 S VRM=$$^W4MAIN("VRM")
 Q
 ;
INIT ;
 S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ERWB^%L1X"
 Q:'$G(JB)
 D ^W4IN,^%W1ARG
 ;
 K V M V=@$$^W4GL("W4SLK") 
 ;
 S V1(0)="dwitpn dxag ly ihxt qihxk"
 S V1(1)="cxkxhqn"
 S V1(2)="dfie"
 S V1(3)="qxpiic"
 S V1(4)="AM.EXP"
 S V1(5)="hxk`xyi"
 S V1(7)="ixeewqic"
 S V1(8)="exhq`n"
 S V1(9)="ihipit"
 ;
 S S1=$$^W4MAIN("TMPS111") K @S1
 D VRM
 Q
 ;
IN ; 
 D ^W3CSS D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))
 I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")
 D KILL^%W1PRM("REPCA")
 D PUT^%W1PRM("REM",$G(%REM,"UNKNOWN"))
 D PUT^%W1PRM("CSRPRINT","W4LEVCSR")
 Q
 ;
HB(TX) ;
 Q $$H2U^%L1FRM(TX)
 ;
HBD(TX,LN) ;
 I '$D(TS0)!'$D(TSS) D ^%L1TS
 I '$G(LN) S LN=$L(TX) 
 S TX=$$HBR^%L1FRM(TX,LN) 
 Q $TR(TX,TS0,TSS)
 ;
TRSP ;
 W "<tr><td colspan=""6"">&nbsp;</td></tr>"
 Q
 ;
S1(TX) ;
 N SH S SH=$O(@S1@(99999),-1)+1
 S @S1@(SH)=$J("",SM)_TX
 Q
 ;
WD() ; 
 I $$^W4TABLET=2 Q "98%" 
 Q "65%" 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
