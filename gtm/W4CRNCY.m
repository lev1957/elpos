W4CRNCY ; [ 03.07.23 04:06 ] [ 02.07.23 18:02 ] [ 
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
  W "<table id=""Tbl"" width=""30%"" >",!
   W "<tr>"
    W "<th width=""6%"">" 
     W "#"
    W "</th>"
    W "<th width=""50%"">" 
     W $$^%W1DICT("CURRENCYNAME")
    W "</th>"
    W "<th>" 
     W $$^%W1DICT("CURRENCYRATE")
    W "</th>"
   W "</tr>"
  ;
   W "<tr>"
    W "<td>1</td>" 
    W "<td>"_$$^%W1DICT("NIS")_"</td>"
    W "<td>1.000</td>"
   W "</tr>",!
   ;
   W "<tr>"
    W "<td>2</td> "
    W "<td>"_$$^%W1DICT("DOLLAR")_"</td>"
    W "<td><input id=""shaar2"" onFocus=""OnFocus(this)"" size=""8"" value="""_$$RKV(2)_"""></td>"
   W "</tr>",!
   ;
   W "<tr>"
    W "<td>3</td>" 
    W "<td>"_$$^%W1DICT("EURO")_"</td>"
    W "<td><input id=""shaar3"" onFocus=""OnFocus(this)"" size=""8"" value="""_$$RKV(3)_"""></td>"
   W "</tr>",!
   ;
  W "</table>",!
 W "</div>",!
 Q
 ;
 ;
GL ;
 S GL=$$^W4GL("P1SUGM")
 Q
 ;
RKV(N) ;
 N GL D GL
 Q +$G(@GL@(N))
 ;
SAVEND(PRM) ;
 N I,C,GL D GL
 F I=1:1:$L(PRM,";") D
 .S C=$P(PRM,";",I)
 .S NM=$$NM(I) 
 .S @GL@(I)=C_"\"_NM
 Q
 ;
NM(I) ;
 N LNG S LNG=$$^%W1LNG
 I I=1 Q $$TV^%W1DICT(LNG,"NIS")
 I I=2 Q $$TV^%W1DICT(LNG,"DOLLAR")
 I I=3 Q $$TV^%W1DICT(LNG,"EURO")
 Q ""
 
 
