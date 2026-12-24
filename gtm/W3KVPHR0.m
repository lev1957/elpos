W3KVPHR ; [ 14.03.16 17:15 ] [ 12.07.14 15:58 ] [ 17.06.10 09:37 ] 
 N (JB,%ARG,SRCH)
 I '$D(JB) W " JB number is not defined ! " Q
 W "<div align=""center"" >",!
 W "<table id=""TblPrt"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" width="""_$S($G(%ARG("NOPICTURES")):"95%",1:"100%")_""" >",!
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
 ;
 W "<th width=""70px"">"_$$^%W1DICT("GROUPCODE")_"</th>"
 W "<th width=""240px"">"_$$^%W1DICT("GROUPNAME")_"</th>"
 W "<th width=""280px"">"_$$^%W1DICT("WEEKDAYS")_"</th>"
 W "<th width=""110px"">"_$$^%W1DICT("MESHAA")_"</th>"
 W "<th width=""110px"">"_$$^%W1DICT("ADSHAA")_"</th>"
 W "<th width=""60px"">"_$$^%W1DICT("ITEMSHOW")_"</th>"
 W "<th>"_$$^%W1DICT("CHANGED")_"</th>"
 W "</tr>",!
 ;
 N N,I
 S N="",I=0 F  S N=$O(@$$^W4GL("PARSUG")@(N)) Q:N=""  D
 .I $G(@$$^W4GL("W3SUG")@(N))=0 Q
 .I $G(%ARG("DAY")),'$E($$DAYS(N),%ARG("DAY")) Q
 .I $G(%ARG("SHAA"))'="",$$NOSHAA(N,%ARG("SHAA"),$G(%ARG("TIMEITEMS"))) Q
 .
 .W "<tr id=""tr"_N_""" style=""background-color:"_$S($$LIM(N):"lightyellow",1:"white")_""" >" S I=I+1
 .
 .W "<td id=""cd"_N_""">&nbsp;"_N_"&nbsp;</td>"
 .
 .W "<td align=""center"">&nbsp;"_$$H2U^%L1FRM($G(@$$^W4GL("PARSUG")@(N)))_"&nbsp;</td>"
 .
 .W "<td align=""center"">"
 .D
 ..N J,VL,A
 ..I '$G(%ARG("DAY")) F J=1:1:7 D SHOWDAY(J,N)
 ..I $G(%ARG("DAY")) D SHOWDAY(%ARG("DAY"),N)
 .W "</td>"
 .W "<td dir=""LTR"" align=""center"">"
 .D SHAA(N,1)
 .W "</td>"
 .W "<td dir=""LTR"" align=""center"">"
 .D SHAA(N,2)
 .W "</td>"
 .N CHECKED,DIS
 .S CHECKED=1,DIS=0
 .I $G(@$$^W4GL("W3SUG")@(N))=0 S CHECKED=0,DIS=0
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
SHOWDAY(J,N) ;
 N A,VL
 S A=$$DAYS(N)
 W "&nbsp;"_$$^%W1DICT("DAY"_J) ;,"&nbsp;"
 S VL="" I $E(A,J) S VL=" checked=""checked"""
 W "<input type=""checkbox"" id=""day"_J_"i"_N_""" "_VL_" onClick=""OnChange('"_N_"')"">"
 Q
 ;
SAVE(PRM) ;
 N CD,SHOW
 ;;W PRM,!
 S PRM=$$CLEAR^%L1FRM(PRM)
 S CD=$P(PRM,"~")
 S SHOW=$P(PRM,"~",2)
 N D S D=$P(PRM,"~",3)
 N DAYS S DAYS=$G(@$$^W4GL("W3SUG")@(CD,"DAYS"))
 I DAYS="" S DAYS=$$ALLDAYS
 N J F J=1:1:7 I $P(D,",",J)'="" S $E(DAYS,J)=$P(D,",",J)
 N SHAA S SHAA=$P(PRM,"~",4)
 ;
 S @$$^W4GL("W3SUG")@(CD)=+SHOW
 S @$$^W4GL("W3SUG")@(CD,"SHAA")=SHAA
 I +$P(SHAA,"-")=0,+$P(SHAA,":",2)=0,$P(SHAA,"-",2)="23;59" D
 .K @$$^W4GL("W3SUG")@(CD,"SHAA")
 I DAYS=$$ALLDAYS K @$$^W4GL("W3SUG")@(CD,"DAYS")
 E  S @$$^W4GL("W3SUG")@(CD,"DAYS")=DAYS
 I $G(@$$^W4GL("W3SUG")@(CD))=1,$D(^(CD))=1 K ^(CD)
 Q 1
 ;
SAVEND ;
 Q
 ;
SHAA(KVP,PRM) ;
 N VL S VL="" I $G(KVP)'="" D
 .S VL=$G(@$$^W4GL("W3SUG")@(KVP,"SHAA"))
 .S VL=$P(VL,"-",PRM)
 .W "<select id=""p"_PRM_"i"_KVP_"hr"" onChange=""OnChange('"_N_"')"" >"
 I $G(KVP)="" D
 .I $$^%W1DIR="LTR" D
 ..I PRM=1 W "<b>"_$$^%W1DICT("MESHAA")_"</b>",!
 ..I PRM=2 W "<b>"_$$^%W1DICT("ADSHAA")_"</b>",!
 .W "<select id=""hr"_PRM_""" onChange=""ChangeTime()"" >"
 N SEL
 I VL="",PRM=2 S VL="23:59"
 N I F I=0:1:23 D
 .S SEL="" I VL'="",I=+VL S SEL=" selected=""selected"" "
 .W "<option value="""_I_""" "_SEL_" >"
 .W $TR($J(I,2)," ",0)
 .W "</option>",!
 W "</select>",!
 W "<b>:</b>",!
 I $G(KVP) W "<select id=""p"_PRM_"i"_KVP_"mn"" onChange=""OnChange('"_N_"')"" >"
 I $G(KVP)="" D
 .W "<select id=""mn"_PRM_""" onChange=""ChangeTime()"" >"
 N I F I=0,30,59 D
 .S SEL="" I VL'="",I=+$P(VL,":",2) S SEL=" selected=""selected"" "
 .W "<option value="""_I_""" "_SEL_" >"
 .W $TR($J(I,2)," ",0)
 .W "</option>",!
 W "</select>",!
 I $G(KVP)="",$$^%W1DIR="RTL" D
 .I PRM=1 W "<b>"_$$^%W1DICT("MESHAA")_"</b>",!
 .I PRM=2 W "<b>"_$$^%W1DICT("ADSHAA")_"</b>",!
 Q
 ;
SELDAY ;
 W "<b>"_$$^%W1DICT("SHOWDAYS")_"</b>&nbsp;&nbsp;",!
 W "<select id=""days"" onChange=""ChangeTime()"">",!
 W " <option value=""0"">"_$$^%W1DICT("ALLDAYS")_"</option>",!
 N I
 F I=1:1:7 D
 .W "<option value="""_I_""">"_$$^%W1DICT("DAY"_I)_"</option>",!
 W "</select>",!
 Q
SELDAYITEMS ;
 W "<select id=""dayitems"" >",!
 W " <option value=""0"">"_$$^%W1DICT("ALLITEMS")_"</option>",!
 W " <option value=""1"">"_$$^%W1DICT("DAYITEMS")_"</option>",!
 W " <option value=""2"">"_$$^%W1DICT("NODAYITEMS")_"</option>",!
 W "</select>",!
 Q
DAYS(KVP) ;
 N A
 S A=$G(@$$^W4GL("W3SUG")@(KVP,"DAYS"))
 I A="" S A=$$ALLDAYS
 Q A
SELTIMEITEMS ;
 W "<select id=""timeitems"" onChange=""ShowDay()"" >",!
 W " <option value=""0"">"_$$^%W1DICT("CHOICESHOWOPTION")_"</option>",!
 W " <option value=""1"">"_$$^%W1DICT("ALLTIMEITEMS")_"</option>",!
 W " <option value=""2"">"_$$^%W1DICT("LIMTIMEITEMS")_"</option>",!
 W "</select>",!
 Q
NOSHAA(KVP,SHAA,OPT)
 I $G(KVP)="" Q 0
 N ME,AD,MESHAA,ADSHAA,MEKVPSHAA,ADKVPSHAA,MEPS,ADPS
 S MESHAA=$P(SHAA,"-")
 S ADSHAA=$P(SHAA,"-",2)
 S ME=MESHAA*60+$P(MESHAA,":",2)
 S AD=ADSHAA*60+$P(ADSHAA,":",2)
 S KVPSHAA=$G(@$$^W4GL("W3SUG")@(KVP,"SHAA"))
 S MEKVPSHAA=$P(KVPSHAA,"-")
 S ADKVPSHAA=$P(KVPSHAA,"-",2)
 I ADKVPSHAA="" S ADKVPSHAA="23:59"
 S MEPS=MEKVPSHAA*60+$P(MEKVPSHAA,":",2)
 S ADPS=ADKVPSHAA*60+$P(ADKVPSHAA,":",2)
 I MEPS>AD!(ADPS<ME) Q 1
 I OPT=2,+MEPS=0,ADPS>1438,$$FULLDAYS(KVP) Q 1
 Q 0
 ;
FULLDAYS(SUG)
 N DAYS S DAYS=$G(@$$^W4GL("W3SUG")@(SUG,"DAYS"))
 I DAYS=""!(DAYS=$$ALLDAYS) Q 1
 Q 0
 ;
ALLDAYS(STAM) ;
 Q "1111111"
 ;
LIM(SUG) ;
 I $D(@$$^W4GL("W3SUG")@(SUG))<10 Q 0
 N SHAA S SHAA=$G(@$$^W4GL("W3SUG")@(SUG,"SHAA"))
 N DAYS S DAYS=$G(@$$^W4GL("W3SUG")@(SUG,"DAYS"))
 I SHAA="",DAYS=""!(DAYS=1111111) Q 0
 I +SHAA=0,'$P(SHAA,":",2),$P(SHAA,"-",2)="23:59",DAYS=""!(DAYS=1111111) Q 0
 Q 1
 
