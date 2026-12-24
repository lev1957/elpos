W3HZGLK ; [ 08.07.26 13:22 ] [ 03.06.25 11:15 ] [ 08.08.22 13:43 ] 
 N (JB,%ARG,%REM) D ^%L1TS
 D KILL^%W3DEB("W3HZGLK")
 D PUT^%W3DEB("W3HZGLK","%ARG=[%ARG")
 I $G(JB)="" W " JB number is not defined ! " Q
 S MSD=$G(%ARG("MSD"))
 I 'MSD S MSD=$$GET^%W1PRM("MSD")
 I 'MSD,'$G(%ARG("MSDR")) W " Restaurant number is not defined ! " Q
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 ;
 D BUT
 ;
 D HEADER
 ;
 W "<br>",!
 S PG=1,RL=38
 D KOT
 ;
 S I=0,K=0,LK=""
 ;
 K @$$^W4MAIN("VRM1")
 I $G(%ARG("TZ")) D  D:$L(LK) HZGLK(LK) G BUT
 .N IND S IND=""
 .F  S IND=$O(@$$^W4MAIN("VRM")@(IND)) Q:IND=""  S N=$G(^(IND)) I +$$TZ^W4L(N)=+%ARG("TZ") S LK=N Q
 ;
 S MELKH=$TR($$SPA^%L1FRM($G(%ARG("MELKH"))),"-","")
 S ADLKH=$TR($$SPA^%L1FRM($G(%ARG("ADLKH"))),"-","")
 S SLKH1=$$SRCH($G(%ARG("LKH1")),"H")
 S SIR=$$SRCH($G(%ARG("IR")),"H")
 S SSTREET=$$SRCH($G(%ARG("STREET")),"H")
 S SCOMP=$$SRCH($G(%ARG("COMP")),"H")
 S STEL=$$SRCH($G(%ARG("TEL")),"TEL")
 S SPELE=$$SRCH($G(%ARG("PELE")),"TEL")
 S SCITY=$$SRCH($G(%ARG("CITY")),"H")
 S SHOME=$$SRCH($G(%ARG("HOME")))
 S SFLAT=$$SRCH($G(%ARG("FLAT")))
 ;
 D PUT^%W3DEB("W3HZGLK","SLKH1=SLKH1 & SIR=SIR & STEL=STEL& SCITY=SCITY")
 ;
 S FLEX=$$FLCSV("L")
 ;
 O FLEX:(NEWVERSION:WRITE)
 U FLEX
 S HD="gewl 'qn,gewl my,dxag,t.g,l""`ec,'lh,ciip,qwt,zaezk,xir,dveaw,dgpd %"
 S HD1="" F J=1:1:$L(HD,",") S HD1=HD1_$$^%W1D2U($P(HD,",",J))_","
 S HD1=$E(HD1,1,$L(HD1)-1)
 W HD1,!
 U 0
 ;
 S IND="" F  S IND=$O(@$$^W4MAIN("VRM")@(IND)) Q:IND=""  D
 .S N=$G(^(IND))
 .I MELKH,$TR(N,"-","")<MELKH Q
 .I ADLKH,$TR(N,"-","")>ADLKH Q
 .S LKH1=$$LKH^W3L(N)
 .I $G(%ARG("VALID"))=1,'$$MAZAV^W4L(N) Q
 .I $G(%ARG("VALID"))=2,$$MAZAV^W4L(N) Q
 .I $G(%ARG("CREDONLY")),'$$ISCR^W4L(N) Q
 .S OK=1
 .
 .I SLKH1'?." " D  Q:'OK
 ..I LKH1'[SLKH1 S OK=0
 .I $G(%ARG("SUGL")),$$SUGL^W4L(N)'=%ARG("SUGL") Q
 .
 .S IR=$$IR^W3L(N)
 .;;S IR=$$W4CITY(IR)
 .I SIR'?." " D  Q:'OK
 ..I IR'=SIR S OK=0
 .
 .I $L(STEL) D  Q:'OK
 ..S TELA=$TR($$TELA^W3L(N),"-","")
 ..I TELA=STEL Q
 ..S TELB=$TR($$TELB^W3L(N),"-","")
 ..I TELB=STEL Q
 ..S PELE=$TR($$PELE^W3L(N),"-","")
 ..I PELE'=STEL S OK=0
 .
 .I $L(SPELE) D  Q:'OK
 ..S TELA=$TR($$TELA^W3L(N),"-","")
 ..I TELA=SPELE Q
 ..S TELB=$TR($$TELB^W3L(N),"-","")
 ..I TELB=SPELE Q
 ..S PELE=$TR($$PELE^W3L(N),"-","")
 ..I PELE'=SPELE S OK=0
 .
 .S COMP=$$COMP^W3L(N)
 .I $L(SCOMP) D  Q:'OK
 ..I COMP'=SCOMP S OK=0
 .
 .S CITY=$$IR^W4L(N)
 .I $L(SCITY) D  Q:'OK
 ..I CITY'=SCITY S OK=0
 .
 .S STREET=$$KTV^W3L(N)
 .I $L(SSTREET) D  Q:'OK
 ..I STREET[SSTREET S OK=1 Q
 ..N J F J=1:1:$L(SSTREET," ") D
 ...I STREET'[$P(SSTREET," ",J) S OK=0 Q
 .
 .S HOME=$$BAIT^W3L(N)
 .I $L(SHOME) D  Q:'OK
 ..I HOME'=SHOME S OK=0
 .
 .S FLAT=$$DIRA^W3L(N)
 .I $L(SFLAT) D  Q:'OK
 ..I FLAT'=SFLAT S OK=0
 .
 .U 0
 .D HZGLK(N)
 .
 .U FLEX
 .S A=""""_N_""","_$$EX($$LKH^W4L(N),"H")_","_$$EX($$COMP^W4L(N),"H")_","
 .S A=A_$$TZ^W4L(N)_","_$$EX($$EMAIL^W4L(N))_","_$$EX($$TELB^W4L(N))_","
 .S A=A_$$PELE^W4L(N)_","_$$FAX^W4L(N)_","_$$EX($$KTV2^W4L(N),"H")_","_$$EX($$IR^W4L(N),"H")_","
 .S A=A_$$SUGL^W4L(N)_","_$$AH^W4L(N)
 .W A,!
 .U 0
 ;
 C FLEX
 ;
 W "</table>",!
 W "</div>",!
 W "<br />",!
 W "<br />",!
 D BUT 
 Q
 ;
BUT ;
 W "<div id=""divbut"" dir="""_$$^%W1DIR_""" align=""center"">",!
 ;
 I '$$DLV^W4DLVCSR D
 .W "<table dir="""_$$^%W1DIR_""">",!
 .W "<tr><td>"
 . D ^W4BUTTON("Print",$$^%W1DICT("PRINT"),"Print()","color:green")
 .W "</td>"
 .
 .W "<td>&nbsp;</td>"
 .
 .I $$LPTMDB D
 ..W "<td>"
 .. D ^W4BUTTON("Mdb",$$^%W1DICT("MDBPC"),"Mdb()","color:blue")
 ..W "</td>"
 .
 .W "<td>"
 . D ^W4BUTTON("Back",$$^%W1DICT("BACK"),"Back()","color:red")
 .W "</td>"
 ;
 I $$DLV^W4DLVCSR D   ;-- HIPUS FROM MISHLOHIM
 .W "<table dir="""_$$^%W1DIR_""" border=""1"" width=""10%"" cellpadding=""10"">",!
 .W " <tr style=""height:"_$$^W4KF(60)_"px;background-color:white;cursor:pointer"" >"
 . D BTN^W3ORDDET("Back",$$^%W1DICT("BACK"),"Back()","background-color:red;color:white;font-size:"_$$^W4KF(18))
 ;
 W " </tr>",!
 W "</table>",!
 ;
 W "</div>",!
 ;
 Q
 ;
 ;
HZGLK(N) ;
 S I=I+1
 S K=K+1
 I K>RL D
 .W "</table>",!
 .W "<br>",!
 .D PGBREAK
 .S PG=PG+1
 .W "<span width=""96%"" "_$$INV^%W1ALIGN_">"_$$^%W1DICT("PAGE")_" "_PG_"</span>",!
 .D KOT S PG=PG+1
 .S K=0
 ;
 S @$$^W4MAIN("VRM1")@(N)=N
 ;
 W "<tr"
 ;
 D
 .W " onClick=""OpenCust('"_N_"')"" "
 .W " style=""cursor:pointer"
 .I '$$MAZAV^W4L(N) W ";background-color:pink"
 .I +$$MAZAV^W4L(N)=.5 W ";background-color:lightyellow"
 .W """ "
 I $$DLV^W4DLVCSR W " height="""_$$^W4KF(30)_"px"" "
 W ">"
 W " <td style=""background-color:#fafad2"" width=""5%"" "
 W """>"
 W "     "_I
 W " </td>"
 W " <td "
 I N=$$GET^%W1PRM("CURLKH") W "style=""border:2px solid brown"""
 W ">"
 W "     "_N
 W " </td>"
 W " <td>"
 W "   "_$$RKV($$LKH^W3L(N),"H")
 W " </td>"
 ;
 I '$$NOCOLCOMP D
 .W " <td>"
 .W "   "_$$RKV($$COMP^W3L(N),"H")
 .W " </td>"
 ;
 I '$$NOTZ D
 .W " <td>"
 .W "   "_$$RKV($$TZ^W3L(N))
 .W " </td>"
 ;
 I '$$NOCOLEMAIL D
 .W " <td dir=""LTR"" align=""center"">"
 .W "   "_$$RKV($$EMAIL^W3L(N))
 .W " </td>"
 ;
 I '$$NOCOLTEL1 D
 .W " <td dir=""LTR"" align=""center"">"
 .W "   "_$$RKV($$TELB^W3L(N))
 .W " </td>"
 ;
 I '$$NOCOLTEL2 D
 .W " <td dir=""LTR"" align=""center"">"
 .W "   "_$$RKV($$PELE^W3L(N))
 .W " </td>"
 ;
 I '$$NOCOLADR D
 .W " <td>"
 .W "   "_$$RKV($$KTV2^W3L(N),"H")
 .W " </td>"
 ;
 I '$$NOCOLCITY D
 .W " <td>"
 .W "   "_$$RKV($$IR^W3L(N),"H")
 .W " </td>"
 ;
 I '$$NOISCR D
 .W " <td dir=""LTR"" align=""center"" width=""10%"">"
 .N ISCR S ISCR=$S($$ISCR^W4L(N):"ok",1:"`l")
 .W "   "_$$RKV(ISCR,"H")
 .W " </td>"
 ;
 I '$$NOGDCR D
 .W " <td dir=""LTR"" align=""right"" width=""10%"">"
 .W "   "_$$RKV($J($$GDCR^W4L(N),2,2))
 .W " </td>"
 ;
 I '$$NOGROUP D
 .W " <td align=""right"" width=""10%"">"
 .W "   "_$$RKV($$SUGL1^W4L(N),"H")
 .W " </td>"
 .W " <td dir=""LTR"" align=""center"" "
 .N AH S AH=$$AH^W4L(N)
 .I AH W " style=""color:green;font-weight:bold"" "
 .W " width=""5%"">"
 .W "   "_$$RKV(+$$AH^W4L(N))
 .W " </td>"
 ;
 W "</tr>",!
 Q
 ;
 ;
RKV(RKV,PR) ;
 I $G(RKV)="" Q "&nbsp;"
 I $G(PR)="H" Q $$H2U^%L1FRM(RKV)
 I RKV'<0 Q RKV
 Q "<span style=""color:red"">"_RKV_"</span>"
 ;
EX(RKV,RG) ;
 S RKV=$TR(RKV,","," ")
 I $G(RG)="H" S RKV=$$^%W1D2U(RKV)
 Q RKV
 ;
SRCH(SRCH,PR)
 S SRCH=$$CNWEB^%L1FRM(SRCH) I $L(SRCH) D
 .S SRCH=$$SPA^%L1FRM(SRCH)
 .I $G(PR)="TEL" S SRCH=$TR(SRCH,"-!\/_ ","")
 .I $G(PR)="H" S SRCH=$$INVH^%L1FRM(SRCH)
 Q SRCH
 ;
NOCOLCOMP(STAM) ;
 Q $G(%ARG("NOCOL1"))!$$^W4LKH
 ;
NOTZ(STAM) ;
 Q $G(%ARG("NOCOL2"))
 ;
NOCOLEMAIL(STAM) ;
 Q $G(%ARG("NOCOL3"))
 ;
NOCOLTEL1(STAM) ;
 Q $G(%ARG("NOCOL4"))
 ;
NOCOLTEL2(STAM) ;
 Q $G(%ARG("NOCOL5"))
 ;
NOCOLADR(STAM) ;
 Q $G(%ARG("NOCOL6"))
 ;
NOCOLCITY(STAM) ;
 Q $G(%ARG("NOCOL7"))
 ;
NOISCR(STAM) ;
 Q $G(%ARG("NOCOL8"))
 ;
NOGDCR(STAM) ;
 Q $G(%ARG("NOCOL9"))
 ;
NOGROUP(STAM) ;
 Q $G(%ARG("NOCOL10"))
 ;
 ;
CRVRM(MSDR,MSD) ;
 N (JB,%ARG,MSDR,MSD)
 S MSDR=$G(MSDR)
 S MSD=$G(MSD)
 I 'MSDR,'MSD,$$ONLINE^W4DLVCSR Q
 N I,N
 D KILLVRM
 D GL^W3L S I=0
 ;
 S N=999 F  S N=$O(@GL@(N)) Q:N=""  D
 .I MSD,'$G(MSDR),$D(^[$$^W3MAIN]W3LINKI)>9,'$D(^[$$^W3MAIN]W3LINKI(N,MSD)) Q
 .S OK=1 I MSDR S OK=0 D
 ..N MSD
 ..S MSD="" F  S MSD=$O(^[$$^W3MAIN]W3MSDR(MSDR,MSD)) Q:MSD=""  D:$G(^(MSD))  Q:OK
 ...I $D(^[$$^W3MAIN]W3LINKI(N,MSD)) S OK=1
 .Q:'OK
 .S IND=N
 .I $G(%ARG("SORT")) S IND=$$ABC(N)
 .S @$$^W4MAIN("VRM")@(IND)=N
 .S COMP=$$INVH^%L1FRM($$COMP^W3L(N))
 .I COMP'="" S @$$^W4MAIN("VRMCOMP")@(COMP)=""
 .S CITY=$$IR^W3L(N) I CITY'="" D
 ..S CITY=$$W4CITY(CITY)
 ..S @$$^W4MAIN("VRMCITY")@($$INVH^%L1FRM(CITY))=""
 Q
 ;
 ;
SELCOMP ;
 W "<select id=""comp"">",!
 W "<option value="""">"_$$^%W1DICT("ALLCOMPANIES")_"</option>",!
 N N S N="" F  S N=$O(@$$^W4MAIN("VRMCOMP")@(N)) Q:N=""  D
 .W "<option value="""_$$CLWEB^%L1FRM(N)_""">"_$$H2U^%L1FRM($$INVH^%L1FRM(N))_"</option>",!
 W "</select>",!
 Q
SELCITY ;
 W "<select id=""city"">",!
 W "<option value="""">"_$$^%W1DICT("ALLCITIES")_"</option>",!
 N N S N="" F  S N=$O(@$$^W4MAIN("VRMCITY")@(N)) Q:N=""  D
 .W "<option value="""_$$CLWEB^%L1FRM(N)_""">"_$$H2U^%L1FRM($$INVH^%L1FRM(N))_"</option>",!
 W "</select>",!
 Q
 ;
COL ;
 I '$$^W4LKH D
 .W "<tr><td>"_$$^%W1DICT("COMPANYNAME")_"<td><td><input type=""checkbox"" checked=""checked"" id=""col1"" /></td></tr>",!
 W "<tr><td>"_$$^%W1DICT("TZ")_"<td><td><input type=""checkbox"" id=""col2"" checked=""checked"" /></td></tr>",!
 W "<tr><td>"_$$^%W1DICT("EMAIL")_"<td><td><input type=""checkbox"" id=""col3"" /></td></tr>",!
 W "<tr><td>"_$$^%W1DICT("TEL1")_"<td><td><input type=""checkbox"" id=""col4"" checked=""checked"" /></td></tr>",!
 W "<tr><td>"_$$^%W1DICT("TEL2")_"<td><td><input type=""checkbox"" id=""col5"" checked=""checked"" /></td></tr>",!
 W "<tr><td>"_$$^%W1DICT("ADDRESS")_"<td><td><input type=""checkbox"" id=""col6"" checked=""checked"" /></td></tr>",!
 W "<tr><td>"_$$^%W1DICT("CITY")_"<td><td><input type=""checkbox"" id=""col7"" checked=""checked"" /></td></tr>",!
 W "<tr><td>"_$$^%W1DICT("ISCR")_"<td><td><input type=""checkbox"" id=""col8"" checked=""checked"" /></td></tr>",!
 W "<tr><td>"_$$^%W1DICT("GDCR")_"<td><td><input type=""checkbox"" id=""col9"" checked=""checked"" /></td></tr>",!
 W "<tr><td>"_$$^%W1DICT("CUSTGROUP")_"<td><td><input type=""checkbox"" id=""col10"" checked=""checked"" /></td></tr>",!
 Q
 ;
KILLVRM ;
 K @$$^W4MAIN("VRM")
 K @$$^W4MAIN("VRMCOMP")
 K @$$^W4MAIN("VRMCITY")
 Q
 ;
INIT ;
 D KILLVRM
 I $G(%ARG("MSDR")) D
 .S %W1LNG=$$LNG^W3MSDR(%ARG("MSDR"))
 .D PUT^%W1PRM("LNG",%W1LNG)
 ;
 D ^W3CSS
 ;
 D CRVRM($G(%ARG("MSDR")),$G(%ARG("MSD")))
 ;
 I '$$ONLINE^W4DLVCSR,'$$DLVWEB^W4DLVCSR D  G EIN
 .D GL^W3L N IND
 .S N=999 F  S N=$O(@GL@(N)) Q:N=""  D
 ..S IND=N
 ..I $G(%ARG("SORT")) S IND=$$ABC(N)
 ..M @$$^W4MAIN("VRM")@(IND)=N
 ;
 I $$DLVWEB^W4DLVCSR D CRDLVWEB G EIN
 ;
 ;;I $$ONLINE^W4DLVCSR D
 ;;D CRVRM($G(%ARG("MSDR")),$G(%ARG("MSD")))
 ;
EIN Q
 ;
 ;
HEADER ;
 W "<div dir="""_$$^%W1DIR_""" style="""_$$FONTFM^W3CSS_""">",!
 ;
 I '$G(%ARG("W4LKHED")) D DIVEXC
 ;
 W "<table width=""90%"">",!
 W " <tr style="""_$$FONTFM^W3CSS_""">"
  W " <td width=""30%"" >"
    W $$^%W1DICT("ABCSORT")_" <input type=""checkbox"" id=""Sort"" "
     I +$G(%ARG("SORT"))=1 W " checked=""checked"" "
     W " onClick=""Sort()"" "
    W ">",!
  W "</td>"
 
  W " <td style=""font-size:"_$$^W3FSZ(16)_";text-align:center"">"
    W $$^%W1DICT("CUSTOMERSLIST")
  W " </td>",!
 
  W " <td width=""30%"">&nbsp;</td>",!
 W " </tr>",!
 W "</table>",!
 ;
 I $G(%ARG("SUGL")) D
 .S SUGL=%ARG("SUGL"),SUGL1=$G(@$$^W4GL("SUGL")@(SUGL))
 .W "<span style="""_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(12)_""">"
 . W $$^%W1DICT("CUSTGROUP")_" "_SUGL_" <b>"_$$H2U^%L1FRM(SUGL1)_"<b>"
 .W "</span>",!
 .W "<br>",!
 ;
 I $G(%ARG("LKH")) D
 .S LKH=%ARG("LKH"),LKH1=$G(@$$^W4GL("LKH")@(LKH))
 .W "<span style="""_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(12)_""">"
 . W $$^%W1DICT("CUSTOMER")_" "_LKH_" <b>"_$$H2U^%L1FRM(LKH1)_"<b>"
 .W "</span>",!
 .W "<br>",!
 ;
 I $G(%ARG("CITY"))'="" D
 .W "<span style="""_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(12)_""">"
 . W $$^%W1DICT("CITY")_" : <b>"_$$H2U^%L1FRM($$INVH^%L1FRM(%ARG("CITY")))_"<b>"
 .W "</span>",!
 .W "<br>",!
 ;
 I $G(%ARG("COMP"))'="" D
 .W "<span style="""_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(12)_""">"
 . W $$^%W1DICT("COMPANY")_" : <b>"_$$H2U^%L1FRM($$INVH^%L1FRM(%ARG("COMP")))_"<b>"
 .W "</span>",!
 .W "<br>",!
 ;
 I $G(%ARG("VALID"))=1 D
 .W $$^%W1DICT("VALIDCUSTOMERS")
 I $G(%ARG("VALID"))=2 D
 .W $$^%W1DICT("NOVALIDCUSTOMERS")
 ;
 W "<br>",!
 ;
 W "</div>",!
 Q
 ;
 ;
KOT ;
 W "<table dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" style=""background-color:white;color:black;font-size:"_$$^W3FSZ(10)_""" width=""98%"">",!
 W " <tr id=""trth"" style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
    W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)
 W """ >"
 W "  <th>"_$$^%W1DICT("ORDINALNUMBER")_"</th>"
 W "  <th>"_$$^%W1DICT("CUSTOMNUMBER")_"</th>"
 W "  <th width=""25%"">"_$$^%W1DICT("CUSTOMNAME")_"</th>"
 I '$$NOCOLCOMP D
 .W " <th width=""20%"">"
 .W "  "_$$^%W1DICT("COMPANYNAME")
 .W " </th>"
 I '$$NOTZ D
 .W " <th>"
 .W "  "_$$^%W1DICT("TZ")
 .W " </th>"
 I '$$NOCOLEMAIL D
 .W " <th>"
 .W "  "_$$^%W1DICT("EMAIL")
 .W " </th>"
 I '$$NOCOLTEL1 D
 .W " <th>"
 .W "  "_$$^%W1DICT("TEL1")
 .W " </th>"
 I '$$NOCOLTEL2 D
 .W " <th>"
 .W "  "_$$^%W1DICT("TEL2")
 .W " </th>"
 I '$$NOCOLADR D
 .W " <th width=""20%"">"
 .W "  "_$$^%W1DICT("ADDRESS")
 .W " </th>"
 I '$$NOCOLCITY D
 .W " <th width=""10%"">"
 .W "  "_$$^%W1DICT("CITY")
 .W " </th>"
 I '$$NOISCR D
 .W " <th>"
 .W "  "_$$^%W1DICT("ISCR")
 .W " </th>"
 I '$$NOGDCR D
 .W " <th>"
 .W "  "_$$^%W1DICT("GDCR")
 .W " </th>"
 I '$$NOGROUP D
 .W " <th>"
 .W "  "_$$^%W1DICT("CUSTGROUP")
 .W " </th>"
 .W " <th>"
 .W "  "_$$^%W1DICT("DISCPERCENT")
 .W " </th>"
 W "</tr>"
 Q
 ;
 ;
PGBREAK ;
 W "<p style=""page-break-before:always"">",!
 Q
 ;
ABC(N) ;
 D GL^W3L
 N NM S NM=$$LKH^W3L(N)
 Q $$^W4ABCIND(N,NM)
 ;
LPTMDB(STAM) ;
 Q $G(@$$^W4PRM@("MDBLK"))
 ;
MDBPC(JB,GL) ;
 I $G(GL)="" S GL=$$^W4MAIN("VRM1")
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 N PRINT,IND,N
 S PRINT=$$LPTMDB Q:'$L(PRINT)
 S IND="" F  S IND=$O(@GL@(IND)) Q:IND=""  D
 .S N=$G(^(IND)) I 'N S N=IND
 .I $G(@$$^W4GL("P1EZL")@(N)) Q
 .D MDBBG^W4MDBPC(PRINT)
 . D PCMDB(PRINT,"ceakl")
 . D PCMDB(PRINT,$$LKH^W4L(N))
 . D PCMDB(PRINT,$$KTV2^W4L(N))
 . D PCMDB(PRINT,$$MIKUD^W4L(N)_" "_$$CITY^W4L(N))
 .D CLSNBC^W4MDBPC(PRINT)
 Q
 ;
PCMDB(PRINT,TXT) ;
 D PC^W4MDBPC(PRINT,TXT)
 Q
 ;
DIVEXC ;
 W "<div width=""100%"" id=""excel"" dir="""_$$^%W1DIR_""" "_$$^%W1ALIGN_">",!
 N FLCSV,FLTXT,DIR,FL,COD
 S FLCSV=$$FLCSV("W")
  ;
 W "<table>"
  W "<tr>"
   W "<td>",!
    W "<a href="""_FLCSV_"""><img src=""w3excel.png"" > "_FL_".csv</a>",!
   W "</td>"
   ;
   W "<td width=""15%"">&nbsp;</td>"
   ;
   W "<td>"
    W " <img id=""imgsrc"" src=""w4find.png"" onClick=""SearchText()"" "
    W " style=""cursor:pointer;width:"_$$^W4KF(25)_"px;height:"_$$^W4KF(25)_"px"" />"
   W "</td>"
  W "</tr>",!
 W "</table>",!
 ;
 W "</div>",!
 ;
 Q
 ;
 ;
FLCSV(PR) ; 
 N COD,DIR,IND
 S COD="W3HZGLK"
 S DIR=""
 I $G(PR)="L" S DIR=$$DIRL^%W1PCEX
 I $G(PR)="W" S DIR=$$DIRWEB^%W1PCEX
 S IND=COD_$$^W4MYDVN
 S FL=COD_$$^W4MYDVN ;;_"_"_$O(@$$^W4MAIN("TMPCSV")@(IND,"csv",9999999),-1)
 S FLCSV=DIR_FL_".csv"
 Q FLCSV
 ;
CRDLVWEB ;
 I $G(%ARG("MSDR")),'$G(%ARG("MSD")) D  Q
 .N MSD,MSDR,IND,N S MSDR=$G(%ARG("MSDR")) 
 .S MSD="" F  S MSD=$O(^[$$^W3MAIN]W3MSDR(MSDR,MSD)) Q:MSD=""  D
 ..N UCI S UCI=$G(^[$$^W3MAIN]UCI(MSD)) Q:UCI=""
 ..S N=999 F  S N=$O(^[UCI]LKH(N)) Q:N=""  D
 ...S IND=N
 ...I $G(%ARG("SORT")) S IND=$$ABC(N)
 ...S @$$^W4MAIN("VRM")@(IND)=N
 ;
 I $G(%ARG("MSDR")),'$G(%ARG("MSD")) D  Q
 .N MSD,MSDR,IND,N S MSDR=$G(%ARG("MSDR")),MSD=%ARG("MSDR")
 .N UCI S UCI=$G(^[$$^W3MAIN]UCI(MSD)) Q:UCI=""
 .S N=999 F  S N=$O(^[UCI]LKH(N)) Q:N=""  D
 ..S IND=N
 ..I $G(%ARG("SORT")) S IND=$$ABC(N)
 ..S @$$^W4MAIN("VRM")@(IND)=N
 Q
 ;
W4CITY(CITY) ; 
 N OK S OK=0
 N N1 S N1="" F  S N1=$O(@$$^W4GL("W4CITY")@(N1)) Q:N1=""  D  Q:OK
 .I $D(@$$^W4GL("W4CITY")@(N1,CITY)),$G(@$$^W4GL("W4CITY")@(N1))'="" D
 ..S CITY=$G(@$$^W4GL("W4CITY")@(N1)) S OK=1
 ;
 Q CITY 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
