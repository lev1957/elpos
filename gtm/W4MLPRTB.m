W4MLPRTB ; [ 29.07.18 17:54 ] [ 11.06.17 19:20 ] [ 04.07.16 17:31 ] 
 N (JB,%ARG,SRCH)
 I '$D(JB) W " JB number is not defined ! " Q
 ;
 I $L($G(SRCH)) D
 .I $E(SRCH,1,2)="&#" D
 ..S SRCH=$$U2H^%L1FRM(SRCH)
 ;
 W "<div align=""center"" >",!
 W "<table id=""TblPrt"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" "
  W " width=""95%"" >",!
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
 ;
 W "<th width=""50px"">&nbsp;</th>"
 W "<th width=""60px"">"_$$^%W1DICT("ITEMCODE")_"</th>"
 W "<th width=""150px"">"_$$^%W1DICT("ITEMNAME")_"</th>"
 W "<th width=""120px"">"_$$^%W1DICT("GROUP")_"</th>"
 W "<th width=""120px"">"_$$^%W1DICT("EMHZM")_"</th>"
 W "<th width=""120px"">"_$$^%W1DICT("EMSFR")_"</th>"
 W "<th width=""120px"">"_$$^%W1DICT("SPLAST")_"</th>"
 W "<th width=""120px"">"_$$^%W1DICT("MHALAST")_"</th>"
 W "<th width=""120px"">"_$$^%W1DICT("MLYMINIMUM")_"</th>"
 W "<th width=""120px"">"_$$^%W1DICT("NKHZM")_"</th>"
 W "<th width=""120px"">"_$$^%W1DICT("MLYRAMA")_"</th>"
 W "<th width=""60px"">"_$$^%W1DICT("PAIL")_"</th>"
 W "<th>"_$$^%W1DICT("CHANGED")_"</th>"
 W "</tr>",!
 ;
 D CRTMPPAR
 ;
 S K="",I=0 F  S K=$O(@$$^W4MAIN("TMPPAR")@(K)) Q:K=""  D
 .S N=$G(^(K)) Q:N=""
 .W "<tr id=""tr"_N_""">" S I=I+1
 . W $$STPAR(N)
 .W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
GROUP ;
 W $$GROUP1($G(N))
 Q
 ;
GROUP1(N) ;
 N ST S ST="<select "
 I '$D(GRSEL)!$D(GRSEL("CDKV")) D
 .S ST=ST_" id=""arrgrid"" onChange=""ChangeGroup(this)"""
 I $D(GRSEL),'$D(GRSEL("CDKV")),$D(N) D
 .S ST=ST_" id=""gr"_N_""" onChange=""OnChange('"_N_"')"""
 S ST=ST_" >"
 ;
 I '$D(GRSELPAR) D
 .S ST=ST_"<option value=""ALL"" >"_$$^%W1DICT("ALLGROUPS")_"</option>"
 ;
 S ST=ST_"<option value=""NO"" >"_$$^%W1DICT("NOGROUP")_"</option>"
 ;
 N NN,II S NN="",II=0 F  S NN=$O(@$$GLSUGP@(NN)) Q:NN=""  D
 .S II=II+1
 .S ST=ST_"<option value="""_NN_""""
 .I '$D(GRSEL),$D(FIRSTGR),II=1 S ST=ST_" selected=""selected"""
 .I $G(GRSEL),NN=GRSEL S ST=ST_" selected=""selected"""
 .S ST=ST_" >"_NN_" "_$$H2U^%L1FRM($G(@$$GLSUGP@(NN)))_"</option>"
 S ST=ST_"</select>"
 Q ST
 ;
SELSORT ;
 W "<select id=""sort"" onChange=""ChangeSort()"" "
 W ">"
  W "<option value=""0"" "
   I +$G(%ARG("SORT"))=0 W "selected=""selected"" "
  W ">"_$$^%W1DICT("SORTPERITEMCODE")_"</option>",!
  W "<option value=""1"" "
   I +$G(%ARG("SORT"))=1 W "selected=""selected"" "
  W ">"_$$^%W1DICT("SORTPERABC")_"</option>",!
 W "</select>",!
 Q
 ;
