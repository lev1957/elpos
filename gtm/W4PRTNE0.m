W4PRTNET ; [ 05.01.21 13:05 ] [ 03.01.21 11:49 ] [ 17.10.18 13:04 ] 
 N (JB,%ARG,%REM)
 I '$D(JB) W " JB number is not defined ! " Q
 ;
 S W3PRTPC=""
 D CRSUG^W3HZTFR ; ---> ^PARCAT
 ;
 S KVZ="^[$$^W3MAIN]PARCAT($$^%W1JB)"
 D MMRKZ^W4MRKG("")
 ;
 S LCOD=6
 D ^W3SIDKVZ
 ;
 S RSIZE=10,PG=0,I=0
 D TMPTF
 ;
 I $G(%ARG("CDKV"))="" S %ARG("CDKV")=$O(@TMPTF@(1,""))
 ;
 W "<div align=""center"" >",!
 ;
 I $$PRINT D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,100")
 I $$SNDMAIL!$$PRINT G BODY
 ;
 W "<div id=""divbut"" "_$$INV^%W1ALIGN_" >"
 W "<br />" D VOSC
 W "<table dir="""_$$^%W1DIR_""" width=""90%"" border=""0"" cellspacing=""0"">" D VOSC
  W "<tr>"
   W "<td width=""25%"" "_$$^%W1ALIGN_"  >"
   W " <b>" W $$^%W1DICT("GROUP") W "</b>&nbsp;" D VOSC
    N GRSEL S:$L($G(%ARG("CDKV"))) GRSEL=%ARG("CDKV") D GROUP
   W "</td>" D VOSC
   ;
   W "<td width=""45%"""_$$^%W1ALIGN_" >"
    W $$^%W1DICT("OPENVIEW")
    W "<input type=""checkbox"" id=""add"" "_$S($G(%ARG("ADD")):" checked=""checked""",1:"")_" onClick=""ShowPrt()"" >"
   W "</td>" D VOSC
   ;
   W " <td>"
    D ROUNDBUT^%W1JS("Save",$$^%W1DICT("SAVE"),"Save()","color:blue",",,,100")
   W "</td>"
   W "<td>&nbsp;</td>"
   W " <td>"
    D ROUNDBUT^%W1JS("Print",$$^%W1DICT("PRINT"),"Print()","color:green",",,,100")
   W "</td>"
   W "<td>&nbsp;</td>"
   W "<td>"
    D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,100")
   W " </td>"
  W "</tr>" D VOSC
 W "</table>",!
 W "</div>" D VOSC
 W "<br />" D VOSC
 ;
