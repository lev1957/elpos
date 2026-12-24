W3SHOWHN ; [ 22.03.26 01:34 ] [ 12.02.17 13:21 ] [ 
 N (JB,%ARG)
 S TSHL=$$TSHL^W3HZMST(JB)
 S HNH=$$HNH^W3HZMST(JB)
 S HNHAH=$$AHUZ^W3HZMST(JB)
 S WD=60
 ;
 W "<div dir="""_$$^%W1DIR_""" style="""_$$FONTFM^W3CSS_""" width=""100%"" align=""center"">",!
 S STYLE="font-size:"_$$^W3FSZ(16)_";"_$$FONTFM^W3CSS
 S TX=$$^%W1DICT("SHNH",$J(HNH,2,2))
 D ^W4SPAN($$^%W1DIR,STYLE,TX)
 ;
 I $$HNH2^W3HZMST(JB) D
 .N HNH2 S HNH2=$$HNH2^W3HZMST(JB)
 .W "<br><br>"
 .S STYLE="font-size:"_$$^W3FSZ_";"_$$FONTFM^W3CSS
 .S TX=$$^%W1DICT("HNH2",$J(HNH2,2,2))
 .D ^W4SPAN($$^%W1DIR,STYLE,TX)
 ;
 I HNHAH D
 .W "<br /><br />"
 .W "<table dir="""_$$^%W1DIR_""" width="""_WD_"%"" border=""1"" "
 . W "cellspacing=""0"" style=""text-align:center"" "
 .W ">",!
 .W "<caption style=""font-size:"_$$^W3FSZ_""">"
 . W $$^%W1DICT("INCLUDEPERCENTDISC")
 .W "</caption>"
 .
 .W "<tr class=""sheetgroups"">",!
 . W "<td>"_$$^%W1DICT("BEFOREDISC")_"</td>"
 . W "<td>"_$$^%W1DICT("DISCPERCENT")_"</td>"
 . W "<td>"_$$^%W1DICT("HOWMUCHDISC")_"</td>"
 .
 .I $G(@$$^W4TMPORD@("HNH"))'?.P D
 . W "<td>"_$$^%W1DICT("WHOSUBMNM")_"</td>"
 . W "<td>"_$$^%W1DICT("CAUSEDISC")_"</td>"
 .W "</tr>",!
 .
 .W "<tr>",!
 . N TOTHN S TOTHN=$$TOTHN
 . W "<td>"_$J(TOTHN,2,2)_"</td>",!
 . W "<td>"_HNHAH_"</td>",!
 . W "<td>"_$J(TOTHN*HNHAH*.01,2,2)_"</td>",!
 . S WHO1="",SIBA1=""
 .
 . I $G(@$$^W4TMPORD@("HNH"))'?.P D
 . .N A,WHO,SIBA1 S A=$G(^("HNH"))
 . .S WHO=$P(A,"*",2)
 . .S SIBA1=$P(A,"*",4)
 . .I SIBA1?1N.N S SIBA1=$G(@$$^W4GL("P1SHNH")@(SIBA1))
 . .S WHO1=$$H2U^%L1FRM($$^W4NAME(WHO))
 .W "<td>"_$$H2U^%L1FRM(WHO1)_"</td>"
 .W "<td>"_$$H2U^%L1FRM(SIBA1)_"</td>"
 .W "</tr>",!
 .W "</table>",!
 ;
 S SLKHNH=$J($$SLKHNH,2,2)
 ;
 I SLKHNH D
 .W "<br />",!
 .W "<span dir="""_$$^%W1DIR_""" style=""font-size:"_$$^W3FSZ_";"_$$FONTFM^W3CSS_""" >"
 . W $$^%W1DICT("SLKHNH",$J(SLKHNH,2,2))
 .W "</span>",!
 .
 .W "<br />",!
 .W "<span dir="""_$$^%W1DIR_""" style=""font-size:"_$$^W3FSZ(11)_";"_$$FONTFM^W3CSS_""" >"
 . W $$^%W1DICT("SLKHNHDETAILS")
 .W "</span>",!
 ;
 W "<br /><br />",!
 S SHNH1=$J($$SHNH1,2,2)
 W "<span dir="""_$$^%W1DIR_""" style=""font-size:"_$$^W3FSZ_";"_$$FONTFM^W3CSS_""" >"
  W $$^%W1DICT("SHNH1",SHNH1)_"<span>",!
 W "</span>",!
 
 W "</div>",!
 Q
 ;
TOTHN(STAM) ; 
 Q $$TOTORD^W4GETSUM(JB,"D")
 ;
SLKHNH(STAM) ;
 N SHNH,LKHNH S SHNH=0
 N N S N="" F  S N=$O(@$$^W4TMPORD@("CB","ASR",N)) Q:N=""  D
 .S A=$G(^(N))
 .S LKHNH=$P(A,"*",3)
 .S SHNH=SHNH+LKHNH
 Q SHNH
 ;
SHNH1(STAM) ;
 N SHNH1,HNH1 S SHNH1=0
 N N S N="" F  S N=$O(@$$^W4TMPORD@("CB","HNH1",N)) Q:N=""  D
 .S HNH1=+$G(^(N))
 .S SHNH1=SHNH1+HNH1
 Q SHNH1
 
 
 
 
 
 
 
 
 
 
 
 
 
 
