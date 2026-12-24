W4EZMIDK ; [ 23.04.26 17:42 ] [ 30.03.26 12:12 ] [ 06.10.25 11:38 ] 
 N (JB,%ARG,SRCH)
 I '$D(JB) W " JB number is not defined ! " Q
 Q:$G(%ARG("NOSHOW"))
 I $G(%ARG("PRKUP"))?1N.N D PUT^%W1PRM("PRKUP",%ARG("PRKUP"))
 D PUT^%W3DEB("W4EZMIDK","%ARG=[%ARG")
 ;
 S MAIN=$$MAIN Q:MAIN=""
 ;
 D TMPEZM I $$VIEW K @TMPEZM
 ;
 I $G(%ARG("COPYFROM")) D PAR2TMP(%ARG("COPYFROM"),MAIN) G MV
 I $G(%ARG("NEW"))!$$VIEW D PAR2TMP(MAIN)
MV ;
 I $L($G(%ARG("CDMV2PR"))) D MVEZM2PR(%ARG("CDMV2PR"))
 I $L($G(%ARG("CDMV2EZM"))) D MVPR2EZM(%ARG("CDMV2EZM"))
 ;
 I $G(%ARG("SAVE")) D SAVE(%ARG("SAVE"))
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 ;
 W "<table width=""100%"" >"
 W " <tr>"
 W "  <td colspan=""5"" align=""center"">"
 W "   <span style=""color:"_$$FC^W3CSS($$COLOR^W3CSS)_";font-size:"_$$^W3FSZ_""" >"_$$CAPTION_"</span>",!
 W "  </td>"
 W " </tr>",!
 ;
 W "<tr><td>&nbsp;</td></tr>",!
 ;
 W " <tr>"
 W "  <td "
 I $$PRKUP W " colspan=""2"" "
 W ">"
 I $$VIEW W $$BOLD($$CLR^W4PK(MAIN)_" "_$$H2U^%L1FRM($$NM(MAIN)),"","12","DARKBLUE")_"&nbsp;"
 I '$$VIEW D
 .W $$^%W1DICT("PRODUCT")_" "
 .W "   <select id=""main"" dir="""_$$^%W1DIR_""" "
 .   W " onChange=""parent.MainChange('"_JB_"')"">",!
 .   D GETOPT
 .W "   </select>",!
 .;
 I '$$PRKUP,'$$VIEW D
 . D SHOWCARD(MAIN)
 .
 ;
 W "</td>",!
 ;
 I $$PRKUP D
 .W " <td colspan=""2"" >"
 . W $$^%W1DICT("PRICE2ONEDISH")_" "
 . I $$VIEW!($$GETP^%W1PRM("PRKUP")=2) W $$BOLD($J($$MH^W4P($$CLR^W4PK(MAIN)),2,2)) W "</td></tr><tr>" Q
 .
 . W "<input type=""text"" id=""prcmain"" size=""3"" maxlength=""7"" "
 . W " onClick=""this.select()"" "
 . W "     onKeyUp=""ChangePrcMzr()"" onClick=""this.select()"" "
 . W " value="""_$$MH^W4P($$CLR^W4PK(MAIN))_""" />"
 .W " </td></tr>"
 .W "<tr>",!
 ;
 S MANOT=$$MANOT(MAIN,'$$VIEW)
 S MHMZR=$$MHMZR(MAIN)
 S MHLMAM=$$MHLMAM(MAIN)
 ;
 W "  <td>"
     W $$^%W1DICT("MANOT")_"&nbsp;"
 I $$VIEW!($$AUTOMANOT&'$$PRKUP) W $$BOLD(MANOT,"manot")
 I '$$VIEW,'$$AUTOMANOT!$$PRKUP D
 .W "    <input type=""text"" id=""manot"" value="""_MANOT_""" "
 .W "     onKeyDown=""OldManot()"" "
 .W "     onKeyUp=""ChangeManot()"" onClick=""this.select()"" "
 .W "     size=""1"" maxlength=""7"" >",!
 W "  <td>"
 ;
 W "  <td>"
    W $$^%W1DICT("PRICE")_"&nbsp;"
     W "<span style=""font-weight:bold"" id=""mhmzr"">"_$J(MHMZR*MANOT,2,2),!
     W "</span>",!
 W "  </td>",!
 ;
 W "  <td>"
    W $$^%W1DICT("BEFORETAX")_"&nbsp;"
     W "<span style=""font-weight:bold"" id=""mhlmam"" >"_$J(MHLMAM*MANOT,2,2),!
     W "</span>",!
 W "  <td>"
 W " </tr>",!
 ;
 W " <tr>"
 W "  <td>"
 W "  </td>",!
 W "</tr>",!
 ;
 I '$$VIEW D
 .W "<tr><td colspan=""4"">" D SELFROM W "</td>",!
 .W "<td>"
 .W " <input type=""button"" "
 .W "  id=""refresh"" onClick=""Refresh()"" "
 .W " style="""_$$FSZBUT_""" "
 .W "  value="""_$$^%W1DICT("COMPUTENEWPRICE")_""" />",!
 .W "</td>",!
 .W " </tr>",!
 ;
 W "</table>",!
 ;
 ;;W "<br />",!
 ;
 I MAIN="" W "</div>" Q
 ;
 I $$^W4EZAT(MAIN),$$PRKUP D  W "</div>",! Q
 .W "<script>",!
 .W "MsgA(""ITSLUNCH"")",!
 .W "</script>",!
 ;
 W "<table id=""TblEzm"" dir="""_$$^%W1DIR_""" border=""1"" "
  W "cellspacing=""0"" width=""100%"" "
  W "style=""background-color:white;color:black"" "
  W " onmousedown='return false'",!
  W " onclick='return true'",!
 W " >",!
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
  W "<th width=""12%"">"_$$^%W1DICT("ITEMCODE")_"</th>"
  W "<th width=""30%"">"_$$^%W1DICT("ITEMNAME")_"</th>"
  W "<th width=""14%"">"_$$^%W1DICT("EM")_"</th>"
  W "<th width=""10%"">"_$$^%W1DICT("QNETTO")_"</th>"
  W "<th width=""10%"">"_$$^%W1DICT("EXITPERCENT")_"</th>"
  W "<th width=""16%"">"_$$^%W1DICT("ALUT")_"</th>"
  I '$$VIEW D
  .W "<th width=""8%"">"_$$^%W1DICT("SIGN")_"</th>"
 W "</tr>",!
 ;
 N N,I
 ;
 ;
VW ;
 D SHOWCONT(MAIN)
 ;
 D TOT
 ;
 W "</table>",!
 ;
 I $$VWED W "<br>",! D   W "<br>",!
 .W "<table><tr>"
 .W "<td>" D SAVEBUT(MAIN) W "</td>"
 .I $G(%ARG("CLOSE"))!($G(%ARG("WIN"))="IFR") D
 ..W "<td>&nbsp;</td>"
 ..W "<td>" D CLOSE W "</td>"
 .W "</tr></table>",!
 ;
 W "</div>",!
 Q
 ;
 ;
SHOWCONT(MAIN) ;
 N NP S NP="",I=0 F  S NP=$O(@TMPEZM@(MAIN,NP)) Q:NP=""  D
 .N A S A=$G(^(NP))
 .N N S N=$$CDEZM(A) Q:N=""
 .W "<tr id=""trezm"_N_""""
 .I $D(@TMPEZM@(MAIN,NP,"CUR")) W " style=""background-color:#eaeaea"""
 .W " >",! S I=I+1
 .
 .W "<td id=""cd"_N_""" "
 . I '$$VIEW D
 . .W " onmousedown=""MouseDown(this,'"_I_"',event);this.style.backgroundcolor='yellow'"" "
 . .W " onmouseover=""this.style.cursor='pointer'"" "
 .W ">&nbsp;"_N_"&nbsp;"
 .W "</td>",!
 .
 .W "<td align=""center"">&nbsp;"_$$H2U^%L1FRM($$NAME(A))
 . W "<br><span style=""font-size:"_$$^W3FSZ(8)_";color:blue"" >"
 . W $$^%W1DICT("PRICE2ONE",$$EMSFR1^W4PRT(N))_": "_$J($$ALUT(N,A),2,2)_"</span>"
 . W "&nbsp;<br>",!
 . I '$$VIEW D
 ..  D SHOWCARD(N)
 ..  I $D(@$$GLEZM^W4EZM@(N))>9 D SHOWTREE(N)
 .W "</td>",!
 .
 .W "<td align=""center"">"
 .  I $$VIEWONLY W $$EM1(A)
 .  I $$EDIT D
 .  .W "<input type=""text"" id=""em"_N_""" readonly=""readonly"" "
 .  .W " size=""1"" "
 .  .W " value="""_$$EM(A)_""" "
 .  .W " onClick=""ShowMidot(this)"" "
 .  .W " />"
 .  .W "<br><span id=""emn"_N_""" style=""font-size:"_$$^W3FSZ(9)_""" >"_$$EM1(A)_"</span>"
 .W "</td>",!
 .
 .W "<td align=""center"">"
 . I $$VIEWONLY W $J($$QNETTO(A),3,3)
 . I $$EDIT D
 . .W "<input type=""text"" id=""qnt"_N_""" maxlength=""7"" size=""7"" "
 . .W " onClick=""this.select()"" "
 . .W " onKeyUp=""CompAlut('"_N_"','QN');TotAlut()"" "
 . .W " value="""_$J($$QNETTO(A),3,3)_""" />"
 .W "</td>",!
 .
 .W "<td align=""center"">"
 . I $$VIEWONLY W $$AHEX(A)
 . I $$EDIT D
 . .W "<input type=""text"" id=""ahex"_N_""" maxlength=""6"" size=""3"" "
 . .W " onClick=""this.select()"" "
 . .W " onKeyUp=""CompAlut('"_N_"','AX');TotAlut()"" "
 . .W " value="""_$$AHEX(A)_""" />"
 .W "</td>",!
 .
 .W "<td align=""center"" id=""alut"_N_""">"
 . W $$SUMST(N,A)
 .W "</td>",!
 .
 .I '$$VIEW D
 ..W "<td align=""center"">"
 .. W "<input type=""checkbox"" id=""chezm"_N_""" "
 .. W " onClick=""OnClickTbl('"_N_"','TblEzm','trezm','chezm')"" />"
 ..W "</td>",!
 .W "</tr>",!
 Q
 ;
 ;
TOT ;
 N CDMAIN S CDMAIN=$$^W4PK(MAIN,$$PRKUP)
 N TOTALUT S TOTALUT=$$TOTALUT(CDMAIN,'$$VIEW)
 N MANOT,ALUTONE S MANOT=$$MANOT(CDMAIN,'$$VIEW)
 S ALUTONE="" I MANOT>0 S ALUTONE=$J(TOTALUT/MANOT,2,2)
 N MHLMAM S MHLMAM=$$MHLMAM(CDMAIN)
 ;
 W "<tr>"
  D TDSP
  W "<td>"
    W $$^%W1DICT("TOTALUT")
  W "</td>"
  D TDTOT W " id=""totalut"" >"
   W $J(TOTALUT,2,2)
  W "</td>"
 W "</tr>",!
 ;
 W "<tr>"
  D TDSP
  W "<td>"
    W $$^%W1DICT("TOTALUT2ONE")
  W "</td>"
  D TDTOT W "id=""alutone"" >"
   D
   .W $J(ALUTONE,2,2) Q
   .W "&nbsp;"
  W "</td>"
 W "</tr>",!
 ;
 W "<tr>"
  D TDSP
  W "<td>"
    W $$^%W1DICT("PROFITPERCENT")
  W "</td>"
  D TDTOT W " id=""profit"" >"
   I TOTALUT D
   .W $J((MHLMAM*MANOT-TOTALUT/TOTALUT)*100,2,2)
   I 'TOTALUT W "&nbsp;"
  W "</td>"
 W "</tr>",!
 ;
 W "<tr>"
  D TDSP
  W "<td>"
    W $$^%W1DICT("FOODCOST")
  W "</td>"
  D TDTOT W " id=""foodcost"" >"
   I MHLMAM,MANOT D
   .W $J(TOTALUT/(MHLMAM*MANOT),2,2)
   E  W "&nbsp;"
  W "</td>"
 W "</tr>",!
 Q
 ;
TDSP ;
 W "<td colspan="""_$S($$VIEW:4,1:5)_""">&nbsp;"
 W "</td>",!
 Q
 ;
TDTOT ;
 W "<td style=""font-weight:bold"" "
 Q
 ;
TOTALUT(MAIN,PRTMP) ;
 N N,SUM,A S SUM=0
 ;
 I $G(PRTMP) D
 .D TMPEZM
 .I $P(MAIN,";",2) S TMPEZM=$$^W4MAIN("TMPEZMV"),MAIN=$$CLR^W4PK($P(MAIN,";"))
 .I MAIN[";" S MAIN=$P(MAIN,";")
 .S N="" F  S N=$O(@TMPEZM@(MAIN,N)) Q:N=""  D
 ..I MAIN=N Q
 ..S A=$G(^(N))
 ..N CD S CD=$$CDEZM(A) Q:CD=""
 ..S SUM=SUM+$$SUMST(CD,A)
 ;
 I '$G(PRTMP) D
 .S N="" F  S N=$O(@$$GLEZM@(MAIN,N)) Q:N=""  D
 ..I MAIN=N Q
 ..S A=$G(^(N))
 ..S SUM=SUM+$$SUMST(N,A)
 ;
 Q SUM
 ;
 ;
FIRSTGR(STAM) ;
 Q $$^W3FRSTGR
 ;
MAIN(STAM) ;
 N MAIN
 S MAIN=$G(%ARG("MAIN"))
 ;;I MAIN?.P S MAIN=$$GETP^%W1PRM("MAIN")
 ;;W "MAIN1="_MAIN,!
 ;
 I MAIN'?.P,MAIN'=0 G MAIN1
 ;
 ;;W "MAIN2="_MAIN_" CDKV="_$G(%ARG("CDKV")),!
 S MAIN=$$VIBMAIN("",$G(%ARG("CDKV")),$G(%ARG("SRCH")))
 ;
MAIN1 ;
 S MAIN=$$CODP(MAIN)
 D PUT^%W1PRM("MAIN",MAIN)
 S %ARG("MAIN")=MAIN
 Q MAIN
 ;
 ;
SAVE(OLDMAIN) ;
 N PRC,VIEW S PRC="",VIEW=0
 I OLDMAIN[";" D
 .S PRC=$P(OLDMAIN,";",2)
 .S VIEW=$P(OLDMAIN,";",3)
 .S OLDMAIN=$P(OLDMAIN,";",1)
 ;
 Q:OLDMAIN=""!(OLDMAIN=0)
 ;
 S OLDMAIN=$$CODP(OLDMAIN)
 ;
 D PUT^%W3DEB("W4EZMIDK-SAVE","OLDMAIN=OLDMAIN")
 ;
 D TMPEZM
 I $$VWEDIT(VIEW) S OLDMAIN=$$CLR^W4PK(OLDMAIN),TMPEZM=$$^W4MAIN("TMPEZMV")
 ;
 N A S A=$G(@$$GLEZM@(OLDMAIN))
 K @$$GLEZM@(OLDMAIN)
 ;
 N N S N="" F  S N=$O(@$$GLEZMI@(N)) Q:N=""  K ^(N,OLDMAIN)
 ;
 N K S K=0
 ;
 N NP S NP="" F  S NP=$O(@TMPEZM@(OLDMAIN,NP)) Q:NP=""  D
 .N ST S ST=$G(^(NP))
 .N CD S CD=$$CDEZM(ST) Q:CD=""
 .S K=K+1
 .S @$$GLEZM@(OLDMAIN,CD)=K_"\"_$P(ST,"\",2,20)
 .S @$$GLEZMI@(CD,OLDMAIN)=""
 ;
 S @$$GLEZM@(OLDMAIN)=$S($D(@TMPEZM@(OLDMAIN))#2:@TMPEZM@(OLDMAIN),1:A)
 ;
 ;;I '$$PRKUP!$$VWEDIT(VIEW),$$AUTOMANOT D
 .S $P(@$$GLEZM@(OLDMAIN),"\")=$$COMPMANOT(OLDMAIN_";"_$$VIEW,1)
 ;
 I $$PRKUP,'VIEW,PRC?1N.E D PUT^W4P($$CLR^W4PK(OLDMAIN),"MH",PRC)
 S @$$^W4MAIN("TMPSV")=1
 Q
 ;
 ;
DEL(OLDMAIN) ;
 D PUT^%W3DEB("W4EZMIDK-DEL","OLDMAIN=OLDMAIN")
 Q:$G(OLDMAIN)=""
 S OLDMAIN=$$CODP(OLDMAIN)
 N A S A=$G(@$$GLEZM@(OLDMAIN))
 K @$$GLEZM@(OLDMAIN)
 N N S N="" F  S N=$O(@$$GLEZMI@(N)) Q:N=""  K ^(N,OLDMAIN)
 D TMPEZM K @TMPEZM
 Q
 ;
 ;
MVPR2EZM(PRM) ;
 S PRM=$$CLEAR^%L1FRM(PRM)
 D TMPEZM
 S PRM=$E(PRM,1,$L(PRM)-1)
 N OK S OK=0
 I PRM="" Q
 D PUT^%W3DEB("W4EZMIDK-MVEZM2PR","PRM=PRM")
 ;
 N MAIN S MAIN=$P(PRM,";") Q:MAIN=""
 S MAIN=$$CODP(MAIN)
 ;
 N I,CD F I=2:1:$L(PRM,";") D
 .S CD=$P(PRM,";",I) Q:CD=""
 .Q:'$D(@$$GLMLPAR@(CD))
 .N LI S LI=$O(@TMPEZM@(MAIN,""),-1)+1
 .S @TMPEZM@(MAIN,LI)=$$NEWST(CD)
 .S OK=1
 Q
 ;
 ;
MVEZM2PR(PRM) ;
 S PRM=$$CLEAR^%L1FRM(PRM)
 D TMPEZM
 S PRM=$E(PRM,1,$L(PRM)-1)
 N OK S OK=0
 I PRM="" Q
 D PUT^%W3DEB("W4EZMIDK-MVPR2EZM","PRM=PRM")
 ;
 N MAIN S MAIN=$P(PRM,";") Q:MAIN=""
 S MAIN=$$CODP(MAIN)
 ;
 N I,CD F I=2:1:$L(PRM,";") D
 .S CD=$P(PRM,";",I) Q:CD=""
 .N N S N="" F  S N=$O(@TMPEZM@(MAIN,N)) Q:N=""  D
 ..N CDEZM S CDEZM=$$CDEZM($G(^(N))) Q:CDEZM=""  Q:CDEZM'=CD
 ..K @TMPEZM@(MAIN,N)
 Q
 ;
TMPEZM I '$$VIEW S TMPEZM=$$TMP^W4EZM Q
 S TMPEZM=$$^W4MAIN("TMPEZMV")
 Q
 ;
GROUP ;
 I $G(%ARG("MAIN")) S %ARG("KV")=$$SUG^W4P(%ARG("MAIN"))
 W $$^%W1DICT("ITEMSGROUP")_" "
 W "<select "
 ;
 I FIRSTGR="EZM"&$$PRKUP D
 .W " id=""grezm"""
 .W " onChange=""NewView("_JB_")"""
 .W " >",!
 .I '$$^W4MUCHIT D
 ..W "<option value=""ALL"">"
 .. W $$^%W1DICT("ALLGROUPS")
 ..W "</option>",!
 ..D PUT^%W1PRM("CDKV","ALL")
 .
 .N NN,II S NN="",II=0 F  S NN=$O(@$$^W4GL("PARSUG")@(NN)) Q:NN=""  D
 ..S II=II+1
 ..N A S A=$G(^(NN))
 ..W "<option value="""_NN_""""
 ..I $G(%ARG("KV"))="",II=1 W " selected=""selected"""
 ..I $G(%ARG("KV")),NN=%ARG("KV") W " selected=""selected"""
 ..W " >"_NN_" "_$$H2U^%L1FRM(A)_"</option>",!
 ;
 ;
 I FIRSTGR="PRT"!'$$PRKUP D
 .I FIRSTGR="EZM" D
 ..W " id=""grezm"""
 ..W " onChange=""NewView("_JB_")"""
 ..W " >",!
 .
 .I FIRSTGR="PRT" D
 ..W " id=""grprt"""
 ..W " onChange=""ShowPrt("_JB_",'')"""
 ..W " >",!
 .
 .I '$$^W4MUCHIT W "<option value=""ALL"">"_$$^%W1DICT("ALLGROUPS")_"</option>",!
 .;
 .N NN,II S NN="",II=0 F  S NN=$O(@$$^W4GL("MLSUGP")@(NN)) Q:NN=""  D
 ..S II=II+1
 ..N A S A=$G(^(NN))
 ..W "<option value="""_NN_""""
 ..I $G(%ARG("KV"))="",FIRSTGR="PRT",II=1 W " selected=""selected"""
 ..W " >"_NN_" "_$$H2U^%L1FRM(A)_"</option>",!
 ;
 W "</select>",!
 Q
 ;
 ;
