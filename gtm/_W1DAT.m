%W1DAT(COD,DT,TXT) ; [ 08.12.25 17:26 ] [ 29.08.25 12:33 ] [ 11.08.25 13:07 ] 
 N WD,DD,MM,YY,DAT S WD=$$WD
 ;
 S (DD,MM,YY)=""
 S DT=$G(DT)
 S TXT=$G(TXT)
 ;
 I $G(DT)="",$$OLDDAT D
 .S DD="" S MM=$ZD($H,"MM"),YY=$ZD($H,"YY")
 .N DN S DN=$ZD($H,"DD") I DN<11 S MM=""
 .I DN<11,+MM=1 S MM=""
 ;
 I $G(DT)="",'$$OLDDAT S DT=+$H
 ;
 I $G(DT)="-" S (DD,MM,YY)=""
 ;
 S DT=$TR(DT,"/",".")
 ;
 I $G(DT)?2N1"."2N1"."2N D
 .S DD=$P(DT,".",1)
 .S MM=$P(DT,".",2)
 .S YY=$P(DT,".",3)
 ;
 I $G(DT)?2N1"."2N1"."4N D
 .S DD=$P(DT,".",1)
 .S MM=$P(DT,".",2)
 .S YY=$E($P(DT,".",3),3,4)
 ;
 I $G(DT)?1"."2N1"."2N D
 .S DD=""
 .S MM=$P(DT,".",2)
 .S YY=$P(DT,".",3)
 ;
 I $P($G(DT),",")?5N D
 .S DD=$ZD(DT,"DD")
 .S MM=$ZD(DT,"MM")
 .S YY=$ZD(DT,"YY")
 ;
 S ^AA("W1DAT","DT")=DT
 S DAT=DD_"."_MM_"."_YY
 S ^AA("W1DAT","DAT0")=DAT
 ;
 I $D(%W1DAT("TD")) D  ; -- TEXT
 .W:$G(TXT)'="" "<td>&nbsp;&nbsp;"_$G(TXT)_"</td>"
 ;
 I DT'?5N S DT=$$^%L1DC(DT,3)
 ;
 I $$^W4TABLET=2 S %W1DAT("CLND")=2 G CLND2
 I '$G(%W1DAT("CLND")) G INP ; -- !!!
 ;
 ; ; --------- CALENDER -------
 ;
 W "<td dir="""_$$^%W1DIR_""" align="""_$G(%W1DAT("ALIGN"),"center")_""""
 I $D(%W1DAT("TD")) W " width=""90px"""
 W " >",!
 I '$D(%W1DAT("TD")) W $G(TXT)_" " W "</td><td width=""80px"">",!
 ;
 I DT'?5N S DT=$$^%L1DC(DT,3)
 ;
 I $G(%W1DAT("CLND"))=1 D
 .W "<input type=""text"" name="""_COD_""" id="""_COD_""" size=""8"""
 .W " style=""background-color:yellow;text-align:center"""
 .W " value="""_DAT_""""
 .W " onClick=""getClnd(this);"""
 .D ONCHANGE
 .W " />&nbsp;"
 ;
