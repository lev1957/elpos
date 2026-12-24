W4PAYCAP ; [ 15.06.18 16:37 ] [ 25.07.15 10:15 ] [ 27.08.11 13:53 ] 
 ; ^W4PAYS(COUNTRY,"SI",SI)=<SHEM SUG ISKA>
 ; ^W4PAYS(COUNTRY,"SA",SA)=<SHEM SUG ASHRAI>
 ; ^W4PAYS(COUNTRY,"MB",MB)=<SHEM MATBEA>
 ;
 ; ^[MAIN]TMPPAY($$^%W1JB,3,"SI")=SI ; -- SUG ISKA
 ; ^[MAIN]TMPPAY($$^%W1JB,3,"SA")=SA ; -- SUG ASHRAI
 ; ^[MAIN]TMPPAY($$^%W1JB,3,"MB")=MB ; -- SUG MATBEA
 ;
 ; AFTER FILLING PARAMETERS -->
 ;        D PUT^%W1PRM("NPZ",1)  ---   MISPAR SHEILTA
 ;        SA=^[MAIN]TMPPAY($$^%W1JB,3,"SA")=SA
 ;        w4pay.jsp?VT=3&VZ=PAYM&PRMC=SA
 ;--------------------------------------------------
 ;
 N (JB,%ARG,%REM)
 N TMPPAY D TMPPAY
 N PAYSI,PAYSA,PAYMP D PAYSI,PAYSA,PAYMB
 W "<div align=""center"" >",!
 W "<table dir="""_$$^%W1DIR_""">",!
  W "<tr><td>&nbsp;</td><td style="""_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(14)_";text-align:center"">"_$$^%W1DICT("TOPAYM",$J($G(%ARG("SUM")),2,2))_"</td></tr>",!
  W "<tr>",!
   W "<td valign=""top"">"
    ;;D OPT("SI",PAYSI)
    D
    .W "<table dir="""_$$^%W1DIR_""" cellspacing=""10"" cellpadding=""10"" width=""100%"" >",!
    .W "<tr><td>&nbsp;</td></tr>",!
    .W "<tr><td>"
    . W "<input type=""button"" value="""_$$^%W1DICT("SUBMIT")_""""
    .W " style=""color:green;width:100%;size:100%;font-size:"_$$^W3FSZ(18)_""" onClick=""Sbm()"""
    .W "</td></tr>",!
    .W "<tr><td>"
    . W "<input type=""button"" value="""_$$^%W1DICT("BACK")_""""
    .W " style=""color:red;width:100%;size:100%;font-size:"_$$^W3FSZ(18)_""" onClick=""Cnc()"""
    .W "</td></tr></table>",!
   W "</td>"
   ;
   W "<td valign=""top"">"
    D OPT("SA",PAYSA)
   W "</td>"
   ;
   I $G(@$$^W4PL@("SHVMTB")) D
   .W "<td valign=""top"">"
    .D OPT("MB",PAYMB)
   .W "</td>"
  W "</tr>"
 W "</table>"
 W "</div>",!
 Q
 ;
PAYSI ;
 S PAYSI="^[$$^W3MAIN]W4PAYS($$COUNTRY^W3PRM,""SI"")"
 Q
 ;
PAYSA ;
 S PAYSA="^[$$^W3MAIN]W4PAYS($$COUNTRY^W3PRM,""SA"")"
 Q
 ;
PAYMB ;
 S PAYMB="^[$$^W3MAIN]W4PAYS($$COUNTRY^W3PRM,""MB"")"
 Q
 ;
TMPPAY ;
 S TMPPAY=$$^W4TMPPAY
 Q
 ;
SET(PRM) ;
 N TMPPAY D TMPPAY
 S PRM=$$CLEAR^%L1FRM(PRM)
 S PRM=$$FUNC^%UCASE(PRM)
 N ID,NOM
 S ID=$P(PRM,";") Q:ID=""
 S VL=$P($P(PRM,";",2),ID,2)
 S @TMPPAY@(3,ID)=VL
 Q
 ;
OPT(ID,GL)
 I $D(@GL)'=11 Q
 N IDL S IDL=$$FUNC^%LCASE(ID)
 W "<table id="""_IDL_""" dir="""_$$^%W1DIR_""" cellspacing=""10"" cellpadding=""10"" width=""100%"" >",!
 W "<tr>"
 W " <th style="""_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(14)_";background-color:"_$$BGCOLOR^W4CSS_";color:yellow; border:solid 2px yellow"">"
  W $$H2U^%L1FRM($G(@GL))
 W " </th>"
 W "</tr>",!
 ;
 I $G(@TMPPAY@(3,ID))=1 S ^(ID)=8
 ;
 S N="" F K=1:1 S N=$O(@GL@(N)) Q:N=""  D
 .I ID="SA",$$EMV^W4PRM,N>1&(N<6)!(N=9) Q
 .N A S A=$G(@GL@(N))
 .W "<tr>",!
 .W " <td id="""_IDL_N_""" style="""_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(14)_";cursor:pointer;border:solid 2px "_$$BGCOLOR^W4CSS
 .D
 ..I '$D(@TMPPAY@(3,ID)),N=8 W ";background-color:yellow" Q
 ..I $D(@TMPPAY@(3,ID)),$G(@TMPPAY@(3,ID))=N W ";background-color:yellow" Q
 ..W ";background-color:white" Q
 .W """ onClick=""Click('"_IDL_"','"_IDL_N_"')"">"
 . W $$H2U^%L1FRM(A)
 . W "</td>"
 .W "</tr>",!
 ;
 W "</table>",!
 Q
 
 
 
 
