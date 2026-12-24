W4MKLINE ; [ 16.01.25 18:36 ] [ 09.06.24 11:38 ] [ 07.06.24 02:05 ] 
 N (JB,%ARG,%REM,MSDR,DT,DAT,VRM)
 ;
 S TOT=0,QND=0
 S MSD="" F  S MSD=$O(^[$$^W3MAIN]W3MSDR(MSDR,MSD)) Q:MSD=""  D
 .I '$$US(MSD) Q
 .D GET^W4MZVM(MSD,DT)
 ;
 W "<div dir="""_$$^%W1DIR_""" align=""center"" >",!
  W "<span style=""font-size:"_$$^W3FSZ(16)_""" >"
   W $$^%W1DICT("MKLINESTATUS",DAT)
  W "</span>",!
  W "<br>"
  W "<span style=""font-size:"_$$^W3FSZ(11)_""" >"
   W $$^%W1DICT("SHOWTIME",$ZD($H,"DD.MM.YY")_"<>"_$ZD($H,"24:60"))
  W "</span>",!
 W "<br><br>",!
 ;
 D SORT
 W "<p></p>",!
 ;
 W " <table border=""1"" cellpadding=""5"" cellspacing=""0"" >"
 W "<tr>"
  W "<th>"_$$^%W1DICT("RESTNAME")_"</th>"
  W "<th>"_$$^%W1DICT("UNTILMIN",3)_"</th>"
  W "<th>"_$$^%W1DICT("UNTILMIN",8)_"</th>"
  W "<th>"_$$^%W1DICT("OVERMIN",8)_"</th>"
  W "<th>"_$$^%W1DICT("TOTMKLINE")_"</th>"
  W "<th>"_$$^%W1DICT("TOTREADY")_"</th>"
 W "</tr>",!
 ;
 S K=0
 S (SQNHZ1,SQNHZ2,SQNHZ3,SQNRDY)=0
 N TMP S TMP=$$^W4MAIN("TMP") K @TMP
 S MSD="" F  S MSD=$O(^[$$^W3MAIN]W3MSDR(MSDR,MSD)) Q:MSD=""  D
 .I '$$US(MSD) Q
 .S K=K+1
 .S FDB=$G(^[$$^W3MAIN]W4MSDMZV(MSD,DT)) D
 ..D GET^W4MZVM(MSD,DT)
 ..I $G(%ARG("SORT"))<2 S IND=MSD
 ..I $G(%ARG("SORT"))=2 S IND=$J(QNHZ1*100,7)_$J(MSD,7)
 ..I $G(%ARG("SORT"))=3 S IND=$J(QNHZ2*100,7)_$J(MSD,7)
 ..I $G(%ARG("SORT"))=4 S IND=$J(QNHZ3*100,7)_$J(MSD,7)
 ..I $G(%ARG("SORT"))=5 S IND=$J((QNHZ1+QNHZ2+QNHZ3)*100,7)_$J(MSD,7)
 ..I $G(%ARG("SORT"))=6 S IND=$J(QNRDY*100,7)_$J(MSD,7)
 ..
 ..S @TMP@(IND)=MSD_"\"_FDB
 ;
 S INV=1 I $G(%ARG("SORT"))>1 S INV=-1
 S IND="" F  S IND=$O(@TMP@(IND),INV) Q:IND=""  D
 .S K=K+1
 .S FDB=$G(@TMP@(IND))
 .S MSD=$P(FDB,"\")
 .S FDB=$P(FDB,"\",2,255)
 .S NAME=$$MSD^W3R(MSD)
 .S AHUZ="&nbsp;"
 .S DAT=$ZD(DT,"DD.MM.YY")
 .
 .W "<tr id=""tr"_MSD_""" style=""cursor:pointer"" onClick=""ShowMsd('"_MSD_"','"_DAT_"')"">"
 . W "<td id=""name"_MSD_""" >"
 .  W $$H2U^%L1FRM(NAME)
 . W "</td>"
 . S QNHZ1=$P(FDB,"~",27)
 . S QNHZ2=$P(FDB,"~",28)
 . S QNHZ3=$P(FDB,"~",29)
 . S QNRDY=$P(FDB,"~",30)
 . S SQNHZ1=SQNHZ1+QNHZ1
 . S SQNHZ2=SQNHZ2+QNHZ2
 . S SQNHZ3=SQNHZ3+QNHZ3
 . S SQNRDY=SQNRDY+QNRDY
 . W "<td style=""color:brown"">"_QNHZ1_"</td>"
 . W "<td style=""color:brown"">"_QNHZ2_"</td>"
 . W "<td "_$S(QNHZ3:"style=""color:yellow;background-color:red;text-align:center""",1:"")_">"_QNHZ3_"</td>"
 . N SQ S SQ=QNHZ1+QNHZ2+QNHZ3 S:'SQ SQ=""
 . W "<td style=""color:brown"">"_SQ_"</td>"
 . W "<td style=""color:brown"">"_QNRDY_"</td>"
 .
 . S @VRM@(MSD)=NAME
 .W "</tr>",!
 ;
 W "<tr style=""background-color:yellow;font-weight:bold"">"
  W "<td>"_$$^%W1DICT("TOTAL")_"</td>"
   W "<td>"_SQNHZ1_"</td>"
   W "<td>"_SQNHZ2_"</td>"
   W "<td>"_SQNHZ3_"</td>"
   W "<td>"_(SQNHZ1+SQNHZ2+SQNHZ3)_"</td>"
   W "<td>"_SQNRDY_"</td>"
 W "</tr>"
 ;
 W "</table>",!
 ;
 W "<br><br>",!
 I $G(%ARG("USR")) W $$NBSP^%L1FRM(5) D BACK Q
 ;
 W "</div>",!
 Q
 ;
 ;
