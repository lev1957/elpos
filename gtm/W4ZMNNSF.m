W4ZMNNSF ; [ 06.12.17 15:24 ] [ 
 W "<div align=""center"" dir="""_$$^%W1DIR_""" >",!
  W "<table>"
   W "<tr>",!
    W "<td>"
      W $$^%W1DICT("ZMNNSFTAW")_" "
      W "<input id=""zmnnsftaw"" value="""_$$ZMNTAW_""" size=""3"" >"
    W "</td>"
    ;
    W "<td>"
      W $$^%W1DICT("ZMNNSFSHB")_" "
      W "<input id=""zmnnsfshb"" value="""_$$ZMNSHB_""" size=""3"" >"
    W "</td>"
    ;
    W "<td>"
      W $$^%W1DICT("ZMNNSFRGL")_" "
      W $$^%W1DICT("MESHAA")_" "_$$SHAA("MESHAA")
      W $$^%W1DICT("ADSHAA")_" "_$$SHAA("ADSHAA")
      W " " 
      W "<input id=""zmnnsfrgl"" value="""_$$ZMNRGL_""" size=""3"" >"
    W "</td>"
    ;
   W "</tr>",!
  W "</table>",!
 W "</div>",!
 Q
 ;
ZMNTAW(STAM) ;
 Q $G(@$$^W4PRM@("TAWTIME"))
 ;
ZMNSHB(STAM) ;
 Q $G(@$$^W4PRM@("ZMNSHB"))
 ;
ZMNRGL(STAM) ;
 Q $G(@$$^W4PRM@("ZMNRGL"))
 ;
 
