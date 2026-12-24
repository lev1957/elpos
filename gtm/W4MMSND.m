W4MMSND ; [ 02.06.26 15:05 ] [ 01.08.21 14:34 ] [ 02.03.21 18:00 ] 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 S HZ=$G(%ARG("ORD"))
 S MSD=$$MSDHZM^W4HZMST(HZ)
 S FAX=$$FAX^W4HZMST(HZ)
 I 'FAX S FAX=$$FAX^W3R(MSD)
 S EMAIL=$$EMAIL^W4HZMST(HZ)
 I '$L(EMAIL) S EMAIL=$$EMAIL^W3R(MSD)
 
 W "<div align=""center"" dir="""_$$^%W1DIR_""" >",!
 ;
 W "<span style=""font-size:"_$$^W3FSZ(14)_";color:red"">"_$$^%W1DICT("CHOICEKINDOFSENDING")_"</span>",!
 W "<br><br>",!
 ;
 W " <table width=""70%"" border=""0"" style=""font-size:"_$$^W3FSZ(12)_";font-weight:bold"" dir="""_$$^%W1DIR_""" border=""0"" cellspacing=""0"">",!
 W "  <tr>"
 W "   <td ><input type=""radio"" id=""sndfax"" name=""sndkind"" checked=""checked"" onClick=""ClickRadio()"" />"_$$^%W1DICT("FAX")_"</td>",!
 W "  </tr>",!
 W "  <tr>"
 W "   <td><input type=""text"" id=""fax"" size=""10"" maxlength=""12"" value="""_FAX_""" onClick=""this.select()"" />"
 W "   "_$$NBSP^%L1FRM(10)_$$^%W1DICT("QNFAX")_$$NBSP^%L1FRM(5)_"<select id=""cpfx"">",!
  F J=1:1:4 D
  .W " <option "
  .I J=($$FAXCOPY^W3R(MSD)+1) W " selected=""selected"" "
  .W ">"_J_"</option>",!
 W "   </select></td>"
 W "  </tr>",!
 W "  <tr><td></td></tr>",!
 W "  <tr>"
 W "   <td><input type=""radio"" id=""sndmail"" name=""sndkind"" onClick=""ClickRadio()"" />"_$$^%W1DICT("EMAIL")
 ;
 I $$SNDY^W4PRM D
 .W "  "_$$NBSP^%L1FRM(15)_"<input type=""checkbox"" checked=""checked"" id=""sndy"" onClick=""ClickSndy()"" />"_$$^%W1DICT("SENDY")
 ;
 W "   </td>" 
 W "  </tr>",!
 W "  <tr>"
 W "   <td><input type=""text"" id=""email"" size=""50"" maxlength=""50"" onKeyUp=""EnglishOnly()"" value="""_EMAIL_"""/></td>",!
 W "  </tr>",!
 W "  <tr>"
 W "   <td>"
  W $$^%W1DICT("COMMENTS"),"<br>",!
  W "<textarea rows=""2"" cols=""38"" id=""mailtext"" ></textarea>"
 W "   </td>"
 W "  </tr>",!
 W "  <tr>"
 W "  <tr><td>&nbsp;</td></tr>",!
 W "   <td style=""color:red""><input type=""radio"" id=""back"" name=""sndkind"" onClick=""ClickRadio()""/>"_$$^%W1DICT("NOSEND")_"</td>",!
 W "  </tr>",!
 ;
 W " </table>",!
 W "<br>",!
 W " <table width=""70%"" border=""0"" dir="""_$$^%W1DIR_""">",!
  W "<tr><td colspan=""2"" style=""text-align:center"">"
   D ROUNDBUT^%W1JS("submit",$$^%W1DICT("SUBMIT"),"Submit()","color:green","wh,22")
  W "</td>",!
  W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
SND(PRM) ;
 ;;S ^AA("W4MMSND","PRM")=PRM
 N A,HZ,MAILFAX,CMNT,ER,MKR
 S MAILFAX=$P(PRM,"~",1)
 S HZ=$P(PRM,"~",2)
 I HZ<1 Q "ORDERNUMBERISWRONG"
 S QNFAX=$P(PRM,"~",3)
 S SNDY=$P(PRM,"~",4)
 S CMNT=$$CNWEB^%L1FRM($P(PRM,"~",5))
 S CMNT=$$INVH^%L1FRM(CMNT)
 S MKR=1
 S ER=0
 I MAILFAX["@" S QNFAX=1 
 ;
 I SNDY=1 D CR^WQDLV(HZ)
 ;
 F J=1:1:QNFAX D
 .D SENDTRY^W4FAXHTM(HZ,MKR,MAILFAX,CMNT)
 ;
 Q 1
 ;
 ;
CMNT(TXT) ;
 N ST
 S ST="<br><span style=""color:red;font-size:14pt"">"
 S ST=ST_$$H2U^%L1FRM(TXT)_"</span>"
 Q ST
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
