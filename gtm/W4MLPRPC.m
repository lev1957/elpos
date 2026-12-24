W4MLPRPC ; [ 17.09.18 11:36 ] [ 08.05.16 11:29 ] [ 03.05.16 18:45 ] 
 N (JB,%ARG,%REM)
 I '$D(JB) W " JB number is not defined ! " Q
 ;
 S W4MLPRPC=""
 ;
 S LCOD=5
 ;
 S RSIZE=27,PG=0,I=0
 ;
 S GL=$$GLMLPAR^W4MLPRT
 S VRM=$$^W4MAIN("VRM") K @VRM
 ;
 S PRT="" F  S PRT=$O(@GL@(PRT)) Q:PRT=""  D
 .S DEP=+$$MLDEP^W4MLPRT(PRT)
 .S KVP=+$$MLSUGP^W4MLPRT(PRT)
 .S @VRM@(DEP,KVP,PRT)=""
 ;
 I $G(%ARG("DEP"))="" S %ARG("DEP")=$O(@VRM@(""))
 S DEPSEL="" I $L($G(%ARG("DEP"))) S DEPSEL=%ARG("DEP")
 I $G(%ARG("CDKV"))="",$L(DEPSEL) S %ARG("CDKV")=$O(@VRM@(DEPSEL,""))
 I $L($G(%ARG("CDKV"))) S GRSEL=%ARG("CDKV")
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 ;
 I $$SNDMAIL G BODY
 ;
 D ^W4MLPREX
 ;
 W "<div id=""divbut"" "_$$INV^%W1ALIGN_" >"
 W "<br />" D VOSC
 W "<table dir="""_$$^%W1DIR_""" width=""90%"" border=""0"" cellspacing=""0"">" D VOSC
  W "<tr>"
   W "<td width=""15%"">",!
    S FL="W4MLPAR"_$$^W4MYDVN
    S FLCSV=$$DIRWEB^%W1PCEX_FL_".csv"
    W "<a href="""_FLCSV_"""><img src=""w3excel.png"" > "_FL_".csv</a>",!
   W "</td>",!
   ;
   W "<td width=""25%"" "_$$^%W1ALIGN_"  >"
   W " <b>" W $$^%W1DICT("DEPARTMENT") W "</b>&nbsp;" D VOSC
    D DEPSEL
   W "</td>" D VOSC
   ;
   W "<td width=""25%"" "_$$^%W1ALIGN_"  >"
   W " <b>" W $$^%W1DICT("GROUP") W "</b>&nbsp;" D VOSC
    D GROUPSEL
   W "</td>" D VOSC
   ;
   W "<td width=""45%"""_$$^%W1ALIGN_" >"
    W "&nbsp;"
   W "</td>" D VOSC
   ;
   W " <td>"
    D ROUNDBUT^%W1JS("Print",$$^%W1DICT("PRINT"),"Print()","color:green",",,,100")
   W "</td>"
   W "<td>&nbsp;</td>"
   W "<td>"
    D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,100")
   W " </td>"
  W "</tr>" D VOSC
 W "</table>",!
 W "</div>" D VOSC
 W "<br />" D VOSC
 ;
BODY ;
 S COLSPAN=5
 S DEP="" F  S DEP=$O(@VRM@(DEP)) Q:DEP=""  D
 .I $L(DEPSEL),DEPSEL'="ALL",DEP'=DEPSEL Q
 .S KVP="" F  S KVP=$O(@VRM@(DEP,KVP)) Q:KVP=""  D
 ..N NMKV S NMKV=$$SUGP1(KVP)
 ..I $L($G(%ARG("CDKV"))),$G(%ARG("CDKV"))'="ALL",KVP'=$G(%ARG("CDKV")) Q
 ..;W 4
 ..I I>0 D CLOSETBL
 ..I I>3 D PGBREAK
 ..D KOT(KVP)
 ..S PRT="" F  S PRT=$O(@VRM@(DEP,KVP,PRT)) Q:PRT=""  D
 ...I $D(@GL@(PRT))=0 Q
 ...S I=I+1 I I>RSIZE D PEREH
 ...D STR(PRT)
 ...W "<tr><td colspan="""_COLSPAN_"""><hr></td></tr>" D VOSC
 ;
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
STR(PRT) ;
 W "<tr style=""font-size:"_$$^W3FSZ(12)_""">"
 W " <td id=""cd"_PRT_""">&nbsp;&nbsp;"_PRT_"&nbsp;&nbsp;</td>"
 W " <td "_$$^%W1ALIGN_">"_$$NAME(PRT,1)_"</td>"
 W " <td align=""center"">"_$$H2U^%L1FRM($$EM(PRT))_"</td>"
 W " <td align=""center"">"_$J($$MH(PRT),2,2)_"</td>"
 W " <td>"_$$H2U^%L1FRM($$SPK(PRT))_"</td>"
 W "</tr>" D VOSC
 Q
 ;
 ;
PEREH ;
 D CLOSETBL
 D PGBREAK
 D KOT(KVP,1)
 S RSIZE=10
 Q
 ;
CLOSETBL ;
 W "</table>",!
 Q
 ;
KOT(KV,PRH) ;
 W "<br>" S PG=PG+1,I=1
 W "<table width=""94%"" dir="""_$$^%W1DIR_""">" D VOSC
  W "<tr>" D VOSC
   W "<td "
    W " style=""text-align:center;width:90%;color:darkred;font-size:"_$$^W3FSZ(16)
    W """>"
     W $$^%W1DICT("DEPARTMENT")_" : "_$$H2U^%L1FRM($$MLDEP1^W4MLPRT(DEP))_$$NBSP^%L1FRM(5)_$$^%W1DICT("GROUP")_" : "_$$SUGP1(KV)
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
 W "<br>",!
 ;
 S BORD=0 ;1
 I $$SNDMAIL S BORD=0
 ;
 W "<table id=""TblPrt"" dir="""_$$^%W1DIR_""" border="""_BORD_""" cellspacing=""0"" width=""90%"">" D VOSC
 ;
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:white;font-size:"_$$^W3FSZ(12)_";font-weight:bold"
 W """ >"
  S WDNM=44
  W "<th width=""14%"">"_$$^%W1DICT("ITEMCODE")_"</th>"
  W "<th width="""_WDNM_"%"">"_$$^%W1DICT("ITEMNAME")_"</th>"
  W "<th width=""14%"">"_$$^%W1DICT("EM")_"</th>"
  W "<th width=""14%"">"_$$^%W1DICT("PRICE")_"</th>"
  W "<th width=""14%"">"_$$^%W1DICT("SUPPLIER")_"</th>"
 W "</tr>" D VOSC
 Q
 ;
