W4ORDPL1(DT)  ; [ 28.03.14 15:15 ] [
 N (JB,%ARG,REM,DT)
 S DAT=$ZD(DT,"DD.MM.YY")
 S GL=$$^W4GL("W4ORDPLC")_"(DT)"
 W "<div dir="""_$$^%W1DIR_""">",!
  W "<table>",!
  W "<tr>",!
   ;
   W "<th>"
    W $$^%W1DICT("MAZMIN")
   W "</th>",!
   ;
   W "<th>"
    W $$^%W1DICT("SHAA")
   W "</th>",!
   ;
   W "<th>"
    W $$^%W1DICT("SOADIM")
   W "</th>",!
   ;
   W "<th>"
    W $$^%W1DICT("PHONE")
   W "</th>",!
   ;
   W "<th>"
    W $$^%W1DICT("PELE")
   W "</th>",!
   ;
   W "<th>"
    W $$^%W1DICT("SMOKING")
   W "</th>",!
   ;
   W "<th>"
    W $$^%W1DICT("CELEBRITY")
   W "</th>",!
   ;
   W "<th>"
    W $$^%W1DICT("TABLES")
   W "</th>",!
  W "</tr>",!
  ;
  F N=1:1:30 D
  .W "<tr>",!
  . W "<td>"
  .  W $$INP("MAZMIN",DT,N,12,"H")
  . W "</td>",!
  . W "<td>"
  .  W $$INP("SHAA",DT,N,5,"T")
  . W "</td>",!
  . W "<td>"
  .  W $$INP("SOADIM",DT,N,3,"E")
  . W "</td>",!
  . W "<td>"
  .  W $$INP("PHONE",DT,N,11,"E")
  . W "</td>",!
  . W "<td>"
  .  W $$INP("PELE",DT,N,11,"E")
  . W "</td>",!
  . W "<td>"
  .  W $$INP("SMOKING",DT,N,1,"B")
  . W "</td>",!
  . W "<td>"
  .  W $$INP("ERUA",DT,N,1,"B")
  . W "</td>",!
  . W "<td>"
  .  W $$INP("TABLES",DT,N,18,E)
  . W "</td>",!
  .W "</tr>",!
  .W "<tr>"
  ;
  W "</table>",!
 W "</div>",!
 Q
 ;
INP(RKV,DT,N,LEN,TYP) ;
 Q