BODY ;
 S KVNP="" F  S KVNP=$O(@TMPTF@(1,KVNP)) Q:KVNP=""  D
 .S KV=$G(@TMPTF@(1,KVNP,"KV")) Q:'KV
 .I '$D(@$$^W4GL("PARSUG")@(KV)) Q
 .I KV,$G(@$$^W4GL("W3SUG")@(KV))=0 Q
 .N NMKV S NMKV=$G(@$$^W4GL("PARSUG")@(KV))
 .I $G(%ARG("CDKV")),KV'=$G(%ARG("CDKV")) Q
 .I I>0 D CLOSETBL
 .I I>3,$$PRINT D PGBREAK
 .D KOT(KV)
 .D PARSID(KV)
 .S PRTNP="" F  S PRTNP=$O(@TMPTF@(2,PRTNP)) Q:PRTNP=""  D
 ..N PRT S PRT=$G(^(PRTNP))
 ..I $G(@$$^W4GL("PAR")@(PRT))=0 Q
 ..S I=I+1 I I>RSIZE,$$PRINT D PEREH
 ..D STR(PRT)
 ..I $$ADD D STRADD(PRT)
 ..W "<tr><td colspan=""10""><hr></td></tr>" D VOSC
 ;
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
STR(PRT) ;
 W "<tr style=""font-size:"_$$^W3FSZ(12)_""">"
 W " <td id=""cd"_PRT_""">&nbsp;"_PRT_"&nbsp;</td>"
 ;
 W " <td align=""center"">"_$$H2U^%L1FRM($$SHEM^W4P(PRT))_"<br />"
  W " <span class=""desc"" style=""font-size:"_$$^W3FSZ(11)_";font-weight:100;color:blue"">"_$$H2U^%L1FRM($$DESC^W4P(PRT))_"</span>"
 W "</td>"
 ;
 N N S N="" F  S N=$O(MMRKZ(N)) Q:N=""  D
 .W "<td>"
 . S MH=$G(@$$^W4GL("MHSNIF")@(N,PRT))
 . W "<input type=""text"" id=""prc"_N_"-"_PRT_""" value="""_$J(MH,2,2)_""" "
 . W " onClick=""FocSel(this)"" "
 . W "maxlength=""7"" size=""5"" onChange=""ChangePrice(this)"">"
 .W "</td>",!
 ;
 W "</tr>" D VOSC
 Q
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
 Q
 ;
KOT(KV,PRH) ;
 W "<br>" S PG=PG+1,I=1
 W "<table width=""94%"" dir="""_$$^%W1DIR_""">" D VOSC
  W "<tr>" D VOSC
   W "<td "
    W " style=""text-align:center;width:90%;color:darkred;font-size:"_$$^W3FSZ(16)
    W """>"
     W $$H2U^%L1FRM($G(@$$^W4GL("PARSUG")@(KV)))
     I $G(PRH) D
      .W "&nbsp;&nbsp;"
      .W "<span style=""color:black;font-size:"_$$^W3FSZ(12)_""">"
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
 W "<table id=""TblPrt"" dir="""_$$^%W1DIR_""" border="""_BORD_""" cellspacing=""0"" width=""90%"">" D VOSC
 ;
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:white;font-size:"_$$^W3FSZ(11)_";font-weight:bold"
 W """ >"
  W "<th width=""10%"">"_$$^%W1DICT("ITEMCODE")_"</th>"
  W "<th width=""25%"">"_$$^%W1DICT("ITEMNAME")_"</th>"
  S N="" F  S N=$O(MMRKZ(N)) Q:N=""  D
  .S MRKZ1=MMRKZ(N)
  .W "<th>"
  . W N_" "_$$H2U^%L1FRM(MRKZ1)
  .W "</th>",!
 W "</tr>" D VOSC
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
 I $D(@$$^W4GL("P1PARSID")@(N))>9 D
 .S NP="" F  S NP=$O(@$$^W4GL("P1PARSID")@(N,NP)) Q:NP=""  D
 ..S N2=$G(^(NP)) Q:N2=""
 ..I '$D(@$$^W4PARCAT@(N,N2)) Q
 ..D CTF2
 ..S MMM(N2)=""
 S N2="" F  S N2=$O(^[$$^W3MAIN]PARCAT($$^%W1JB,N,N2)) Q:N2=""  I '$D(MMM(N2)) D CTF2
 Q
 ;
CTF2 S I1=I1+1
 S @TMPTF@(2,I1)=N2
 Q
 ;
TMPTF S TMPTF="^[$$^W3MAIN]TMPTF($$^%W1JB)"
 Q
 ;
