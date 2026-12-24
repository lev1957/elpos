W4SMALHD ; [ 19.06.11 16:44 ] [
 K MFUNC
 S NF=0
 ;
 S NF=NF+1
 S MFUNC(NF)=$$^%W1DICT("QN")
 S MFUNC(NF,"BG")="white"
 S MFUNC(NF,"FG")="green"
 S MFUNC(NF,"TO")="Qn()"
 ;
 S NF=NF+1
 S MFUNC(NF)=$$^%W1DICT("COMMENT")
 S MFUNC(NF,"TO")="Comment()"
 ;
 D NOSELECT^%W1JS
 W "<table dir="""_$$^%W1DIR_""" style=""position:absolute;top:0;left:0;width:100%;height:100%"""
 W " class=""hdord"" "
 W " id=""TblSmallHd"""
 W ">",!
 ;
  W "<tr "
  W " >",!
 W "<td width=""62%"" align="""_$S($$^%W1DIR="LTR":"left",1:"right")_""">",!
 ;
 I $$GET^%W1PRM("W4ABC")!$G(%ARG("NOFUNC")) D
 .W "&nbsp;</td>" K MFUNC
  ;
  W "<table width=""100%"" height=""100%"" padding=""0px""><tr>",!
  ;
  I $$ORDSMALL D  G SUME
  .D FUNC^W4SHEET("100%")
  .W "</tr></table>",!,"</td>"
  ;
  D FUNC^W4SHEET("85%")
  ;
  S MFUNC("EXIT")="BACK"
  ;
