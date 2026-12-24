W4MZVMLY ; [ 19.04.26 13:31 ] [ 16.04.26 19:52 ] [ 15.04.26 21:13 ] 
 N (JB,%ARG,%REM)
 D ^%W1ARG
 D PUT^%W3DEB("W4TKDOC1","%ARG=[%ARG")
 ;
 S NOM=0
 S DAT=$H-1
 S SPK=$G(%ARG("SPK"))
 ;
 S DOC="ITK"
 I $$DELIS^W4PRM S %ARG("DEP")=9
 ;
 D GLTMP
 S GL=$$GL
 ;
 D SUM(10),SUM(20)
 ;
 N GLMLPAR,N,I,MH S I=0
 D GLTMPA K @GLTMPA
 S GLMLPAR=$$GLMLPAR^W4MLPRT ;$$^W4GL("PAR")
 N GLSUGP S GLSUGP=$$GLSUGP^W4MLPRT
 N SUG
 S N="" F  S N=$O(@GLMLPAR@(N)) Q:N=""  D
 .I $G(%ARG("SPK")),'$D(@$$^W4GL("W4MLSP")@(%ARG("SPK"),"P",N)) Q
 .I $G(%ARG("DEP")),$$MLDEP^W4MLPRT(N)'=%ARG("DEP") Q
 .I $$MLMAZAV^W4MLPRT(N) Q
 .S SUG=$$MLSUGP^W4MLPRT(N)
 .I $G(%ARG("KVZ")),SUG'=%ARG("KVZ") Q
 .D FRMLN(+NOM,0,N)
 ;
 D TMPA2TMP
 ;
 S GLEX=$$^%W1GLPRM K @GLEX
 S HD="mi`ad mini 20 a zexikn*mi`ad mini 10 a zexikn *aeyig itl zenk*ngix*dcin zcigi*hixt my*cew"
 S HD=$$INVD^%L1FRM(HD,"*")
 S @GLEX@("GLOUT",1)=HD
 F I=1:1 Q:'$D(@GLTMP@(I))  D
 .S A=$G(^(I))
 .S A=$TR(A,"\","*")
 .S A=$P(A,"*",1,2)_"*"_$P(A,"*",7)_"*"_$P(A,"*",3,6)
 .S @GLEX@("GLOUT",I+1)=A
 ;
 ;;D KOTHSB(0,SPK,DAT,DOC)
 ;
 W "<br />",!
 ;
 D DIVBUT
 ;
 W "<br />",!
 ;
 D DAF1
 ;
 D DIVBUT
 ;
 Q
 ;
 ;
KOTHSB(NMB,SPK,DAT,DOC) ;
 D ^W4KOTHSB(NMB,SPK,DAT,DOC)
 Q
 ;
DIVBUT ;
 W "<br/>"
 W "<div id=""divbut"" dir="""_$$^%W1DIR_""" align=""center"" >",!
 W "<table dir="""_$$^%W1DIR_""" width=""90%"" border=""0"" cellspacing=""0"">",!
  W "<tr>"
   W "<td>"
    W "<select id=""kvz"" onChange=""ChoiceGroup()"" style=""visibility:hidden"" >",!
     W "<option value=""0"" >-- "_$$^%W1DICT("CHOICEGRIT")_" --</option>",!
     D
     .N GLSUGP S GLSUGP=$$GLSUGP^W4MLPRT
     .N A,N S N="" F  S N=$O(@GLSUGP@(N)) Q:N=""  D
     ..S A=$G(^(N))
     ..W "<option value="""_N_""" "
     ..I $G(%ARG("KVZ")),N=%ARG("KVZ") W " selected=""selected"" "
     ..W ">"_N_" "_$$H2U^%L1FRM(A)_"</option>",!
    W "</select>",!
   W "</td>",!
   ;
   W "<td width=""50%"">&nbsp;</td>"
   ; 
   W "<td>"
    D
     .W "<td>"
     .D ROUNDBUT^%W1JS("Print",$$^%W1DICT("PRINT"),"Print('"_NOM_"')","color:blue",",,,80")
     .W "</td>"
   ;
   W "<td>&nbsp;</td>"
   W "<td>"
     D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,80")
   W "</td>"
   W "<td width=""10%"">&nbsp;</td>",!
  W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
TD W "<td width=""30%"">"
 Q
 ;
TDLTR W "<td "_$$LTR_" align=""right"" "
 Q
 ;
LTR(STAM) ;
 Q " dir=""LTR"" align=""right"" "
 ;
TDN W "<td>&nbsp;</td>",!
 Q
 ;
COLST(NOM)
 N GL,GLTMP
 S GL=$$GL
 D GLTMP
 N VL,COL,N S COL=0
 N N S N="" F  S N=$O(@GLTMP@(N)) Q:N=""  S COL=COL+1
 Q COL
 ;
 ;
DAF1 ;
  W "<div id=""divcmnt"" align=""center"" dir="""_$$^%W1DIR_""">",!
   D DIVCMNT(NOM)
  W "</div>",!
  ;
  D DAFBODY(NOM)
  ;
  D SHOWTOT(NOM)
ET ;
  W "</table>",!
 Q
 ;
 ;
DAFBODY(NOM) ;
 N (JB,%ARG,SPK,DAT,NOM,NUMBER,SQNC,SSUM10,SSUM20,MPRT)
 ;
 I '$D(NOM) S NOM=0
 S (SSUM10,SSUM20,SQNC)=0
 ;
 W "<br /><br />",!
 W "<table id=""TblTk"" dir="""_$$^%W1DIR_""" width=""98%"" border=""1"" cellspacing=""0"" cellpadding=""3"" >",!
  W "<thead class=""hdfix"" >",!
  W "<tr>"
  W " <th width=""18%"">"_$$^%W1DICT("CODE")_"</th>",!
  W " <th width=""20%"">"_$$^%W1DICT("ITEMNAME")_"</th>",!
  W " <th width=""9%"">"_$$^%W1DICT("EM")_"</th>",!
  W " <th width=""7%"">"_$$^%W1DICT("PRICE")_"</th>",!
  W " <th width=""8%"">"_$$^%W1DICT("QNCOMP")_"</th>",!
  W " <th width=""8%"">"_$$^%W1DICT("SALES10")_"</th>",!
  W " <th width=""8%"">"_$$^%W1DICT("SALES20")_"</th>",!
  W "</tr>",!
  W "</thead>",!
  ;
  D GLTMP
  ;
  D
  .N I,I1,N1 S I=0,N1=""
  .N GLTMP D GLTMP
  .N N S N="" F  S N=$O(@GLTMP@(N)) Q:N=""  S I=I+1,N1=N D LINE(0,N)
  Q
 ;
 ;
DIVCMNT(NOM) ;
  N COMMENT S COMMENT=""
  W "<table dir="""_$$^%W1DIR_""" width=""90%"" border=""0"" cellspacing=""0"">",!
  ;
  I $G(PRV),$$PRINT G ETB
  ;
  W " <tr>",!
  I '$$PRINT D 
  .W "<td width=""3%"">",!
  . S %W1PCEX("NOHD")=""
  . S %W1PCEX("NOHD1")=""
  . D DIVEXC^%W1PC1("W4TKDOC","%W1PCEX")
  .W "</td>"
  .
  .W "<td width=""3%"">",!
  . W "&nbsp;"
  .W "</td>"
  .W "<td width=""3%"">",!
  . D FND
  .W "</td>"
  .W "<td width=""50%"">&nbsp;</td>",!
  .W "<td>"
  . W $$^%W1DICT("COLELHZMH")_" "
  . W "<input type=""checkbox"" style=""display:block"" id=""hzmh"" "
  .  W "onClick=""ClickHzMh()"" "_$S($G(%ARG("HZMH")):"checked=""checked"" ",1:"")
  . W ">"
  .W "</td>",!
  ;
  W "<td width=""4%""></td>",!
  W " </tr>",!
ETB ;
  W "</table>",!
 Q
 ;
ONKEYPRESS ;
 S ONKEYPRESS=" onKeyPress=""OnKeyPress(event,'"_I_"','"_NOM_"')"" "
 Q
 ;
READONLY(NOM)
 S NOM=$G(NOM)
 N TX S TX=""
 I $$NOTEDIT(NOM) S TX=" readonly=""readonly"" "
 ;
 S TX=TX_" style=""color:black"
 S TX=TX_";background-color:#eaeaea"
 S TX=TX_""""
 Q TX
 ;
 ;
NOTEDIT(NOM) Q 0
 ;
 ;
FINDIT ;
 W $$^%W1DICT("ITEMNUMBER") W $$NBSP^%L1FRM(2)
 W "<input id=""findItem"" type=""text"" size=""8"" "
 W " onKeyPress=""FindItemEnter(event)"" "
 W " onClick=""this.select()"" />"
 W "&nbsp;"
 W "<input type=""button"" id=""fnditbtn"" value="""_$$^%W1DICT("SEARCH")_""" "
  W " onClick=""FindItem()"" "
 W ">",!
 Q
 ;
 ;
LINE(NOM,I) ;
 N ONKEYPRESS D ONKEYPRESS
 N PRM S PRM=NOM_";"_I
 N A S A=$G(@GLTMP@(I))
 ;
 I $E(A)="~" D  Q
 .W "<tr><td colspan=""9"" style=""background-color:darkgreen;color:white;font-weight:bold;text-align:center"">"
 . W $E(A,2,200)
 .W "</td></tr>",!
 ;
 W "<tr id=""trid"_I_""" "
 W ">"
 W "<td id=""tdcdid"_I_""" align=""center"" "
  W "  style=""cursor:pointer"" "
  N CD S CD=$$CODE(NOM,I)
  I CD'?.P W "onClick=""ShowItemCard('"_CD_"','ifr',self,'&VIEW=1&BACK=1')"" "
 W ">"_$$INPCODE(PRM) W "</td>",!
 ;
 W "<td id=""tdnmid"_I_""" align=""center"">"_$$INPNAME(PRM)_"</td>",!
 ;
 W " <td align=""center"">"
  W $$INPEM(PRM)
 W "</td>",!
 ;
 W " <td align=""center"">"_$$INPPRC(PRM)_"</td>",!
 ;
 N QNC,QNR S QNC=$$QNCOMP(NOM,I)
 S SQNC=SQNC+QNC
 W " <td align=""right"" dir=""LTR"" id=""qncomp"_I_""" "
 W " style=""cursor:pointer"" "
 W " onClick=""ShowItemHist('"_$$CODE(NOM,I)_"','"_DAT_"')"" "
 W " >&nbsp;"_$$RKV(QNC)_"&nbsp;</td>",!
 ;
 D TDLTR W ">"
  S SUM10=$$CDQN(CD,10)
  S SSUM10=SSUM10+SUM10
  W "&nbsp;"_SUM10_"&nbsp;"
  ;;W "CD="_CD_"  QN10="_$$CDQN(CD,10),! H 1 ; ***
 W "</td>",!
 ;
 D TDLTR W ">"
  S SUM20=$$CDQN(CD,20)
  S SSUM20=SSUM20+SUM20
  W "&nbsp;"_SUM20_"&nbsp;"
  ;;W "CD="_CD_"  QN20="_$$CDQN(CD,20),! H 1 ; ***
 W "</td>",!
 ;
 W "</tr>",!
 Q
 ;
 ;
SHOWTOT(NOM)
  W "<tr style=""background-color:yellow;font-weight:bold"">"
   D SPACE
   W " <td "_$$INV^%W1ALIGN_">"_$$^%W1DICT("TOTAL")_"&nbsp;</td>"
   D TDLTR W " id=""totqnr""><b>"_SQNC_"</b></td>"
   D TDLTR W " id=""totsumc""><b>"_SSUM10_"</b></td>"
   D TDLTR W " id=""totsumr""><b>"_SSUM20_"</b></td>"
  W "</tr>",!
  Q
 ;
GETSPK(NOM)
 I '$G(NOM) Q $$SPK
 Q $P($G(@$$GL@(NOM)),"\",1)
 ;
SPK(STAM)
 I $G(%ARG("SPK")) Q +%ARG("SPK")
 Q +$$GETP^%W1PRM("SPK")
 ;
GETDEP(NOM)
 I '$G(NOM) Q $$DEP
 Q $P($P($G(@$$GL@(NOM)),"\",3)," ")
 ;
DEP(STAM)
 I $G(%ARG("DEP")) Q +%ARG("DEP")
 Q +$$GETP^%W1PRM("DEP")
 ;
DEPNAME(NOM)
 I '$G(NOM),'$$DEP Q ""
 I '$G(NOM) Q $G(@$$^W4GL("DEP")@($$DEP))
 Q $P($P($G(@$$GL@(NOM)),"\",3)," ",2,20)
 ;
GETDAT(NOM)
 Q $$SPA^%L1FRM($$GETP^%W1PRM("DAT"))
 ;
GETDOC(NOMDOC) ;
 Q "ITK"
 ;
GETPRMAM(STAM)
 Q $$GET^%W1PRM("PRMAM")
 ;
 ;
GL(STAM) ;
 Q $$^W4GL("W4IDK")
 ;
GLTMP ;
 S GLTMP=$$^W4MAIN("TMPHBK")
 Q
 ;
GLTMPA ;
 S GLTMPA=$$^W4MAIN("TMPA")
 Q
 ;
 ;
GET(NOM,SH,NRZ)
 N GL,GLTMP
 S GL=$$GL
 D GLTMP
 N VL
 N SH0 S SH0=0 I NOM S SH0=$$COLST(NOM)
 ;;I '$G(NOM)!'$$SHOW!(NOM&(SH>SH0)) D  Q VL
 D  Q VL
 .S VL=$P($G(@GLTMP@(SH)),"\",NRZ)
 ;
 ;;S VL=$P($G(@GL@(NOM,SH)),"\",NRZ)
 Q VL
 ;
 ;
CODE(NOM,SH) ;
 Q $$GET(NOM,SH,1)
 ;
NAME(NOM,SH) ;
 Q $$GET(NOM,SH,2)
 ;
EM(NOM,SH) ;
 Q $$GET(NOM,SH,7)
 ;
PRC(NOM,SH) ;
 Q $J($$GET(NOM,SH,3),2,2)
 ;
 ;
QNCOMP(NOM,SH) ;
 N QN
 S QN=$$GET(NOM,SH,4)
 I QN["." Q $J(QN,2,2)
 Q QN
 ;
SUM10(CD) ;
 N SUM10
 S SUM10=0
 Q SUM10
 ;
SUM20(CD) ;
 N SUM20
 S SUM20=0
 Q SUM20
 ;
LASTNOM(STAM)
 Q $O(@GL@(999999),-1)
 ;
 ;
SPKNAME(NOM) ;
 N SPK S SPK=$$GETSPK(NOM)
 Q $$NAME^W4SPK(SPK)
 ;
AHMAM(NOM) ;
 I '$G(NOM) Q $G(@$$^W4PRM@("MAM"))
 N AHMAM S AHMAM=$P($G(@$$GL@(NOM)),"\",5)
 I AHMAM="" Q $G(@$$^W4PRM@("MAM"))
 Q AHMAM
 ;
PRMAM(NOM) ;
 Q 0
 ;
HRA(NOM) ;
 N HRA,GLTMP D GLTMP
 I '$G(NOM) Q $P($G(@GLTMP),"\",9)
 Q $P($G(@$$GL@(NOM)),"\",9)
 ;
DIRNAME()
 Q $$DIRNAME^W3PRM
 ;
SHOWNAME(NAME) ;
 I $$DIRNAME="RTL" Q $$H2U^%L1FRM(NAME)
 Q NAME
 ;
NUM(RKV)
 I RKV?."0"."."."0" Q "&nbsp;"
 Q RKV
 ;
SPACE D TDN,TDN,TDN
 Q
 ;
 ;
INIT ;
 D ^%W1ARG,^W3CSS,GLTMP
 I $G(FIRST) K @GLTMP
 D PUT^%W1PRM("SPK",$G(SPK))
 D PUT^%W1PRM("DEP",$G(DEP))
 D PUT^%W1PRM("DAT",$$SPA^%L1FRM($G(DAT)))
 D PUT^%W1PRM("DOC","ITK")
 S $P(@GLTMP,"\")=$G(SPK)
 S $P(@GLTMP,"\",2)=$G(SPK1)
 S $P(@GLTMP,"\",4)=$G(DAT)
 Q
 ;
 ;
SHOW(STAM) ;
 I $G(%ARG("SHOW")) Q 1
 Q 0
 ;
PRINT(STAM) ;
 I $G(%ARG("PRINT")) Q 1
 Q 0
 ;
VIEWONLY(STAM) ;
 I $G(%ARG("VIEWONLY")) Q 1
 Q 0
 ;
HOW(STAM) ;
 I $$IDKSUG Q 2
 I $G(%ARG("HOW")) Q $G(%ARG("HOW"))
 Q 0
 ;
IDKSUG()
 Q $G(@$$^W4GL("W3PRM")@("IDKSUG"))
 ;
 ;
FRMLN(NOM,N,CD) ;
 N MH,IND,NM,QNR,IND
 I '$G(NOM) S MH=$J($$MLMHER^W4MLPRT(CD),2,2)
 I $G(NOM) S MH=$P($G(@$$GL@(NOM,N)),"\",3)
 S NM=$$MLNAME^W4MLPRT(CD)
 N DT S DT=$$^%L1DC(DAT,3) ;;-1
 ;
 D GLTMPA
 ;
 D  ; --- ABC SORT
 .N J
 .S IND=$$INV^%L1FRM(NM)
 .S IND=$$ENG^%L1FRM(IND,10)
 .N SUGP S SUGP=$$MLSUGP^W4MLPRT(CD)
 .S SUGP=$J(SUGP,7)
 .I $$IDKSUG S IND=SUGP_"^"_IND_"^"_$J(CD,8)
 .I '$$IDKSUG S IND=IND_"^"_$J(CD,8)
 .S QNC=$$QNC(CD,DT)
 .
 .S SUM10=$$CDQN(CD,10)
 .S SUM20=$$CDQN(CD,20)
 .S @GLTMPA@(IND)=CD_"\"_NM_"\"_MH_"\"_QNC_"\"_SUM10_"\"_SUM20_"\1"
 Q
 ;
 ;
QNC(CD,DT) ;
 N QN S QN=+$$^W4GETMLY(CD,DT)
 I $G(NUMBER) D
 .N GLMLY S GLMLY=$$^W4GL("W4MLY")
 .N HD S HD=$G(@$$^W4GL("W4IDK")@(NUMBER))
 .N SPK S SPK=$P(HD,"\") S:SPK="" SPK=0
 .N QNI S QNI=$G(@GLMLY@(DT,CD,"I",SPK,"ITK",NUMBER))
 .S QN=QN-QNI
 Q QN
 ;
FND ;
  W "<img id=""imgsrc"" src=""w4find.png"" onClick=""SearchText()"" "
  W "style=""cursor:pointer;width:"_$$^W4KF(25)_"px;height:"_$$^W4KF(25)_"px"" />"
 Q
 ;
 ;
TMPA2TMP ;
 N N1 S N1=$O(@GLTMPA@("")) Q:N1=""
 N I S I=0
 N SUGO S SUGO=""
 ;
 S N="" F  S N=$O(@GLTMPA@(N)) Q:N=""  D
 .I $$IDKSUG D 
 ..S SUG=$P(N,"^")
 ..
 ..I SUG'=SUGO D
 ...N SUGP S SUGP=$$SPA^%L1FRM(SUG) S:SUGP="" SUGP=" "
 ...S I=I+1
 ...S @GLTMP@(I)="~"_SUGP_" "_$$H2U^%L1FRM($G(@GLSUGP@(SUGP)))
 ...S SUGO=SUG
 .
 .S I=I+1
 .S @GLTMP@(I)=@GLTMPA@(N)
 ;
 K @GLTMPA
 Q
 ;
 ; 
INPCODE(PRM)
 N NOM,I S NOM=$P(PRM,";"),I=$P(PRM,";",2)
 D ONKEYPRESS
 N ST S ST=""
 N CODE S CODE=$$CODE(NOM,I)
 Q CODE
 ;
INPNAME(PRM) ;
 N NOM,I S NOM=$P(PRM,";"),I=$P(PRM,";",2)
 D ONKEYPRESS
 N NAME,DIRNAME
 S DIRNAME=$$DIRNAME
 N NM S NM=$$NAME(NOM,I)
 I NM?.P D
 .N CD S CD=$$CODE(NOM,I)
 .I $L(CD) S NM=$$MLNAME^W4MLPRT(CD)
 S NAME=$$SHOWNAME(NM)
 Q NAME
 ;
INPEM(PRM)
 N NOM,I S NOM=$P(PRM,";"),I=$P(PRM,";",2)
 D ONKEYPRESS
 N ST S ST=""
 N VL S VL=+$$GET(NOM,I,7) S:'VL VL=1
 N GLMLEM S GLMLEM=$$^W4GL("MLMIDA")
 ;
 N ZN S ZN=$G(@GLMLEM@(VL))
 I ZN="" S ST="&nbsp;" Q
 S ST=$$H2U^%L1FRM(ZN)
 ; 
 Q ST 
 ;
 ;
INPPRC(PRM) ;
 N NOM,I S NOM=$P(PRM,";"),I=$P(PRM,";",2)
 Q $$NUM($$PRC(NOM,I))
 ;
INPQNC(PRM) ;
 N NOM,I S NOM=$P(PRM,";"),I=$P(PRM,";",2)
 D ONKEYPRESS
 N ST
 ;
 N QN S QN=$$QNCOMP(NOM,I)
 S ST=""
 I QN<0 S ST="<span style=""color:red"">"
 S ST=ST_$$NUM(QN)
 I QN<0 S ST=ST_"</span>"
 Q ST
 ;
 ;
CDQN(CD,DAYS)
 N QN S QN=+$G(MPRT(DAYS,CD))
 Q QN
 ;
SUM(DAYS) ; 
 N (JB,%ARG,DAYS,MPRT)
 S DT1=+$H
 S DT2=DT1+DAYS-1
 S GLEZM=$$GLEZM^W4SETMLY
 ;
 F DT=DT1:1:DT2 D 
 .S HZ="" F  S HZ=$O(@$$^W4GL("W4LINKD")@(DT,HZ)) Q:HZ=""  I $$HZM^W4MSL(HZ) D
 ..I $$^W4HZMH(HZ),'$G(%ARG("HZMH")) Q
 ..S N1="" F  S N1=$O(@$$^W4ORD@(HZ,N1)) Q:N1=""  I N1 D 
 ...S ST=$G(^(N1)) 
 ...S PAR=$P(ST,"\") Q:'PAR
 ...S KPAR="K"_PAR
 ...I $D(@GLEZM@(KPAR))<10 Q
 ...
 ...S QN=$P(ST,"\",5) Q:'QN
 ...D KPARQN(KPAR,QN,DAYS)
 ...
 ...S N2="" F  S N2=$O(@$$^W4ORD@(HZ,N1,N2)) Q:N2=""  I N2 D 
 ....I $D(^(N2))<10 D  Q
 .....S ST2=$G(^(N2))
 .....S QNT2=$P(ST2,"\",3)
 .....I QNT2["*" S QNT2=$P(QNT2,"*")*$P(QNT2,"*",2)
 .....E  S QNT2=QNT2*QN
 .....D KPARQN("K"_N2,QNT2,DAYS)
 ....
 ....S N3="" F  S N3=$O(@$$^W4ORD@(HZ,N1,N2,N3)) Q:N3=""  I N3 D
 .....S ST3=$G(^(N3))
 .....S CD3=$P(ST3,"\") Q:'CD3
 .....S QNT3=$P(ST3,"\",3) S:'QNT3 QNT3=1
 .....S QNT3=QN*QNT3
 .....D KPARQN("K"_CD3,QNT3,DAYS)
 Q
 ;
 ;
KPARQN(KPAR,QN,DAYS)
 N PRTM,STM,QNM,KF
 S PRTM="" F  S PRTM=$O(@GLEZM@(KPAR,PRTM)) Q:PRTM=""  D
 .S STM=$G(^(PRTM))
 .I $G(%ARG("DEP")),$$MLDEP^W4MLPRT(PRTM)'=%ARG("DEP") Q
 .S QNM=$P(STM,"\",4)
 .S KF=1
 .S QNM=QNM*QN*KF 
 .S MPRT(DAYS,PRTM)=$G(MPRT(DAYS,PRTM))+QNM
 .
 .I $D(@GLEZM@(PRTM))>9,'$D(@GLEZM@(PRTM,PRTM)) D
 ..D KPARQN(PRTM,QNM,DAYS)
 Q
 ;
RKV(VL)
 I VL<0 Q "<span style=""color:red"">"_VL_"</span>"
 Q VL
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