GETOPT ;
 N CDKV S CDKV=$S($G(%ARG("CDKV")):%ARG("CDKV"),1:$$GET^%W1PRM("CDKV"))
 Q:CDKV=""
 D GETLIST(JB_";"_CDKV)
 Q
 ;
 ;
GETLIST(PRM) ;
 D PUT^%W3DEB("W4EZMIDK-GETLIST","PRM=PRM")
 N MAINCHN S MAINCHN=$$GET^%W1PRM("MAINCHN")
 ;;I MAINCHN S MAIN="" D PUT^%W1PRM("MAINCHN",0)
 N JB,CDKV S JB=$P(PRM,";"),CDKV=$P(PRM,";",2)
 I JB="" Q
 ;
 S MAIN=$$VIBMAIN($G(MAIN),$G(CDKV),$G(SRCH),"SEL")
 Q
 ;
VIBMAIN(MAIN,CDKV,SRCH,PRM) ;
 N I,A S I=0,A=""
 N NM,PRSRC
 I $G(MAIN)'="",$G(PRM)'="SEL" Q
 N PRT S PRT="" F  S PRT=$O(@$$GLPAR@(PRT)) Q:PRT=""  D  I $G(PRM)'="SEL",$G(MAIN)'="" Q
 .I CDKV,$$SUG(PRT)'=CDKV Q
 .I $$NOSHOW(PRT) Q
 .I $G(%ARG("TREESONLY")),$D(@$$GLEZM@($$CODP(PRT)))<10 Q
 .S NM=$$NM(PRT)
 .S PRSRC="" I '$$PRKUP S PRSRC="ML"
 .I $G(SRCH)'="",'$$^W1SRCH(SRCH,PRT,NM,PRSRC) Q
 .S I=I+1
 .I I=1,MAIN="" S MAIN=$$CODP(PRT)
 .
 .I $G(PRM)="SEL" D
 ..S A="<option value="""_PRT_""" "
 ..I MAIN'="",$$CODP(MAIN)=$$CODP(PRT) S A=A_" selected=""selected"" "
 ..I MAIN="",I=1 S A=A_" selected=""selected"""
 ..S A=A_">"_PRT_"  "
 ..S A=A_$$H2U^%L1FRM(NM)_"  "
 ..S A=A_"</option>"
 ..W A,!
 ;
 Q MAIN
 ;
 ;
