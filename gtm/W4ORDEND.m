W4ORDEND ; [ 18.04.19 16:15 ] [ 03.04.19 14:35 ] [ 02.04.19 21:26 ] 
 N (JB,%ARG,%REM)
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 ;
 W "<br><br><br><br>",!
 ;
 W " <table id=""TblEnd"" width=""50%"" dir="""_$$^%W1DIR_""" border=""0"" style=""font-size:"_$$^W3FSZ(12)_""" cellspacing=""0"" cellpadding=""10"" >",!
 ;
 S GL=$$^W4GL("W4ORDEND")
 ;
 S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 .S CD=N
 .W "  <tr id=""tr"_CD_""">"
 .S NM=$$SHEM^W4P(N)
 .W "   <td id=""nm"_CD_""" >"_$$H2U^%L1FRM(NM)_"</td>"
 .W "   <td align=""center"">"
 . W "<input type=""checkbox"" id=""chk"_N_""" >"
 .W "   </td>"
 .W "  </tr>",!
 W " </table>",!
 W "<br>",!
 ;;D ROUNDBUT^%W1JS("sbm",$$^%W1DICT("SUBMIT"),"Submit('')","color:green","wh,22")
 D ^W4SBMBCK("")
 W "</div>",!
 Q
 ;
 ;
SBM(PRM) ;
 N I,CD,NM,IND,ST,PRMHNMB
 ;
 N NMB S NMB=$$GETP^%W1PRM("NMB")
 S PRMHNMB=NMB
 F I=1:1:$L(PRM,";")-1 D
 .S CD=$P(PRM,";",I) Q:CD=""
 .S NM=$$SHEM^W4P(CD)
 .S MH=$$MH^W4P(CD)
 .S IND=$O(@$$^W4TMPORD@(99999),-1)+1
 .S ST="0~"_CD_"~"_NM_"~"_MH_"~1"
 .S @$$^W4TMPORD@(IND)=ST
 ;
 S @$$^W4TMPORD@("ENDIT")=$H
 Q 1
 ;
WAS(STAM) ;
 Q $$WAS^W4ORDENR
 
 
 
 
 
 
 
 
 
 
 
 
