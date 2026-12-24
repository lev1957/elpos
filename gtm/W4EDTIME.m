W4EDTIME ; [ 18.06.25 14:36 ] [ 14.03.24 11:15 ] [ 28.11.21 15:17 ] 
 N (JB,%ARG)
 S HZM=$$GETP^%W1PRM("HZM")
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 W "<br><br><br>",!
 W "<table style=""font-size:"_$$^W3FSZ(14)_""" border=""0"" align=""center"" cellpadding=""10"">",!
  W "<tr>"
    D DATE
  W "</tr>",!
  ;
  W "<tr>"
   W "<td>"
     W $$^%W1DICT("TYPEDLVTIME")
   W "</td>",!
   W "<td>"
    D SHAA
   W "</td>"
   W "<td>"
    D ADSHAA
   W "</td>"
  W "</tr>",!
  ;
  W "<tr>"
   W "<td>"
     W $$^%W1DICT("COMMENT")
   W "</td>",!
   W "<td colspan=""2"" >"
    D COMMENT
   W "</td>"
  W "</tr>",!
 W "</table>",!
 ;
 W "<br><br><br>",!
 D ^W4BTN("SUBMIT","Submit()","green")
 W $$NBSP^%L1FRM(10) 
 D ^W4BTN("BACK","Back()","red")
 W "<br><br>",!
 W "</div>",!
 Q
 ;
DATE ; 
 S %W1DAT("CLND")="2;270"
 S TODAT=$$TRH^W4HZMST(HZM)
 D ^%W1DAT("TODATE",TODAT,$$^%W1DICT("TYPEDLVDATE"))
 Q
 ;
SHAA
 S TOSHAAHZ=$$SHAA^W4HZMST(HZM)
 W "<select style=""background-color:yellow"" "
 W " id=""TOSHAAmnid"" "
 W " >"
 ;
 F I=0:5:55 D
 .W "<option value="""_I_""""
 .I +I=+$P(TOSHAAHZ,":",2) W " selected=""selected"" "
 .W " >"_$TR($J(I,2)," ",0)_"</option>",!
 W "</select>",!
 ;
 W "<select style=""background-color:yellow"" "
 W " id=""TOSHAAhrid"" "
 W " >"
 N I F I=0:1:23 D
 .W "<option value="""_I_""" "
 .I +I=+TOSHAAHZ W " selected=""selected"" "
 .W ">"
 . W $TR($J(I,2)," ",0)
 .W "</option>",!
 W "</select>",!
 ;
 Q
 ;
 ;
ADSHAA ;
 S ADSHAAHZ=$$ADSHAA^W4HZMST(HZM)
 W $$^%W1DICT("ADSHAA") W $$NBSP^%L1FRM(3)
 W "<select style=""background-color:yellow"" "
 W " id=""ADSHAAmnid"" "
 W " >"
 ;
 F I=0:5:55 D
 .W "<option value="""_I_""""
 .I +I=+$P(ADSHAAHZ,":",2) W " selected=""selected"" "
 .W " >"_$TR($J(I,2)," ",0)_"</option>",!
 W "</select>",!
 ;
 W "<select style=""background-color:yellow"" "
 W " id=""ADSHAAhrid"" "
 W " >"
 N I F I=0:1:23 D
 .W "<option value="""_I_""" "
 .I +I=+ADSHAAHZ W " selected=""selected"" "
 .W ">"
 . W $TR($J(I,2)," ",0)
 .W "</option>",!
 W "</select>",!
 Q
 ;
 ;
SET(PRM) ;
 N (JB,%ARG,PRM)
 S HZM=$$GETP^%W1PRM("HZM")
 I HZM<1 Q "NOMORDERWRONG"
 I '$$HZM^W4MSL(HZM) Q "NODLVORD"
 S OLDDAT=$$TRH^W4HZMST(HZM)
 S OLDSHAA=$$SHAA^W4HZMST(HZM)
 S DAT=$P(PRM,";")
 S TM=$P(PRM,";",2)
 I TM'[":" Q "TIMEWRONG"
 S TMAD=$P(PRM,";",3)
 S TM=$TR($J($P(TM,":"),2)," ",0)_":"_$TR($J($P(TM,":",2),2)," ",0)
 S TMAD=$TR($J($P(TMAD,":"),2)," ",0)_":"_$TR($J($P(TMAD,":",2),2)," ",0)
 S CMNT=$$CNWEB^%L1FRM($P(PRM,";",4))
 S CMNT=$$INVH^%L1FRM(CMNT)
 D PUT^W4HZMST(HZM,"TRH",DAT)
 D PUT^W4HZMST(HZM,"SHAA",TM)
 ;
 I $G(WHO)="" S WHO=$$MKBL^W4HZMST(HZM)
 ;
 I $$ADSHAA^W4PRM D
 .D PUT^W4HZMST(HZM,"ADSHAA",TMAD)
 .S @$$^W4ORD@(HZM,"ADSHAA")=TMAD
 ;
 D PUT^W4HZMST(HZM,"HRAED",CMNT)
 S MSD=$$GETP^%W1PRM("MSD")
 D ^W4LINK(HZM,MSD,$$NMB^W4HZMST(HZM))
 D ^W4CHNTIM(HZM,OLDDAT,DAT,OLDSHAA,TM,WHO)
 Q 1
 ;
COMMENT ; 
 N PRM S PRM="IN"
 W "<input id=""COMMENT"" type=""text"" size=""80"" "
 W " value="""_$$H2U^%L1FRM($$HRAED^W4HZMST(HZM))_""" />"
 Q 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