CLND2 ;
 I +$G(%W1DAT("CLND"))=2 D
 .N DAYS S DAYS=$P(%W1DAT("CLND"),";",2)
 .N SM S SM=$P(%W1DAT("CLND"),";",3)
 .I 'DAYS S DAYS=$S($$^W4TABLET:540,1:30),SM=$S($$^W4TABLET:360,1:10)
 .W "<select name="""_COD_""" id="""_COD_""""
 .D ONCHANGE
 .I $D(%W1DAT("KEYPRESS")) D ONKEYPRESS
 .I $G(%W1DAT("TABIND")) W " tabindex="""_%W1DAT("TABIND")_""" "
 .I $G(%W1DAT("STYLE")) W " style="""_STYLE_""" "
 .W ">",!
 .N I,DT0,DTS S DT0=$$^%L1DC(DAT,3)
 .I $$GETP^%W1PRM("ELPOS"),DT0>+$H!$$^W4TABLET S DT0=+$H
 .I $$GETP^%W1PRM("ELPOS"),$$^W4TABLET,'DT S DT=$$^W4DZ
 .N I,DTS
 .;;S ^AA("DT0")=DT0,^AA("SM")=SM,^AA("DT")=DT,^AA("DAYS")=DAYS
 .I SM>720 S SM=720
 .F I=1:1:DAYS D
 ..S DTS=DT0-SM+I-1
 ..N VL S VL=$$^%L1DC(DTS,1)
 ..I $$^W3VLDDT(DTS)'>0,$$ONLINE^W4DLVCSR Q
 ..W "<option value="""_VL_""" "
 ..I DTS=DT W " selected=""selected"" "
 ..W " >"
 ..I $$^%W1LNG="H" W VL_" "_$$H2U^%L1FRM($$^%L1DC(DTS,9))
 ..I $$^%W1LNG="E" D
 ...N ND S ND=$$^%L1DC(DTS,8)
 ...W VL_" "_$P("Sn/Mn/Ts/We/Th/Fr/St","/",ND)
 ..W "</option>",!
 .W "</select>"
 ;
 I $$^W4TABLET=2 G END
 G ED1
 ;
 ; ------------ INPUT DAT
 ;
INP ;
 ;;W "INP:COD="_COD_"  TXT="_TXT_"  DD="_DD_"  MM="_MM_" YY="_YY_" WD="_WD,! ;
 I $D(%W1DAT("TD")) W "<td>"
 N STDT S STDT=$$STDT(COD,TXT,DD,MM,YY,WD)
 W STDT
ED ;
ED1 ;
 ;
 I $D(%W1DAT("TD")) W "</td>",!
 ;
END ;
 K %W1DAT Q
 ;
 ;
ONCHANGE ;
 I $D(%W1DAT("W3ORDHD")) W " onChange=""ChangeDat('"_$$GET^%W1PRM("CODE")_"')"""
 I $D(%W1DAT("CHANGE")) W " onChange=""ChangeDat('"_$$GET^%W1PRM("CODE")_"')"""
 Q
 ;
TIME(COD,TM,TXT) ;
 N HR,MN S HR="",MN="00"
 I $L(TM) D
 .I TM[":" S HR=$P(TM,":"),MN=$P(TM,":",2) Q
 .I TM?1N.N S TM=$P($H,",")_","_TM
 .S HR=$ZD(TM,"24")
 .S MN=$ZD(TM,"60")
 ;
 N WD S WD=$$WD
 ;
 I '$D(%W1DAT("TDTM")) W $S($$^%W1LNG'="H":$G(TXT)_"&nbsp",1:"")
 I $D(%W1DAT("TDTM")) D
 .I $L($G(TXT)) D
 ..W "<td style=""align:"_$S($$^%W1DIR="RTL":"left",1:"right")_";"_$S($D(%W1DAT("TXTCOLOR")):"color:"_%W1DAT("TXTCOLOR"),1:"")_""" >",$G(TXT),"</td>"
 .W "<td dir=""LTR"" "
 .W "  align="""_$S($D(%W1DAT("ALIGN")):%W1DAT("ALIGN"),1:"center")_""">",!
 ;
 W "<input type=""text"" name="""_COD_"hr"" id="""_COD_"hrid"" "
  D INPPRM(HR)
 W "/>&nbsp;",!
 W ! ;
 W "<input type=""text"" name="""_COD_"mn"" id="""_COD_"mnid"""
  D INPPRM(MN)
 W "/>&nbsp;"
 ;
 I '$D(%W1DAT("TDTM")) W $S($$^%W1LNG="H":$G(TXT),1:"")
 I $D(%W1DAT("TDTM")) W "</td>"
 K %W1DAT
 Q
 ;
INPPRM(VL) ;
 W $$INPPRM1(VL)
 I $D(%W1DAT("W3ORDHD")) D
 .W "onChange=""CallTfr('"_$$GET^%W1PRM("CODE")_"')"" "
 Q
 ;
 ;
