W4PRMALL ; [ 11.08.25 13:47 ] [ 01.04.25 10:11 ] [ 25.04.23 20:55 ] 
 N (JB,%ARG,%REM)
 W "<div dir="""_$$^%W1DIR_""" align=""center"" >",!
 W "<br>" D ^W4BCK
 ;
 W "<table cellspacing=""0"" border=""0"" width=""80%"">",!
  W "<tr>"
   W "<td width=""5%"">"
    W "<img src=""w4find.png"" onClick=""SearchText()"" "
    W "style=""cursor:pointer;width:"_$$^W4KF(25)_"px;height:"_$$^W4KF(25)_"px"" />"
   W "</td>"
   W "<td style=""font-size:"_$$^W3FSZ(14)_";text-align:center"" >",!
    W $$^%W1DICT("ALLPARAMETERSLIST")
   W "</td>",! 
  W "</tr>",!
 W "</table>",!
 W "<p></p>",! 
 ;
 W "<table cellspacing=""0"" border=""1"" width=""80%"">",!
 S T="" F I=1:1 S T=$T(LAB+I) Q:T["Q  ;"  D
 .S CDSCR=$P(T,";",2) 
 .S NMSCR=$P(T,";",3) 
 .S URL=$P(T,";",4)
 .W "<tr >",!
 . W "<td colspan=""2"" style=""background-color:brown;color:white;;border:white 1px solid;text-align:center;font-weight:bold"">",!
 .  W $$^%W1DICT(NMSCR)  
 . W "</td>"
 .W "</tr>",!
 .K MRKVZ
 .D FRMRKV^%W1FREPA(CDSCR)
 .;
 .S N="" F K=1:1 S N=$O(MRKVZ(N)) Q:N=""  D
 ..S NMRKV=$G(MRKVZ(N,1))
 ..S NMRKV=$$SPA^%L1FRM(NMRKV)
 ..S NMRKV0=NMRKV
 ..I NMRKV0["]" S NMRKV0=$P(NMRKV0,"]",$L(NMRKV0,"]"))
 ..I NMRKV0["""" S NMRKV0=$P(NMRKV0,"""",$L(NMRKV0,""""))
 ..S NMRKV0=$$INVH^%L1FRM(NMRKV0)
 ..S NMRKV0=$$RPL^%L1FRM(NMRKV0,"'","\'")
 ..S NMRKV=$TR(NMRKV,"'""""","")
 ..N COD,VWPRM S COD=CDSCR,VWPRM=""
 ..N RKV S RKV=$G(MRKVZ(N,"ID")) Q:RKV="" 
 ..S RKV=COD_"^"_RKV
 ..S VL=$$VV^%W1FREPA(N)
 ..W "<tr id=""tr"_K_""" OnClick=""ClickRkv('"_URL_"','"_NMRKV0_"','"_RKV_"',this)"" style=""cursor:pointer"
 ..W """ >",!
 .. W "<td id="""_RKV_""" width=""70%"" style="""_$S(K#2:"",1:"background-color:#eaeaea")
 ..  I RKV=$$GETP^%W1PRM("CURPRMALL") W ";border:2px solid brown" 
 .. W """ >"
 ..  W $$H2U^%L1FRM(NMRKV)
 .. W "</td>" 
 .. W "<td style=""font-weight:bold;text-align:center;background-color:lightyellow"
 ..  I RKV=$$GETP^%W1PRM("CURPRMALL") W ";border:2px solid brown" 
 .. W """><div style=""pointer-events:none"">"_VL_"</div></td>"
 ..W "</tr>",!
 W "</table>",!
 W "<p></p>",!
 D ^W4BCK
 W "</div>",!
 Q
 ;
 ;
LAB ; 
 ;W4PRMHZG;SHOWSCREENPARAMETERS;w4prmdef.jsp?JB=0&SCRN=W4PRMHZG&HD=SHOWSCREENPARAMETERS&FIRST=1&SEARCH=1
 ;W4PRMGN1;GENERALPARAMETERS;w4prmgn1.jsp?JB=0&FIRST=1
 ;W4PRMGN2;PAYMPARAMETERS;w4prmgn2.jsp?JB=0&FIRST=1
 ;W4PRMGN3;ORDERPROCESSPARAMETERS;w4prmgn3.jsp?JB=0&FIRST=1
 ;W4PRMGN4;DELDISCPARAMETERS;w4prmgn4.jsp?JB=0&FIRST=1
 ;W4PRMBON;BONWNDPARAMETERS;w4prmdef.jsp?JB=0&SCRN=W4PRMBON&HD=BONWNDPARAMETERS&FIRST=1
 ;W4PRMAIL;MAILPARAMETERS;w4prmdef.jsp?JB=0&SCRN=W4PRMAIL&HD=MAILPARAMETERS&FIRST=1
 ;W4LEVIN;WORKCLOCKDEFINITION;w4prmdef.jsp?JB=0&SCRN=W4LEVIN&HD=WORKCLOCKDEFINITION&FIRST=1
 ;W4PRMMSD;RESTAURANTPARAMETERS;w4prmdef.jsp?JB=0&SCRN=W4PRMMSD&HD=RESTAURANTPARAMETERS&FIRST=1
 ;W4PRMMSL;DELIVERYPARAMETERS;w4prmdef.jsp?JB=0&SCRN=W4PRMMSL&HD=DELIVERYPARAMETERS&FIRST=1
 ;W4PRMPC1;BONPARAMETERSDEFINITION;w4prmpc1.jsp?JB=0&FIRST=1
 ;W4PRMPC2;CSRPARAMETERSDEFINITION;w4prmpc2.jsp?JB=0&FIRST=1
 ;W4PRMPC3;BIGPRINTPARAMETERSDEFINITION;w4prmpc3.jsp?JB=0&FIRST=1
 ;W4PRMPC4;DLVPRINTPARAMETERS;w4prmpc4.jsp?JB=0&FIRST=1
 ;W4PRMD;MANYREPORTPARAMETERSDEFINITION;w4prmd.jsp?JB=0&FIRST=1
 ;W4LKHPRM;BUSINESSPARAMETERS;w4lkhprm.jsp?JB=0&FIRST=1
 ;W4PRMTLM;GCOUPPARAMETERS;w4prmdef.jsp?JB=0&SCRN=W4PRMTLM&HD=GCOUPPARAMETERS&FIRST=1
 ;W4PRMWEB;WEBPARAMETERS;w4prmweb.jsp?JB=0&FIRST=1
 Q  ;
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
