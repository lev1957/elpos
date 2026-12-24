W4FNDDLV ; [ 20.04.26 15:26 ] [ 02.03.26 10:59 ] [ 12.02.26 13:40 ] 
 N (JB,%ARG,%REM) I $$DLV^W4DLVCSR D ^W4IN
 N TDWIDTH,TDALIGN,TDDIR
 ;
 N MSD S MSD=$$GET^%W1PRM("MSD")
 ;
 D PUT^%W3DEB("W3FNDLK","MSD=MSD")
 ;
 D ^%W1HD("FINDDELIVERYORDER")
 ;
 W "<div align=""center"">",!
 W "<br>",!
 ;
 W "<span style=""color:red;font-size:"_$$^W3FSZ(12)_";font-weight:bold"">"
  W $$^%W1DICT("INPUTORDERDETAILSFORSEARCH")
 W "</span>",!
 ;
 W "<br><br>",!
 ;
 W "<table id=""TblFnd"" border=""0"" "
  W "style=""border:solid;border-style:groove;border-color:#eaeaea;background-color:white;color:black"" "
  W " cellpadding="""_$$^W4KF(12)_""" "
  S WD=90 I $$1024^W4WDSCR S WD=98
  W " width="_WD_"% border=0 dir="""_$$^%W1DIR_""" ",!
 W ">",!
 W "<tr>"
  W "<td "_$$INV^%W1ALIGN_" >"_$$^%W1DICT("ORDERNUMBER")_"</td>",!
  W "<td>&nbsp;&nbsp;<input id=""order"" type=""text"" size=""18"" >",!
   W $$NBSP^%L1FRM(5)
   D SELKINDNMB
   I $$NOVWDLVO^W4PRM D
   .W "&nbsp;<button id=""showord"" onClick=""ShowOrd()"">"_$$^%W1DICT("SHOW2COPY")_"</button>"
  W "</td>"
  W "<td "_$$INV^%W1ALIGN_" >"_$$^%W1DICT("CODEORTEL")_"</td>",!
  W "<td>&nbsp;<input id=""NMB"" type=""text"" maxlength=""11"" size=""11"" ></td>",!
 W "</tr>",!
 ;
 W "<tr>"
  D NAME
  D COMP
 W "</tr>",!
 ;
 W "<tr>",!
  D TELB
  D PELE
 W "</tr>",!
 ;
 W "<tr>",!
  D TDR W $$^%W1DICT("CITY") W "</td>"
  D TDL
   D
   .N FNDDLV S FNDDLV=""
   .D SELCITY^W3ORDDET("CITY")
  W "</td>"
  D TDR W $$^%W1DICT("MAKOR") W "</td>"
  D TDL
   D MKR^W3ORDLKH("") 
  W "</td>"
 W "</tr>",!
 ;
 W "<tr>"
  D TDR
   W $$^%W1DICT("MEDATE")
  W "</td>"
  W "<td>"
   ;;S %W1DAT("NODAY")=""
   D ^%W1DAT("MEDAT",$G(P1DZ))
  W "</td>"
  ;
  D TDR
     W $$^%W1DICT("TODATE")
  W "</td>"
   ;
  W "<td>"
   W "<table dir="""_$$^%W1DIR_""" width=""90%"" >"
    W "<tr>"
     ;;W "<td>"
     ;; W "<input type=""button"" style=""height:28px;width:28px"" value=""="" onClick=""SameDate()"" >"
     ;;W "</td>"
     W "<td"
      I $$1024^W4WDSCR W " colspan=""2"" "
     W ">" 
      N SM S SM=0 ;365
      D ^%W1DAT("ADDAT",$G(P1DZ)+SM)
      W "</td>"
      ;
      I $$1024^W4WDSCR W "</tr><tr>"
      W "<td>"
       W $$^%W1DICT("ORDDATE")
       W "<input type=""radio"" name=""gllink"" checked=""checked"" />"
      W "</td>"
      ;
      W "<td>"
        W $$^%W1DICT("ORDRCVDATE")
        W "<input type=""radio"" name=""gllink""  />"
      W "</td>"
     W "</tr>",!
    W "</table>",!
   W "</td>"
 W "</tr>",!
 ;
 W "<tr>"
  D TDR
   W $$^%W1DICT("FROMSUM")
  W "</td>"
  D TDL
   W "<input type=""text"" id=""MESUM"" onClick=""this.select()"" size=""7"" value=""-999999"" > "
   W "&nbsp;"
  W "</td>"
  D TDR
   W $$^%W1DICT("TOSUM")
  W "</td>"
  D TDL
   W "<input type=""text"" id=""ADSUM"" onClick=""this.select()"" size=""7"" value=""999999"" >"
   W "&nbsp;"
  W "</td>"
 W "</tr>",!
 ;
 W "<tr>"
  I '$$MM^W4PRM D
  .D TDR
  . W $$^%W1DICT("CUSTOMERORDER")
  .W "</td>"
  .D TDL
  . W "<input type=""text"" id=""HZMLAK"" size=""16"" maxlength=""18"" >"
  . W "&nbsp;&nbsp;"
  .W "</td>"
  ;
  I $$MM^W4PRM D
  .D TDR
  . W $$^%W1DICT("RESTAURANT")
  .W "</td>"
  .W "<td dir="""_$$^%W1DIR_""">"
  . W "<select id=""REST"">",!
  . W "<option value=""0"" >"_$$^%W1DICT("CHOICEREST")_"</option>",!
  . N GLMSDR S GLMSDR=$$^W4GL("W3MSDR")_"("_+$$MSDR^W4PRM_")"
  . N RST S RST="" F  S RST=$O(@GLMSDR@(RST)) Q:RST=""  D
  . .W "<option value="""_RST_""">"
  . . W RST_" "_$$H2U^%L1FRM($$MSD^W3R(RST))
  . .W "</option>"
  . W "</select>",!
  .W "</td>"
  ;
  D TDR
   W $$^%W1DICT("CREDITCARD4")
  W "</td>"
  D TDL
   W "<input type=""text"" id=""NCA"" size=""17"" maxlength=""19"" >"
   W "&nbsp;"
  W "</td>"
 W "</tr>",!
 ;
 W "<tr>"
  D TDR
   W $$^%W1DICT("COURIERNUMBER")
  W "</td>"
  D TDL
   D
   .W "<select id=""SLH"" dir="""_$$^%W1DIR_""">",!
   .W "<option value=""ALL"">"_$$^%W1DICT("ALLCOURIERS")_"</option>",!
   .N N S N="" F  S N=$O(@$$^W4GL("P1SL")@(N)) Q:N=""  D 
   ..N A S A=$G(^(N))
   ..N OV S OV=$G(^(N,"OV")) I OV,'$$GET1^W4LEVPR(OV,"PAIL") Q
   ..W "<option value="""_N_""">"_$$H2U^%L1FRM(A)_"</option>",!
   .W "</select>",!
  W "</td>"
  ;
  D TDR
   W $$^%W1DICT("RECEIVERNUMBER")
  W "</td>"
  D TDL
  D
   .W "<select id=""MKBL"" dir="""_$$^%W1DIR_""">",!
   .W "<option value=""ALL"">"_$$^%W1DICT("ALLRECEIVERS")_"</option>",!
   .N N S N="" F  S N=$O(@$$^W4GNAME@(N)) Q:N=""  D 
   ..I '$$MKBL^W4SETSUG(N) Q
   ..I '$$GET1^W4LEVPR(N,"PAIL") Q
   ..W "<option value="""_N_""">"_$$H2U^%L1FRM($$^W4NAME(N))_"</option>",!
   .W "</select>",!
  W "</td>"
 W "</tr>",!
 
 W "<tr>",! 
  D TDR
   W $$^%W1DICT("KINDOFORDER")
  W "</td>"
  W "<td "_$$^%W1ALIGN_">"
   D KINDORDS^W4DLVORD
  W "</td>"
  ; 
  D TDR
   W $$^%W1DICT("KINDOFPAYMENT")
  W "</td>"
  ;
  W "<td "_$$^%W1ALIGN_">"
   D PAYMKIND1^W4DLVORD
  W "</td>"
 W "</tr>",!
 ;
 D PCLINE
 ;
 W "</table>",!
 W "</div>",!
 ;
 W "<br>",!
 W "<p></p>",!
 ;
 W "<div align=""center"">",!
 ;
 W "<table dir="""_$$^%W1DIR_""" border=""0"" width=""20%"" cellpadding="""_$$^W4KF(10)_""">",!
 W " <tr style=""height:"_$$^W4KF(60)_"px;cursor:pointer"" >",!
  ;;D BTN^W3ORDDET("rbtfind",$$^%W1DICT("SEARCHORDER"),"FindOrd()","background-color:green;color:white;font-size:"_$$^W3FSZ(18))
  ;;D BTN^W3ORDDET("rbtback",$$^%W1DICT("BACK"),"Back()","background-color:red;color:white;font-size:"_$$^W3FSZ(18))
 ;
  W "<td>"
  D ^W4BTN($$^%W1DICT("SEARCHORDER"),"FindOrd()","green<>white",,,12)
  W "</td>"
  W "<td>"
  D ^W4BTN($$^%W1DICT("BACK"),"Back()","red<>white",,,12)
  W "</td>"
 W " </tr>",!
 W "</table>",!
 ;
 W "</div>",!
 I $$KBVRT^W4PRM D ^W4KBABC
 Q
 ;
TELB D TD W "&nbsp;"_$$^%W1DICT("TEL")_"</td>"
 W "<td>&nbsp;&nbsp;" D INP("TELB",100,12,"LTR")
 Q
PELE D TD W "&nbsp;"_$$^%W1DICT("MOBIL")_"</td>"
 W "<td>&nbsp;" D INP("PELE",100,12,"LTR")
 Q
NAME D TD W "&nbsp;"_$$^%W1DICT("NAME")_"</td>"
 W "<td>&nbsp;&nbsp;" D INP("NAME",160,30,$$^%W1DIR)
 Q
COMP D TD W "&nbsp;"_$$^%W1DICT("COMPANYNAME")_"</td>"
 W "<td>&nbsp;" D INP("COMP",160,30,$$^%W1DIR)
 Q
 ;
TD ;
 W "<td "_$S($D(TDWIDTH):" width="""_TDWIDTH_"""",1:"")
 I $D(TDDIR) W " dir="""_TDDIR_""""
 I $D(TDSPAN) W " colspan="""_TDSPAN_""""
 I $D(TDALIGN) W " align="""_TDALIGN_""""
 I '$D(TDALIGN) W " align="""_$S($$^%W1DIR="RTL":"left",1:"right")_""""
 W " >",!
 K TDSPAN,TDWIDTH,TDALIGN,TDDIR
 Q
 ;
INP(RKV,WD,SIZE,DIR) ;
 D
 .W "<input type=""text"" maxlength="""_SIZE_""""
 .W " style=""width:"_$$^W4KF(WD)
 .I $$^%W1DIR="RTL" W ";text-align:right"
 .W """"
 .W " dir="""_DIR_""" name="""_RKV_""" id="""_RKV_""""
 .
 .I RKV="STREET" D
 ..W " onFocus=""noIfrHide=1"""
 ..I $D(^[$$^W3MAIN]P1STREET($$COUNTRY^W3PRM))>9 D
 ...W " onKeyUp=""FindStreet(this)"""
 .
 .W $$INPBGCOLOR^W3ORDDET
 .
 .W " tabindex="""_$$TABIND^W3ORDDET(RKV)_""" "
 .W " />"
 .I RKV="NAME" D
 ..W "&nbsp;<img id=""filter"" src=""w3filter.jpg"" "
 ..W "onClick=""FindCust('NAME')"" >",!
 W "</td>",!
 Q
 ;
PCLINE ;
 W "<tr><td colspan=""4"">&nbsp;</td></tr>",!
 Q
 ;
TDR ;
 W "<td "_$$INV^%W1ALIGN_" >"
 Q
 ;
TDL ;
 W "<td style=""direction:ltr;text-align:right"">"
 ;;W "<td dir=""LTR"" "_$$^%W1ALIGN_" >"
 Q
 ;
SELKINDNMB ;
 W "<select id=""kindnmb"">",!
  W "<option value="""" >"_$$^%W1DICT("ELPOSORDNUMBER")_"</option>",!
  W "<option value=""W"" >"_$$^%W1DICT("WEBORDNUMBER")_"</option>",!
  W "<option value=""M"" >"_$$^%W1DICT("MSHORDNUMBER")_"</option>",!
  W "<option value=""T"" >"_$$^%W1DICT("TBORDNUMBER")_"</option>",!
  W "<option value=""L"" >"_$$^%W1DICT("CUSTOMERORDER")_"</option>",!
 W "</select>",!   
 Q 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
