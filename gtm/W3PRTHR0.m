W3PRTHR ; [ 23.09.21 14:09 ] [ 10.07.19 13:20 ] [ 05.06.17 15:49 ] 
 N (JB,%ARG,SRCH)
 I '$D(JB) W " JB number is not defined ! " Q
 I $L($G(SRCH)) D
 .I $E(SRCH,1,2)="&#" D
 ..S SRCH=$$U2H^%L1FRM(SRCH)
 W "<div align=""center"" >",!
 W "<table id=""TblPrt"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" width="""_$S($G(%ARG("NOPICTURES")):"95%",1:"100%")_""" >",!
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
 ;
 W "<th width=""70px"">"_$$^%W1DICT("ITEMCODE")_"</th>"
 W "<th width=""200px"">"_$$^%W1DICT("ITEMNAME")_"</th>"
 W "<th width=""70px"">"_$$^%W1DICT("PRICE")_"</th>"
 W "<th width=""260px"">"_$$^%W1DICT("WEEKDAYS")_"</th>"
 W "<th width=""110px"">"_$$^%W1DICT("MESHAA")_"</th>"
 W "<th width=""110px"">"_$$^%W1DICT("ADSHAA")_"</th>"
 W "<th width=""60px"">"_$$^%W1DICT("ITEMSHOW")_"</th>"
 W "<th>"_$$^%W1DICT("CHANGED")_"</th>"
 W "</tr>",!
 ;
 N N,I
 S N="",I=0 F  S N=$O(@$$^W4GL("PAR")@(N)) Q:N=""  D
 .N SUG S SUG=$$SUG^W4P(N)
 .I SUG,$G(@$$^W4GL("PARSUG")@(N))=0 Q
 .I $G(%ARG("CDKV")),%ARG("CDKV")'=SUG Q
 .I $G(%ARG("CDKV"))="NO",SUG'?.P,SUG'="NO",SUG'="ALL" Q
 .I $L($G(SRCH)),'$$SRCH(SRCH,N) Q
 .N OK S OK=1
 .Q:'OK
 .I $G(%ARG("DAY")),'$E($$DAYS(N),%ARG("DAY")) Q
 .I $G(%ARG("SHAA"))'="",$$NOSHAA(N,%ARG("SHAA"),$G(%ARG("TIMEITEMS"))) Q
 .W "<tr id=""tr"_N_""" "
 . W "style=""background-color:"_$S($$LIM(N):"lightyellow",$$SHOW^W4PRTVW(N)=0:"pink",1:"white")_""" >"
 . S I=I+1
 .
 .W "<td id=""cd"_N_""">&nbsp;"_N_"&nbsp;</td>"
 .
 .W "<td align=""center"">&nbsp;"_$$H2U^%L1FRM($$SHEM^W4P(N))_"&nbsp;</td>"
 .
 .W "<td align=""center"">"_$J($$MH^W4P(N),2,2)_"</td>"
 .
 .W "<td align=""center"">"
 .D
 ..N J,VL,A
 ..I '$G(%ARG("DAY")) F J=1:1:7 D SHOWDAY(J,N)
 ..I $G(%ARG("DAY")) D SHOWDAY(%ARG("DAY"),N)
 .W "</td>"
 .
 .W "<td dir=""LTR"" align=""center"">"
 .D SHAA(N,1)
 .W "</td>"
 .W "<td dir=""LTR"" align=""center"">"
 .D SHAA(N,2)
 .W "</td>"
 .
 .N CHECKED,DIS
 .S CHECKED=1,DIS=0
 .I $$NL(N)=1 S CHECKED=0,DIS=1
 .I $$NL(N),$$NL(N)<1 S CHECKED=0,DIS=0
 .I $$NOPAR^W4PRTVW(N) S CHECKED=0,DIS=0
 .I $G(@$$TFRNOM@(N))=0 S CHECKED=0,DIS=0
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
NL(N) ;
 Q $$NL^W4PRTVW(N)
 ;
GROUP ;
 W "<select "
 I '$D(GRSEL)!$D(GRSEL("CDKV")) W " id=""arrgrid"" onChange=""ChangeGroup(this)"""
 I $D(GRSEL),'$D(GRSEL("CDKV")),$D(N) W " id=""gr"_N_""" onChange=""OnChange('"_N_"')"""
 W " >"
 I '$D(GRSELPAR) W "<option value=""ALL"" >"_$$^%W1DICT("ALLGROUPS")_"</option>"
 W "<option value=""NO"" >"_$$^%W1DICT("NOGROUP")_"</option>"
 ;
 N NN,II S NN="",II=0 F  S NN=$O(@$$^W4GL("PARSUG")@(NN)) Q:NN=""  D
 .;;I $G(@$$^W4GL("W3SUG")@(NN))=0 Q
 .S II=II+1
 .W "<option value="""_NN_""""
 .I '$D(GRSEL),$D(FIRSTGR),II=1 W " selected=""selected"""
 .I $G(GRSEL),NN=GRSEL W " selected=""selected"""
 .W " >"_$$H2U^%L1FRM($G(@$$^W4GL("PARSUG")@(NN)))_"</option>"
 W "</select>"
 Q
 ;
