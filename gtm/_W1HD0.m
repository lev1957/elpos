%W1HD(PRM,REP,FUNC) ; [ 29.03.25 06:25 ] [ 26.03.25 17:13 ] [ 11.11.24 11:19 ] 
 N (JB,%ARG,PRM,REP,FUNC)
 S WD=2
 S COLOR="#EAEAEA" ;"#A35232" 
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""" >",!
 W "<table id=""TblHeadVw"" class=""hdvw"" style=""border-collapse:collapse"" width=""100%"" "
  W "style=""font-size:"_$$^W3FSZ(16)_""" border=""0"">",!
  W "<tr>"
   W "<td dir="""_$$^%W1DIR_""" "_$$STYLE1(WD,COLOR)
    I $G(FUNC)=1 W "width=""90%"" "
   W ">"
   D NAME($G(PRM),$G(REP))
  W "</td>"
  ;
  I $G(FUNC) D
  .W "<td "_$$STYLE2(WD,COLOR)_" >"
  . W "<img src=""w3save.jpg"" name=""save"" id=""saveid"" alt="""_$$^%W1DICT("SAVE")_""" style=""padding:3px;cursor:pointer"" onClick=""SaveAndBack()"" />"
  . W $$NBSP^%L1FRM(5)
  . W "<img src=""w3close.jpg"" name=""back"" id=""backid"" alt="""_$$^%W1DICT("BACK")_""" style=""padding:3px;cursor:pointer"" onClick=""Back()"" />"
  .W "</td>"
  W "</tr>",!
 W "</table>",!
 w "</div>",!
 Q
 ;
NAME(PRM,REP) ;
  N MSD
  S MSD=$$GETP^%W1PRM("MSD")
  I MSD D
  .W "<span style=""font-size:"_$$^W3FSZ(11)_";color:yellow"">"
  . W $$H2U^%L1FRM($$^W3MSDG(MSD))_" </span>"_$$NBSP^%L1FRM(2)
  D
  .I $E(PRM)="!" W $$H2U^%L1FRM($E(PRM,2,255)) Q 
  .I '$G(REP) W $$^%W1DICT(PRM) Q
  .W $$REPNAME^W4REPSCR(PRM)
 Q
 ;
 ; 
STYLE1(WD,COLOR) ;
 I $G(WD)="" S WD=2
 I $G(COLOR)="" S COLOR="white"
 Q "style=""border-bottom:"_WD_"px inset "_COLOR_" ; border-top:"_WD_"px inset "_COLOR_" ; border-right:"_WD_"px inset "_COLOR_""" "
 ;
STYLE2(WD,COLOR) ;
 I '$G(WD) S WD=2
 I $G(COLOR)="" S COLOR="white"
 Q "style=""border-bottom:"_WD_"px inset "_COLOR_" ; border-top:"_WD_"px inset "_COLOR_" ; border-left:"_WD_"px inset "_COLOR_""" "
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
