W4VWWTR ; [ 18.12.25 17:04 ] [ 08.02.15 09:29 ] [
 N (JB,%ARG,%REM)
 D ^W4LEVSPR
 S TMPST=$$^W4MAIN("TMPST")
 K @TMPST
 S N=""  F  S N=$O(@$$^W4MAIN("TMPREP")@("G",N)) Q:N=""  D
 .S A=$G(^(N))
 .S WTR=$P(A,"\") Q:WTR=""
 .S @TMPST@(WTR)=$P(A,"\",2)
 ;
 S (GL,GLB)=TMPST
 D VIEW
 ;
 K @TMPST
 K @$$^W4MAIN("TMPREP")
 Q
 ;
 ;
VIEW ;
 W "<div "_$$^%W1ALIGN_" >",!
 D CLOSE
 W "<br>",!
 W "</div>",!
 ;
 W "<table id=""TblStr"" width=""80%"" dir="""_$$^%W1DIR_""" "
  I $G(%ARG("PADDING")) W " cellpadding="""_$G(%ARG("PADDING"))_""" "
  W " style=""font-size:"_$$^W3FSZ(24)_""" "
 W ">",!
 ;
 N ITEM,ITEM1
 S ITEM="" F  S ITEM=$O(@TMPST@(ITEM))  Q:ITEM=""  D
 .S ITEM1=$$NAME(ITEM)
 .W "<tr>"
 .W "<td id=""tdid"_ITEM_""" "_$$^%W1ALIGN_" onClick=""ClickItem('"_ITEM_"')"""
 .W " dir="""_$$^%W1DIR_""""
 .N COLOR S COLOR="blue"
 .W " style=""cursor:pointer;color:"_COLOR_";text-decoration:underline"" >"
 .W $$H2U^%L1FRM(ITEM1)
 .W "</td>"
 .
 .W "</tr>",!
 W "</table>",!
 D CLOSE
 Q
 ;
 ;
NAME(ITEM) ;
 N ST,NAME
 S NAME=$G(@GLB@(ITEM))
 Q NAME
 ;
CLOSE ;
 W "<input type=""button"" value="""_$$^%W1DICT("CLOSE")_""" "
 W $$^W4TOUCH_"=""Close()"" style=""color:red"" "
 Q
 
