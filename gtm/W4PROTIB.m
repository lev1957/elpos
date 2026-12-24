W4PROTIB(DAT1,DAT2) ; [ 19.12.21 11:07 ] [ 05.11.21 15:37 ] [ 
 N (JB,%ARG,%REP,DAT1,DAT2)
 S DT1=$$^%L1DC(DAT1,3)
 S DT2=$$^%L1DC(DAT2,3)
 ;
 S TMP=$$^W4MAIN("TMP") K @TMP
 S GLPROT=$$^W4GL("CMDIB")
 ;
 S I=0
 F DT=DT1:1:DT2 D
 .S DAT=$ZD(DT,"YYMMDD")
 .S DAT1=$ZD(DT,"DD.MM.YY")
 .S NP="" F  S NP=$O(@GLPROT@(DAT,NP)) Q:NP=""  D
 ..S A=$G(^(NP))
 ..S ZSY=$G(@GLPROT@(DAT,NP,"ZSY"))
 ..I $$ERRONLY,'ZSY Q
 ..S KOT=$P($P(A,"-d@",2)," ")
 ..S TIME=$P(KOT,"_",2)
 ..S TIME=$$T^%L1TIME(TIME)
 ..S HZ=$P($P(KOT,"_",4),".") Q:'HZ
 ..S DATCB=$$DATCB^W4HZMST(HZ)
 ..S TOTIME=$$TRH^W4HZMST(HZ)_"  "_$$SHAA^W4HZMST(HZ)
 ..S SUGHZ=$S($$HZM^W4MSD(HZ):1,$$TAKEAWAY^W4HZMST(HZ):2,1:3)
 ..S I=I+1,@TMP@(I)=DAT1_"\"_DATCB_"\"_TOTIME_"\"_SUGHZ_"\"_HZ_"\"_TIME_"\"_ZSY
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
  W $$^%W1DICT("ALLORDERS")_" "
  W "<input type=""radio"" name=""erronly"" "_$$CHECKED(0)_" onClick=""ErrOnly()"" >"
  W $$^%W1DICT("CONNECTERRORDERS")_" "
  W "<input type=""radio"" name=""erronly"" "_$$CHECKED(1)_" onClick=""ErrOnly()"" >"
  ;
  W "<br><br>",!
 W "<table id=""tbprot"" border=""1"" WIDTH=""60%"" cellspacing=""1"" cellpadding=""2"" >",!
  W "<tr>"
   W "<th>"_$$^%W1DICT("DATE")_"</th>",!
   W "<th>"_$$^%W1DICT("ZMANK")_"</th>",!
   W "<th>"_$$^%W1DICT("TOTIME")_"</th>",!
   W "<th>"_$$^%W1DICT("KINDORD")_"</th>",!
   W "<th>"_$$^%W1DICT("ORDERNUMBER")_"</th>",!
   W "<th>"_$$^%W1DICT("SENDTIME")_"</th>",!
   W "<th>"_$$^%W1DICT("ERROR")_"</th>",!
  W "</tr>",!
 ;
 S N="" F  S N=$O(@TMP@(N)) Q:N=""  I N D
 .N A S A=$G(^(N))
 .S ERR=$P(A,"\",7)
 .W "<tr align=""center"" "
 . I ERR W " style=""background-color:red;font-weight:bold"" " 
 . W ">"
 . W "<td>" 
 .  W $P(A,"\")
 . W "</td>" 
 .
 . W "<td>"
 .  W $P(A,"\",2) 
 . W "</td>" 
 .
 . W "<td>"
 .  W $P(A,"\",3) 
 . W "</td>" 
 .
 . W "<td>"
 .  N SUG S SUG=$P(A,"\",4) 
 .  N SUG1 S SUG1=$S(SUG=1:"CSR",SUG=2:"TAKEAWAY",1:"DELIVERY")
 .  W $$^%W1DICT(SUG1)
 . W "</td>" 
 .
 . N ORD S ORD=$P(A,"\",5)
 . W "<td style=""cursor:pointer;font-weight:bold"" onClick=""ShowOrd('"_ORD_"')"" >"
 .  W ORD
 . W "</td>" 
 .
 . W "<td style=""font-weight:bold;text-align:center"">"
 .  W $P(A,"\",6) 
 . W "</td>" 
 .
 . W "<td>"
 .  W $$NBSP^%L1FRM(4)_ERR
 . W "</td>" 
 .W "</tr>",!
 ;
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
ERRONLY(STAM) ;
 Q $G(%ARG("ERRONLY"))
 ;
CHECKED(VL) ;
 I +$$ERRONLY=+VL Q " checked=""checked"" "  
 Q "" 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
