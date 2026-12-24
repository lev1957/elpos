W3PRTPC ; [ 02.12.21 10:37 ] [ 10.08.21 12:02 ] [ 01.04.21 08:19 ] 
 N (JB,%ARG,%REM)
 I '$D(JB) W " JB number is not defined ! " Q
 I '$D(%ARG("MSD")) W " Restaurant number is not defined ! " Q
 S MSD=%ARG("MSD")
 D PUT^%W1PRM("MSD",MSD)
 I $$ENG S %W1LNG="E"
 ;
 S W3PRTPC=""
 D CRSUG^W3HZTFR ; ---> ^PARCAT
 ;
 S KVZ=$$^W4PARCAT
 ;
 S LCOD=5
 D ^W3SIDKVZ
 I $$CSR D ^W4MDPPC
 ;
 S RSIZE=10,PG=0,I=0
 I $$SF(MSD) S RSIZE=7
 D TMPTF
 ;
 I '$$SF(MSD),$G(%ARG("CDKV"))="" S %ARG("CDKV")=$O(@TMPTF@(1,""))
 I $$SF(MSD),$G(%ARG("CDKV"))="" S %ARG("CDKV")="MGS"
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 ;
 I $$SNDMAIL G BODY
 ;
 D ^W3PRTPCX
 ;
 W "<div id=""divbut"" "_$$INV^%W1ALIGN_" >"
 W "<br />" D VOSC
 W "<table dir="""_$$^%W1DIR_""" width=""98%"" border=""0"" cellspacing=""0"">" D VOSC
  W "<tr>"
   W "<td width=""12%"">",!
    D EXCEL
   W "</td>",!
   W "<td width=""20%"" "_$$^%W1ALIGN_"  >"
   W " <b>" W $$^%W1DICT("GROUP") W "</b>&nbsp;" D VOSC
    N GRSEL S:$L($G(%ARG("CDKV"))) GRSEL=%ARG("CDKV") D GROUP
   W "</td>" D VOSC
   ;
   W "<td width=""12%"""_$$^%W1ALIGN_" >"
    W $$^%W1DICT("DLVONLY")
    W "<input type=""checkbox"" id=""dlv"" "_$S($G(%ARG("DLV")):" checked=""checked""",1:"")_" onClick=""ShowPrt()"" >"
   W "</td>" D VOSC
   ;
   W "<td width=""12%"""_$$^%W1ALIGN_" >"
    W $$^%W1DICT("OPENVIEW")
    W "<input type=""checkbox"" id=""add"" "_$S($G(%ARG("ADD")):" checked=""checked""",1:"")_" onClick=""ShowPrt()"" >"
   W "</td>" D VOSC
   ;
   I $$SHEML^W4PRM!'$$NOPCLOAZ^W4PRM!$$HSBENG^W4PRM D
   .W "<td>"
   .  W $$^%W1DICT("HEBREW")_" "
   .  W "<input type=""radio"" name=""lng"" "_$S('$G(%ARG("ENG")):" checked=""checked"" ",1:"")_" onClick=""Lng('0')"" />"
   .W "</td>"
   .W "<td>"
   .  W $$^%W1DICT("ENGLISH")_" "
   .  W "<input type=""radio"" name=""lng"" "_$S($G(%ARG("ENG")):" checked=""checked"" ",1:"")_" onClick=""Lng('1')"" />"
   .W "</td>"
   ;
   W "<td>"
    D ^W4BUTTON("Print","PRINT","Print()","color:green",",,,100")
   W "</td>"
   W "<td>&nbsp;</td>"
   I $$^W4ELPOS D
   .W " <td>"
   . D ^W4BUTTON("CSRPrint","CSRPRINT","CSRPrint()","color:green",",,,180")
   .W "</td>"
   W "<td>&nbsp;</td>"
   W "<td>"
    D ^W4BUTTON("Back","BACK","Back()","color:red",",,,100")
   W " </td>"
  W "</tr>" D VOSC
 W "</table>",!
 W "</div>" D VOSC
 W "<br />" D VOSC
 ;
BODY ;
 I $$SF(MSD),'$$ENG D
 .W "<div align=""center"">",!
 .W " <img src="""_$$WEB^W3MAIN_"w3sfprt.png"" height=""200"" width=""500"" style=""border:darkred solid 2px"" >" D VOSC
 .W "</div>",!
 ;
 S MAGASHIM=0
 ;
 S KVNP="" F  S KVNP=$O(@TMPTF@(1,KVNP)) Q:KVNP=""  D
 .S KV=$G(@TMPTF@(1,KVNP,"KV")) Q:'KV
 .;W 1
 .I '$D(@$$^W4GL("PARSUG")@(KV)) Q
 .;W 2
 .I KV,'$$^W4VWGR(KV) Q
 .;W 3
 .N NMKV S NMKV=$$SUGP(KV)
 .I $$PODZAG(NMKV),$$SF(MSD) S MAGASHIM=1 Q
 .I $G(%ARG("CDKV")),KV'=$G(%ARG("CDKV")) Q
 .I $G(%ARG("CDKV"))="MGS",'MAGASHIM Q
 .I $G(%ARG("CDKV"))="MSL",MAGASHIM Q
 .;W 4
 .I I>0,'$$CSR D CLOSETBL
 .I I>3,'$$CSR D PGBREAK
 .D KOT(KV)
 .D PARSID(KV)
 .S PRTNP="" F  S PRTNP=$O(@TMPTF@(2,PRTNP)) Q:PRTNP=""  D
 ..N PRT S PRT=$G(^(PRTNP))
 ..;W 5
 ..I $G(@$$^W4GL("PAR")@(PRT))=0 Q
 ..I $G(%ARG("DLV")),$$NOSHOW^W3TRM(PRT) Q
 ..;W 6
 ..S I=I+1 I I>RSIZE,'$$CSR D PEREH
 ..D STR(PRT)
 ..D
 ...I $$ADD D STRADD(PRT)
 ...W "<tr><td colspan=""4""><hr></td></tr>" D VOSC
 ;
 W "</table>",!
 I $$CSR D ^W4CUT(PRINT,$G(%MDP("CUT")))
 ;
 W "</div>",!
 K @$$^W4MAIN("TMPTF")
 Q
 ;
 ;
STR(PRT) ;
 I $$CSR D
 .N TXT
 .S TXT=$J($$MH^W4P(PRT),7,2)_" "_$$HBR^%L1FRM($$NAME(PRT,0),20)_" "_$J(PRT,8)
 .D S1^W4PCST
 ;
 W "<tr style=""font-size:"_$$^W3FSZ(14)_""">"
 W " <td id=""cd"_PRT_""">&nbsp;"_PRT_"&nbsp;</td>"
 W " <td align=""center"">"_$$NAME(PRT,1)_"<br />"
  W " <span class=""desc"" style=""color:grey;font-size:"_$$^W3FSZ(11)_";font-weight:100"">"_$$DESC(PRT)_"</span>"
 W "</td>"
 W " <td align=""center"">"_$J($$MH^W4P(PRT),2,2)_"</td>"
 ;
 I '$$NOPIC D
 .W " <td align=""center""><img src="""_$$PIC^W4P(PRT)_""""
 . W "  style=""width:90px;height:60px;border:solid 2px white"" />"
 .W " </td>" D VOSC
 ;
 I $$NEWMLY^W3PRM D
 .N FC S FC=$$FOODCOST^W4EZMIDK($$^W4PK(PRT,1))
 .I 'FC S FC="&nbsp;"
 .W " <td align=""center"">"_FC_"</td>"
 W "</tr>" D VOSC
 Q
 ;
 ;
PEREH ;
 D CLOSETBL
 D PGBREAK
 D KOT(KV,1)
 S RSIZE=10
 Q
 ;
CLOSETBL ;
 W "</table>",!
 Q
 ;
KOT(KV,PRH) ;
 I $$CSR D  Q
 .S TXT="" D S1^W4PCST
 .S TXT=$G(%MDP("B"))_$$SUGP(KV)_$G(%MDP("N"))
 .D S1^W4PCST
 .S TXT="" D S1^W4PCST
 ;
 W "<br>" S PG=PG+1,I=1
 W "<table width=""94%"" dir="""_$$^%W1DIR_""">" D VOSC
  W "<tr>" D VOSC
   W "<td "
    W " style=""text-align:center;width:90%;color:darkred;font-size:"_$$^W3FSZ(18)
    W """>"
     W $$SUGP(KV)
     I $G(PRH) D
      .W "&nbsp;&nbsp;"
      .W "<span style=""color:black;font-size:"_$$^W3FSZ(12)_""">"
      . W " ( "_$$^%W1DICT("CONTINUE")_" ) "
      .W "</span>" D VOSC
    W "</td>" D VOSC
    W "<td>"
     W $$^%W1DICT("PAGE")_" "_PG
    W "</td>"
  W "</tr>" D VOSC
 W "</table>",!
 ;
 S BORD=0 ;1
 I $$SNDMAIL S BORD=0
 ;
 W "<table id=""TblPrt"" dir="""_$$^%W1DIR_""" border="""_BORD_""" cellspacing=""0"" width=""90%"">" D VOSC
 ;
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:white;font-size:"_$$^W3FSZ(12)_";font-weight:bold"
 W """ >"
  S WDNM=78
  I '$$NOPIC S WDNM=WDNM-14
  I $$NEWMLY^W3PRM S WDNM=WDNM-12
  ;
  W "<th width=""10%"">"_$$^%W1DICT("ITEMCODE")_"</th>"
  W "<th width="""_WDNM_"%"">"_$$^%W1DICT("ITEMNAME")_"</th>"
  W "<th width=""12%"">"_$$^%W1DICT("PRICE")_"</th>"
  I '$$NOPIC D
  .W "<th width=""14%"">"_$$^%W1DICT("PICTURE")_"</th>"
  I $$NEWMLY^W3PRM D
  .W "<th width=""12%"">"_$$^%W1DICT("FOODCOST")_"</th>"
 W "</tr>" D VOSC
 Q
 ;
PGBREAK ;
 W "<p style=""page-break-before:always"">" D VOSC
 Q
 ;
PARSID(N) ;
 N NP,PRT,MMM,I1,N2
 S I1=0  D TMPTF K @TMPTF@(2)
 ;
 I $D(@$$^W4GL("P1PARSID")@(N))>9 D
 .S NP="" F  S NP=$O(@$$^W4GL("P1PARSID")@(N,NP)) Q:NP=""  D
 ..S N2=$G(^(NP)) Q:N2=""
 ..I '$D(@$$^W4PARCAT@(N,N2)) Q
 ..D CTF2
 ..S MMM(N2)=""
 S N2="" F  S N2=$O(@$$^W4PARCAT@(N,N2)) Q:N2=""  I '$D(MMM(N2)) D CTF2
 Q
 ;
CTF2 S I1=I1+1
 S @TMPTF@(2,I1)=N2
 Q
 ;
TMPTF S TMPTF="^[$$^W3MAIN]TMPTF($$^%W1JB)"
 Q
SF(MSD) I MSD=1!(MSD=99999),'$$GETP^%W1PRM("ELPOS"),'$$GETP^%W1PRM("W4BO") Q 1
 Q 0
 ;
GROUP ;
 N II S II=0
 W "<select "
  W " id=""arrgrid"" onChange=""ShowPrt()"""
 W " >"
 W "<option value=""-1"">"_$$^%W1DICT("CHOICEOPTION")_"</option>"
 ;
 I '$$^W4MUCHIT D
 .W $$OPTION("ALL",$G(GRSEL))_$$^%W1DICT("ALLGROUPS")_"</option>"
 ;
 I $$SF(MSD) D
 .W $$OPTION("MGS",$G(GRSEL))_$$^%W1DICT("MAGASHIM")_"</option>"
 .W $$OPTION("MSL",$G(GRSEL))_$$^%W1DICT("DELIVERY")_"</option>"
 ;
 N KVNP
 S KVNP="" F  S KVNP=$O(@TMPTF@(1,KVNP)) Q:KVNP=""  D
 .S KV=$G(@TMPTF@(1,KVNP,"KV")) Q:'KV
 .I '$D(@$$^W4GL("PARSUG")@(KV)) Q
 .I $G(@$$^W4GL("PARSUG")@(KV))="" Q
 .I KV,'$$^W4VWGR(KV) Q
 .S II=II+1
 .W "<option value="""_KV_""""
 .I $G(GRSEL),KV=GRSEL W " selected=""selected"""
 .W " >"_$$SUGP(KV)_"</option>"
 W "</select>"
 Q
 ;
PODZAG(NMKV)
 Q $$PODZAG^W3HZTFR(NMKV)
 ;
OPTION(VL,KV) ;
 Q "<option value="""_VL_""" "_$S(VL=KV&$L(KV):"selected=""selected""",1:"")_" >"
 ;
