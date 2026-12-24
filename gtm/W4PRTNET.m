W4PRTNET ; [ 05.10.26 14:13 ] [ 12.08.26 11:06 ] [ 06.07.26 13:02 ] 
 N (JB,%ARG,%REM)
 I '$D(JB) W " JB number is not defined ! " Q
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 S MSDR=$G(%ARG("MSDR"))
 I 'MSDR W " MSDR parameter is not defined ! " Q
 S NETSEND=""
 D MMRKZ^W4MRKG(MSDR)
 ;
 S %ARG("MSD")=$O(MMRKZ(""))
 S MSD=%ARG("MSD")
 I MSD="" W " MSDR array is empty ! " Q
 D PUT^%W1PRM("MSDNET",MSD)
 ;
 S W3PRTPC=""
 D CRSUG ; ---> ^PARCAT
 ;
 S KVZ=$$^W4PARCAT
 D TMPTF K @TMPTF
 S PG=0,I=0
 ;
 S LCOD=8,RSIZE=10
 ;
 I $$SID D ^W3SIDKVZ
 ;
 I '$$SID D
 .N N,I S N="",I=0 F  S N=$O(@KVZ@(N)) Q:N=""  D SETTMPF(N)
 ;
 I '$$ONEPRICE D  ; -- IF ONEPRICE FROM INIT
 .S PRT="" F  S PRT=$O(@$$^W4GL("PAR")@(PRT)) Q:PRT=""  D
 ..N A,MH,ACT
 ..S A=$G(^(PRT)),MH=$J($P(A,"**",2),2,2)
 ..
 ..D  ; -- FIRST MSD ONLY
 ...S ACT=$P($G(@$$PRTNET@(MSD,PRT)),"\",2)
 ...I ACT'=0,ACT'=1 S ACT='$$NOPAR^W4PRTVW(PRT)
 ...I $$NOPAR^W4PRTVW(PRT) S ACT=0 
 ...S @$$^W4MAIN("TMPMA")@(MSD,PRT)=MH_"\"_ACT
 ...Q  ; ***
 ...D CRTMP^W3HZTSF(PRT,$$^W3TMPTF)
 ...N N S N="" F  S N=$O(@$$^W4MAIN("TMPTF")@(3,N)) Q:N=""  D
 ....S A1=$G(^(N))
 ....N CDT S CDT=$P(A1,"~") Q:CDT=""  Q:CDT["-C"  Q:CDT["-H"
 ....S MHT=$J($G(@$$^W4GL("MHT")@(PRT,CDT)),2,2)
 ....S @$$^W4MAIN("TMPMA")@(MSD,PRT,CDT)=MHT
 ;
 I $G(%ARG("CDKV"))="" S %ARG("CDKV")=$O(@TMPTF@(1,""))
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 ;
 I $$PRINT D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,100")
 I $$SNDMAIL!$$PRINT G BODY
 ;
 D DIVBUT
 ;
 D DIVSEND
 ;
 ;;W "<br />" D VOSC
 W "<div dir="""_$$^%W1DIR_""">",!
  W "<marquee id=""mrq"" style=""visibility:hidden"" direction="""_$S($$^%W1DIR="RTL":"right",1:"left")_""" >",!
  W " <span style=""color:green;font-size:"_$$^W3FSZ(12)_";"_$$FONTFM^W3CSS_";font-weight:bold"" >"_$$^%W1DICT("WAIT")_"</span> ",!
  W "</marquee>",!
 W "</div>",!
 ;
BODY ;
 S KVNP="" F  S KVNP=$O(@TMPTF@(1,KVNP)) Q:KVNP=""  D
 .S KV=$G(@TMPTF@(1,KVNP,"KV")) Q:'KV
 .I $G(%ARG("CDKV")),KV'=$G(%ARG("CDKV")) Q
 .
 .I I>0 D CLOSETBL
 .I I>3,$$PRINT D PGBREAK
 .
 .N JJ S JJ=0
 .I $G(%ARG("SRCH"))'="" D  Q:'JJ
 ..D PARSID(KV)
 ..S PRTNP="" F  S PRTNP=$O(@TMPTF@(2,PRTNP)) Q:PRTNP=""  D
 ...N PRT S PRT=$G(^(PRTNP)) I PRT="" Q
 ...I $D(@$$^W4GL("PAR")@(PRT))=0 Q
 ...I '$G(%ARG("CLOSED")),'$$PAILBASE(MSDR,PRT) Q
 ...S JJ=JJ+1
 .
 .D KOT(KV)
 .D PARSID(KV)
 .
 .S PRTNP="" F  S PRTNP=$O(@TMPTF@(2,PRTNP)) Q:PRTNP=""  D
 ..N PRT S PRT=$G(^(PRTNP)) I PRT="" Q
 ..I $D(@$$^W4GL("PAR")@(PRT))=0 Q
 ..I '$G(%ARG("CLOSED")),'$$PAILBASE(MSDR,PRT) Q
 ..S I=I+1 I I>RSIZE,$$PRINT D PEREH
 ..D STR(PRT)
 ..D SETTMPMAT(PRT)
 ..I $$ADD D STRADD(PRT)
 ..W "<tr><td colspan=""30""><hr></td></tr>" D VOSC
 .
 .W "</table>",!
 .W "</div>",!
 Q
 ;
 ;
PRTNET(STAM) ;
 Q "^|$$^W3MAIN|W4PRTNET"
 ;
STR(PRT) ;
 I '$G(%ARG("CLOSED")),'$$PAILBASE(MSDR,PRT) Q
 N MSDR S MSDR=$G(%ARG("MSDR"))
 W "<tr style=""font-size:"_$$^W3FSZ($$FSZ)
  I $$ONEPRICE,$G(MSDR),'$$PAILBASE(MSDR,PRT) W ";background-color:pink"
  W """ id=""tr"_PRT_""" "
  ;
 W ">"
 W " <td id=""cd"_PRT_""">"
  W "<input type=""checkbox"" id=""pail"_PRT_""" "
    W $S($$PAILALL(PRT):"checked=""checked""",1:"")
    W " onClick=""ClearAll('"_PRT_"')"" "
  W " />"
  I '$$ONEPRICE D
  .W "<input type=""button"" value=""="" onClick=""SetAllPrices('"_PRT_"')"" />",!
  ;
  W "&nbsp;"_PRT_"&nbsp;"
 W "</td>"
 ;
 W " <td align=""center"">"_$$H2U^%L1FRM($$SHEM^W4P(PRT))_"<br />"
  W " <span class=""desc"" style=""font-size:"_$$^W3FSZ($$FSZ)_";font-weight:100;color:blue"">"_$$H2U^%L1FRM($$DESC^W4P(PRT))_"</span>"
 W "</td>"
 ;
 N N S N="" F  S N=$O(MMRKZ(N)) Q:N=""  D
 .W "<td id=""td"_N_"-"_PRT_""" >"
 . D
 . .S MH=$$MH(N,PRT)
 . .W "<input type=""text"" id=""prc"_N_"-"_PRT_""" value="""_$J(MH,2,2)_""" style=""font-size:"_$$^W3FSZ($$FSZ)_""" "
 . .W " onClick=""FocSel(this)"" "
 . .I $$ONEPRICE W "readonly=""readonly"" "
 . .W " maxlength=""7"" size=""5"" onChange=""ChangePrice(this)"" >"
 . W "<input type=""checkbox"" id=""act"_N_"-"_PRT_""" "_$S($$PAIL(N,PRT):"checked=""checked""",1:"")_" onClick=""ChangeAct(this)"" />"
 .W "</td>",!
 ;
 W "</tr>" D VOSC
 Q
 ;
 ;
PEREH ;
 D CLOSETBL
 I $$PRINT D PGBREAK
 D KOT(KV,1)
 S RSIZE=10
 Q
 ;
CLOSETBL ;
 W "</table>",!
 W "</div>",!
 Q
 ;
KOT(KV,PRH) ;
 S PG=PG+1,I=1
 W "<table width=""94%"" dir="""_$$^%W1DIR_""">" D VOSC
  W "<tr>" D VOSC
   W "<td "
    W " style=""text-align:center;width:90%;color:darkred;font-size:"_$$^W3FSZ(16)
    W """>"
     W $$H2U^%L1FRM($G(@$$^W4GL("PARSUG")@(KV)))
     I $G(PRH) D
      .W "&nbsp;&nbsp;"
      .W "<span style=""color:black;font-size:"_$$^W3FSZ($$FSZ+1)_""">"
      . W " ( "_$$^%W1DICT("CONTINUE")_" ) "
      .W "</span>" D VOSC
    W "</td>" D VOSC
    W "<td>"
     W $$^%W1DICT("PAGE")_" "_PG
    W "</td>"
  W "</tr>" D VOSC
 W "</table>",!
 ;
 S BORD=0 ;1
 I $$SNDMAIL S BORD=0
 ;
 W "<div style=""width:100%;height:"_$S($L($G(%ARG("SRCH"))):50,1:65)_"%;overflow-y:auto;overflow-x:auto"">",!
 ;
 W "<table id=""TblPrt"_KV_""" dir="""_$$^%W1DIR_""" border="""_BORD_""" cellspacing=""0"" width=""100%"">" D VOSC
 ;
 I '$$NOFIX W "<thead style=""position:sticky;top:0;z-index:10"">",!
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:white;font-size:"_$$^W3FSZ($$FSZ)_";font-weight:bold"
 W """ >"
  W "<th width=""5%"">"_$$^%W1DICT("ITEMCODE")_"</th>"
  W "<th width=""12%"">"_$$^%W1DICT("ITEMNAME")_"</th>"
  S N="" F  S N=$O(MMRKZ(N)) Q:N=""  D
  .S MRKZ1=MMRKZ(N)
  .W "<th>"
  . W N_" "_$$H2U^%L1FRM(MRKZ1)
  .W "</th>",!
 W "</tr>" D VOSC
 I '$$NOFIX W "</thead>",!
 Q
 ;
PGBREAK ;
 W "<p style=""page-break-before:always"">" D VOSC
 Q
 ;
PARSID(N) ;
 N NP,PRT,MMM,I1,N2
 S I1=0  D TMPTF K @TMPTF@(2)
 ;
 I $$SID,$D(@$$^W4GL("P1PARSID")@(N))>9 D
 .S NP="" F  S NP=$O(@$$^W4GL("P1PARSID")@(N,NP)) Q:NP=""  D
 ..S N2=$G(^(NP)) Q:N2=""
 ..I '$D(@$$^W4PARCAT@(N,N2)) Q
 ..I $G(%ARG("SRCH"))'="",'$$^W1SRCH(%ARG("SRCH",N2)) Q
 ..D CTF2
 ..S MMM(N2)=""
 ;
 S N2="" F  S N2=$O(@$$^W4PARCAT@(N,N2)) Q:N2=""  D
 .I $G(%ARG("SRCH"))'="",'$$^W1SRCH(%ARG("SRCH"),N2) Q
 .I '$D(MMM(N2)) D CTF2
 Q
 ;
 ;
CTF2 S I1=I1+1
 S @TMPTF@(2,I1)=N2
 Q
 ;
TMPTF S TMPTF=$$^W4MAIN("TMPTF")
 Q
 ;
 ;
GROUP ;
 N II S II=0
 W "<select "
  W " id=""arrgrid"" onChange=""ShowPrt()"""
 W " >"
 W "<option value=""-1"">"_$$^%W1DICT("CHOICEGROUP")_"</option>"
 I '$$^W4MUCHIT W $$OPTION("ALL",$G(GRSEL))_$$^%W1DICT("ALLGROUPS")_"</option>"
 ;
 N KVNP,VW
 S KVNP="" F  S KVNP=$O(@TMPTF@(1,KVNP)) Q:KVNP=""  D
 .S KV=$G(@TMPTF@(1,KVNP,"KV")) Q:'KV
 .I '$D(@$$^W4GL("PARSUG")@(KV)) Q
 .I $G(@$$^W4GL("PARSUG")@(KV))="" Q
 .S VW=1
 .I KV,'$$^W4VWGR(KV) S VW=0
 .S II=II+1
 .W "<option value="""_KV_""""
 .I $G(GRSEL),KV=GRSEL W " selected=""selected"""
 .W " >"_$S('VW:"[ ",1:"")_$$H2U^%L1FRM($G(@$$^W4GL("PARSUG")@(KV)))_$S('VW:" ]",1:"")_"</option>"
 W "</select>"
 Q
 ;
 ;
PODZAG(NMKV)
 Q $$PODZAG^W3HZTFR(NMKV)
 ;
OPTION(VL,KV) ;
 Q "<option value="""_VL_""" "_$S(VL=KV&$L(KV):"selected=""selected""",1:"")_" >"
 ;
ADD(STAM) ;
 Q $G(%ARG("ADD"))
 ;
 ;
STRADD(PRT) ;
 D CRTMP^W3HZTSF(PRT,$$^W3TMPTF)
 N N,A
 S N="" F  S N=$O(@$$^W4MAIN("TMPTF")@(3,N)) Q:N=""  D
 .S A=$G(^(N))
 .S I=I+.33 I I>RSIZE,$$PRINT D PEREH
 .
 .I $E(A)="A" D  Q  ; -- SET HEADER
 ..W "<tr style=""font-size:"_$$^W3FSZ($$FSZ+1)_";text-align:center;font-weight:bold;color:brown"">"
 .. W "<td>&nbsp;</td>" D VOSC
 .. W "<td>"_$$H2U^%L1FRM($$SPA^%L1FRM($P(A,"~",2)))_"</td>" D VOSC
 .. W "<td>&nbsp;</td>" D VOSC
 ..W "</tr>" D VOSC
 .
 .W "<tr style=""font-size:"_$$^W3FSZ($$FSZ-1)_";color:green"">"
 .N CDT S CDT=$P(A,"~") Q:CDT=""  Q:CDT["-C"  Q:CDT["-H"
 .W " <td>&nbsp;"_CDT_"&nbsp;</td>"
 .N NMT S NMT=$P(A,"~",2)
 .W " <td align=""center"">"_$$H2U^%L1FRM($$SPA^%L1FRM(NMT))_"</td>"
 .N N1 S N1="" F  S N1=$O(MMRKZ(N1)) Q:N1=""  D
 .. S MHT=$$MHT(N1,PRT,CDT)
 .. S @$$^W4MAIN("TMPMA")@(N1,PRT,CDT)=MHT
 .. W "<td>"
 .. D
 ... W "<input type=""text"" id=""prc"_N1_"-"_PRT_"-"_CDT_""" value="""_$J(MHT,2,2)_""" "
 ... W "style=""font-size:"_$$^W3FSZ($$FSZ)_""" "
 ... W " onClick=""FocSel(this)"" "
 ... I $$ONEPRICE W "readonly=""readonly"" "
 ... W "maxlength=""7"" size=""5"" onChange=""ChangePriceAdd(this)"">"
 .. W "</td>",!
 .W "</tr>" D VOSC
 Q
 ;
 ;
VOSC ;
 I '$$SNDMAIL W !
 Q
 ;
SNDMAIL(STAM) ;
 I $G(%ARG("SNDMAIL")) Q 1
 Q 0
 ;
PRINT(STAM) ;
 I $G(%ARG("PRINT")) Q 1
 Q 0
 ;
 ;
INIT ;
 N N,N1
 K @$$^W4MAIN("TMPMA")
 S MSDR=$G(%ARG("MSDR"))
 N MSD0 S MSD0=$G(%ARG("MSD"))
 I 'MSDR W " MSDR parameter is not defined ! " Q
 D MMRKZ^W4MRKG(MSDR)
 ;
 I $$ONEPRICE D  ; -- 03/07/22
 .N MSD S MSD=$O(MMRKZ("")) Q:MSD=""
 .N N,N1,%ARG S %ARG("MSD")=MSD
 .N GLMHT S GLMHT=$$^W4GL("MHT")
 .D UPDMHT
 .N N,N1,N2 S N="" F  S N=$O(MMRKZ(N)) Q:N=""  D
 ..I $G(MSD0),N'=MSD0 Q
 ..S N1="" F  S N1=$O(@$$^W4GL("PAR")@(N1)) Q:N1=""  D
 ...;;N ACT S ACT=$P($G(@$$PRTNET@(N,N1)),"\",2)
 ...;;I ACT="" S ACT=+$$SHOW^W4PRTVW(N1)
 ...S ACT=+$$SHOW^W4PRTVW(N1)
 ...I ACT,$P($G(@$$PRTNET@(N,N1)),"\",2)=0 S ACT=0
 ...N MH S MH=$P($G(@$$^W4GL("PAR")@(N1)),"**",2) ; -- FROM BASIC REST
 ...S @$$PRTNET@(N,N1)=MH_"\"_ACT ; -- 24/07/23
 ..
 ..S N1="" F  S N1=$O(@GLMHT@(N1)) Q:N1=""  D
 ...S N2="" F  S N2=$O(@GLMHT@(N1,N2)) Q:N2=""  D
 ....D  ;I '$D(@$$PRTNET@(N,N1,N2)) D
 .....S @$$PRTNET@(N,N1,N2)=$G(@GLMHT@(N1,N2))
 ;
 N N S N="" F  S N=$O(MMRKZ(N)) Q:N=""  D
 .M @$$^W4MAIN("TMPMA")@(N)=@$$PRTNET@(N)
 Q
 ;
 ;
SVMH(PRM) ;
 N SNIF,PRT,MH,ACT
 S SNIF=$P(PRM,";") I SNIF="" Q "NOSNIF"
 S PRT=$P(PRM,";",2) I PRT="" Q "NOPRT"
 S MH=$P(PRM,";",3)
 S $P(@$$^W4MAIN("TMPMA")@(SNIF,PRT),"\")=MH
 Q 1
 ;
SVMHT(PRM) ;
 N SNIF,PRT,TSF,MHT
 S SNIF=$P(PRM,";") I SNIF="" Q "NOSNIF"
 S PRT=$P(PRM,";",2) I PRT="" Q "NOITEM"
 S TSF=$P(PRM,";",3) I TSF="" Q "NOADD"
 S MHT=$P(PRM,";",4)
 S @$$^W4MAIN("TMPMA")@(SNIF,PRT,TSF)=MHT
 Q 1
 ;
SVACT(PRM) ;
 N SNIF,PRT,ACT
 S SNIF=$P(PRM,";") I SNIF="" Q "NOSNIF"
 S PRT=$P(PRM,";",2) I PRT="" Q "NOPRT"
 S ACT=$P(PRM,";",3)
 S $P(@$$^W4MAIN("TMPMA")@(SNIF,PRT),"\",2)=+ACT
 Q 1
 ;
SAVE(MSDR) ;
 N N,N1,MH
 D MMRKZ^W4MRKG(MSDR)
 N UCI,MSDF
 S MSDF=$O(^[$$^W3MAIN]W3MSDR(MSDR,""))
 S UCI=$G(^[$$^W3MAIN]UCI(+MSDF))
 N HD S HD=$G(^[$$^W3MAIN]W3MSDR(MSDR))
 ;;N BASIS S BASIS=+$P(HD,"\",7)
 ;
 N N,II S N="" F II=1:1 S N=$O(MMRKZ(N)) Q:N=""  D
 .M ^[$$^W3MAIN]W4PRTNETO(N)=@$$PRTNET@(N)
 .S N1="" F  S N1=$O(@$$^W4MAIN("TMPMA")@(N,N1)) Q:N1=""  D
 ..N A,A0 S A=$G(^(N1))
 ..S A0=$G(@$$PRTNET@(N,N1))
 ..I $P(A,"\")'="" S $P(A0,"\")=$P(A,"\")
 ..I $P(A,"\",2)'="" S $P(A0,"\",2)=$P(A,"\",2)
 ..N N0 S N0=N ;;I BASIS S N0=MSDF 
 ..M @$$PRTNET@(N,N1)=@$$^W4MAIN("TMPMA")@(N0,N1)
 ..S @$$PRTNET@(N,N1)=A0
 ..I II=1 D
 ...S $P(^|UCI|PAR(N1),"**",2)=$P(A,"\")
 ...;;I $P(A,"\",2)?1N S ^|UCI|W3PAR(N1)=$P(A,"\",2)
 .
 .S N1="" F  S N1=$O(@$$PRTNET@(N,N1)) Q:N1=""  D
 ..I $P($G(@$$PRTNET@(N,N1)),"\",2)'=0 S $P(^(N1),"\",2)=1
 ;
 K @$$^W4MAIN("TMPMA")
 Q
 ;
 ;
MH(SNIF,PRT)
 N ONEPRICE S ONEPRICE=$$ONEPRICE
 N MH,%ARG
 S MH=$P($G(@$$PRTNET@(SNIF,PRT)),"\")
 ;
 I MH=""!ONEPRICE D
 .N MSD S MSD=$O(MMRKZ("")) Q:'MSD
 .S %ARG("MSD")=MSD
 .S MH=$$MH^W4P(PRT)
 .S $P(@$$^W4MAIN("TMPMA")@(SNIF,PRT),"\")=MH
 Q MH
 ;
PAIL(SNIF,PRT) ;
 N PAIL,MSDF
 S PAIL=$P($G(@$$PRTNET@(SNIF,PRT)),"\",2)
 I PAIL=""!(PAIL=1&$$ONEPRICE) D
 .S PAIL=1
 .I $G(MSDR) S PAIL=$$PAILBASE(MSDR,PRT)
 Q PAIL
 ;
PAILBASE(MSDR,PRT)
 N PAIL,MSDF,UCI
 S PAIL=1
 S MSDF=$O(^[$$^W3MAIN]W3MSDR(MSDR,""))
 S UCI=$G(^[$$^W3MAIN]UCI(+MSDF))
 N W3PAR S W3PAR=$G(^|UCI|W3PAR(PRT))
 I W3PAR?1N S PAIL=W3PAR
 Q PAIL
 ;
PAILALL(PRT) ;
 N PAIL,P,OK S PAIL=0
 N SNIF S SNIF="" F  S SNIF=$O(MMRKZ(SNIF)) Q:SNIF=""  I SNIF'=99999 D
 .I '$D(MMRKZ(SNIF)) Q
 .S P=$$PAIL(SNIF,PRT) I P S PAIL=1 
 Q PAIL
 ;
MHT(SNIF,PRT,CDT)
 N ONEPRICE S ONEPRICE=$$ONEPRICE
 N MHT,%ARG
 S MHT=$P($G(@$$PRTNET@(SNIF,PRT,CDT)),"\")
 ;
 I MHT=""!ONEPRICE D
 .N MSD S MSD=$O(MMRKZ("")) Q:'MSD
 .S %ARG("MSD")=MSD
 .S MHT=$G(@$$^W4GL("MHT")@(PRT,CDT))
 ;
 Q MHT
 ;
 ;
DIVBUT ;
 W "<div id=""divbut"" "_$$INV^%W1ALIGN_" >"
 W "JB="_JB,!
 W "<br />" D VOSC
 N FSZ S FSZ="font-size:"_$$^W3FSZ(10)
 W "<table dir="""_$$^%W1DIR_""" width=""100%"" border=""0"" cellspacing=""0"">" D VOSC
  W "<tr>"
   W "<td "_$$^%W1ALIGN_"  >"
    W $$^%W1DICT("GROUP") W "&nbsp;"
    N GRSEL S:$L($G(%ARG("CDKV"))) GRSEL=%ARG("CDKV") D GROUP
   W "</td>" D VOSC
   ;
   W "<td>" 
    W "<input type=""text"" id=""srcid"" name=""SRCH"" size=""12"" "
     W "value='"_$$H2U^%L1FRM($$INVH^%L1FRM($G(%ARG("SRCH"))))_"'"
     W " onFocus=""Select('srcid')"" />&nbsp;"
     W "<button name=""submhip"" id=""submhip"" style="""_$$FONTFM^W3CSS_";color:green;"_FSZ_""" onClick=""ClickSearch()"" >"
       W $$^%W1DICT("SEARCHITEMALLGROUPS")
      W "</button>",!
   W "</td>" D VOSC
   W "<td width=""2%""></td>"
   ;
   W "<td width=""11%"""_$$^%W1ALIGN_" >"
    W $$^%W1DICT("OPENVIEW")
    W "<input type=""checkbox"" id=""add"" "_$S($G(%ARG("ADD")):" checked=""checked""",1:"")_" onClick=""ShowPrt()"" >"
   W "</td>" D VOSC
   ;
   W "<td width=""11%"""_$$^%W1ALIGN_" >"
    W $$^%W1DICT("SHOWCLOSEDITEMS")
    W "<input type=""checkbox"" id=""closed"" "_$S($G(%ARG("CLOSED")):" checked=""checked""",1:"")_" onClick=""ShowPrt()"" >"
   W "</td>" D VOSC
   ;
   W "<td width=""11%"""_$$^%W1ALIGN_" >"
    W $$^%W1DICT("ALLBRANCH")
    W "<input type=""checkbox"" id=""allbr"" checked=""checked"" onClick=""AllBranch()"" >"
   W "</td>" D VOSC
   ;
   W " <td>"
    D ROUNDBUT^%W1JS("Save",$$^%W1DICT("SAVE"),"Save()","color:blue;"_FSZ,",,,100")
   W "</td>"
   W "<td>&nbsp;</td>"
   W " <td>"
    D ROUNDBUT^%W1JS("Print",$$^%W1DICT("PRINT"),"Print()","color:green;"_FSZ,",,,100")
   W "</td>"
   W "<td>&nbsp;</td>"
   W "<td>"
    D ROUNDBUT^%W1JS("Send",$$^%W1DICT("SEND"),"Send()","background-color:darkgreen;color:white;font-weight:bold",",,,60")
   W "</td>"
   W "<td>&nbsp;</td>"
   W "<td width=""15%"" "_$$INV^%W1ALIGN_" >"
    D ROUNDBUT^%W1JS("ToItems",$$^%W1DICT("TOGROUPS"),"ToGroups()","color:blue;"_FSZ,",,,180")
   W " </td>"
   W "<td>"
    D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red;"_FSZ,",,,100")
   W " </td>"
  W "</tr>" D VOSC
 W "</table>",!
 W "</div>" D VOSC
 Q
 ;
SID(STAM) ;
 Q $G(%ARG("SID"))
 ;
 ;
DIVSEND ; 
 N N,MRKZ1,I
 ;
 S N="" F I=1:1 S N=$O(MMRKZ(N)) Q:N=""
 W "<div dir="""_$$^%W1DIR_""" style=""overflow-x:auto"" >",!
 W "<table dir="""_$$^%W1DIR_""" border=""0"" "
  I I>30 W "style=""font-size:"_$$^W3FSZ(9)_""" "
 W ">",! 
  W "<tr>",!
  S N="" F  S N=$O(MMRKZ(N)) Q:N=""  D
  .S MRKZ1=MMRKZ(N)
  .W "<td>"
  . W $$H2U^%L1FRM(MRKZ1)_"&nbsp;"
  . W "<input type=""checkbox"" name=""chkmsd"" id=""chk"_N_""" checked=""checked"" >" 
  .W "</td>"
  .W "<td>&nbsp;</td>"
 W "</tr>"
 W "</table>",!
 W "</div>",! 
 Q
 ;
SENDS(PRM) ;
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;;S ^AA("W4PRTNET-SENDS","PRM")=PRM
 N MSDR,MSD
 S MSDR=$P(PRM,";")
 I MSDR="" Q "NOMSDR"
 S MSD=$P(PRM,";",2) I MSD="" Q "NOMSD"
 ;
 N DIR S DIR="/tmp/"
 N UCI,MSDF
 S MSDF=$O(^[$$^W3MAIN]W3MSDR(MSDR,""))
 S UCI=$G(^[$$^W3MAIN]UCI(+MSDF))
 I UCI="" Q "UCINOTFOUND"
 
 ;;N I F I=2:1:$L(PRM,";") D 
 ;;.S MSD=$P(PRM,";",I) 
 D
 .S FL=DIR_"w4it4web."_MSDR_"-"_MSD
 .C FL:(DELETE)
 .O FL:(WRITE:NEWVERSION) U FL
 .D WRITEFLIT^W3ANSIT(UCI,MSD) ;
 .D WRITEFLGR^W3ANSIT(UCI,MSD) ;
 .C FL
 Q 1 
 ;
 ;
CRSUG N NCRSUG N N,SUG ;------- ^PAR --> ^PARCAT
 K @$$^W4PARCAT
 N SUG,N
 S N="" F  S N=$O(@$$^W4GL("PAR")@(N)) Q:N=""  D
 .S SUG=+$$SUG^W4P(N) Q:'SUG
 .S @$$^W4PARCAT@(SUG,N)=""
 Q
 ;
SETTMPF(KV) ; 
 I $$SUGNAME(KV)?." " Q
 S I=I+1,@$$^W4MAIN("TMPTF")@(1,I)=$$SUGNAME(KV)_" "_$J(KV,LCOD)
 S @$$^W4MAIN("TMPTF")@(1,I,"KV")=KV
 Q
 ;
SUGNAME(KV) ;
 Q $$HBR^%L1FRM($$SUGN(KV),20)
 ;
SUGN(KV) ;
 N SUGN S SUGN=$G(@$$^W4GL("PARSUG")@(KV))
 I SUGN["()" S SUGN=$$RPL^%L1FRM(SUGN,"()","") ; -- PIZZA
 Q SUGN
 ;
ONEPRICE() ;
 ;;I $G(%ARG("MSDR"))=10222 Q 1
 Q $G(@$$PRTNET@(+$G(%ARG("MSDR"))))
 ;
FSZ() ; 
 N N,I S N="" F I=1:1 S N=$O(MMRKZ(N)) Q:N=""
 I I<10 Q 12
 I I<20 Q 10 
 Q 9 
 ;
SETTMPMAT(PRT) ;
 D CRTMP^W3HZTSF(PRT,$$^W3TMPTF)
 N N,A,N1,MHT,CDT
 S N="" F  S N=$O(@$$^W4MAIN("TMPTF")@(3,N)) Q:N=""  D
 .S A=$G(^(N))
 .N CDT S CDT=$P(A,"~") Q:CDT=""  Q:CDT["-C"  Q:CDT["-H"
 .
 .N N1 S N1="" F  S N1=$O(MMRKZ(N1)) Q:N1=""  D
 .. S MHT=$$MHT(N1,PRT,CDT)
 .. S @$$^W4MAIN("TMPMA")@(N1,PRT,CDT)=MHT
 Q 
 ;
NOFIX() ; 
 I $G(%ARG("SRCH")) Q 1 
 I $G(%ARG("CDKV"))="ALL" Q 1 
 I $$PRINT Q 1 
 Q 0 
 ;
UPDMHT ;
 N N1,N2,N3,REF
 N GLMHT S GLMHT=$$^W4GL("MHT")
 S N1="" F  S N1=$O(@$$^W4GL("PAR")@(N1)) Q:N1=""  D
 .S REF=$$REF^W4EZAT(N1) Q:REF=""
 .; 
 .N REF S REF=$$REF^W4EZAT(N1)
 .I REF'="" D
 ..N GLSET S GLSET=$$^W4GL("P1SETA")
 ..S N3="" F  S N3=$O(@REF@(N3)) Q:N3=""  D
 ...N SET S SET=$E(N3,2,20)
 ...S N2="" F  S N2=$O(@GLSET@(SET,N2)) Q:N2=""  D
 ....I $D(@GLSET@(SET,N2)),$G(@GLMHT@(N1,N2))="" D
 .....N MHT S MHT=$G(@$$^W4GL("MHSET")@(SET,N2))
 .....S @GLMHT@(N1,N2)=MHT
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