STDT(COD,TXT,DD,MM,YY,WD) ;
 I $G(MM)="",$G(YY)="",$G(DD)?2N1"."2N1"."2N N DT S DT=DD D
 .S MM=$P(DD,".",2)
 .S YY=$P(DD,".",3)
 .S DD=$P(DD,".")
 ;
 I $G(MM)="",$G(YY)="",$G(DD)?2N1"/"2N1"/"2N N DT S DT=DD D
 .S MM=$P(DD,"/",2)
 .S YY=$P(DD,"/",3)
 .S DD=$P(DD,"/")
 ;
 S:'$G(WD) WD=$$WD
 S:'$D(TXT) TXT=""
 S:'$D(DD) DD="" S:'$D(MM) MM="" S:'$D(YY) YY=""
 ;
 N STDT S STDT=""
 ;
 I '$$OLDDAT D  G STDTE
 .N DT S DT=0 I DD S DT=$$^%L1DC(DD_MM_YY,3)
 .I DD="" D
 ..S DT=$S($$^W4ELPOS:$$^W4DZ,1:$H)
 ..N DAT S DAT=$ZD(DT,"DDMMYY")
 ..S DD=$E(DAT,1,2)
 ..S MM=$E(DAT,3,4)
 ..S YY=$E(DAT,5,6)
 .;;W "NOOLD: DD="_DD_"  MM="_MM_" YY="_YY,! ;
 .D STDTSEL
 ;
 ;
 S STDT=STDT_"<table dir="""_$$^%W1DIR_""" align=""center"" border=""0""><tr>"
 I '$D(%W1DAT("TD")),$L($G(TXT)) D
 .S STDT=STDT_"<td>"_$G(TXT)_"</td>"
 ;
 D EQ
 S STDT=STDT_"<td "_$$STYLE^%W1DIR("LTR")_" align=""center"" >"
 S STDT=STDT_"<input type=""text"" name="""_COD_"dd"" id="""_COD_"IDdd"""
 S STDT=STDT_$$INPPRM1(DD)
 D CHANGE(COD)
 S STDT=STDT_" onBlur=""VldDD('"_COD_"IDdd')""/>&nbsp;"
 ;
 S STDT=STDT_"<input type=""text"" name="""_COD_"mm"" id="""_COD_"IDmm"""
 S STDT=STDT_$$INPPRM1(MM)
 D CHANGE(COD)
 S STDT=STDT_" onBlur=""VldMM('"_COD_"IDmm')"" />&nbsp;"
 ;
 S STDT=STDT_"<input type=""text"" name="""_COD_"yy"" id="""_COD_"IDyy"""
 S STDT=STDT_$$INPPRM1(YY)
 D CHANGE(COD)
 S STDT=STDT_" onBlur=""VldYY('"_COD_"IDyy')"" />&nbsp;"
 S STDT=STDT_"</td>"
 D DAY
 ;
 ;;D EQ
 ;
 S STDT=STDT_"</tr></table>"
 ;
STDTE ;
 Q STDT
 ;
 ;
INPPRM1(VL) ;
 N A
 S A=" maxlength=""2"" style=""width:"_WD_";text-align:center"
 I $$1024^W4WDSCR S A=A_";font-size:"_$$^W3FSZ(10)
 s A=A_""""
 S A=A_" value="""_VL_""" "
 S A=A_" onClick=""this.select()"" "
 S A=A_" onKeyUp=""OnDateKeyUp(this,event)"" "
 I $D(%W1DAT("W3ORDHD")) D
 .S A=A_"onKeyPress=""OnKeyPress(event)"" "
 .S A=A_"onChange=""CallTfr('"_$$GET^%W1PRM("CODE")_"')"""
 Q A
 ;
STDTRP(COD,TXT,DD,MM,YY,WD) ;
 Q $$RPL^%L1FRM($$STDT(COD,TXT,DD,MM,YY,WD),"'","\'")
 ;
