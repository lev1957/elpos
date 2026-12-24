W3MSGIDK ; [ 29.12.21 07:06 ] [ 26.04.09 09:55 ] [ 25.04.09 19:59 ] 
 N (JB,%ARG,SRCH)
 I '$D(JB) W " JB number is not defined ! " Q
 I '$D(%ARG("MSD")) W " Restaurant number is not defined ! " Q
 W "<div align=""center"" >",!
 W "<table id=""TblMsg"" dir="""_$$^%W1DIR_""" border=""1"" cellspacing=""0"" width=""90%"">",!
 W "<tr style=""background-color:"_$$BGHD^W3CSS($$COLOR^W3CSS)
 W ";color:"_$$FRHD^W3CSS($$COLOR^W3CSS)_""""
 W " >"
 W "<th width=""7%"">&nbsp;</th>"
 W "<th width=""78%"">"_$$^%W1DICT("MESSAGETEXT")_"</th>"
 W "<th width=""15%"">"_$$^%W1DICT("SHOWUNTILDATE")_"</th>"
 W "</tr>",!
 N N,I D MSD,MSG
 S I=0
 I $D(@MSG)<10 D
 .W "<tr>" S I=I+1
 .
 .W "<td align=""center""><span style=""font-size:"_$$^W3FSZ_";color:green;cursor:pointer"""
 .W " onClick=""InsertRow('"_I_"')""> + </span><br /><span style=""color:red;cursor:pointer;font-size:"_$$^W3FSZ(18)_""" onClick=""DeleteRow('"_I_"')"" > - </span></td>"
 .
 .W "<td align=""center"">&nbsp;<input type=""text"" size=""80"" maxlength=""80"" value="""" onChange=""OnChangeMsg(this.value,'"_I_"')"" onKeyPress=""OnKeyPressNm('"_I_"',event)"" />&nbsp;</td>"
 .
 .S %W1DAT("CHANGE")="ChangeDat(this)"
 .W "<td align=""center"" dir=""LTR"" onClick=""SetCur('"_I_"')"" />"_$$STDT^%W1DAT("","","","","","")_"</td>"
 .
 .W "</tr>",!
 ;
 D TMPMSG K @TMPMSG
 S N="" F  S N=$O(@MSG@(N)) Q:N=""  D
 .W "<tr>" S I=I+1 S @TMPMSG@(I)=$G(@MSG@(N)) I $G(@MSG@(N,"DT"))?5N D
 ..S @TMPMSG@(I,"DT")=$TR($$^%L1DC(@MSG@(N,"DT"),1),"./","")
 .
 .W "<td align=""center""><span style=""font-size:"_$$^W3FSZ_";color:green;cursor:pointer"""
 .W " onClick=""InsertRow('"_I_"')""> + </span><br /><span style=""color:red;cursor:pointer;font-size:"_$$^W3FSZ(18)_""" onClick=""DeleteRow('"_I_"')"" > - </span></td>"
 .
 .W "<td align=""center"">&nbsp;<input type=""text"" size=""80"" maxlength=""80"" value="""_$$H2U^%L1FRM($G(@TMPMSG@(I)))_""" onChange=""OnChangeMsg(this.value,'"_I_"')"" onKeyPress=""OnKeyPressNm('"_I_"',event)"" />&nbsp;</td>"
 .
 .N DAT S DAT=$G(@TMPMSG@(I,"DT")) S:'DAT DAT=""
 .S %W1DAT("CHANGE")="ChangeDat(this)"
 .W "<td align=""center"" dir=""LTR"" onClick=""SetCur('"_I_"')"" />"_$$STDT^%W1DAT("","",$e(DAT,1,2),$E(DAT,3,4),$E(DAT,5,6))_"</td>"
 .
 .W "</tr>",!
 ;
 W "</table>",!
 W "</div>",!
 Q
 ;
SAVE ;
 N CD,NM,MSD,MSG D MSD,MSG
 ;
 K @MSG D TMPMSG
 N N S N="",I=0
 F  S N=$O(@TMPMSG@(N)) Q:N=""  I N?1N.N D
 .N A S A=$G(^(N))
 .I $D(@TMPMSG@(N,"DEL")) K @MSG@(N) Q
 .I A?.P Q
 .S I=I+1
 .S @MSG@(I)=A
 .N DAT S DAT=$G(@TMPMSG@(N,"DT"))
 .I DAT?6N,$E(DAT,1,2)<32&($E(DAT,1,2)>0)&($E(DAT,3,4)>0)&($E(DAT,3,4)<13)&($E(DAT,5,6)<21)&($E(DAT,5,6)>0) S @MSG@(I,"DT")=$$^%L1DC(DAT,3)
 ;
 K @TMPMSG
 Q
 ;
DELROW(CD) ;
 Q:'$G(JB)
 N MSD,MSG D MSD,MSG
 N TMPMSG D TMPMSG
 I $D(@TMPMSG@(CD,"DEL")) K ^("DEL") Q
 S @TMPMSG@(CD,"DEL")=""
 Q
 ;
MSG S MSG="^[$$^W3MAIN]W3SALEMSG(MSD)"
 Q
 ;
MSD S MSD=$G(%ARG("MSD"))
 I MSD="" S MSD=$$GET^%W1PRM("MSD")
 Q
 ;
TMPMSG S TMPMSG="^[$$^W3MAIN]TMPMSG(JB)"
 Q
 ;
SETMSG(PRM) ;
 S CD=$P(PRM,";")
 S VL=$P(PRM,";",2)
 Q:CD=""
 N TMPMSG D TMPMSG
 S @TMPMSG@(CD)=$$INVH^%L1FRM($$CNWEB^%L1FRM(VL))
 D SETCUR(CD)
 Q
 ;
SETDATE(DMY,VL) ;
 N TMPMSG D TMPMSG
 S CD=$G(@TMPMSG@("CUR"))
 Q:CD=""
 I DMY="DD" S @TMPMSG@(CD,"DT")=VL_$$DT(CD,3,4)_$$DT(CD,5,6)
 I DMY="MM" S @TMPMSG@(CD,"DT")=$$DT(CD,1,2)_VL_$$DT(CD,5,6)
 I DMY="YY" S @TMPMSG@(CD,"DT")=$$DT(CD,1,2)_$$DT(CD,3,4)_VL
 Q
 ;
DT(CD,I1,I2) ;
 N A
 S A=$E($G(@TMPMSG@(CD,"DT")),I1,I2)
 Q $TR($J(A,2)," ",0)
 ;
SETCUR(CD) ;
 N TMPMSG D TMPMSG
 S @TMPMSG@("CUR")=CD
 Q
 ;
NEWLINE(SH) ;
 N TMPMSG D TMPMSG
 S LAST=$O(@TMPMSG@(99999),-1)
 I SH>LAST D  Q
 .S @TMPMSG@(LAST+1)=""
 ;
 D ADD^%L1GSEQ(TMPMSG,SH,"",1)
 Q
 
