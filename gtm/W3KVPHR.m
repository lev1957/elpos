W3KVPHR ; [ 01.04.25 12:02 ] [ 02.08.23 15:40 ] [ 10.08.21 11:54 ] 
 N (JB,%ARG,SRCH)
 I '$D(JB) W " JB number is not defined ! " Q
 W "<div align=""center"" >",!
 W $$^W4DVTBFX("94%")
 W "<table id=""TblPrt"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" width="""_$S($G(%ARG("NOPICTURES")):"95%",1:"100%")_""" >",!
 W "<thead class=""hdfix"">",!
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
 ;
 W "<th width=""30px"">"_$$^%W1DICT("GROUPCODE")_"</th>"
 W "<th width=""140px"">"_$$^%W1DICT("GROUPNAME")_"</th>"
 ;
 I '$$DAY!($$DAY>0&($$DAY<6)) D
 .W "<th width=""330px"">"_$$^%W1DICT("WEEKDAYS1")_"</th>"
 .W "<th width=""160px"">"_$$^%W1DICT("MESHAA")_"</th>"
 .W "<th width=""160px"">"_$$^%W1DICT("ADSHAA")_"</th>"
 ;
 I '$$DAY!($$DAY=6) D
 .W "<th width=""50px"">"_$$^%W1DICT("WEEKDAY6")_"</th>"
 .W "<th width=""160px"">"_$$^%W1DICT("MESHAA")_"</th>"
 .W "<th width=""160px"">"_$$^%W1DICT("ADSHAA")_"</th>"
 ;
 I '$$DAY!($$DAY=7) D
 .W "<th width=""50px"">"_$$^%W1DICT("WEEKDAY7")_"</th>"
 .W "<th width=""160px"">"_$$^%W1DICT("MESHAA")_"</th>"
 .W "<th width=""160px"">"_$$^%W1DICT("ADSHAA")_"</th>"
 ;
 ;;W "<th width=""60px"">"_$$^%W1DICT("ITEMSHOW")_"</th>"
 W "<th>"_$$^%W1DICT("CHANGED")_"</th>"
 W "</tr>",!
 W "</thead>",!
 ;
 N N,I
 S GL=$$^W4GL("PARSUG")
 N GLOBT S GLOBT=GL
 S GLOBT=$$CRGLOBT^W4SPIDK(GL)
 ;
 S N0="",I=0 F  S N0=$O(@GLOBT@(N0)) Q:N0=""  D
 .S N=N0
 .I $G(%ARG("SORT"))=2!($G(%ARG("SORT"))=3) S N=$G(@GLOBT@(N0)) Q:N=""
 .I '$$^W4VWGR(N) Q
 .
 .I $G(%ARG("SHAA"))'="",$$NOSHAA(N,$$DAY,%ARG("SHAA"),$G(%ARG("TIMEITEMS"))) Q
 .
 .W "<tr id=""tr"_N_""" "
 .W " style=""background-color:"_$S($$LIM(N):"lightyellow",1:"white")_""" "
 .W " >" 
 . S I=I+1
 .
 .W "<td id=""cd"_N_""">&nbsp;"_N_"&nbsp;</td>"
 .
 .W "<td align=""center"">&nbsp;"_$$H2U^%L1FRM($G(@GL@(N)))_"&nbsp;</td>"
 .
 .I '$$DAY!($$DAY>0&($$DAY<6)) D
 ..W "<td align=""center"">"
 ..N DAYS S DAYS="12345" I $$DAY S DAYS=$$DAY
 ..D
 ...N J,VL,A
 ...I '$$DAY F J=1:1:5 D SHOWDAY(J,N,1)
 ...I $$DAY D SHOWDAY($$DAY,N,1)
 ..W "</td>"
 ..
 ..W "<td dir=""LTR"" align=""center"">"
 .. D SHAA(N,DAYS,1)
 ..W "</td>"
 ..W "<td dir=""LTR"" align=""center"">"
 .. D SHAA(N,DAYS,2)
 ..W "</td>"
 .
 .I '$$DAY!($$DAY=6) D
 ..W "<td align=""center"">"
 ..D
 ...N J,VL,A
 ...D SHOWDAY(6,N)
 ..W "</td>"
 ..
 ..W "<td dir=""LTR"" align=""center"">"
 .. D SHAA(N,6,1)
 ..W "</td>"
 ..
 ..W "<td dir=""LTR"" align=""center"">"
 .. D SHAA(N,6,2)
 ..W "</td>"
 .
 .I '$$DAY!($$DAY=7) D
 ..W "<td align=""center"">"
 ..D
 ...N J,VL,A
 ...D SHOWDAY(7,N)
 ..W "</td>"
 ..
 ..W "<td dir=""LTR"" align=""center"">"
 .. D SHAA(N,7,1)
 ..W "</td>"
 ..
 ..W "<td dir=""LTR"" align=""center"">"
 .. D SHAA(N,7,2)
 ..W "</td>"
 .
 .;D
 ..N CHECKED,DIS
 ..S CHECKED=1,DIS=0
 ..I '$$^W4VWGR(N) S CHECKED=0,DIS=0
 ..W "<td align=""center"">"
 ..W "<input name=""show"" type=""checkbox"" id=""show"_N_""""
 ..I CHECKED W " checked=""checked"""
 ..I DIS W " disabled=""disabled"" "
 ..W " onClick=""OnChange('"_N_"')"" />"
 ..W "</td>"
 .
 .W "<td align=""center"">"
 . W "<input name=""chn"" id=""chn"_N_""" type=""checkbox"" "
 . W "disabled=""disabled"" />"
 .W "</td>",!
 .W "</tr>",!
 W "</table>",!
 W "</div>",!
 W "</div>",!
 ;
 K @$$^W4MAIN("VRMT")
 Q
 ;
 ;
SAVE(PRM) ;
 D PUT^%W3DEB("W3KVPHR-SAVE","PRM=PRM")
 N CD,SHOW
 ;;W PRM,!
 S PRM=$$CLEAR^%L1FRM(PRM)
 ;
 S CD=$P(PRM,"~")
 ;
 N DAYS S DAYS=$J($P(PRM,"~",2),5)_$P(PRM,"~",4)_$P(PRM,"~",6)
 N DAYV S DAYV=$G(@$$^W4GL("W3SUG")@(CD,"DAYS"))
 I DAYV="" S DAYV=1111111
 N J F J=1:1:$L(DAYS) I $E(DAYS,J)?1N S $E(DAYV,J)=$E(DAYS,J)
 S @$$^W4GL("W3SUG")@(CD,"DAYS")=DAYV
 ;
 N SHAA1 S SHAA1=$P(PRM,"~",3)
 I SHAA1'?.P D
 .S @$$^W4GL("W3SUG")@(CD,"12345","SHAA")=SHAA1
 .I +$P(SHAA1,"-")=0,+$P(SHAA1,":",2)=0,$P(SHAA1,"-",2)="23;59" D
 ..K @$$^W4GL("W3SUG")@(CD,"12345","SHAA")
 ;
 N SHAA6 S SHAA6=$P(PRM,"~",5)
 I SHAA6'?.P D
 .S @$$^W4GL("W3SUG")@(CD,6,"SHAA")=SHAA6
 .I +$P(SHAA6,"-")=0,+$P(SHAA6,":",2)=0,$P(SHAA6,"-",2)="23;59" D
 ..K @$$^W4GL("W3SUG")@(CD,6,"SHAA")
 ;
 N SHAA7 S SHAA7=$P(PRM,"~",7)
 I SHAA7'?.P D
 .S @$$^W4GL("W3SUG")@(CD,7,"SHAA")=SHAA7
 .I +$P(SHAA7,"-")=0,+$P(SHAA7,":",2)=0,$P(SHAA7,"-",2)="23;59" D
 ..K @$$^W4GL("W3SUG")@(CD,7,"SHAA")
 ;
 I DAYS=$$ALLDAYS K @$$^W4GL("W3SUG")@(CD,"DAYS")
 ;
 K @$$^W4GL("W3SUG")@(CD,"SHAA")
 Q 1
 ;
 ;
SAVEND ;
 Q
 ;
 ;
SHAA(KVP,DAY,PRM) ;
 N VL S VL=""
 ;
 N IDAY S IDAY=$$INDDAY(DAY)
 ;
 I $G(KVP)'="" D
 .S VL=$G(@$$^W4GL("W3SUG")@(KVP,IDAY,"SHAA"))
 .I VL="",$D(@$$^W4GL("W3SUG")@(KVP,"SHAA")) D
 ..S VL=$G(@$$^W4GL("W3SUG")@(KVP,"SHAA"))
 .S VL=$P(VL,"-",PRM)
 .W "<select id=""d"_IDAY_"p"_PRM_"i"_KVP_"hr"" onChange=""OnChange('"_N_"')"" >"
 ;
 I $G(KVP)="" D
 .I $$^%W1DIR="LTR" D
 ..I PRM=1 W "<b>"_$$^%W1DICT("MESHAA")_"</b>",!
 ..I PRM=2 W "<b>"_$$^%W1DICT("ADSHAA")_"</b>",!
 .W "<select id=""hr"_PRM_""" onChange=""ChangeTime()"" >"
 ;
 N SEL
 I VL="",PRM=2 S VL="23:59"
 ;
 N I F I=0:1:23 D
 .S SEL="" I VL'="",I=+VL S SEL=" selected=""selected"" "
 .W "<option value="""_I_""" "_SEL_" >"
 .W $TR($J(I,2)," ",0)
 .W "</option>",!
 ;
 W "</select>",!
 ;
 W "<b>:</b>",!
 ;
 I $G(KVP) W "<select id=""d"_IDAY_"p"_PRM_"i"_KVP_"mn"" onChange=""OnChange('"_N_"')"" >"
 ;
 I $G(KVP)="" D
 .W "<select id=""mn"_PRM_""" onChange=""ChangeTime()"" >"
 ;
 N I F I=0,30,59 D
 .S SEL="" I VL'="",I=+$P(VL,":",2) S SEL=" selected=""selected"" "
 .W "<option value="""_I_""" "_SEL_" >"
 .W $TR($J(I,2)," ",0)
 .W "</option>",!
 W "</select>",!
 ;
 I $G(KVP)="",$$^%W1DIR="RTL" D
 .I PRM=1 W "<b>"_$$^%W1DICT("MESHAA")_"</b>",!
 .I PRM=2 W "<b>"_$$^%W1DICT("ADSHAA")_"</b>",!
 Q
 ;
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
 ;
SELDAYITEMS ;
 W "<select id=""dayitems"" >",!
 W " <option value=""0"">"_$$^%W1DICT("ALLITEMS")_"</option>",!
 W " <option value=""1"">"_$$^%W1DICT("DAYITEMS")_"</option>",!
 W " <option value=""2"">"_$$^%W1DICT("NODAYITEMS")_"</option>",!
 W "</select>",!
 Q
 ;
DAYS(KVP) ;
 N A
 S A=$G(@$$^W4GL("W3SUG")@(KVP,"DAYS"))
 I A="" S A=$$ALLDAYS
 Q A
 ;
SELTIMEITEMS ;
 W "<select id=""timeitems"" onChange=""ShowDay()"" >",!
 W " <option value=""0"">"_$$^%W1DICT("CHOICESHOWOPTION")_"</option>",!
 W " <option value=""1"">"_$$^%W1DICT("ALLTIMEITEMS")_"</option>",!
 W " <option value=""2"">"_$$^%W1DICT("LIMTIMEITEMS")_"</option>",!
 W "</select>",!
 Q
 ;
NOSHAA(KVP,DAY,SHAA,OPT)
 I $G(KVP)="" Q 0
 N ME,AD,MESHAA,ADSHAA,MEKVPSHAA,ADKVPSHAA,MEPS,ADPS
 S MESHAA=$P(SHAA,"-")
 S ADSHAA=$P(SHAA,"-",2)
 S ME=MESHAA*60+$P(MESHAA,":",2)
 S AD=ADSHAA*60+$P(ADSHAA,":",2)
 N INDD S INDD=$$INDDAY(DAY)
 S KVPSHAA=$G(@$$^W4GL("W3SUG")@(KVP,INDD,"SHAA"))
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
 N SHAA1,SHAA6,SHAA7
 S SHAA1=$G(@$$^W4GL("W3SUG")@(SUG,"12345","SHAA"))
 S SHAA6=$G(@$$^W4GL("W3SUG")@(SUG,"6","SHAA"))
 S SHAA7=$G(@$$^W4GL("W3SUG")@(SUG,"7","SHAA"))
 N DAYS S DAYS=$G(@$$^W4GL("W3SUG")@(SUG,"DAYS"))
 I DAYS'="",DAYS'=1111111 Q 1
 I SHAA1!$P(SHAA1,":",2) Q 1
 I SHAA6!$P(SHAA6,":",2) Q 1
 I SHAA7!$P(SHAA7,":",2) Q 1
 I $P(SHAA1,"-",2)'="23:59",$P(SHAA1,"-",2)'="" Q 1
 I $P(SHAA6,"-",2)'="23:59",$P(SHAA6,"-",2)'="" Q 1
 I $P(SHAA7,"-",2)'="23:59",$P(SHAA7,"-",2)'="" Q 1
 Q 0
 ;
DAY(STAM) ;
 Q $G(%ARG("DAY"))
 ;
SHOWDAY(J,N,PR) ;
 N A,VL
 S A=$$DAYS(N)
 I $G(PR) W "&nbsp;"_$$^%W1DICT("DAY"_J) ;,"&nbsp;"
 S VL="" I $E(A,J) S VL=" checked=""checked"""
 N ID S ID=J
 W "<input type=""checkbox"" id=""day"_ID_"i"_N_""" "_VL
 W " onClick=""OnChange('"_N_"')"">"
 Q
 ;
INDDAY(DAY) ;
 S DAY=$G(DAY)
 I DAY>0,DAY<6 Q "12345"
 Q +DAY
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