SRCH(SRCH,PAR) ;
 Q $$^W1SRCH(SRCH,PAR,"","ML")
 ;
FIRSTGR(STAM) ;
 Q $$^W4FRSMLG
 ;
SAVE(PRM) ;
 N CD,NM,NML,MH,DESC,GR,SHOW,CLR,WEIGHT,CHN,PRINTER
 S PRM=$$CLEAR^%L1FRM(PRM)
 S CD=$P(PRM,"~") I CD="" Q 0
 S CD=$$FUNC^%UCASE(CD)
 ;
 I $D(^[$$^W3MAIN]TMPDEL(JB,CD)) D  Q 1
 .K ^[$$^W3MAIN]TMPDEL(JB,CD)
 .;;D ^W3DEL(CD)
 .K @$$GLMLPAR@(CD)
 ;
 Q $$SAVE^W4MLPRT(PRM)
 ;
 ;
SAVEND K ^[$$^W3MAIN]TMPLAST(JB)
 K ^[$$^W3MAIN]TMPDEL(JB)
 Q
 ;
DELROW(CD) ;
 Q:'$G(JB)
 I $D(^[$$^W3MAIN]TMPDEL(JB,CD)) K ^(CD) Q
 S ^[$$^W3MAIN]TMPDEL(JB,CD)=$G(@$$GLMLPAR@(CD))
 Q
 ;
 ;
NEWCOD(KV) ;
 N A S A=$O(@$$GLMLPAR@(9999999),-1)+1
 N LCD S LCD="" I $G(KV) D
 .N N S N="" F  S N=$O(@$$GLMLPAR@(N)) Q:N=""  D
 ..I $$MLSUGP^W4MLPRT(N)=KV S LCD=N
 ;
 I LCD,'$D(@$$GLMLPAR@(LCD+1)) S A=LCD+1
 ;
 I A'>$G(^[$$^W3MAIN]TMPLAST(JB)) D
 .S A=^[$$^W3MAIN]TMPLAST(JB)+1
 S ^[$$^W3MAIN]TMPLAST(JB)=A
 Q A
 ;
 ;
CRTMPPAR ;
 N N,I,K,KV,IND
 S KV=$G(%ARG("CDKV"))
 S K=0
 K @$$^W4MAIN("TMPPAR")
 ;
 I $G(%ARG("SORT"))=1 D  Q
 .K @$$^W4MAIN("VRM")
 .N N,I
 .S N="",I=0 F I=1:1 S N=$O(@$$GLMLPAR@(N)) Q:N=""  S NM=$G(^(N)) D
 ..S IND=$$INVH^%L1FRM(NM)
 ..S IND=$$ENG^%L1FRM(IND,10)_$TR($J(I,5)," ",0)
 ..S @$$^W4MAIN("VRM")@(IND)=N
 .;
 .S IND="",I=0 F  S IND=$O(@$$^W4MAIN("VRM")@(IND)) Q:IND=""  D
 ..S N=$G(^(IND)) Q:N=""
 ..D SETTMPPAR(N)
 ;
 S N="" F  S N=$O(@$$GLMLPAR@(N)) Q:N=""  D SETTMPPAR(N)
 Q
 ;
SETTMPPAR(PAR) ;
 N SUG S SUG=$$MLSUGP^W4MLPRT(PAR)
 I KV,KV'=SUG Q
 I KV="NO",SUG'?.P,SUG'="NO",SUG'="ALL",SUG'=0 Q
 I $L($G(SRCH)),'$$SRCH(SRCH,PAR) Q
 S K=K+1
 S @$$^W4MAIN("TMPPAR")@(K)=PAR
 Q
 ;