SRCH(SRCH,PAR) ;
 Q $$^W1SRCH(SRCH,PAR)
 ;
FIRSTGR(STAM) ;
 Q $$^W3FRSTGR
 ;
SAVE(PRM) ;
 N CD,SHOW
 ;;W PRM,!
 S PRM=$$CLEAR^%L1FRM(PRM)
 S CD=$P(PRM,"~")
 S SHOW=$P(PRM,"~",2)
 N D S D=$P(PRM,"~",3)
 ;
 N DAYS S DAYS=$G(@$$TFRNOM@(CD,"DAYS"))
 I DAYS="" S DAYS=$$ALLDAYS
 N J F J=1:1:7 I $P(D,",",J)'="" S $E(DAYS,J)=$P(D,",",J)
 ;
 N SHAA S SHAA=$P(PRM,"~",4)
 ;
 S @$$TFRNOM@(CD)=+SHOW
 I SHOW,$$EDITMENU=$$ACTMENU K @$$^W4GL("PRTNO")@(CD)
 ;
 S @$$TFRNOM@(CD,"SHAA")=SHAA
 I +$P(SHAA,"-")=0,+$P(SHAA,":",2)=0,$P(SHAA,"-",2)="23:59" D
 .K @$$TFRNOM@(CD,"SHAA")
 ;
 I DAYS=$$ALLDAYS K ^("DAYS")
 E  S @$$TFRNOM@(CD,"DAYS")=DAYS
 ;
 I $G(@$$TFRNOM@(CD))=1,$D(^(CD))=1 K ^(CD)
 ;
 Q 1
 ;
 ;
SAVEND ;
 I $$EDITMENU=$$ACTMENU D
 .N W3PAR S W3PAR=$$^W4GL("W3PAR")
 .L +@W3PAR:1
 .N N S N="" F  S N=$O(@W3PAR@(N)) Q:N=""  K ^(N,"SHAA"),^("DAYS")
 .M @W3PAR=@$$TFRNOM
 .L -@W3PAR
 ;
 S @$$TFRG=$$ACTMENU
 ;
 Q
 ;
 ;