GROUP ;
 N II S II=0
 W "<select "
  W " id=""arrgrid"" onChange=""ShowPrt()"""
 W " >"
 W "<option value=""-1"">"_$$^%W1DICT("CHOICEOPTION")_"</option>"
 W $$OPTION("ALL",$G(GRSEL))_$$^%W1DICT("ALLGROUPS")_"</option>"
 ;
 N KVNP
 S KVNP="" F  S KVNP=$O(@TMPTF@(1,KVNP)) Q:KVNP=""  D
 .S KV=$G(@TMPTF@(1,KVNP,"KV")) Q:'KV
 .I '$D(@$$^W4GL("PARSUG")@(KV)) Q
 .I $G(@$$^W4GL("PARSUG")@(KV))="" Q
 .I KV,$G(@$$^W4GL("W3SUG")@(KV))=0 Q
 .S II=II+1
 .W "<option value="""_KV_""""
 .I $G(GRSEL),KV=GRSEL W " selected=""selected"""
 .W " >"_$$H2U^%L1FRM($G(@$$^W4GL("PARSUG")@(KV)))_"</option>"
 W "</select>"
 Q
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
STRADD(PRT) ;
 D CRTMP^W3HZTSF(PRT,$$^W3TMPTF)
 N N,A
 S N="" F  S N=$O(@$$^W4MAIN("TMPTF")@(3,N)) Q:N=""  D
 .S A=$G(^(N))
 .S I=I+.33 I I>RSIZE,$$PRINT D PEREH
 .
 .I $E(A)="A" D  Q  ; -- SET HEADER
 ..W "<tr style=""font-size:"_$$^W3FSZ(12)_";text-align:center;font-weight:bold;color:brown"">"
 .. W "<td>&nbsp;</td>" D VOSC
 .. W "<td>"_$$H2U^%L1FRM($$SPA^%L1FRM($P(A,"~",2)))_"</td>" D VOSC
 .. W "<td>&nbsp;</td>" D VOSC
 ..W "</tr>" D VOSC
 .
 .W "<tr style=""font-size:"_$$^W3FSZ(11)_";color:green"">"
 .N CDT S CDT=$P(A,"~") Q:CDT=""  Q:CDT["-C"  Q:CDT["-H"
 .W " <td>&nbsp;"_CDT_"&nbsp;</td>"
 .N NMT S NMT=$P(A,"~",2)
 .W " <td align=""center"">"_$$H2U^%L1FRM($$SPA^%L1FRM(NMT))_"</td>"
 .N N S N="" F  S N=$O(MMRKZ(N)) Q:N=""  D
 .. S MHT=$G(@$$^W4GL("MHSNIF")@(N,PRT,CDT))
 .. W "<td>"
 .. I '$$^W4EZAT(PRT) D
 ...  W $J(MH,2,2),!
 .. I $$^W4EZAT(PRT) D
 ... W "<input type=""text"" id=""prc"_N_"-"_PRT_"-"_CDT_""" value="""_$J(MHT,2,2)_""" "
 ... W " onClick=""FocSel(this)"" "
 ... W "maxlength=""7"" size=""5"" onChange=""ChangePriceAdd(this)"">"
 .. W "</td>",!
 .W "</tr>" D VOSC
 Q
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
INIT ;
 N N,N1
 K @$$^W4MAIN("TMPMHS")
 K @$$^W4GL("MHSNIF")@(1000)
 ;
 S N="" F  S N=$O(@$$^W4GL("PAR")@(N)) Q:N=""  D
 .S MH=$$MH^W4P(N)
 .S @$$^W4GL("MHSNIF")@(1000,N)=MH
 ;
 S N="" F  S N=$O(@$$^W4GL("MHT")@(N)) Q:N=""  I $D(@$$^W4GL("PAR")@(N)) D
 .S N1="" F  S N1=$O(@$$^W4GL("MHT")@(N,N1)) Q:N1=""  D
 ..Q:'$D(@$$^W4GL("PAR")@(N1))
 ..S @$$^W4GL("MHSNIF")@(1000,N,N1)=$G(@$$^W4GL("MHT")@(N,N1))
 ;
 M @$$^W4MAIN("TMPMHS")=@$$^W4GL("MHSNIF")
 Q
 ;
 ;
SVMH(PRM) ;
 N SNIF,PRT,MH
 S SNIF=$P(PRM,";") I SNIF="" Q "NOSNIF"
 S PRT=$P(PRM,";",2) I PRT="" Q "NOPRT"
 S MH=$P(PRM,";",3)
 S @$$^W4MAIN("TMPMHS")@(SNIF,PRT)=MH
 Q 1
 ;
SVMHT(PRM) ;
 N SNIF,PRT,TSF,MHT
 S SNIF=$P(PRM,";") I SNIF="" Q "NOSNIF"
 S PRT=$P(PRM,";",2) I PRT="" Q "NOITEM"
 S TSF=$P(PRM,";",3) I TSF="" Q "NOADD"
 S MHT=$P(PRM,";",4)
 S @$$^W4MAIN("TMPMHS")@(SNIF,PRT,TSF)=MHT
 Q 1
 ;
SAVE ;
 H .5
 N N,N1,MH
 M @$$^W4GL("MHSNIF")=@$$^W4MAIN("TMPMHS")
 K @$$^W4MAIN("TMPMHS")
 ;
 S N="" F  S N=$O(@$$^W4GL("MHSNIF")@(1000,N)) Q:N=""  D
 .S MH=$G(^(N))
 .S $P(@$$^W4GL("PAR")@(N),"**",2)=$J(MH,2,2)
 ;
 S N="" F  S N=$O(@$$^W4GL("MHSNIF")@(1000,N)) Q:N=""  I $D(@$$^W4GL("PAR")@(N)) D
 .S N1="" F  S N1=$O(@$$^W4GL("MHSNIF")@(1000,N,N1)) Q:N1=""  D
 ..Q:'$D(@$$^W4GL("PAR")@(N1))
 ..S @$$^W4GL("MHT")@(N,N1)=$G(@$$^W4GL("MHSNIF")@(1000,N,N1))
 Q
 
 
 
 