ITEMNAME(PAR) ;
 N ST
 S ST="<table dir="""_$$^%W1DIR_""" align=""center"">"
 S ST=ST_"<tr><td>"
 S ST=ST_"<input id=""name"_PAR_""" type=""text"" size=""24"" "
 S ST=ST_" maxlength="""_$$MAXITNAME^W3PRM_""" "
 S ST=ST_" value="""_$$H2U^%L1FRM($$MLNAME^W4MLPRT(PAR))_""" "
 S ST=ST_" onChange=""OnChange('"_PAR_"')"" "
 S ST=ST_" onKeyUp=""OnChange('"_PAR_"')"" />"
 S ST=ST_"</td></tr></table>"
 Q ST
 ;
CLOSEPAR(PAR) ;
 Q $$MLMAZAV^W4MLPRT(PAR)
 ;
GLMLPAR(STAM) ;
 Q $$GLMLPAR^W4MLPRT
 ;
GLSUGP(STAM) ;
 Q $$GLSUGP^W4MLPRT
 ;
 ;
STPAR(N) ;
 N CDKV S CDKV=$G(%ARG("CDKV"))
 I N[";" S CDKV=$P(N,";",2),N=$P(N,";")
 N ST
 S ST="<td align=""center"">" ; -------- [ + - ]
 S ST=ST_"<span style=""font-size:"_$$^W3FSZ_";color:green;cursor:pointer"" "
 S ST=ST_" onClick=""InsertRow('"_N_"')"" > + </span><br />"
 S ST=ST_"<span style=""color:red;cursor:pointer;font-size:"_$$^W3FSZ(18)_""" "
 S ST=ST_" onClick=""DeleteRow('"_N_"')"" > - </span>"
 S ST=ST_"</td>"
 
 S ST=ST_"<td id=""cd"_N_""" style=""text-align:center;font-weight:bold"" >"
 S ST=ST_"&nbsp;"_N_"&nbsp;<br>"
  S ST=ST_$$BTN^W4BUTTON("showcard"_N,$$^%W1DICT("SHOWITEMCARD"),"ShowItemCard('"_N_"')","color:green",",22,,120")
  S ST=ST_"<br>"
 S ST=ST_"</td>"
 
 S ST=ST_"<td align=""center"">"
  S ST=ST_$$ITEMNAME(N)
 S ST=ST_"</td>"
 
 S ST=ST_"<td align=""center"">" N GRSEL,GRSELPAR
  S GRSEL=$$MLSUGP^W4MLPRT(N),GRSELPAR=""
  I GRSEL="",CDKV S GRSEL=CDKV
  S ST=ST_$$GROUP1(N)
 S ST=ST_"</td>"
 ;
 N MLPRTB S MLPRTB=""
 ;
 N EMHZ,EMSF
 S EMHZ=$$EMTD1^W4MLPRT(N,"EMHZM","emhzm-"_N)
 S EMSF=$$EMTD1^W4MLPRT(N,"EMSFR","emsfr-"_N)
 S ST=ST_EMHZ
 S ST=ST_EMSF
 ;
 S ST=ST_"<td align=""center"">"
  N SPK,SPK1 S (SPK,SPK1)=""
  S SPK=$$SPK^W4MLPRT(N) I SPK'?.P S SPK1=$$H2U^%L1FRM($$NAME^W4SPK(SPK))
  S ST=ST_SPK_" "_SPK1
 S ST=ST_"</td>"
 
 S ST=ST_"<td align=""center"">"
 S ST=ST_$J($$MHAL^W4MLPRT(N),2,2)
 S ST=ST_"</td>"
 
 S ST=ST_$$MLYMINTD1^W4MLPRT(N,"mlmin-"_N," align=""center"" ")
 
 S ST=ST_$$NKHZMTD1^W4MLPRT(N,"nkhzm-"_N," align=""center"" ")
 
 S ST=ST_"<td align=""center"">"
 S ST=ST_$$MLYRAMATD1^W4MLPRT(N,"rama-"_N)
 
 N CHECKED
 S CHECKED=1
 I $$CLOSEPAR(N)=1 S CHECKED=0
 S ST=ST_"<td align=""center"">"
 S ST=ST_" <input name=""show"" type=""checkbox"" id=""show"_N_""""
 I CHECKED S ST=ST_" checked=""checked"""
  S ST=ST_" onClick=""OnChange('"_N_"')"" />"
 S ST=ST_"</td>"
 
 S ST=ST_"<td align=""center"">"
  S ST=ST_" <input name=""chn"" id=""chn"_N_""" type=""checkbox"" "
  S ST=ST_" disabled=""disabled"" />"
 S ST=ST_"</td>"
 ;
 Q ST
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
