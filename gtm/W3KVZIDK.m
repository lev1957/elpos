W3KVZIDK ; [ 10.08.21 12:00 ] [ 12.06.12 15:20 ] [ 29.10.08 14:14 ] 
 N (JB,%ARG,SRCH)
 I '$D(JB) W " JB number is not defined ! " Q
 I '$D(%ARG("MSD")) W " Restaurant number is not defined ! " Q
 W "<div align=""center"" >",!
 W "<table id=""TblKvz"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" width=""70%"">",!
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
 W "<th width=""10%"">&nbsp;</th>"
 W "<th width=""10%"">"_$$^%W1DICT("ITEMCODE")_"</th>"
 W "<th width=""40%"">"_$$^%W1DICT("GROUPNAME")_"</th>"
 W "<th width=""30%"">"_$$^%W1DICT("COMMENT")_"</th>"
 W "<th width=""10%"">"_$$^%W1DICT("ITEMSHOW")_"</th>"
 W "<th>"_$$^%W1DICT("CHANGED")_"</th>"
 W "</tr>",!
 N N,I
 S N="",I=0 F  S N=$O(@$$^W4GL("PARSUG")@(N)) Q:N=""  D
 .W "<tr>" S I=I+1
 .
 .W "<td align=""center""><span style=""font-size:"_$$^W3FSZ_";color:green;cursor:pointer"""
 .W " onClick=""InsertRow('"_N_"')""> + </span><br /><span style=""color:red;cursor:pointer;font-size:"_$$^W3FSZ(18)_""" onClick=""DeleteRow('"_N_"')"" > - </span></td>"
 .
 .W "<td id=""cd"_N_""">&nbsp;"_N_"&nbsp;</td>"
 .
 .W "<td align=""center"">&nbsp;<input id=""name"_N_""" type=""text"" size=""24"" maxlength=""24"" value="""_$$H2U^%L1FRM($G(@$$^W4GL("PARSUG")@(N)))_""" onChange=""OnChange('"_N_"')"" onKeyPress=""OnKeyPressNm("_N_")"" />&nbsp;</td>"
 .
 .W "<td align=""center"">&nbsp;<input id=""cmnt"_N_""" type=""text"" size=""24"" maxlength=""24"" value="""_$$H2U^%L1FRM($$CMNT^W3PARSUG(N))_""" onChange=""OnChange('"_N_"')"" onKeyPress=""OnKeyPressNm("_N_")"" />&nbsp;</td>"
 .
 .S CHECKED=1,DIS=0
 .I '$$^W4VWGR(N) S CHECKED=0,DIS=0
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
 .K @$$^W4GL("W3SUG")@(CD)
 .K ^[$$^W3MAIN]TMPDEL(JB,CD)
 .K @$$^W4GL("PARSUG")@(CD)
 ;
 S NM=$$CNWEB^%L1FRM($P(PRM,"~",2))
 S CMNT=$$CNWEB^%L1FRM($P(PRM,"~",3))
 S SHOW=$P(PRM,"~",4)
 ;
 S @$$^W4GL("PARSUG")@(CD)=$S($$^%W1DIR="RTL":$$INVH^%L1FRM(NM),1:NM)
 D PUT^W3PARSUG(CD,"CMNT",$S($$^%W1DIR="RTL":$$INVH^%L1FRM(CMNT),1:CMNT))
 ;
 I SHOW=0 S @$$^W4GL("W3SUG")@(CD)=0
 I SHOW'=0 K @$$^W4GL("W3SUG")@(CD)
 Q 1
 ;
SAVEND ;
 K ^[$$^W3MAIN]TMPDEL(JB)
 K ^[$$^W3MAIN]TMPLAST(JB)
 Q
 ;
DELROW(CD) ;
 Q:'$G(JB)
 I $D(^[$$^W3MAIN]TMPDEL(JB,CD)) K ^(CD) Q
 S ^[$$^W3MAIN]TMPDEL(JB,CD)=$G(@$$^W4GL("PARSUG")@(CD))
 Q
NEWCOD(STAM) ;
 N A S A=$O(@$$^W4GL("PARSUG")@(9999999),-1)+1
 I A'>$G(^[$$^W3MAIN]TMPLAST(JB)) D
 .S A=^[$$^W3MAIN]TMPLAST(JB)+1
 S ^[$$^W3MAIN]TMPLAST(JB)=A
 Q A
 
