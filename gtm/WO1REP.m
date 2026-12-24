WO1REP ; [ 21.07.25 13:41 ] [ 24.04.24 14:16 ] [ 19.04.12 10:54 ] 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 I $$^W4GLLIN D ^O1REP Q
 K @$$^W4MAIN("TEMP")
 S DAT1=$ZD(@$$^WOG@("DT1"),"DD.MM.YEAR")
 S DAT2=$ZD(@$$^WOG@("DT2"),"DD.MM.YEAR")
 ;
 D DIVBUT
 ;
 S ST=$ZD($H,"24:60")_" drya "_$ZD($H,"DD.MM.YY")_" jix`za "_$G(@$$^WOG@("ISHUR"))_" meyix zcerz 'qn , "_$G(@$$^WOG@("VERSION"))_" dqxib """_$G(@$$^WOG@("NMPROG"))_""" dpkez zervn`a ewted mipezp"
 W "<br />",!
 W "<table dir="""_$$^%W1DIR_""">"
 W " <tr><td colspan=""5"" style=""color:darkgreen"" >" W $$H2U^%L1FRM(ST) W "</td></tr>",!
 W " <tr><td colspan=""5"">&nbsp;</td></tr>",!
 W " <tr style=""font-size:"_$$^W3FSZ(12)_""">"
 W "  <td>&nbsp;"_$$^%W1DICT("MEDATE")_"&nbsp;</td><td "_$$STYLEBLACK_">"_DAT1_"</td>"
 W "  <td>&nbsp;</td>",!
 W "  <td>&nbsp;"_$$^%W1DICT("ADDATE")_"&nbsp;</td><td "_$$STYLEBLACK_">"_DAT2_"</td>"
 W " </tr></table>",!
 ;
 S SH=0,(SSUM,SKAM)=0
 S N="" F  S N=$O(@$$^WOGV@(N)) Q:N=""  D
 .S NMDOC=$$H2U^%L1FRM($G(^(N)))
 .I $D(@$$^WOG@("NMDOC","C100K",N)) D  Q
 ..S KAM=$G(@$$^WOG@("NMDOC","C100K",N))
 ..S SUM=$J($G(@$$^WOG@("NMDOC","C100S",N))*.01,2,2)
 ..S ST=N_"\"_NMDOC_"\"_KAM_"\"_SUM
 ..S SSUM=SSUM+SUM,SKAM=SKAM+KAM
 ..S SH=SH+1,@$$^W4MAIN("TEMP")@(SH)=ST
 .
 .S ST=N_"\"_NMDOC_"\0\0"
 .S SH=SH+1,@$$^W4MAIN("TEMP")@(SH)=ST
 ;
 W "<br>",!
 W "<a href="""_$G(@$$^WOG@("DIRW"))_$G(@$$^WOG@("DIR"))_"INI.zip"" >Download Open Format Initial File ( INI.zip )</a>",!
 W "<br>",!
 W "<a href="""_$G(@$$^WOG@("DIRW"))_$G(@$$^WOG@("DIR"))_"BKMVDATA.zip"" >Download Open Format File ( BKMVDATA.zip )</a>",!
 W "<br><br>",!
 ;
 W "<table dir="""_$$^%W1DIR_""" cellspacing=""0"" border=""1"">",!
 W " <tr "_$$STYLEBLACK_" >",!
 W "  <th>&nbsp;"_$$^%W1DICT("DOCNUMBER")_"&nbsp;</th>",!
 W "  <th>&nbsp;"_$$^%W1DICT("KINDOFDOCUMENT")_"&nbsp;</th>",!
 W "  <th>&nbsp;"_$$^%W1DICT("TOTQN")_"&nbsp;</th>",!
 W "  <th>&nbsp;"_$$^%W1DICT("TOTSUM")_"&nbsp;</th>",!
 W " </tr>",!
 ;
 F SH=1:1 Q:'$D(@$$^W4MAIN("TEMP")@(SH))  D
 .S A=$G(^(SH))
 .W "<tr>"
 . F J=1:1:$L(A,"\") D
 .. W "<td>&nbsp;"_$P(A,"\",J)_"&nbsp;</td>"
 .W "</tr>",!
 ;
 W "<tr><td>&nbsp;</td>"
 W "<td>&nbsp;</td>"
 W "<td "_$$STYLEBLACK_" >&nbsp;"_SKAM_"&nbsp;</td>"
 W "<td "_$$STYLEBLACK_" >&nbsp;"_$J(SSUM,2,2)_"&nbsp;</td>"
 W "</tr>",!
 W "</table>",!
 ;
 W "<br><br>",!
 ;
 W "<table dir="""_$$^%W1DIR_"""><tr style=""font-size:"_$$^W3FSZ(12)_""">"
 W " <td>&nbsp;"_$$^%W1DICT("KINDOFRECORDSREPORT")_"&nbsp;"
 W "</td>"
 W "</tr></table>",!
 W "<table dir="""_$$^%W1DIR_""" cellspacing=""0"" border=""1"">",!
 W " <tr "_$$STYLEBLACK_" >",!
 W "  <th>"_$$H2U^%L1FRM("dneyx cew")_"</th>"
 W "  <th>"_$$H2U^%L1FRM("dneyx xe`z")_"</th>"
 W "  <th>"_$$H2U^%L1FRM("zeneyx jq")_"</th>"
 W "</tr>",!
 ;
 K M
 S M("A100")="dgizt dneyx"
 S M("B100")="zepeayg zldpda zerepz"
 S M("B110")="zepeayg zldpda oeayg"
 S M("C100")="jnqn zxzek"
 S M("D110")="jnqn ihxt"
 S M("D120")="zelaw ihxt"
 S M("M100")="i`lna ihixt"
 S M("Z900")="meiq zneyx"
 ;
 S N="" F  S N=$O(M(N)) Q:N=""  D
 .N TOTR S TOTR=$J($G(@$$^W4GL("WO1P")@("NMDOC",N)),0,0) Q:'TOTR
 .W "<tr>"
 .W " <td>&nbsp;"_N_"&nbsp;</td><td>&nbsp;"_$$H2U^%L1FRM(M(N))_"&nbsp;</td>"
 .W " <td>&nbsp;"_TOTR_"&nbsp;</td>",!
 .W "</tr>",!
 W "</table>",!
 ;
 W "<br />",!
 D DIVBUT
 Q
 ;
DIVBUT ;
 W "<p></p>",!
 W "<div id=""divbut"">"
 W "<table dir="""_$$^%W1DIR_""" width=""30%"" border=""0"" cellspacing=""0"">",!
  W "<tr>"
   W "<td>"
     D ROUNDBUT^%W1JS("Print",$$^%W1DICT("PRINT"),"Print()","color:green",",,,100")
   W "</td>",!
   W "<td>&nbsp;</td>",!
   W "<td>"
    D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,100")
   W "</td>",!
  W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
W(ST) ;
 S @$$^W4MAIN("TMPS111")@($O(@$$^W4MAIN("TMPS111")@(999999),-1)+1)=ST
 Q
 ;
STYLEBLACK(STAM) ;
 Q " style=""color:black;font-weight:bold"""
 
 
 
 
 
