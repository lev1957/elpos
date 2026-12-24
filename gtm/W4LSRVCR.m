W4LSRVCR ; [ 25.07.11 13:51 ] [ 07.01.11 14:40 ] [ 05.06.10 17:41 ]
 N (JB,%ARG,%REM)
 D GLS
 N LKH S LKH=$G(%ARG("LKH"))
 I '$G(%ARG("NOM")) D
 .S DAT=$ZD($H,"DD.MM.YY")
 S NOM=$G(%ARG("NOM"))
 I NOM S DAT=$$DAT^W4LSRVW(NOM),LKH=$$LKH^W4LSRVW(NOM)
 ;
 D KOTHSB(NOM,LKH,DAT)
 ;
 D DAF
 ;
 W "<br/>"
 W "<div id=""divbut"">"
 W "<table dir="""_$$^%W1DIR_""" width=""30%"" border=""0"" cellspacing=""0"">",!
  W "<tr>"
   W "<td>"
     D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("SUBMITANDPRINT"),"Submit('"_LKH_"')","color:green",",,,100")
   W "</td>"
   W "<td>&nbsp;</td>"
   W "<td>"
     D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,100")
   W "</td>"
  W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
KOTHSB(NOM,LKH,DAT) ;
 D ^W4KOTHSB(NOM,LKH,DAT,"SRVC")
 Q
 ;
TD W "<td width=""30%"">"
 Q
TDLTR W "<td dir=""LTR"" "_$$^%W1ALIGN
 Q
 ;
 ;
DAF ;
 N (JB,%ARG,LKH,DAT,NOM)
 ;
 W "<table id=""TblSrvCrd"" dir="""_$$^%W1DIR_""" width=""65%"" border=""0"" cellspacing=""0"">",!
  ;
 W "<tr><td>"_$$^%W1DICT("DEVICE")_"</td><td>"_$$INP("dev",20,"H")_"</td></tr>",!
 W "<tr><td>"_$$^%W1DICT("MODEL")_"</td><td>"_$$INP("model",14)_"</td></tr>",!
 W "<tr><td>"_$$^%W1DICT("SERIAL")_"</td><td>"_$$INP("serial",14)_"</td></tr>",!
 W "<tr><td>"_$$^%W1DICT("ADDEVICE")_"</td><td>"_$$INP("dop1",18,"H")_"</td></tr>",!
 W "<tr><td>"_$$^%W1DICT("ADDEVICE")_"</td><td>"_$$INP("dop2",18,"H")_"</td></tr>",!
 W "<tr><td>"_$$^%W1DICT("ADDEVICE")_"</td><td>"_$$INP("dop3",18,"H")_"</td></tr>",!
 W "<tr><td>"_$$^%W1DICT("WARRDOCNMB")_"</td><td>"_$$INP("warrdoc",8)_"</td></tr>",!
 W "<tr><td>"_$$^%W1DICT("WARRANTY")_"<input type=""radio"" name=""warrflag"" value=""1"" "_$S($$WARRFLAG^W4LSRVW(NOM):"checked=""checked""",1:"")_" >",!
 W "    <td>"_$$^%W1DICT("SERVICE")_"<input type=""radio"" name=""warrflag"" value=""0"" "_$S('$$WARRFLAG^W4LSRVW(NOM):"checked=""checked""",1:"")_" >",!
 W "</tr>",!
 W "<tr><td>"_$$^%W1DICT("DESCRIPTION")_"</td><td>"_$$INPDS("descr")_"</td></tr>"
 W "</table>",!
 Q
 ;
PUT(PRM) ; -- SAVE NEW INVOICE
 N (JB,%ARG,%REM,PRM)
 D PUT^%W3DEB("W4LSRVCR-PUT","PRM=PRM")
 ;
 D GLS
 ;
 D PRS^%L1FRM(PRM,"NOM;STRING;DEVICE;MODEL;SERIAL;DEVDOP1;DEVDOP2;DEVDOP3;WARRDOCNMB;WARRFLAG;DESCR",";")
 ;
 I STRING="",'NOM Q "NOCUSTNMB"
 I 'NOM D
 .S NUMBER=$O(@GLS@(9999999),-1)+1
 .S DAT=$ZD($H,"DD.MM.YY")
 .S STRING1=$$LKH^W4L(STRING)
 .S KTV=$$KTVM^W4L(STRING)
 .S TEL2=$$PELE^W4L(STRING)
 I NOM D
 .S STRING=$$LKH^W4LSRVW(NOM) Q:STRING=""
 .S NUMBER=NOM,DAT=$$DAT^W4LSRVW(NOM)
 .S STRING1=$$LKH1^W4LSRVW(NOM)
 .S KTV=$$KTV^W4LSRVW(NOM)
 .S TEL2=$$TEL2^W4LSRVW(STRING)
 ;
 I STRING="" Q "NOCUSTNMB"
 ;
 L +@GLS@(NUMBER):1
 K @GLS@(NUMBER)
 S @GLS@(NUMBER)=$ZD($H,"DD.MM.YY")_"\"_STRING_"\"_STRING1
 S $P(@GLS@(NUMBER),"\",4)=KTV
 S $P(@GLS@(NUMBER),"\",5)=TEL2
 S $P(@GLS@(NUMBER),"\",6)=$$HB(DEVICE)
 S $P(@GLS@(NUMBER),"\",7)=$$FUNC^%UCASE(MODEL)
 S $P(@GLS@(NUMBER),"\",8)=$$FUNC^%UCASE(SERIAL)
 S $P(@GLS@(NUMBER),"\",9)=$$HB(DEVDOP1)
 S $P(@GLS@(NUMBER),"\",10)=$$HB(DEVDOP2)
 S $P(@GLS@(NUMBER),"\",11)=$$HB(DEVDOP3)
 S $P(@GLS@(NUMBER),"\",12)=$$FUNC^%UCASE(WARRDOCNMB)
 S $P(@GLS@(NUMBER),"\",13)=WARRFLAG
 S $P(@GLS@(NUMBER),"\",14)=$$HB(DESCR)
 S $P(@GLS@(NUMBER),"\",15)=$ZD($H,"DD.MM.YY  24:60")
 D ^%S2GLSV(GLS_"("""_NUMBER_""")",$$^W4FGIB)
 L -@GLS@(NUMBER)
 ;
 D PUT^%W1PRM("MKRYD",NUMBER_"SRVC")
PUTE ;
 Q NUMBER
 ;
GLS S GLS=$$^W4GL("SRVC")
 Q
 ;
HB(TXT) ;
 S TXT=$$CNWEB^%L1FRM(TXT)
 Q $$INVH^%L1FRM(TXT)
 ;
INP(ID,LN,PR) ;
 N W S W="<input type=""text"" size="""_LN_""" maxlength="""_LN_""""
 I $G(PR)="H" S W=W_" dir=""RTL"""
 E  S W=W_"  dir=""LTR"""
 S W=W_" id="""_ID_""""
 I $G(NOM) D
 .N FNC,VL S FNC=$$FUNC^%UCASE(ID)
 .X "S VL=$$"_FNC_"^W4LSRVW(NOM)"
 .I $G(PR)="H" S VL=$$H2U^%L1FRM(VL)
 .S W=W_" value="""_VL_""" "
 S W=W_">"
 Q W
 ;
INPDS(ID) ;
 N W S W="<textarea cols=""60"" rows=""4"" maxlength=""210"""
 S W=W_"  dir="""_$$^%W1DIR_""""
 S W=W_" id="""_ID_""""
 S W=W_">"_$S($G(NOM):$$H2U^%L1FRM($$RPL^%L1FRM($$DESCR^W4LSRVW(NOM),"<BR>","_")),1:"")_"</textarea>"
 Q W
 ;
DELETE(NOM) ;
 D GLS
 I '$G(NOM) Q "NOTNMB"
 I '$D(@GLS@(NOM)) Q "NOTDOCNMB"
 K @GLS@(NOM)
 Q 1
