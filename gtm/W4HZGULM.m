W4HZGULM ; [ 04.12.18 17:19 ] [ 27.06.18 17:40 ] [ 24.06.18 13:53 ] 
 N (JB,%ARG,%REM,MLZR,TAWSH,CURSUG)
 S MYDVN=$$^W4MYDVN
 S ULAM=$$ULAM
 ;
 D IN^W4CRULAM
 D INIT^W4CRULAM
 ;
 I ULAM D PUT^%W1PRM("CRULAM",ULAM)
 ; 
 D KOT^W4HZGSH
 S HZGULM=""
 I '$$MZVHSB,'$$MZVFIRE D FUNC^W4HZGSH
 ;
 D GETTBL^W4ORDPLC($$^W4DZ)
 S KOTMLZ("MSD")="",KOTMLZ("MRQ")=""
 I $$^W4TABLET,'$$MGR^W4HZGSH K KOTMLZ
 D ^W4SHEET(.KOTMLZ,"","","",.1)
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""" "
 W ">",!
 ;
 S I=0
 S N=0 F  S N=$O(@$$^W4GL("W4ULAM")@(N)) Q:N=""  I $D(^(N))>9 S I=I+1
 S MAXU=I
 ;
 D
 .W "<table cellpadding=""5px"" cellspacing=""10px"" >",!
 .W " <tr height=""40px"">",!
 .N N,NI S N="",NI=0
 .F  S N=$O(@$$^W4GL("W4ULAM")@(N)) S:N NI=NI+1 Q:N=""
 .N SM S SM=$S(NI>2:10,NI=2:20,1:30)
 .W "<td width="""_(20+SM)_"%"">&nbsp;</td>",!
 .
 .S N=0 F  S N=$O(@$$^W4GL("W4ULAM")@(N)) Q:N=""  D
 ..I $D(^(N))<10 Q
 ..W "<td "_$$^W4TOUCH_"=""ClickUlam('"_N_"')"" "
 ..W " width=""13%"" "
 ..W " style=""font-weight:bold;border:2px brown solid;text-align:center;cursor:pointer;"
 ..W " background-color:"_$S(N=$$CURULAM:"white",1:"lightgrey")_""" "
 ..W ">"_$$ULAMNAME(N)_"</td>"
 .W "<td width="""_SM_"%"">&nbsp;</td>",!
 .W "<td width=""10%"" align=""center"" "
 .I $$^W4MVFROM W "&nbsp;</td></td></table>" Q
 .
 .I '$$MZVFIRE D
 .. I '$$MZVHSB W " style=""cursor:pointer;border:dotted 2px red;font-weight:bold;background-color:yellow"" ",! Q
 .. I $$MZVHSB W "style=""cursor:pointer;border:solid 2px black;font-weight:bold;"_$$GRAD1^W3CSM("#FFD51E","LIGHTYELLOW")_""" " Q
 . W " "_$$^W4TOUCH_"=""GoBill()"" "
 .W ">"
 . I '$$MZVHSB,'$$MZVFIRE W $$^%W1DICT("PRINTBILL")
 . I $$MZVHSB,'$$MZVFIRE W $$^%W1DICT("ISSUEBILLOPTION")
 .W "</td>",!
 .
 .I '$$MZVHSB D
 ..W "<td width="""_$S($$MZVFIRE:15,1:10)_"%"" align=""center"" "
 .. I '$$MZVFIRE W " style=""cursor:pointer;border:solid 2px yellow;font-weight:bold;background-color:red;color:yellow"" ",!
 .. I $$MZVFIRE W "style=""cursor:pointer;border:solid 2px black;color:black;font-weight:bold;"_$$GRAD1^W3CSM("#FF0000","LIGHTYELLOW")_""" "
 .. W " "_$$^W4TOUCH_"=""GoFire()"" "
 ..W ">"
 .. I '$$MZVFIRE W "FIRE"
 .. I $$MZVFIRE W $$^%W1DICT("FIREOPTION")
 ..W "</td>"
 .
 .W "</tr></table>",!
 ;
 I ULAM W "<br>",!
 ;
 S %ARG("ULAM")=ULAM
 D SHOWULAM^W4CRULAM(0)
 ;
 D ^W4PCACNT
 ;
 W "</div>",!
 ;
 I '$$^W4MVFROM D
 .W "<script>",!
 .W " TestStatus()",!
 .W "</script>",!
 Q
 ;
CURULAM(STAM) ;
 Q +$$GETP^%W1PRM("CRULAM")
 ;
ULAMNAME(ULAM) ;
 N NM S NM=$$ULAMNAME^W4POSULM(N)
 I NM="" Q $$^%W1DICT("ULAM")_" "_ULAM
 Q $$H2U^%L1FRM(NM)
 ;
MZVHSB() ;
 Q $$MZVHSB^W4HZGSH
 ;
MZVFIRE() ;
 Q $$MZVFIRE^W4HZGSH
 ;
ULAM(STAM) ;
 N ULAM
 I $G(%ARG("ULAM")) Q %ARG("ULAM")
 S ULAM=$G(@$$^W4GL("W4POSULM")@(MYDVN))
 I ULAM,'$G(%ARG("ULAM")) S %ARG("ULAM")=ULAM
 Q ULAM
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
