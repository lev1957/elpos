W4SALEST ; [ 26.06.22 14:36 ] [ 23.12.15 14:42 ] [ 25.11.13 19:57 ] 
 N (JB,%ARG,%REM)
BG ;
 S VL=$G(%ARG("VL"))
 I VL="" W "Not value !" Q
 S TMPST=$$^W4MAIN("TMPST")
 K @TMPST M @TMPST=@$$^W4GL("P1SETM")@(VL)
 ;
VIEW ;
 W "<div align=""center"">",!
 W "<br>",!
  W "<span style=""font-size:"_$$^W3FSZ_";"_$$FONTFM^W3CSS_""" >"
   W $$^%W1DICT("SETCONTENT",VL_"<>"_$G(@$$^W4GL("P1SETM")@(VL)))
  W "</span>",!
 W "<br><br>",!
 ;
 W "<table id=""TblStr"" width=""100%"" dir="""_$$^%W1DIR_""" "
  I $G(%ARG("PADDING")) W " cellpadding="""_$G(%ARG("PADDING"))_""" "
 W ">",!
 ;
 S ITEM="" F  S ITEM=$O(@TMPST@(ITEM))  Q:ITEM=""  D
 .N ITEM1 S ITEM1=$$NAME(ITEM)
 .W "<tr "
 . W $$STYLE^W4PRTVW(ITEM)
 .W ">"
 .W "<td id=""tdid"_ITEM_""" "_$$^%W1ALIGN
 .W " dir="""_$$^%W1DIR_""" >"
 .W ITEM_" &nbsp; "_$$H2U^%L1FRM(ITEM1)_"</td>"
 .N MH S MH=$$MH^W4P(ITEM)
 .W "<td "_$$^%W1ALIGN_" >"_$J(MH,2,2)_"</td>"
 .W "</tr>",!
 W "</table>",!
 ;
 K @TMPST
 W "<br><br>",!
 W "<input type=""button"" value="""_$$^%W1DICT("CLOSE")_""" "
  W " onClick=""parent.ifrHide('MUST','ifrmsg')"" "
 W ">"
 W "</div>",!
 Q
 ;
 ;
NAME(ITEM) ;
 N ST,NAME
 Q $$SHEM^W4P(ITEM)
 
 
