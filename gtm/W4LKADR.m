W4LKADR ; [ 17.10.18 13:02 ] [ 29.09.15 08:01 ] [ 11.03.14 15:11 ] 
   N WIDTH,TABCITY S TABCITY=7
   W "<tr>",!
    S WIDTH="14%"
    D TD W $$^%W1DICT("CITY") D TDE
    S WIDTH="32%"
    D TD D INPCT("CITY",120,20,$$^%W1DIR,"T")
    S WIDTH="12%"
    D TD W $$^%W1DICT("STREET") D TDE
    W "<td colspan=""3"" id=""tdstreet"">" D INP("STREET","100%",40,$$^%W1DIR,"T") D TDE
   W "</tr>",!
   ;
   W "<tr>"
    D TD W $$^%W1DICT("HOME") D TDE
    D TD D INP("HOME",40,4,"LTR") D TDE
    ;
    D TD W $$^%W1DICT("FLAT") D TDE
    D TD D INP("FLAT",50,5,"LTR") D TDE
    ;
    D TD W $$^%W1DICT("ZIP") D TDE
    D TD D INP("ZIP",70,7,"LTR") D TDE
    ;
   W "</tr>",!
 Q
TD ;
 W "<td "_$S($D(WIDTH):" width="""_WIDTH_"""",1:"")
 I $G(SPAN) W " colspan="""_SPAN_""""
 I $D(ALIGN) W " align="""_ALIGN_""""
 I $D(SIZE) W " style=""font-size:"_SIZE_""""
 I $D(DIR) W " dir="""_DIR_""""
 W " >",!
 K SPAN,WIDTH,ALIGN,SIZE,DIR
 Q
TDE W "</td>",!
 Q
 ;
INP(RKV,WD,SIZE,DIR,PRTX) ;
 W "<input type=""text"" maxlength="""_SIZE_""""
 W " style=""width:"_WD_$S(DIR="LTR":";text-align:"_$S($G(PRTX)="T":"left",1:"right"),1:"")_""""
 W " dir="""_DIR_""" name="""_RKV_""" id="""_RKV_""""
 ;
 I RKV'="STREET" D
 .W " onClick=""noIfrHide=0;HideStreet('"_RKV_"')"
 .I RKV="HOME"!(RKV="FLAT") W ";this.select()"
 .W """"
 .W " value="""_$$RKV(RKV)_""""
 .W " tabindex="""_$S(RKV="CITY":TABCITY,RKV="HOME":9,RKV="FLAT":10,1:11)_""""
 ;
 I RKV="STREET" D
 .N VL,VL1 S VL=$$RKV(RKV)
 .I VL'?1N.N W " value="""_$$RPL^%L1FRM(VL,"""","''")_"""" S VL1=0
 .I VL?1N.N W " value="""_VL_"""" S VL1=+VL
 .W " tabindex=""8"""
 .W " onFocus=""ClickStreet('"_VL1_"')"""
 .N CITY S CITY=$$CITY^W3HZMST(JB,$G(GL))
 .I $D(^[$$^W3MAIN]P1STREET($$COUNTRY^W3PRM))>9 W " onKeyUp=""FindStreet(this)"""
 W " />"
 Q
 ;
 ;
INPCT(RKV,WD,SIZE,DIR,PRRG,PRTX) ;
 N SEL S SEL=""
 I $D(@$$^W4GL("P1IR"))>9 D
 .W "<select"
 .W " name="""_RKV_""" id="""_RKV_""""
 .W " tabindex="""_TABCITY_""""
 .W " onChange=""ChangeCity()"" >",!
 .
 .W "<option>&nbsp;</option>",!
 .
 .N N S N="" F  S N=$O(@$$^W4GL("P1IR")@(N)) Q:N=""  D
 ..N IR S IR=$G(^(N))
 ..N IRI S IRI=IR I $$^%W1DIR="RTL" S IRI=$$H2U^%L1FRM(IR)
 ..W "<option value='"_IRI_"'"
 ..I $$^W4ISCDLK($G(LKH)),$TR($$CITY^W4L(LKH),"-"," ")=$TR(IR,"-"," ") W " selected=""selected"""
 ..W " >"_IRI_"</option>",!
 .W "</select>",!
 ;
 I '$D(@$$^W4GL("P1IR")) D
 .W "<input type=""text"" maxlength="""_SIZE_""" style=""width:"_WD_";"
 .W "text-align:"_$S($$^%W1DIR="LTR":"left",1:"right")_""""
 .W " dir="""_$$^%W1DIR_""""
 .N VL S VL=$$RKV("CITY")
 .W " name="""_RKV_""" id="""_RKV_""" value="""_VL_""""
 .W " tabindex="""_TABCITY_""""
 .W " onChange=""ChangeCity()""",!
 .W " onKeyPress=""OnKeyPress(event)"""
 .W " onFocus=""clearMenu()"" >",!
 W "&nbsp;</td>",!
 Q
 ;
ZW(STAM) ;
 I $G(PRM)="VW" Q " "
 Q "<span style=""color:red"">*</span>"
 ;
RKV(RKV) ;
 N VL S VL="&nbsp;"
 Q:'$$^W4ISCDLK($G(LKH)) VL
 I RKV="CITY" S VL=$$IR^W4L(LKH)
 I RKV="STREET" S VL=$$KTV^W4L(LKH)
 I RKV="HOME" S VL=$$BAIT^W4L(LKH)
 I RKV="FLAT" S VL=$$DIRA^W4L(LKH)
 I RKV="FAX" S VL=$$FAX^W4L(LKH)
 I RKV="TZ" S VL=$$TZ^W4L(LKH)
 I RKV="EMAIL" S VL=$$EMAIL^W4L(LKH)
 I RKV="ZIP" S VL=$$MIKUD^W4L(LKH)
 ;
 S VL=$$SPA^%L1FRM(VL)
 S VL=$$H2U^%L1FRM(VL)
 ;;I VL="" S VL="&nbsp;"
 Q VL
 
 