CHANGE(COD) ;
 I $L($G(%W1DAT("CHANGE"))) S STDT=STDT_" onChange="""_$TR(%W1DAT("CHANGE"),"""","'")_"""" Q
 S STDT=STDT_" "_$$CHNDT(COD)
 Q
 ;
TIMENEW(COD,TM,TXT,PR) ;
 ; PR '< 1 - MINUTES
 ;--------------------------
 W "<table dir=""LTR"" cellpadding=""1px"" width=""70px"">",!
 W "<tr>",!
 I $L($G(TXT)),$$^%W1DIR="LTR" D TMNTXT
 D
 .N HR,MN,I
 .S HR=$P(TM,":",1),MN=$P(TM,":",2)
 .W "<td dir=""LTR"">"
 .W "<select id="""_COD_"hr"" "
 .I $D(%W1DAT("KEYPRESS")) D ONKEYPRESS
 .W ">",!
 .F I=0:1:24 D
 ..W "<option"
 ..N VL S VL=$TR($J(I,2)," ",0) I $G(PR)<1 S VL=VL_":00"
 ..W " value="""_VL_""""
 ..I +I=+HR W " selected=""selected"""
 ..W ">"_$J(VL,10)_"</option>",!
 ..I I=24 Q
 ..I $G(PR)<1 D
 ...W "<option"
 ...S VL=$TR($J(I,2)," ",0)_":30"
 ...W " value="""_VL_""""
 ...I +I=+HR,MN=30 W " selected=""selected"""
 ...W ">"_$J(VL,10)_"</option>",!
 .
 .I '$G(PR) D
 ..W "<option value=""24HR"""
 ..I HR["24HR" W " selected=""selected"""
 ..W ">"_$$^%W1DICT("24HR")_"</option>",!
 ..W "<option value=""LAST"""
 ..I HR["LAST" W " selected=""selected"""
 ..W ">"_$$^%W1DICT("LASTCLIENT")_"</option>",!
 .
 .I $D(%W1DAT("SHBT")) D
 ..W "<option value=""SHBT1"""
 ..I HR["SHBT1" W " selected=""selected"""
 ..W ">"_$$^%W1DICT("SHABAT1")_"</option>",!
 ..W "<option value=""SHBT2"""
 ..I HR["SHBT2" W " selected=""selected"""
 ..W ">"_$$^%W1DICT("SHABAT2")_"</option>",!
 .
 .W "</select>",!
 .W "</td>",!
 .
 .I $G(PR)'<1 D
 ..W "<td>"
 ..W "<select id="""_COD_"mn"" "
 ..I $D(%W1DAT("KEYPRESS")) D ONKEYPRESS
 ..W " >",!
 ..F I=0:5:55 D
 ...W "<option"
 ...N VL S VL=$TR($J(I,2)," ",0)
 ...I +I=+MN W " selected=""selected"""
 ...W " value="""_VL_""""
 ...W " >"_VL_"</option>",!
 .W "</select>",!
 ;
 I $L($G(TXT)),$$^%W1DIR="RTL" D TMNTXT
 W "</tr>",!
 W "</table>",!
 Q
TMNTXT ;
 W "<td "
 W " dir="""_$$^%W1DIR_""""
 W " align="""_$S($$^%W1DIR="LTR":"left",1:"right")_""""
 W ">"
 W $$H2U^%L1FRM(TXT)
 W "</td>"
 Q
 ;
ONKEYPRESS ;
 W " onKeyPress=""OnKeyPress(event,this)"" "
 Q
 ;
WD(STAM) ; 
 Q $$^W4KF(25)
 ;;I $$^W4TABLET Q 32 
 Q 25 
 ;
STDTSEL ; 
 N DAT S DAT=$G(DT)
 I DAT?5N S DAT=$ZD(DAT,"DDMMYY")
 I DAT="" S DAT=$ZD($H,"DDMMYY")
 ;;W "STDTSEL.DAT="_DAT_"  DD="_DD_"  MM="_MM_"  YY="_YY,! ; *** 
 ;;S STDT=STDT_"<table dir="""_$$^%W1DIR_""" border=""0"" "_$$^%W1ALIGN_"><tr>"
 S STDT=STDT_"<table dir="""_$$^%W1DIR_""" border=""0"" align=""center""><tr>"
 ;
 I $G(TXT)'="",'$D(%W1DAT("TD")) D
 .S STDT=STDT_"<td "_$$STYLE^%W1DIR_"> "_$G(TXT)_" </td>"
 ;
 D EQ
 S ^AA("W1DAT","DAT")=DAT
 S STDT=STDT_"<td dir=""LTR"">"
 S STDT=STDT_"<select name="""_COD_"dd"" "_$$CHNDT(COD)_" id="""_COD_"IDdd"" >"
 ;
 N J F J=0:1:31 S STDT=STDT_"<option value="""_$$DOP(J)_""" "_$$SEL(J,DAT,"DD")_">"_$$DOP(J)_"</option>"
 S STDT=STDT_"</select>"
 ;
 S STDT=STDT_"<select name="""_COD_"mm"" "_$$CHNDT(COD)_" id="""_COD_"IDmm"" >"
 F J=0:1:12 S STDT=STDT_"<option value="""_$$DOP(J)_""" "_$$SEL(J,DAT,"MM")_" >"_$$DOP(J)_"</option>"
 S STDT=STDT_"</select>"
 ;
 S STDT=STDT_"<select name="""_COD_"yy"" "_$$CHNDT(COD)_" id="""_COD_"IDyy"" >"
 F J=0:1:99 S STDT=STDT_"<option value="""_$$DOP(J)_""" "_$$SEL(J,DAT,"YY")_" >"_$$DOP(J)_"</option>"
 S STDT=STDT_"</select></td> "
 ;
 I '$D(%W1DAT("NODAY")) D DAY
 ;;D EQ
 S STDT=STDT_"</tr></table>"
 Q
 ;
 ;
DAY ;
 N DAY S DAY="" I $G(DT) S DAY=$$^W3DAY(DT) 
 S STDT=STDT_"<td id="""_COD_"day"" dir="""_$$^%W1DIR_""">"_DAY_"</td>"
 Q
 ;
DOP(J) ; 
 Q $TR($J(J,2)," ",0) 
 ;
SEL(J,DAT,IND)
 ;;W "SEL.DAT="_DAT_" J="_J ; ***
 N DD,MM,YY
 S DAT=$TR(DAT,"./","") 
 S DD=$E(DAT,1,2) 
 S MM=$E(DAT,3,4) 
 S YY=$E(DAT,5,6) 
 I IND="DD",+J=+DD Q " selected=""selected"" "
 I IND="MM",+J=+MM Q " selected=""selected"" "
 I IND="YY",+J=+YY Q " selected=""selected"" "
 Q "" 
 ; 
LM(DAT) ;
 Q $$LMM^%L1DC(DAT)
 ;
OLDDAT(STAM) ; 
 I $$OLDDAT^W4PRM!$G(%ARG("OLDDAT"))!$G(%W1DAT("OLDDAT")) Q 1
 Q 0
 ;
CHNDT(COD) ;
 N ST S ST="onChange=""OnChangeW1Dat('"_COD_"')"" "
 Q ST 
 ;
EQ ; 
 ;;I $E(COD,1,3)="ADD",'$D(%W1DAT("NOEQ")),$D(%W1DAT("="))!$$DELIS^W4PRM!'$$NOEQDAT^W4PRM D
 I $E(COD,1,2)="AD"!(COD?1"DAT2".E),'$D(%W1DAT("NOEQ")),$D(%W1DAT("="))!$$DELIS^W4PRM!'$$NOEQDAT^W4PRM D
 .;;I $$1024^W4WDSCR,'$D(%W1DAT("=")) Q
 .N MEDAT,ADDAT
 .S ADDAT=COD
 .I $E(COD,1,2)="AD" S MEDAT="ME"_$E(COD,3,20)
 .I $E(COD,1,4)="DAT2" S MEDAT="DAT1"_$E(COD,5,20)
 .S STDT=STDT_"<td width=""5%"">&nbsp;</td>"
 .S STDT=STDT_"<td><input type=""button"" style=""height:"_$$^W4KF(28)_"px;width:"_$$^W4KF(28)_"px"""
 .S STDT=STDT_" value=""="" onclick=""SameDate('"_MEDAT_"','"_ADDAT_"')"" /></td>"
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
