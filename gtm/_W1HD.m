%W1HD(PRM,REP,FUNC) ; [ 28.04.26 01:52 ] [ 20.04.26 15:28 ] [ 23.10.25 11:40 ] 
 N (JB,%ARG,PRM,REP,FUNC)
 S WD=4
 S COLOR="#EAEAEA"
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""" >",!
 W "<table id=""TblHeadVw"" class=""hdvw""  width=""100%"" border=""0"" "
  I $$1024^W4WDSCR W "cellspacing=""0"" cellpadding=""0"" "
  W "style=""font-size:"_$$^W3FSZ(12)_";border:double "_WD_"px "_COLOR_""" "
 W ">",! 
  W "<tr style=""height:"_$$^W4KF(28)_"px"">"
   I $G(FUNC) W "<td width=""10%"">&nbsp;</td>"
   W "<td dir="""_$$^%W1DIR_""" style=""font-size:"_$$^W3FSZ(16)_""" "
    I $G(FUNC)=1!($G(FUNC)=2) W " width=""80%"" "
   W ">"
   D NAME($G(PRM),$G(REP))
  W "</td>"
  ;
  I $G(FUNC) D
  .;;I FUNC=3 D  Q
  .;; W "<img src=""w3close.jpg"" name=""back"" id=""backid"" alt="""_$$^%W1DICT("BACK")_""" style=""padding:3px;cursor:pointer"" onClick=""Back()"" />"
  .
  .N PROC S PROC="SaveAndBack()"
  .I FUNC=2 S PROC="Save()"
  .W "<td >"
  . W "<img src=""w3save.jpg"" name=""save"" id=""saveid"" alt="""_$$^%W1DICT("SAVE")_""" style=""padding:3px;cursor:pointer"" onClick="""_PROC_""" />"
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
 Q ""
 ;
STYLE2(WD,COLOR) ;
 Q ""
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