SHAA(PAR,PRM) ;
 N VL S VL="" I $G(PAR)'="" D
 .S VL=$G(@$$TFRNOM@(PAR,"SHAA"))
 .S VL=$P(VL,"-",PRM)
 .W "<select id=""p"_PRM_"i"_PAR_"hr"" onChange=""OnChange('"_PAR_"')"" >"
 ;
 I $G(PAR)="" D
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
 W "</select>",!
 ;
 W "<b>:</b>",!
 ;
 I $L($G(PAR)) W "<select id=""p"_PRM_"i"_PAR_"mn"" onChange=""OnChange('"_PAR_"')"" >"
 I $G(PAR)="" D
 .W "<select id=""mn"_PRM_""" onChange=""ChangeTime()"" >"
 ;
 N I F I=0,30,59 D
 .S SEL="" I VL'="",I=+$P(VL,":",2) S SEL=" selected=""selected"" "
 .W "<option value="""_I_""" "_SEL_" >"
 .W $TR($J(I,2)," ",0)
 .W "</option>",!
 W "</select>",!
 ;
 I $G(PAR)="",$$^%W1DIR="RTL" D
 .I PRM=1 W "<b>"_$$^%W1DICT("MESHAA")_"</b>",!
 .I PRM=2 W "<b>"_$$^%W1DICT("ADSHAA")_"</b>",!
 Q
 ;
 ;
SELDAY ;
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
DAYS(PAR) ;
 N A
 S A=$G(@$$TFRNOM@(PAR,"DAYS"))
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
NOSHAA(PAR,SHAA,OPT)
 I $G(PAR)="" Q 0
 N ME,AD,MESHAA,ADSHAA,MEPARSHAA,ADPARSHAA,MEPS,ADPS
 S MESHAA=$P(SHAA,"-")
 S ADSHAA=$P(SHAA,"-",2)
 S ME=MESHAA*60+$P(MESHAA,":",2)
 S AD=ADSHAA*60+$P(ADSHAA,":",2)
 S PARSHAA=$G(@$$TFRNOM@(PAR,"SHAA"))
 S MEPARSHAA=$P(PARSHAA,"-")
 S ADPARSHAA=$P(PARSHAA,"-",2)
 I ADPARSHAA="" S ADPARSHAA="23:59"
 S MEPS=MEPARSHAA*60+$P(MEPARSHAA,":",2)
 S ADPS=ADPARSHAA*60+$P(ADPARSHAA,":",2)
 I MEPS>AD!(ADPS<ME) Q 1
 I OPT=2,+MEPS=0,ADPS>1438,$$FULLDAYS(PAR) Q 1
 Q 0
 ;
FULLDAYS(PAR)
 N DAYS S DAYS=$G(@$$TFRNOM@(PAR,"DAYS"))
 I DAYS=""!(DAYS=$$ALLDAYS) Q 1
 Q 0
 ;
ALLDAYS(STAM) ;
 Q "1111111"
 ;
LIM(PAR) ;
 I $D(@$$TFRNOM@(PAR))<10 Q 0
 N SHAA S SHAA=$G(@$$TFRNOM@(PAR,"SHAA"))
 N DAYS S DAYS=$G(@$$TFRNOM@(PAR,"DAYS"))
 I SHAA="",DAYS=""!(DAYS=1111111) Q 0
 I +SHAA=0,'$P(SHAA,":",2),$P(SHAA,"-",2)="23:59",DAYS=""!(DAYS=1111111) Q 0
 Q 1
 ;
TFRG(STAM) ;
 Q $$^W4GL("W3PARM")
 ;
 ;
SELMENU(PRM) ;
 N TFRG S TFRG=$$TFRG
 ;
 N ID S ID="menu"
 I PRM="ACT" S ID="actmenu"
 W "<select id="""_ID_""" "
  W " onChange=""ChangeMenu('"_PRM_"')"" "
 W ">",!
 ;
 N A,N S N="" F  S N=$O(@TFRG@(N)) Q:N=""  D
 .S A=$G(^(N))
 .W "<option value="""_N_""" "
 . I PRM="ACT",N=$$ACTMENU W " selected=""selected"" "
 . I PRM="EDIT",N=$$EDITMENU W " selected=""selected"" "
 .W ">"_$$H2U^%L1FRM(A)_"</option>",!
 ;
 W "</select>",!
 Q
 ;
TFRNOM(STAM) ;
 Q $$^W4GL("W3PARM")_"("_$$EDITMENU_")"
 ;
EDITMENU(STAM) ;
 N NOM
 S NOM=$$GETP^%W1PRM("EDITMENU")
 S:NOM<1 NOM=1
 Q NOM
 ;
ACTMENU(STAM) ;
 N NOM
 S NOM=$$GETP^%W1PRM("ACTMENU")
 S:NOM<1 NOM=1
 Q NOM
 ;
INIT ;
 I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))
 ;
 N TFRG S TFRG=$$TFRG
 ;
 I $G(@TFRG) D
 .N NOM S NOM=@TFRG
 .K @TFRG@(NOM)
 .M @TFRG@(NOM)=@$$^W4GL("W3PAR")
 .S @TFRG=NOM
 .
 I $D(@TFRG)<10,$D(@$$^W4GL("W3PAR")) D
 .M @TFRG@(1)=@$$^W4GL("W3PAR")
 .S @TFRG@(1)=$$TV^%W1DICT($$^%W1LNG,"DAYMENU")
 .S @TFRG=1
 ;
 N ACTMENU
 S ACTMENU=$G(@$$TFRG)
 I ACTMENU<1 S ACTMENU=1
 D PUT^%W1PRM("EDITMENU",ACTMENU)
 D PUT^%W1PRM("ACTMENU",ACTMENU)
 Q
 ;
 ;
NEWMENU(NM) ;
 N NEW S NEW=$O(@$$TFRG@(999999),-1)+1
 N N S N="" F  S N=$O(@$$^W4GL("W3PAR")@(N)) Q:N=""  D
 .S @$$TFRG@(NEW,N)=$G(@$$^W4GL("W3PAR")@(N))
 ;
 S @$$TFRG@(NEW)=$$INVH^%L1FRM($$CNWEB^%L1FRM(NM))
 D PUT^%W1PRM("EDITMENU",NEW)
 Q 1
 ;
 ;
CHNMENU(NM) ;
 S @$$TFRG@($$EDITMENU)=$$INVH^%L1FRM($$CNWEB^%L1FRM(NM))
 Q 1
 ;
DELMENU(NOM) ;
 K @$$TFRG@(NOM)
 S @$$TFRG=$$ACTMENU
 D PUT^%W1PRM("EDITMENU",$$ACTMENU)
 Q 1
 
 
 
 
 
