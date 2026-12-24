W3MVCIDK ; [ 29.10.08 14:54 ] [ 28.03.08 20:27 ] [ 23.03.08 21:54 ]
 N (JB,%ARG,SRCH)
 I '$D(JB) W " JB number is not defined ! " Q
 I '$D(%ARG("MSD")) W " Restaurant number is not defined ! " Q
 I $L($G(SRCH)) D
 .I $E(SRCH,1,2)="&#" D
 ..S SRCH=$$U2H^%L1FRM(SRCH)
 W "<div align=""center"" >",!
 W "<table id=""TblMvc"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" width=""90%"">",!
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
 W "<th width=""4%"">&nbsp;</th>"
 W "<th width=""6%"">"_$$^%W1DICT("SALECODE")_"</th>"
 W "<th width=""6%"">"_$$^%W1DICT("QUANT")_"</th>"
 W "<th width=""30%"">"_$$^%W1DICT("SALENAME")_"</th>"
 W "<th width=""10%"">"_$$^%W1DICT("PRICE")_"</th>"
 W "<th width=""100px"">"_$$^%W1DICT("PICTURE")_"</th>"
 W "<th width=""12%"">"_$$^%W1DICT("FROMDATE")_"</th>"
 W "<th width=""12%"">"_$$^%W1DICT("UNTILDATE")_"</th>"
 W "<th>"_$$^%W1DICT("ITEMSHOW")_"</th>"
 W "<th>"_$$^%W1DICT("CHANGED")_"</th>"
 W "</tr>",!
 N N,I
 S N="",I=0 F  S N=$O(@$$^W4GL("W3MVC")@(1,N)) Q:N=""  D
 .N A S A=$G(^(N))
 .W "<tr>" S I=I+1
 .
 .W "<td align=""center""><span style=""font-size:"_$$^W3FSZ_";color:green;cursor:pointer"" onClick=""InsertRow('"_N_"')""> + </span><br /><span style=""color:red;cursor:pointer;font-size:"_$$^W3FSZ(18)_""" onClick=""DeleteRow('"_N_"')"" > - </span></td>"
 .
 .W "<td id=""cd"_N_""">&nbsp;"_N_"&nbsp;</td>"
 .
 .W "<td><input type=""text"" id=""qn"_N_""" size=""2"" maxlength=""2"" onChange=""OnChange('"_N_"')"" value="""_$$QN(N)_"""/></td>"
 .
 .W "<td align=""center"">&nbsp;<input id=""name"_N_""" type=""text"" size=""24"" maxlength=""24"" value="""_$$H2U^%L1FRM($$NAME(N))_""" onChange=""OnChange('"_N_"')"" />&nbsp;</td>"
 .
 .W "<td align=""center""><input type=""text"" id=""mh"_N_""" size=""7"" maxlength=""7"" value="""_$J($$MH(N),2,2)_""" onChange=""OnChange('"_N_"')"" /></td>"
 .
 .W "<td onClick=""Upload('"_N_"',event)"" ><img src="""_$$PIC(N)_""" width=""100"" height=""67"" /></td>"
 .
 .W "<td align=""center"" dir=""LTR"">" S %W1DAT("CHANGE")="OnChange("_N_")" D ^%W1DAT("MEDAT"_N,$$MEDAT(N),"") W "</td>",!
 .
 .W "<td align=""center"" dir=""LTR"">" S %W1DAT("CHANGE")="OnChange("_N_")" D ^%W1DAT("ADDAT"_N,$$ADDAT(N),"") W "</td>",!
 .
 .N CHECKED,DIS
 .S CHECKED=1,DIS=0
 .I $D(@$$^W4GL("W3MVC")@(1,N,"NOSHOW")) S CHECKED=0,DIS=0
 .W "<td align=""center""><input name=""show"" type=""checkbox"" id=""show"_N_""""
 .I CHECKED W " checked=""checked"""
 .I DIS W " disabled=""disabled"" "
 .W " onClick=""OnChange('"_N_"')"" />"
 .W "</td>"
 .
 .W "<td align=""center""><input name=""chn"" id=""chn"_N_""" type=""checkbox"" disabled=""disabled"" /></td>"
 .W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
SAVE(PRM) ;
 N CD,NM,MH,DESC,GR,SHOW
 S CD=$P(PRM,"~")
 I $D(^[$$^W3MAIN]TMPDEL(JB,CD)) D  Q 1
 .K ^[$$^W3MAIN]TMPDEL(JB,CD)
 .K @$$^W4GL("W3MVC")@(1,CD)
 ;
 S QN=$P(PRM,"~",2)
 S NM=$$CNWEB^%L1FRM($P(PRM,"~",3))
 S MH=$J($P(PRM,"~",4),2,2)
 S MEDAT=$P(PRM,"~",5)
 S ADDAT=$P(PRM,"~",6)
 S SHOW=$P(PRM,"~",7)
 S $P(@$$^W4GL("W3MVC")@(1,CD),"~")=QN
 S $P(@$$^W4GL("W3MVC")@(1,CD),"~",2)=$S($$^%W1DIR="RTL":$$INVH^%L1RM(NM),1:NM)
 S $P(@$$^W4GL("W3MVC")@(1,CD),"~",3)=$J(MH,2,2)
 S $P(@$$^W4GL("W3MVC")@(1,CD),"~",4)=MEDAT
 S $P(@$$^W4GL("W3MVC")@(1,CD),"~",5)=ADDAT
 I 'SHOW S @$$^W4GL("W3MVC")@(1,CD,"NOSHOW")=""
 I SHOW K @$$^W4GL("W3MVC")@(1,CD,"NOSHOW")
 Q 1
 ;
SAVEND K ^[$$^W3MAIN]TMPLAST(JB)
 K ^[$$^W3MAIN]TMPDEL(JB)
 Q
 ;
DELROW(CD) ;
 Q:'$G(JB)
 I $D(^[$$^W3MAIN]TMPDEL(JB,CD)) K ^(CD) Q
 S ^[$$^W3MAIN]TMPDEL(JB,CD)=$G(@$$^W4GL("W3MVC")@(1,CD))
 Q
NEWCOD(STAM) ;
 N A S A=$O(@$$^W4GL("W3MVC")@(1,9999999),-1)+1
 I A'>$G(^[$$^W3MAIN]TMPLAST(JB)) D
 .S A=^[$$^W3MAIN]TMPLAST(JB)+1
 S ^[$$^W3MAIN]TMPLAST(JB)=A
 Q A
NAME(CD) ;
 N A S A=$$ST(CD)
 Q $P(A,"~",2)
QN(CD) ;
 N A S A=$$ST(CD)
 Q $P(A,"~",1)
MH(CD) ;
 N A S A=$$ST(CD)
 Q $P(A,"~",3)
MEDAT(CD) ;
 N A S A=$$ST(CD)
 Q $P(A,"~",4)
ADDAT(CD) ;
 N A S A=$$ST(CD)
 Q $P(A,"~",5)
ST(CD) Q $G(@$$^W4GL("W3MVC")@(1,CD))
 ;
PIC(CD) N A,A1
 S A=$$WEB^W3MAIN_$$GET^%W1PRM("MSD")_"/itp/mvc"_CD_".jpg"
 S A1=$$WEBL^W3MAIN_$$GET^%W1PRM("MSD")_"/itp/mvc"_CD_".jpg"
 I $$^%L1ZOS(10,A1)<0 S A=$$WEB^W3MAIN_$$GET^%W1PRM("MSD")_"/itp/mvclogo.jpg"
 Q A