TRSP ;
 W "<tr>"
  W "<td>&nbsp;</td><td>&nbsp;</td>"
 W "</tr>",!
 Q
 ;
INIT ;
 D PUT^%W1PRM("SMALL",1)
 I $G(%ARG("NOSMALL")) D PUT^%W1PRM("SMALL",0)
 D ^W4BGBODY
 I $G(%ARG("SIMUL"))'="" D PUT^%W1PRM("SIMUL",%ARG("SIMUL"))
 Q
 ;
PRMSL(STAM) ;
 Q $G(%ARG("PRMSL"))
 ;
PRMSD(STAM) ;
 Q $G(%ARG("PRMSD"))
 ;
OPEN(STAM) ;
 Q $G(%ARG("OPEN"))
 ;
CLOSE(STAM) ;
 Q $G(%ARG("CLOSE"))
 ;
VRM ; 
 S VRM=$$^W4MAIN("VRM")
 Q 
 ;
SORT ; 
 W $$^%W1DICT("SORT")_"&nbsp;"
 W "<select id=""sort"" onChange=""Sort()"" >",! 
  W "<option value=""1"" "_$$SELECTED(1)_">"_$$^%W1DICT("SNIFNUMBER")_"</option>",!
  W "<option value=""2"" "_$$SELECTED(2)_">"_$$^%W1DICT("UNTIL3MIN")_"</option>",!
  W "<option value=""3"" "_$$SELECTED(3)_">"_$$^%W1DICT("UNTIL8MIN")_"</option>",!
  W "<option value=""4"" "_$$SELECTED(4)_">"_$$^%W1DICT("OVER8MIN")_"</option>",!
  W "<option value=""5"" "_$$SELECTED(5)_">"_$$^%W1DICT("TOTMKLINE")_"</option>",!
  W "<option value=""6"" "_$$SELECTED(6)_">"_$$^%W1DICT("TOTREADY")_"</option>",!
 W "</select>",!
 Q 
 ;
SELECTED(SORT) ; 
 I SORT=1,$G(%ARG("SORT"))<2 Q "selected=""selected"" " 
 I SORT>1,$G(%ARG("SORT"))=SORT Q "selected=""selected"" " 
 Q ""
 ;
US(MSD) ;
 N OK S OK=1
 I $D(MMSD)>9,$G(MSD),'$D(MMSD(MSD)) S OK=0
 Q OK 
 ;
BACK ; 
 D ^W4BTN("BACK","parent.location.reload()","red")
 Q
 ;
PAPJ(MSDR) ; 
 I MSDR=10222 Q 1 
 Q 0 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