ADD(STAM) ;
 Q $G(%ARG("ADD"))
 ;
STRADD(PRT) ;
 N UR S UR=3
 D CRTMP^W3HZTSF(PRT,$$^W3TMPTF) ; ---> TMPTF(3)
 ;
 N N,A
 S N="" F  S N=$O(@$$^W4MAIN("TMPTF")@(3,N)) Q:N=""  D
 .S A=$G(^(N))
 .I $P(A,"~")["-C" Q
 .S I=I+.33 I I>RSIZE,'$$CSR D PEREH
 .
 .I $E(A)="A" D  Q
 ..W "<tr style=""font-size:"_$$^W3FSZ(12)_";text-align:center;font-weight:bold;color:brown"">"
 .. W "<td>&nbsp;</td>" D VOSC
 .. N TXT S TXT=$$SPA^%L1FRM($P(A,"~",2)) ; -- TXT - SET NAME
 .. I '$$ENG S TXT=$$H2U^%L1FRM(TXT)
 .. I $$ENG S TXT=$$HL(TXT)
 .. W "<td>"_TXT_"</td>" D VOSC
 .. W "<td>&nbsp;</td>" D VOSC
 ..W "</tr>" D VOSC
 .
 .I $E(A)'="A" D  Q
 ..W "<tr style=""font-size:"_$$^W3FSZ(11)_";color:green"">"
 ..W " <td>&nbsp;"_$P(A,"~")_"&nbsp;</td>"
 ..N TXT S TXT=$$SPA^%L1FRM($P(A,"~",2)) ; -- ITEMNAME
 ..I '$$ENG S TXT=$$H2U^%L1FRM(TXT)
 ..I $$ENG S TXT=$$HL(TXT)
 ..W " <td align=""center"">"_TXT_"</td>"
 ..W " <td align=""center"">"_$J($P(A,"~",3),2,2)_"</td>" D VOSC
 ..W "</tr>" D VOSC
 Q
 ;
VOSC ;
 I '$$SNDMAIL W !
 Q
 ;
SNDMAIL(STAM) ;
 I $G(%ARG("SNDMAIL")) Q 1
 Q 0
 ;
NOPIC(STAM) ;
 I $G(%ARG("NOPICTURES")) Q 1
 Q 0
 ;
NAME(PRT,PR)
 I $$ENG Q $$NAMENG(PRT)
 I $G(PR) Q $$H2U^%L1FRM($$SHEM^W4P(PRT))
 Q $$SHEM^W4P(PRT)
 ;
NAMENG(PRT) ;
 N NM
 S NM=$$SHEML^W4P(PRT)
 I $E(NM)="=" N %W1LNG S NM=$$H2U^%L1FRM($E(NM,2,20)) Q NM
 S NM=$$HL(NM)
 Q NM
 ;
SUGP(KV) ;
 N KV1
 I $$ENG D  Q KV1
 .S KV1=$G(@$$^W4GL("PARSUG")@(KV,"ENG"))
 .I KV1="" N %W1LNG S KV1=$$H2U^%L1FRM($G(@$$^W4GL("PARSUG")@(KV))) Q
 .S KV1=$$HL(KV1)
 ;
 I $$CSR Q $$HBR^%L1FRM($G(@$$^W4GL("PARSUG")@(KV)),19)
 Q $$H2U^%L1FRM($G(@$$^W4GL("PARSUG")@(KV)))
 ;
 ;
DESC(PRT) ;
 I $$ENG Q $$HL($$DESC^W4P(PRT,"E"))
 Q $$H2U^%L1FRM($$DESC^W4P(PRT))
 ;
ENG(STAM) ;
 Q $$ENG^W4P
 ;
HL(NM) ;
 I $G(NM)="" Q " "
 S NM=$$SPA^%L1FRM(NM)
 S NM=$$FUNC^%UCASE($E(NM))_$$FUNC^%LCASE($E(NM,2,300))
 Q NM
 ;
CSR(STAM) ;
 Q $G(%ARG("CSRPRINT"))
 ;
MSDPAR(CD) ; 
 N (JB,%ARG,%REM,CD)
 I '$$NOMSD^W4THUM(CD) Q 1
 S SUG=$$SUG^W4P(CD)
 I $G(@$$^W4GL("W3SUG")@(SUG))=2 Q 1
 Q 0 
 ;
EXCEL ; 
 S FL="W4PAR"_$$^W4MYDVN
 S FLCSV=$$DIRWEB^%W1PCEX_FL_".csv"
 W "<a href="""_FLCSV_"""><img src=""w3excel.png"" > "_FL_".csv</a>",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
