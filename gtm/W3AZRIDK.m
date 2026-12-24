W3AZRIDK ; [ 15.12.26 13:57 ] [ 27.03.26 13:03 ] [ 27.07.22 11:09 ] 
 N (JB,%ARG,SRCH)
 I '$D(JB) W " JB number is not defined ! " Q
 Q:$G(%ARG("SHOW"))=0
 ;
 I '$D(%ARG("MSD")) W " Restaurant number is not defined ! " Q
 I '$D(%ARG("NIR")) W "A city code is not defined ! " Q
 ;
 I $$MSDR^W4PRM=8005 D PUT^%W1PRM("MSDR",8004) ; *** 27.03.26
 ;
 D W3AZR
 ;
 S NIR=%ARG("NIR")
 S IRI=$$IRI(%ARG("NIR"))
 Q:IRI=""
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""" ",!
  I $$^W4TABLET=2 W "style=""overflow-x:auto"" "
 W ">",!
 ;
 I $$POLYGON^W4PRM,$$PLGNNOTEXIST D  Q
 .W "<span style=""font-size:"_$$^W3FSZ(14)_""" >"
 .  W $$^%W1DICT("PAINTDISTRICTFIRST")
 .W "</span>",!
 ;
 W "<br />",!
 ;
 W "<span>"_$$^%W1DICT("DLVDEFAULTTIME")
  W $$NBSP^%L1FRM(3)
  W "<select id=""dflt"">"
   F I=5:5:180 D
   .W "<option "
   . I +I=+$G(@$$^W4PRM@("TIMEHZ")) W " selected=""selected"" "
   .W ">"_I_"</option>",!
  W "</select>",!
 W "</span>",!
 W "<br><br>",!
 ;
 W "<table id=""TblAzr"" dir="""_$$^%W1DIR_""" border=""1"""
  W " cellspacing=""0"" width=""94%"">",!
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
 I '$$POLYGON^W4PRM W "<th width=""7%"">&nbsp;</th>"
 W "<th width=""8%"">"_$$^%W1DICT("DISTRICTCODE")_"</th>"
 W "<th width=""25%"">"_$$^%W1DICT("DISTRICTNAME")_"</th>"
 W "<th width=""12%"">"_$$^%W1DICT("DLVPAY")_"</th>"
 W "<th width=""12%"">"_$$^%W1DICT("DLVTIME")_"</th>"
 W "<th width=""12%"">"_$$^%W1DICT("DELDLVPAY")_"</th>"
 W "<th width=""12%"">"_$$^%W1DICT("PRICEMINIMUM")_"</th>"
 ;
 I $$POLYGON^W4PRM,$$MSDR^W4PRM,'$$MM^W4PRM D
 .W "<th width=""12%"">"_$$^%W1DICT("SNIFIM")_"</th>"
 ;
 W "<th width=""12%"">"_$$^%W1DICT("DISTRICTACTIVE")_"</th>"
 W "<th>"_$$^%W1DICT("CHANGED")_"</th>"
 W "</tr>",!
 ;
 N N,I
 S N="",I=0 F  S N=$O(@W3AZR@(N)) Q:N=""  I N D
 .W "<tr>" S I=I+1
 .
 .I '$$POLYGON^W4PRM D
 ..W "<td align=""center"">"
 .. W "<span style=""font-size:"_$$^W3FSZ_";color:green;cursor:pointer"""
 .. W " onClick=""InsertRow('"_N_"')""> + </span><br />"
 .. W "<span style=""color:red;cursor:pointer;font-size:"_$$^W3FSZ(18)_""""
 .. W " onClick=""DeleteRow('"_N_"')"" > - </span></td>"
 .
 .W "<td id=""cd"_N_""">&nbsp;"_N_"&nbsp;</td>"
 .
 .W "<td align=""center"">"
 . W "&nbsp;<input id=""name"_N_""" type=""text"" size=""24"" maxlength=""24"""
 . W " value="""_$$NAME(IRI,N)_""" onChange=""OnChange('"_N_"')"""
 . W " onKeyPress=""OnKeyPressNm("_N_")"" />&nbsp;</td>"
 .
 .W "<td align=""center"">"
 . W "<input id=""dlvp"_N_""" type=""text"" size=""6"" maxlength=""6"""
 .  W " value="""_$$DLVPAY(IRI,N)_""" onFocus=""this.select()"""
 .  W " onChange=""OnChange('"_N_"')"" onKeyPress=""OnKeyPressNm("_N_")"""
 . W " />"
 .W "</td>"
 .
 .W "<td align=""center"">&nbsp;"
 . W "<input id=""dlvtm"_N_""" type=""text"" size=""6"" maxlength=""6"""
 .  W " value="""_$$DLVTM(IRI,N)_""" onFocus=""this.select()"""
 .  W " onChange=""OnChange('"_N_"')"" onKeyPress=""OnKeyPressNm("_N_")"""
 . W " />"
 .W "</td>"
 .
 .W "<td align=""center"">&nbsp;"
 . W "<input id=""dlvcnc"_N_""" type=""text"" size=""6"" maxlength=""6"""
 .  W " value="""_$$DLVCNC(IRI,N)_""" onFocus=""this.select()"""
 .  W " onChange=""OnChange('"_N_"')"" onKeyPress=""OnKeyPressNm("_N_")"""
 . W " />"
 .W "</td>"
 .
 .W "<td align=""center"">&nbsp;"
 . W "<input id=""mhmin"_N_""" type=""text"" size=""6"" maxlength=""6"""
 .  W " value="""_$$MHMIN(IRI,N)_""" onFocus=""this.select()"""
 .  W " onChange=""OnChange('"_N_"')"" onKeyPress=""OnKeyPressNm("_N_")"""
 . W " />"
 .W "</td>"
 .
 .I $$POLYGON^W4PRM,$$MSDR^W4PRM,'$$MM^W4PRM D
 ..W "<td align=""center"" width=""20%"">&nbsp;"
 .. W $$SHOWSNIFIM(N)
 ..W "</td>"
 .
 .S CHECKED=1,DIS=0
 .I $$AZRSHOW(IRI,N)=0 S CHECKED=0,DIS=0
 .
 .W "<td align=""center"">"
 . W "<input name=""show"" type=""checkbox"" id=""show"_N_""""
 . I CHECKED W " checked=""checked"""
 . I DIS W " disabled=""disabled"" "
 . W " onClick=""OnChange('"_N_"')"" />"
 .W "</td>"
 .
 .W "<td align=""center"">"
 . W "<input name=""chn"" id=""chn"_N_""" type=""checkbox"""
 . W " disabled=""disabled"" />"
 .W "</td>"
 .
 .W "</tr>",!
 ;
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
SAVE(PRM) ;
 S PRM=$$CLEAR^%L1FRM(PRM)
 D PUT^%W3DEB("W3AZRIDK-SAVE","PRM=PRM")
 D W3AZR
 N CD,NM,MH,DESC,GR,SHOW
 S NIR=$P(PRM,";",1) I NIR="" Q 0
 S CD=$P(PRM,";",2) I CD="" Q 0
 S IRI=$$IRI(NIR) Q:IRI="" 0
 ;
 I $D(^[$$^W3MAIN]TMPDEL(JB,CD)) D  Q 1
 .K ^[$$^W3MAIN]TMPDEL(JB,CD)
 .K @W3AZR@(CD)
 ;
 S NM=$$CLEAR^%L1FRM($$CNWEB^%L1FRM($P(PRM,";",3)))
 S DLVP=$$CLEAR^%L1FRM($P(PRM,";",4))
 S DLVTM=$$CLEAR^%L1FRM($P(PRM,";",5))
 S DLVCNC=$$CLEAR^%L1FRM($P(PRM,";",6))
 S MHMIN=$$CLEAR^%L1FRM($P(PRM,";",7))
 S SHOW=+$P(PRM,";",8)
 S SNIFIM=$P(PRM,";",9)
 ;
 S @W3AZR@(CD)=$S($$^%W1DIR="RTL":$$INVH^%L1FRM(NM),1:NM)
 S $P(@W3AZR@(CD,1),"\",1,4)=$J(DLVP,2,2)_"\"_DLVTM_"\"_$J(DLVCNC,2,2)_"\"_SHOW
 S $P(@W3AZR@(CD,1),"\",5)=SNIFIM
 S $P(@W3AZR@(CD,1),"\",6)=MHMIN
 Q 1
 ;
SAVEND(PRM) ;
 D W3AZR
 N NIR,IRI,DO,DFLT
 S PRM=$$CLEAR^%L1FRM(PRM)
 S DFLT=$P(PRM,"~")
 S @$$^W4PRM@("TIMEHZ")=DFLT
 S NIR=$P(PRM,"~",2) Q:NIR=""
 S IRI=$$IRI(NIR) Q:IRI=""
 S DO=$P(PRM,"~",3)
 S @W3AZR=DO
 ;
 K ^[$$^W3MAIN]TMPDEL(JB)
 K ^[$$^W3MAIN]TMPLAST(JB)
 Q
 ;
EXIST(NIR)
 N W3AZR D W3AZR
 N IRI S IRI=$$IRI(NIR) I IRI="" Q 0
 I $D(@W3AZR)>9 Q 1
 Q 0
 ;
D(PRM) ;
 N NIR,CD,COUNTRY,MSD
 D W3AZR
 S NIR=$P(PRM,";") Q:NIR="" 0
 S IRI=$$IRI(NIR)
 S CD=$P(PRM,";",2) Q:CD="" 0
 I '$D(@W3AZR@(CD)) Q 0
 Q 1
 ;
DELROW(PRM) ;
 D W3AZR
 D PUT^%W3DEB("W3AZRIDK-DELROW","JB=JB & PRM=PRM")
 Q:'$G(JB)
 N NIR,CD,IRI
 S NIR=$P(PRM,";") Q:NIR=""
 S CD=$P(PRM,";",2) Q:CD=""
 S IRI=$$IRI(NIR)
 I $D(^[$$^W3MAIN]TMPDEL(JB,CD)) K ^(CD) Q
 S ^[$$^W3MAIN]TMPDEL(JB,CD)=$G(@W3AZR@(CD))
 Q
 ;
NEWCOD(NIR) ;
 Q:$G(NIR)="" "NOK"
 N IRI,W3AZR
 D W3AZR
 S IRI=$$IRI(NIR)
 Q:IRI="" "NOK"
 N A S A=$O(@W3AZR@(9999999),-1)+1
 I A'>$G(^[$$^W3MAIN]TMPLAST(JB)) D
 .S A=^[$$^W3MAIN]TMPLAST(JB)+1
 S ^[$$^W3MAIN]TMPLAST(JB)=A
 Q A
 ;
SELCITY ;
 W "<select id=""cityid"" onChange=""ChangeCity()""",!
 W ">",!
 N N S N="" F  S N=$O(@$$^W4GL("P1IR")@(N)) Q:N=""  D
 .Q:'N
 .Q:$TR($G(^(N))," ","")["TAKEAWAY"
 .W "<option value="""_N_""">"_$$H2U^%L1FRM(^(N))_"</option>",!
 W "</select>",!
 Q
 ;
SELMAP ;
 W "<select id=""cityid"" onChange=""ChangeCity()""",!
 W ">",!
 N N S N="" F  S N=$O(@$$^W4GL("W4MAPPRM")@(N)) Q:N=""  D
 .W "<option value="""_N_""">"
 . W $$H2U^%L1FRM(^(N))_" &nbsp;"_$$^%W1DICT("CITY")_" : "_$$H2U^%L1FRM($$CITYMAP(N))
 .W "</option>",!
 W "</select>",!
 Q
 ;
CITYMAP(N) ;
 N A S A=$G(@$$^W4GL("W4MAPPRM")@(N,1))
 Q $P(A,"\")
 ;
IR(NIR) ;
 N IR S IR=$G(@$$^W4GL("P1IR")@(NIR))
 Q IR
 ;
IRI(NIR)
 I $$POLYGON^W4PRM Q +NIR
 Q $$INV($$IR(NIR))
 ;
NM(IRI,CD) ;
 D W3AZR
 Q $G(@W3AZR@(CD))
 ;
NAME(IRI,CD) ;
 D W3AZR
 Q $$H2U^%L1FRM($G(@W3AZR@(CD)))
 ;
DLVPAY(IRI,CD) ;
 D W3AZR
 N DMS S DMS=$$SPA^%L1FRM($P($G(@W3AZR@(CD,1)),"\"))
 I DMS="" S DMS=$G(@$$^W4PRM@("OUTRNGDM"))
 E  S DMS=+DMS
 Q DMS
 ;
DLVTM(IRI,CD) ;
 D W3AZR
 Q +$P($G(@W3AZR@(CD,1)),"\",2)
 ;
AZRSHOW(IRI,CD)
 D W3AZR
 Q $P($G(@W3AZR@(CD,1)),"\",4)
 ;
DLVCNC(IRI,CD) ;
 D W3AZR
 Q +$P($G(@W3AZR@(CD,1)),"\",3)
 ;
DLVDMS(IRI,CD) ;
 D W3AZR
 ;
 Q +$P($G(@W3AZR@(CD,1)),"\",1)
 ;
MHMIN(IRI,CD) ;
 D W3AZR
 Q $P($G(@W3AZR@(CD,1)),"\",6)
 ;
SNIF(IRI,CD,J) ;
 D W3AZR
 Q $E($$SNIFIM(+$G(IRI),CD),J)
 ;
SNIFIM(IRI,CD) ;
 I '$$MSDR^W4PRM Q +$$GETP^%W1PRM("MSD")
 D W3AZR
 Q $P($G(@W3AZR@(CD,1)),"\",5)
 ;
W3AZR S W3AZR=$$^W4GL("W3AZR")_"($$COUNTRY,IRI)"
 I $$POLYGON^W4PRM D
 .S W3AZR=$$^W4GL("W4PLGN")_"(IRI,""DESCR"")"
 .Q:'$G(IRI)
 .N N S N="" F  S N=$O(@W3AZR@(N)) Q:N=""  D
 ..I '$D(@$$^W4GL("W4PLGN")@(IRI,N)) D
 ...K @W3AZR@(N)
 Q
 ;
COUNTRY(STAM) ;
 S MSD=$$GET^%W1PRM("MSD") I 'MSD Q "IS"
 Q $$COUNTRY^W3R(MSD)
 ;
INV(TXT) ;
 I $$^%W1DIR="LTR" Q TXT
 Q $$INV^%L1FRM(TXT)
 ;
DISTRICTONLY(IRN) ;
 D W3AZR
 Q +$G(@W3AZR)
 ;
PUTPRM(PRM) ;
 D W3AZR
 N NIR,IRI,DO
 S NIR=$$CLEAR^%L1FRM($P(PRM,";")) Q:NIR=""
 S IRI=$$IRI(NIR) Q:IRI=""
 S DO=$$CLEAR^%L1FRM($P(PRM,";",2))
 D PUT^%W1PRM("NIR",NIR)
 D PUT^%W1PRM("DO",DO)
 Q
 ;
SHOWSNIFIM(N) ; N -- MISP AZOR ( POLYGON )
 N NMAP S NMAP=+$$GETP^%W1PRM("NIR") ;-- MAPA
 I 'NMAP S NMAP=1 ;Q ""; *** 27.03.26
 N ST,QNSN,MRK,MRKLST
 S QNSN=$$MRKQN^W4PLGN(NMAP)
 S MRKLST=$$MRKLST^W4PLGN(NMAP)
 ;
 S ST=""
 N DLM S DLM=","
 N J F J=1:1:QNSN D
 .S MRK=$P(MRKLST,DLM,J)
 .S ST=ST_MRK_" "
 .S ST=ST_"<input type=""checkbox"" id=""snif"_N_"_"_MRK_""" "
 .S ST=ST_$S(DLM_$$SNIFIM(NMAP,N)_DLM[(DLM_MRK_DLM):" checked=""checked""",1:"")  
 .S ST=ST_" onChange=""OnChange('"_N_"')"" "
 .S ST=ST_" />&nbsp;&nbsp;"
 Q ST
 ;
PLGNNOTEXIST(STAM) ;
 N I,J,OK S NOK=1
 F I=1:1:10 D  Q:'NOK
 .F J=1:1:10 D  Q:'NOK
 ..I $D(@$$^W4GL("W4PLGN")@(I,J))>9 S NOK=0
 Q NOK
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
