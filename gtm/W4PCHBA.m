W4PCHBA(NOM,MAKOR) ; [ 23.01.20 14:48 ] [ 03.11.13 17:37 ] [ 06.10.13 15:50 ] 
 N (JB,%ARG,%REM,NOM,MAKOR,PR)
 S:'$G(MAKOR) MAKOR=0
 S HZM=$P($G(@$$^W4GL("P1HB2")@(NOM)),"\")
 S LKHN=$P($G(@$$^W4GL("P1HB2")@(NOM)),"\",4)
 S NCAB=$$NCAB^W4HZMST(HZM)
 S DAT=$$DATK^W4HZMST(HZM)
 S PELE=$$PELE^W4HZMST(HZM)
 D M^W4CAJ
 ;
 S ETHB2=$G(@$$^W4ORD@(HZM,"ETHB2"))
 S IND=0
 F I=1:1:$L(ETHB2,",") I $P(ETHB2,",",I)=NOM S IND=I
 ;
 D KOT
 ;
 N DTK S DTK=$$^%L1DC(DAT,3)
 N AHMAM S AHMAM=$$MAMD^W4L(DTK)
 ;
 S FULL=0
 I 'NCAB,$O(@$$^W4ORD@(HZM,"CB","ASR",99),-1)=1 S FULL=1 D ^W4ORDVW(HZM,1,1,1)
 ;
 W "<div>",!
 W " <table dir="""_$$^%W1DIR_""" style=""font-size:12pt;width:98%"" border=""0"">",!
  I 'FULL  G HBA
  ;
  W "<tr><td>"_$$^%W1DICT("TOTAL")_"</td>"
  W "<td>"_$$RKV($$TOT^W4HZMST(HZM),"NIS",12,"B")_"</td>"
   D DOPTD
  W "</tr>",!
 ;
 S HNH=$$HNH^W4HZMST(HZM)
 I HNH D
 .W "<tr><td>"_$$^%W1DICT("DISC")_"</td>"
 .W "<td>"_$$RKV(HNH,"NIS",12,"BR")_"</td>"
 .D DOPTD
 .W "</tr>",!
 ;
 S DMSH=$$DMSH^W4HZMST(HZM)
 I DMSH D
 .W "<tr><td>"_$$^%W1DICT("SRVFEES")_"</td>"
 .W "<td>"_$$RKV(DMSH,"NIS",12,"B")_"</td>"
 .D DOPTD
 .W "</tr>",!
 ;
 S TSHL=$$TSHL^W4HZMST(HZM)
 S SHUL=$$SHUL^W4HZMST(HZM)
 S SHULA=$$SHULA^W4HZMST(HZM)
 ;
 W "<tr><td>"_$$^%W1DICT("TOPAY")_"</td>"
 W "<td>"_$$RKV(TSHL,"NIS",14,"B")_"</td>"
 D DOPTD
 W "</tr>",!
 ;
HBA ;
 D HR
 ;
 D
 .S A=$G(@$$^W4ORD@(HZM,"CB","ASR",IND)) Q:A=""
 .D ^W4GTVCH(A,"ASR")
 .W "<tr>"
 .W " <td>"_$$^%W1DICT("PAIDCREDIT")_"</td>"
 .W " <td>"_$$RKV(ASR,"NIS",12,"B")_"</td>",!
 .W " <td colspan=""2"">"_$$^%W1DICT("CLIENT")_$$SPACE
 .W $$RKV(LKHN_" "_$$H2U^%L1FRM(LKHN1),"",12,"B")_"</td>",!
 .W " <td>"_$$^%W1DICT("ASRL")_$$SPACE
 .W $$RKV($J(ASR+LKHNH,2,2),"",12,"B")_"</td>",!
 .W "</tr>",!
 .
 .W "<tr><td>"_$$^%W1DICT("BEFORETAX")_"</td>"
 .N MAMASR S MAMASR=$J(ASR*AHMAM/(100+AHMAM),2,2)
 .W " <td>"_$$RKV(ASR-MAMASR,"NIS",12,"N")_"</td>"
 .W " <td>"_$$^%W1DICT("TAX",AHMAM_"%")_"</td>"
 .W " <td>"_$$RKV(MAMASR,"NIS",12,"N")_"</td>"
 .W " <td>"_$$^%W1DICT("TIP")_" "
 .W " "_$$RKV(TIPAS,"NIS",12,"N")_"</td>"
 .W "</tr>",!
 .
 .W "<tr>"
 .W " <td colspan=""2"">&nbsp;</td>"
 .W " <td>"_$$^%W1DICT("DISCPERCENT")_"&nbsp;&nbsp;"
 .W $$RKV(LKAH,"",12,"B")_"</td>",!
 .W "<td>"_$$^%W1DICT("DISC")_"&nbsp;&nbsp;"
 .W $$RKV(LKHNH,"NIS",12,"B")_"</td>",!
 .W " <td>"_$$^%W1DICT("AUTHNO")_"&nbsp;&nbsp;"
 .W $$RKV(HZMLK,"",12,"B")_"</td>",!
 .W "</tr>",!
 .D HR
 ;
 W "</table>",!
 W "</div>",!
 ;
 W "<br><br>",!
 ;
 D DIVBUT(HZM)
 ;
END Q
 ;
 ;
RKV(VL,NIS,FSZ,WGT) ;
 I '$G(FSZ) S FSZ=12
 I $G(NIS)="NIS" S VL=$J(VL,2,2)_" &#8362;" ;;$$H2U^%L1FRM("g""y")
 N RKV
 S RKV="<span style=""font-size:"_FSZ_"pt;font-weight:"
 S RKV=RKV_$S($E(WGT)="B":"bold",1:"normal")
 S RKV=RKV_$S($E(WGT,2)="R":";color:red",1:"")_""" >"
 S RKV=RKV_"&nbsp;&nbsp;"_VL_"&nbsp;&nbsp;</span>"
 Q RKV
 ;
KOT ;
 D KOT^W4KOTHSB
 W "<div align=""center"">",!
 D MYDETAILS^W4KOTHSB
 W "<br>",!
 W "<table border=""0"" width=""90%"" dir="""_$$^%W1DIR_""" >",!
 N MSD S MSD=$$GET^%W1PRM("MSD")
 I $$DEMO^W3PRM(MSD) D STDEMO^W4KOTHSB
 W "<br>",!
 ;
  W "<tr>"
  W " <td colspan=""4"" "
  W "   style=""text-align:center;color:black;font-size:"_$$^W3FSZ(18)_""""
  W "   id=""invoicenumber"">"
  W $$^%W1DICT("CREDITACCOUNT")_" "
  W "   "_NOM_"</td>",!
  W " <td id=""makor"" style=""color:gray;font-size:"_$$^W3FSZ(18)_""">"
  W "   "_$S(MAKOR:$$^%W1DICT("ORIGINAL"),1:$$^%W1DICT("THECOPY"))
  W " </td>"
  W "</tr>",!
 W "<tr><td style=""font-weight:bold"">"_$$^%W1DICT("ORDER")_" "_HZM_"</td></tr>"
 ;
 W "<tr>"
  W " <td colspan=""2"">"_$$^%W1DICT("ISSUETIME")_" "_$ZD($H,"DD.MM.YY  24:60")_"</td>"
  S ORGTIME=$$MKRTIME^W4HZMST(HZM)
  W " <td colspan=""2"">"_$$^%W1DICT("ORIGINALTIME")_" "_$ZD(ORGTIME,"DD.MM.YY  24:60")_"</td>"
 W "</tr>",!
 ;
 S NMB=$$NMB^W4HZMST(HZM)
 ;
 I $$^W4MSL(NMB) D
 .N LKH S LKH=LKHN
 .S LKHNAME=$$NAME^W4HZMST(HZM)
 .S LKHKTV=$$KTVM^W4HZMST(HZM)
 .S LKHTZ=$$TZ^W4L(LKH)
 .S LKHTEL=$$TEL^W4L(LKH)
 .S LKHPELE=$$PELE^W4HZMST(HZM)
 .D LKHDET^W4KOTHSB(HZM)
 ;
 W "</table>",!
 Q
 ;
 ;
DIVBUT(NUMBER) ;
 I $G(%ARG("PRINT")) Q
 W "<div id=""divbut"">",!
 W "<table dir="""_$$^%W1DIR_""" width=""30%"" border=""0"" cellspacing=""0"">",!
  W "<tr>"
   W "<td>"
     D BUT("Print",$$^%W1DICT("PRINT"),"PrintAndBack()","color:green",",,,100")
   W "</td>"
   W "<td>&nbsp;</td>"
   ;
   I $$CSRPRINT D
    .W "<td>"
    .  D BUT("CSRPrint",$$^%W1DICT("CSRPRINT"),"CSRPrint('"_NUMBER_"')","color:green",",,,180")
    .W "</td>"
    .W "<td>&nbsp;</td>",!
   ;
   W "<td>"
     D BUT("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,100")
   W "</td>"
  W "</tr>",!
 W "</table>",!
 Q
 ;
BUT(ID,VL,FNC,STYLE,DOP)
 ;D ROUNDBUT^%W1JS(ID,VL,FNC,STYLE,DOP)
 W "<input type=""button"" class=""btn"" value="""_VL_""" id="""_ID_""" style="""_STYLE_""" onClick="""_FNC_""" />",!
 Q
 ;
CSRPRINT(STAM) ;
 D ^W4MDPPC
 I $G(PRINT) Q 1
 Q 0
 ;
CAPAY ;
  W "<tr>",!
   W " <td>",!
    W $$^%W1DICT("PAIDCRCARD")
   W " </td>"
   W " <td>"
    W $$RKV(CAV,"NIS",12,"B")
   W " </td>",!
   ;
   W " <td colspan=""2"">",!
    W $$^%W1DICT("CRCARDNUMBER")_$$SPACE
    N CANMB S CANMB=$E(NCA,$L(NCA)-3,$L(NCA))
    W $$RKV(CANMB_" ...","",12,"B")
   W " </td>",!
   ;
   W " <td>",!
    W $$^%W1DICT("SOLEK")_$$SPACE
    N SOLEK S SOLEK=$G(M($E(VTS,3)))
    W $$RKV($$H2U^%L1FRM(SOLEK),"",12,"B")
   W " </td>",!
   W "</tr>",!
   ;
   W "<tr>"
   W " <td colspan=""2"">&nbsp;</td>"
   W " <td>",!
    W $$^%W1DICT("NOMISKA")_$$SPACE
    W $$RKV(NISKA,"",12,"B")
   W " </td>",!
   ;
   W " <td>"
    ;;W $$^%W1DICT("SUGISKA")_$$SPACE
    W $$RKV($$SUGI1^W4LCBCR(SUG21),"",12,"B")
   W " </td>",!
   ;
   W " <td>"
    W $$^%W1DICT("SUGASR")_$$SPACE
    W $$RKV($$SUGA1^W4LCBCR(SUG1),"",12,"B")
   W " </td>",!
  W "</tr>",!
   ;
  I PN D
  .W "<tr>"
  .W " <td colspan=""2"">&nbsp;</td>"
  .W " <td>"_$$^%W1DICT("QNPAY")_"</td>"
  .W " <td>"_$$RKV(PN,"",12,"B")_"</td>",!
  .W " <td>"_$$^%W1DICT("FIRSTPAY")_"</td>"
  .W " <td>"_$$RKV(P1*.01,"NIS",12,"B")_"</td>",!
  .W " <td>"_$$^%W1DICT("NEXTPAY")_"</td>"
  .W " <td>"_$$RKV(PC*.01,"NIS",12,"B")_"</td>",!
  .W "</tr>",!
 Q
 ;
SPACE(QNSP)
 I '$G(QNSP) S QNSP=1
 N SP,J S SP=""
 F J=1:1:QNSP S SP=SP_"&nbsp;"
 Q SP
 ;
HR ;
 W "<tr><td colspan=""6""><hr></td></tr>",!
 Q
 ;
DOPTD ;
 W "<td width=""70%"" colspan=""6"" >&nbsp;</td>"
 Q
 
