W4MVTMPR(DT) ; [ 14.01.18 10:07 ] [ 11.01.18 18:41 ] [ 
 N (JB,%ARG,%REM,DT)
 I $G(DT)="" S DT=$$^W4DZ
 S VRM=$$^W4MAIN("VRM") K @VRM
 S GLMV=$$^W4GL("P1MOVE")
 ;
 S N="" F  S N=$O(@GLMV@(DT,N)) Q:N=""  D
 .S A=$G(^(N))
 .S NMB=$P(A,"\")
 .S NMBOLD=$P(A,"\",2)
 .S H=$P(A,"\",3)
 .S IND=$P(H,",")_$TR($J($P(H,",",2),5)," ",0)
 .F J=1:1 Q:'$D(@VRM@(IND_J))
 .S INDJ=IND_J
 .S @VRM@(INDJ)=NMBOLD_"\"_NMB_"\"_N_"\"
 ;
 S DAT=$ZD(DT,"DD.MM.YY")
 ;
 W "<div dir="""_$$^%W1DIR_""" align=""center"">",!
 ;
 W " <table border=""1"" cellcpacing=""1"" width=""100%"" style=""table-layout:fixed"">",!
  S IND="" F  S IND=$O(@VRM@(IND),-1) Q:IND=""  D
  .S A=$G(^(IND))
  .S HZ=$P(A,"\",3) Q:HZ<1
  .W "<tr style=""height:50px;cursor:pointer"" "
  .W ">"
  .S TIME=$$T^%L1TIME($E(IND,6,10))
  . W "<td "_$$TDPRM(20)_$$TDVW(HZ)_">"_TIME_"</td>"
  . W "<td "_$$TDPRM(20)_$$TDVW(HZ)_">"_$P(A,"\")_"</td>"
  . W "<td "_$$TDPRM(20)_$$TDVW(HZ)_">"_$P(A,"\",2)_"</td>"
  . W "<td "_$$TDPRM(20)_$$TDVW(HZ)_">"_HZ_"</td>"
  . W "<td align=""center"">" D BTN("TOGO","ToOrder('"_HZ_"')") W "</td>"
  .W "</tr>",!
 ;
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
KB(DT) ;
 N (JB,%ARG,%REM,DT)
 I $G(DT)="" S DT=$$^W4DZ
 S DAT=$ZD(DT,"DD.MM.YY")
 ;
 W "<div dir="""_$$^%W1DIR_""" align=""center"" style="""_$$FONTFM^W3CSS_""">",! ; -- TOP
 ;
 W "<table style=""font-size:"_$$^W3FSZ(14)_";width:90%"" >",!
  W "<tr>"
    W "<td align=""center"" style=""font-size:"_$$^W3FSZ(18)_";color:"_$$BGCOLOR^W4CSS_";width:90%"">"
     W $$^%W1DICT("MVTBPROTOCOL",DAT)
    W "</td>"
    W "<td>&nbsp;</td>"
    W "<td><input type=""button"" class=""btn"" style=""width:100%;color:red;background-color:#eaeaea;height:50px"" value="""_$$^%W1DICT("EXIT")_""" "_$$^W4TOUCH_"=""Back()""></td>"
    W "<td>&nbsp;</td>"
  W "</tr>",!
 W "</table>",!
 ;
 W "<table border=""1"" style=""width:60%;table-layout:fixed"">",!
  W "<tr>"
   W "<th "_$$TDPRM(20)_">"_$$^%W1DICT("MVTIME")_"</th>"
   W "<th "_$$TDPRM(20)_">"_$$^%W1DICT("FROMTABLE")_"</th>"
   W "<th "_$$TDPRM(20)_">"_$$^%W1DICT("TO TABLE")_"</th>"
   W "<th "_$$TDPRM(20)_">"_$$^%W1DICT("ORDERNUMBER")_"</th>"
   W "<th>&nbsp;</th>"
  W "</tr>"
 W "</table>",!
 ; 
 W "</div>",!
 Q
 ;
TDPRM(AH)
 Q " style=""width:"_AH_"%;text-align:center;font-size:"_$$^W3FSZ(16)_""" "
 ;
TDVW(HZ) 
 Q " "_$$^W4TOUCH_"=""ViewOrd('"_HZ_"')"" "
 ;
BTN(VL,PROC) ;
 W "<input type=""button"" class=""btn"" "
 W "style=""width:100%;color:black;background-color:#eaeaea;height:50px;font-size:"_$$^W3FSZ(14)_";"_$$RAD^W3CSM_""" "
 W "value="""_$$^%W1DICT(VL)_""" "_$$^W4TOUCH_"="""_PROC_""">",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
