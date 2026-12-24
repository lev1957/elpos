W4HFKLS ; [ 12.05.22 15:48 ] [ 19.05.19 15:38 ] [ 27.09.16 13:55 ] 
 N (JB,%ARG,%REM)
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 W "<br>",!
 ;W "<span style=""font-size:"_$$^W3FSZ(14)_"""> "
 ; W $$^%W1DICT("DATE")_" "_$ZD($H,"DD.MM.YY"),!
 ;W "</span>",!
 W "<br>",!
 ;
 D CHBANK^W4HFK
 D DAYBACK
 W "<select id=""dathfk"" >",!
 S LHFK=$O(@CHBANK@(99999),-1)
 I 'LHFK S DT0=$H-DAYBACK
 ;
 I LHFK D
 .S LDAT=$P($G(@CHBANK@(LHFK)),"\")
 .S DT0=$$^%L1DC(LDAT,3) ;;+1 ; *** LEV 22/09/16
 .I DT0<($H-DAYBACK) S DT0=$H-DAYBACK
 ;
 S GLTOT=$$GLTOT
 I $$Z S DTF=$O(@$$^W4GL("Z")@(99999),-1)
 I '$$Z!(DTF<($H-3)) S DTF=$H-1
 I DTF<DT0 S DTF=DT0
 F DT=DTF+3:-1:DT0 D
 .W "<option "
 .I DT=DTF W " selected=""selected"" "
 .W ">"
 . W $ZD(DT,"DD.MM.YY")
 .W "</option>",!
 ;
 W "</select>",!
 W "<br><br>",!
 ;
 D ROUNDBUT^%W1JS("newdeposition",$$^%W1DICT("NEWDEPOSITION"),"NewDeposition()","color:green",",,,180,12")
 W $$NBSP^%L1FRM(10)
 D ROUNDBUT^%W1JS("backv",$$^%W1DICT("BACK"),"Back()","color:red",",,,120,12")
 ;
 W "<br><br>",!
 W "<table id=""DeposTable"" border=""1""  width=""80%"" cellspacing=""0"" dir="""_$$^%W1DIR_""" "
 W ">",!
 W "<tr>"
  W "<th>"_$$^%W1DICT("DEPOSITIONNUMBER")_"</th>"
  W "<th>"_$$^%W1DICT("DEPOSITIONDATE")_"</th>"
  W "<th>"_$$^%W1DICT("BANK")_"</th>"
  W "<th>"_$$^%W1DICT("SNIF")_"</th>"
  W "<th>"_$$^%W1DICT("ACCOUNT")_"</th>"
  W "<th>"_$$^%W1DICT("CHECKSNUMBER")_"</th>"
  W "<th>"_$$^%W1DICT("CHECKSTOTAL")_"</th>"
  W "<th>"_$$^%W1DICT("CASHTOTAL")_"</th>"
 W "</tr>",!
 ;
 D CHBANK^W4HFK
 S N="" F  S N=$O(@CHBANK@(N),-1) Q:N<0  Q:N=""  D
 .S A=$G(^(N))
 .W "<tr id=""tr"_N_""" "
 . W " style=""cursor:pointer"" onClick=""ShowDeposition('"_N_"')"" "
 .W ">"
 . W "<td>&nbsp;&nbsp;"_N_"</td>"
 . W "<td>&nbsp;&nbsp;"_$$DATE(N)_"</td>"
 . W "<td>&nbsp;&nbsp;"_$$BANK(N)_"</td>"
 . W "<td>&nbsp;&nbsp;"_$$SNIF(N)_"</td>"
 . W "<td>&nbsp;&nbsp;"_$$ACCOUNT(N)_"</td>"
 . W "<td>&nbsp;&nbsp;"_$$CHKQN(N)_"</td>"
 . W "<td>&nbsp;&nbsp;"_$J($$CHKSUM(N),2,2)_"</td>"
 . W "<td>&nbsp;&nbsp;"_$J($$CASH(N),2,2)_"</td>"
 .W "</tr>",!
 ;
 W "</table>",!
 W "<br>",!
 D ROUNDBUT^%W1JS("back",$$^%W1DICT("BACK"),"Back()","color:red",",,,90,12")
 W "</div>",!
 Q
 ;
DATE(N) ;
 Q $P($$CHBANK(N),"\")
 ;
NOMACN(N) ;
 Q $P($$CHBANK(N),"\",3)
 ;
BANK(N) ;
 Q $P($$CHBANK(N),"\",4)
 ;
BANKNM(N) ;
 Q $P($$CHBANK(N),"\",5)
 ;
SNIF(N) ;
 Q $P($$CHBANK(N),"\",6)
 ;
ACCOUNT(N) ;
 Q $P($$CHBANK(N),"\",7)
 ;
CASH(N) ;
 Q $P($$CHBANK(N),"\",8)
 ;
CHKQN(N) ;
 Q $P($$CHBANK(N),"\",9)
 ;
CHKSUM(N) ;
 Q $P($$CHBANK(N),"\",10)
 ;
CHBANK(N) ;
 Q $G(@$$^W4GL("CHBANK")@(N))
 ;
GLTOT(STAM) ;
 N GLTOT S GLTOT=$$^W4GL("Z1")
 I '$D(@GLTOT),$$^W4LKH&'$$^W4LKHCSR S GLTOT=$$^W4GL("TOT")
 Q GLTOT
 ;
DAYBACK ;
 S DAYBACK=120
 Q
 ;
Z(STAM) ;
 Q $$GLTOT["Z"
 
 
 
 
 
 
 
 
 
 
 
 
 
 