PUTCDKV(PRM) ;
 N JB,CDKV S JB=$P(PRM,";"),CDKV=$P(PRM,";",2)
 I JB=""!(CDKV="") Q
 D PUT^%W1PRM("CDKV",CDKV)
 Q
 ;
 ;
SWAPN(PRN) ;
 D TMPEZM S NST=""
 S MAIN=$$MAIN
 D CLEAR
 N NEWST,CD
 S NEWST=+PRM,NST=$P(PRM,";",2)
 G:'NEWST SWPNE G:'NST SWPNE
 Q $$SWAPN1(NEWST,NST,1) ;
 ;
SWAPN1(NEWST,NST,PR) ;
 N TMPM,TMPEZM D TMPEZM
 N TMPM S TMPM=$E(TMPEZM,1,$L(TMPEZM)-1)_","""_MAIN_""")"
 N MAIN S MAIN=$$MAIN I MAIN="" Q 0
 N VLO S VLO=$G(@TMPM@(NST))
 D DEL^%L1GSEQ(TMPM,NST)
 N N,I,OK S N="",I=0,OK=0
 I NST+1<NEWST,'$G(PR) S NEWST=NEWST-1
 D ADD^%L1GSEQ(TMPM,NEWST,VLO,OK)
 S @TMPM@(NEWST,"CUR")=1
 Q 1
 ;
SWPNE Q 0
 ;
 ;
GETPN(MAIN,CD) ;
 S MAIN=$$CODP(MAIN)
 D TMPEZM N N,NP S NP=""
 S N="" F  S N=$O(@TMPEZM@(MAIN,N)) Q:N=""  I $$CDEZM(N)=CD S NP=N Q
 Q NP
 ;
CLEAR ;
 I $G(MAIN)="" Q
 D TMPEZM N K
 N HD S HD=$G(@TMPEZM@(MAIN))
 K @$$^W4MAIN("VRM") S K=0
 ;
 N N S N="" F  S N=$O(@TMPEZM@(MAIN,N)) Q:N=""  K ^(N,"CUR") D
 .S K=K+1 M @$$^W4MAIN("VRM")@(K)=@TMPEZM@(MAIN,N)
 ;
 K @TMPEZM@(MAIN)
 M @TMPEZM@(MAIN)=@$$^W4MAIN("VRM")
 S @TMPEZM@(MAIN)=HD
 K @$$^W4MAIN("VRM")
 Q
 ;
 ;
PAR2TMP(MAIN,TO) ;
 I $G(MAIN)="" Q
 S MAIN=$$CODP(MAIN)
 I $G(TO)="" S TO=MAIN
 D TMPEZM
 K @TMPEZM@(TO)
 N N,NP S NP=0
 ;
 N HD,A
 S HD=$G(@$$GLEZM@(MAIN))
 ;
 S N="" F  S N=$O(@$$GLEZM@(MAIN,N)) Q:N=""  D
 .I '$D(@$$GLMLPAR@(N)) Q
 .S A=$G(@$$GLEZM@(MAIN,N))
 .S NP=+A
 .I 'NP D
 ..S NP=$O(@TMPEZM@(TO,""),-1)+1
 ..S @TMPEZM@(TO,NP)=$$NEWST(N)
 .
 .S @TMPEZM@(TO,NP)=N_"\"_$$MLNAME(N)_"\"_$$MLEM(N)_"\"_$P(A,"\",4,20)
 ;
 S @TMPEZM@(TO)=HD
 Q
 ;
 ;
SUG(PRT) ;
 I $G(PRT)="" Q ""
 I $$PRKUP!$$KP^W4PK(PRT) Q $$SUG^W4P($$CLR^W4PK(PRT))
 Q $$MLSUGP^W4MLPRT(PRT)
 ;
GLEZM(STAM) ;
 Q $$GLEZM^W4EZM
 ;
GLEZMI(STAM) ;
 Q $$GLEZMI^W4EZM
 ;
GLPAR(STAM) ;
 I '$$PRKUP Q $$GLMLPAR
 Q $$^W4GL("PAR")
 ;
GLMLPAR(STAM) ;
 Q $$^W4GL("MLPAR")
 ;
NOSHOW(PRT) ;
 Q 0
 ;
NM(PRT) ;
 N NM I $G(PRT)="" Q ""
 I $$PRKUP!$$KP^W4PK(PRT) S NM=$$SHEM^W4P($$CLR^W4PK(PRT)) Q NM
 S NM=$$MLNAME^W4MLPRT(PRT)
 Q NM
 ;
CAPTION(STAM) ;
 I $$PRKUP Q $$^%W1DICT("ITEMTREETABLE")
 Q $$^%W1DICT("STOCKITEMTREETABLE")
 ;
SEARCHCAPTION(STAM) ;
 Q $$^%W1DICT("SEARCHPRODUCT")
 ;
FIRSTMAIN ;
 N A S A=$O(@$$GLEZM@(""))
 D PUT^%W1PRM("MAIN",A)
 Q
 ;
 ;
SELFROM ;
 W $$^%W1DICT("CHOICEITEM2COPY")
 W "&nbsp;"
 W "<select id=""from"" onChange=""ChangeFrom()"">",!
 W "<option value="""" >"_$$^%W1DICT("CHOICEDATA")_"</option>"
 ;
 N PRT S PRT="" F  S PRT=$O(@$$GLPAR@(PRT)) Q:PRT=""  D
 .I $$CODP(PRT)=$$CODP($G(MAIN)) Q
 .I $D(@$$GLEZM@($$CODP(PRT)))<10 Q
 .S NM=$$NM(PRT)
 .S A="<option value="""_PRT_""""
 .S A=A_">"_PRT_" "_$$H2U^%L1FRM(NM)_"</option>"
 .W A,!
 ;
 W "</select>",!
 W "&nbsp;"
 W "<input type=""button"" style=""color:grey;"_$$FSZBUT_""" "
 W " disabled=""disabled"" id=""showfrom"" onClick=""ShowFrom()"" "
 W " value="""_$$^%W1DICT("SHOW")_""" />",!
 ;
 W "<input type=""button"" style=""color:grey;"_$$FSZBUT_""" disabled=""disabled"" "
 W " id=""copyfrom"" onClick=""CopyFrom()"" "
 W " value="""_$$^%W1DICT("COPY")_""" />",!
 Q
 ;
 ;
CDEZM(A) ;
 Q $$CD^W4EZM(A)
 ;
NAME(A) ;
 Q $$NAME^W4EZM(A)
 ;
EM(A) ;
 Q $$EM^W4EZM(A)
 ;
EM1(A) ;
 N EM1 S EM1=$$EM1^W4EZM(A)
 I EM1="" S EM1="&nbsp;"
 Q EM1
 ;
QNETTO(A) ;
 Q $$QNETTO^W4EZM(A)
 ;
AHEX(A) ;
 Q $$AHEX^W4EZM(A)
 ;
ALUT(N,A) ;
 Q $$ALUT^W4EZM(N,A)
 ;
SUMST(CD,A) ;
 Q $$SUMST^W4EZM(CD,A)
 ;
NEWST(CD) ;
 Q CD_"\"_$$MLNAME(CD)_"\"_$$MLEM(CD)_"\1.000\100.00\"_$J($$MLMH(CD),2,2)
 ;
MLNAME(CD) ;
 Q $$MLNAME^W4MLPRT(CD) ;
 ;
MLEM(CD) ;
 Q $$EMSFR^W4PRT(CD) ;
 ;
MLMH(CD) ;
 Q $J($$MHAL^W4MLPRT(CD),2,2) ;
 ;
COMP(PRM) ;
 N MAIN S MAIN=$P(PRM,";") I MAIN="" Q 0
 N CD S CD=$P(PRM,";",2) I CD="" Q 0
 N QN S QN=$P(PRM,";",4)
 N AHEX S AHEX=$P(PRM,";",5) I AHEX'>0 Q 0
 N EM S EM=$P(PRM,";",6) S:EM=""!(EM=0) EM=1
 N VIEW S VIEW=$P(PRM,";",7)
 S MAIN=$$CODP(MAIN)
 D TMPEZM
 I $$VWEDIT(VIEW) S MAIN=$$CLR^W4PK(MAIN),TMPEZM=$$^W4MAIN("TMPEZMV")
 S NP=$$GETNP1(MAIN,CD)
 ;
 N EMOLD S EMOLD=$P($G(@TMPEZM@(MAIN,NP)),"\",3)
 S $P(@TMPEZM@(MAIN,NP),"\",3)=EM
 N KF S KF=$$NEWKF^W4PRT(EM,$$MLEM(CD))
 ;
 S $P(@TMPEZM@(MAIN,NP),"\",4)=QN
 S $P(@TMPEZM@(MAIN,NP),"\",5)=$J(AHEX,2,2)
 ;
 I $$AUTOMANOT,$$VWEDIT(VIEW)!'$$PRKUP D
 .S $P(@TMPEZM@(MAIN),"\")=$$COMPMANOT(MAIN_";"_VIEW,1)
 ;
 N MH S MH=$P($G(@TMPEZM@(MAIN,NP)),"\",6)
 I MH="" S MH=$$MLMH(CD)
 N AL S AL=$J(MH*QN*KF*100/AHEX,2,2)
 Q AL
 ;
REFRESH(MAIN) ;
 N A,CD,N,TMPEZM,NEWPRC D TMPEZM
 S MAIN=$$CODP(MAIN)
 S N="" F  S N=$O(@TMPEZM@(MAIN,N)) Q:N=""  D
 .S A=$G(^(N))
 .S CD=$$CDEZM(A) Q:CD=""
 .S EM=$$EM(A)
 .S NEWPRC=$$MLMH(CD)*$$NEWKF^W4PRT(EM,$$EMSFR^W4PRT(CD))
 .D SETPRC(MAIN,N,NEWPRC)
 Q
 ;
SETPRC(MAIN,NP,NEWPRC) ;
 D TMPEZM
 S $P(@TMPEZM@(MAIN,NP),"\",6)=$J(NEWPRC,2,2)
 Q
 ;
GETNP(MAIN,CD) ;
 S MAIN=$$CODP(MAIN)
 N TMPEZM,N,A D TMPEZM
 Q $$GETNP1(MAIN,CD)
 ;
GETNP1(MAIN,CD) ;
 N OK S OK=0
 N N S N="" F  S N=$O(@TMPEZM@(MAIN,N)) Q:N=""  D  Q:OK
 .S A=$G(^(N))
 .I $$CDEZM(A)=CD S OK=N
 Q OK
 ;
FOODCOST(MAIN,PRTMP) ;
 N MH,GLEZM
 S GLEZM=$$GLEZM
 S PRTMP=$G(PRTMP)
 S MH=$$MHLMAM(MAIN)*$$MANOT(MAIN,PRTMP)
 I 'MH Q 0
 Q $J($$TOTALUT(MAIN,PRTMP)/MH,2,2)
 ;
MANOT(MAIN,PRTMP) ;
 N GLEZM S GLEZM=$$GLEZM
 I $G(MAIN)="" Q 1
 S MAIN=$$CODP(MAIN)
 N MANOT S MANOT=""
 ;
 I $$AUTOMANOT,'$$PRKUP!$$VWED D  Q MANOT
 .S MANOT=$$COMPMANOT($P(MAIN,";")_";"_$$VIEW,$G(PRTMP))
 ;
 I $G(PRTMP) D
 .D TMPEZM
 .S MANOT=$$MANOT^W4EZM(MAIN,1)
 .I 'MANOT S MANOT=1,$P(@TMPEZM@(MAIN),"\")=MANOT
 ;
 I '$G(PRTMP) D
 .S MANOT=$P($G(@GLEZM@(MAIN)),"\")
 .I MANOT="",$D(@GLEZM@(MAIN))>9 D
 ..S MANOT=1,$P(@GLEZM@(MAIN),"\")=MANOT
 ;
 Q MANOT
 ;
 ;
MHMZR(MAIN) ;
 I $$PRKUP!$$KP^W4PK(MAIN) Q $$MH^W4P($$CLR^W4PK(MAIN))
 Q $J($$MHAL^W4MLPRT(MAIN),2,2) ;
 ;
MHLMAM(MAIN) ;
 N MH S MH=$$MHMZR(MAIN)
 I $$PRKUP!$$KP^W4PK(MAIN) Q $J(MH*100/(100+$$MAM^W4PRM),2,2)
 Q $J(MH,2,2)
 ;
SETMANOT(PRM) ;
 N MAIN,MANOT,RES,TMPEZM
 S MAIN=$P(PRM,";") I MAIN="" Q "ERR;NOMAIN"
 S MAIN=$$CODP(MAIN)
 S MANOT=$P(PRM,";",2) I 'MANOT S MANOT=1
 D TMPEZM
 S $P(@TMPEZM@(MAIN),"\")=MANOT
 S RES=$J($$MHMZR(MAIN)*MANOT,2,2)_";"
 S RES=RES_$J($$MHLMAM(MAIN)*MANOT,2,2)_";"
 Q RES
 ;
PRKUP(STAM) ;
 ;;I $$GETP^%W1PRM("PRKUP")&'$$GETP^%W1PRM("MLPRT")&'$G(%ARG("MLPRT")) Q 1
 I $$GETP^%W1PRM("PRKUP")&'$G(%ARG("MLPRT")) Q 1
 Q 0
 ;
CODP(PAR) ;
 I $G(PAR)="" Q ""
 Q $$^W4PK(PAR,+$$PRKUP)
 ;
NMMD(PRM) ;
 N EM,MAIN,CD,A
 S EM=$P(PRM,";") I EM="" Q "ERR;NOEM"
 S MAIN=$P(PRM,";",2) I MAIN="" Q "ERR;NOMAIN"
 S CD=$P(PRM,";",3)
 I CD="" Q "ERR;NOCODE"
 S MAIN=$$CODP(MAIN)
 S A=$G(@$$TMP^W4EZM@(MAIN,CD))
 ;
 N OLDEM S OLDEM=$$EM^W4EZM(A)
 N GLMIDA S GLMIDA=$$^W4GL("MLMIDA")
 N GLMKDM S GLMKDM=$$^W4GL("MLMKDM")
 I $L(OLDEM),'$G(@GLMKDM@(EM,OLDEM)),'$G(@GLMKDM@(OLDEM,EM)) Q "ERR;NOKFMD;"_$G(@GLMIDA@(OLDEM))_"<>"_$G(@GLMIDA@(EM))_";"_OLDEM
 Q $G(@GLMIDA@(EM))
 ;
SHOWCARD(PRT)
  W "<input type=""button"" value="""_$$^%W1DICT("SHOW")_""" "
  W " STYLE="""_$$FSZBUT_""" "
  W " onClick=""ShowItemCard('"_PRT_"','ifr',parent,'&BACK=1')"" />"
  Q
  ;
SHOWTREE(PRT)
  W "&nbsp;<input type=""button"" value="""_$$^%W1DICT("SHOWITEMTREE")_""" "
  W " STYLE="""_$$FSZBUT_""" "
  W " onClick=""ShowItemTree('"_PRT_"')"" />"
 Q
 ;
FSZBUT(STAM) ;
 Q "font-size:"_$$^W3FSZ(9)
 ;
VIEW(STAM) ;
 Q $G(%ARG("VIEW"))
 ;
BOLD(VL,ID,SIZE,COLOR) ;
 N ST S ST="<span "_$S($G(ID)'="":" id="""_ID_""" ",1:"")
 S ST=ST_" style=""font-weight:bold"
 I $G(SIZE) S ST=ST_";font-size:"_$$^W3FSZ(SIZE)
 I $L($G(COLOR)) S ST=ST_";color:"_COLOR
 S ST=ST_""" >"_VL_"</span>"
 Q ST
 ;