PGBREAK ;
 W "<p style=""page-break-before:always"">" D VOSC
 Q
 ;
DEPSEL ;
 W "<select "
  W " id=""depsel"" onChange=""ChangeDep()"""
 W " >"
 W "<option value=""-1"">"_$$^%W1DICT("CHOICEOPTION")_"</option>"
 ;
 ;
 W $$OPTION("ALL",$G(DEPSEL))_$$^%W1DICT("ALLDEPS")_"</option>"
 ;
 N DEP
 S DEP="" F  S DEP=$O(@VRM@(DEP)) Q:DEP=""  D
 .W "<option value="""_DEP_""""
 .I $L(DEPSEL),DEP=DEPSEL W " selected=""selected"""
 .W " >"_DEP_" "_$$H2U^%L1FRM($$MLDEP1^W4MLPRT(DEP))_"</option>"
 W "</select>"
 ;
 Q
 ;
 ;
GROUPSEL ;
 W "<select "
  W " id=""grsel"" onChange=""ShowPrt()"""
 W " >"
 W "<option value=""-1"">"_$$^%W1DICT("CHOICEOPTION")_"</option>"
 ;
 W $$GRDEP($G(DEPSEL))
 ;
 W "</select>"
 Q
 ;
KVPOPT(KVP) ;
 N ST
 S ST="<option value="""_KVP_""""
 I $G(GRSEL),KVP=GRSEL S ST=ST_" selected=""selected"""
 S ST=ST_" >"_$$SUGP1(KVP)_"</option>"
 Q ST
 ;
GRDEP(DEP) ;
 N VRM S VRM=$$^W4MAIN("VRM")
 N KVP,ST0
 S ST0=$$OPTION("ALL",$G(GRSEL))_$$^%W1DICT("ALLGROUPS")_"</option>"
 I $G(DEP) D
 .S KVP="" F  S KVP=$O(@VRM@(DEP,KVP)) Q:KVP=""  S ST0=ST0_$$KVPOPT(KVP)
 I $G(DEP)'?1N.N D
 .N GLSUGP S GLSUGP=$$GLSUGP^W4MLPRT
 .S KVP="" F  S KVP=$O(@GLSUGP@(KVP)) Q:KVP=""  S ST0=ST0_$$KVPOPT(KVP)
 Q ST0
 ;
OPTION(VL,KV) ;
 Q "<option value="""_VL_""" "_$S(VL=KV&$L(KV):"selected=""selected""",1:"")_" >"
 ;
VOSC ;
 I '$$SNDMAIL W !
 Q
 ;
SNDMAIL(STAM) ;
 I $G(%ARG("SNDMAIL")) Q 1
 Q 0
 ;
NAME(PRT,PR)
 I $G(PR) Q $$H2U^%L1FRM($$MLNAME^W4MLPRT(PRT))
 Q $$SHEM^W4P(PRT)
 ;
SUGP1(SUGP) ;
 N SUGP1 S SUGP1=""
 I SUGP S SUGP1=$G(@$$GLSUGP^W4MLPRT@(SUGP))
 Q SUGP_" "_$$H2U^%L1FRM(SUGP1)
 ;
DEP1(DEP) ;
 N DEP1 S DEP1=""
 S DEP1=$$MLDEP1^W4MLPRT(DEP)
 Q $$H2U^%L1FRM(DEP1)
 ;
EM(PRT) ;
 Q $$EMSFR1^W4PRT(PRT)
 ;
MH(PRT) ;
 Q $$MHAL^W4MLPRT(PRT)
 ;
SPK(PRT) ;
 N SSPK,PK1 S SPK1=""
 S SPK=$$SPK^W4MLPRT(PRT)
 I SPK S SPK1=$$NAME^W4SPK(SPK)
 Q SPK1
 ;
HL(NM) ;
 I $G(NM)="" Q "&nbsp;"
 S NM=$$SPA^%L1FRM(NM)
 S NM=$$FUNC^%UCASE($E(NM))_$$FUNC^%LCASE($E(NM,2,300))
 Q NM
 
 