CLOSE ;
 D ROUNDBUT^%W1JS("newinvoice",$$^%W1DICT("CLOSE"),"Close()","color:red","wh,22")
 Q
 ;
SAVEBUT(MAIN) ;
 D ROUNDBUT^%W1JS("save",$$^%W1DICT("SAVE"),"Save('"_MAIN_";;"_$$VIEW_"')"_$S($G(%ARG("CLOSE")):";Close()",1:""),"color:green","wh,22")
 Q
 ;
AUTOMANOT(STAM) ;
 Q $$AUTOMANOT^W3PRM
 ;
COMPMANOT(MAIN,PRTMP) ;
 N VIEW S VIEW=""
 N GLEZM S GLEZM=$$GLEZM^W4EZM
 I $G(PRTMP) S GLEZM=$$TMP^W4EZM
 ;
 I $P(MAIN,";",2) D  ; -- VWED
 .S VIEW=$P(MAIN,";",2)
 .S MAIN=$$CLR^W4PK($P(MAIN,";"))
 .I $G(PRTMP),VIEW S GLEZM=$$^W4MAIN("TMPEZMV")
 ;
 N KAM S KAM=0
 S MAIN=$P(MAIN,";")
 N N S N="" F  S N=$O(@GLEZM@(MAIN,N)) Q:N=""  D
 .S KAM=KAM+$P($G(^(N)),"\",4)
 Q $J(KAM,3,3)
 ;
 ;
VWED(STAM) ;
 Q ($$VIEW=2)
 ;
VWEDIT(VIEW) ;
 Q (VIEW=2)
 ;
EDIT(STAM) ;
 Q ($$VIEW'=1)
 ;
VIEWONLY(STAM) ;
 Q ($$VIEW=1)
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
