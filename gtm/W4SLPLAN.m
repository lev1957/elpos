W4SLPLAN ; [ 07.09.26 12:58 ] [ 27.10.25 15:33 ] [ 06.07.25 11:48 ] 
 N (JB,%ARG)
 I $G(%ARG("DAT"))="" W " A DATE NOT DEFINED !" Q
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 S DT=$$^%L1DC(%ARG("DAT"),3)
 S P1DZ=$$^W4DZ
 N NOINPUT S NOINPUT=0
 I DT<P1DZ!$G(%ARG("PSL")) S NOINPUT=1
 ;
 D UCI
 S GL="^[UCI]W4LINKD(DT)"
 S GLSL=$$^W4GL("P1SL")
 D GLPLAN
 ;
 W "<div dir="""_$$^%W1DIR_""" align=""center"">",!
 W "<br>",!
 ;
 I $G(@GLPLAN)'="",$G(@GLPLAN)'=$$^W4MYDVN,'$G(%ARG("MAIL")),DT'<P1DZ D  Q
 .W "<b>"_$$^%W1DICT("WORKFROMOTHERTERMINAL",$G(@GLPLAN))_"</b>"
 .W "<script>setTimeout('Back()',2000)</script>",!
 .W "</div>",!
 ;
 ;;D DIVBUT
 ;
 I DT'<P1DZ S @GLPLAN=$$^W4MYDVN
 D
 .W "<table width=""95%"" onClick=""HideDivCv()"">" 
 . W "<tr>"
 .  N WD S WD=$S($G(%ARG("MAIL")):"100%",1:$S($$1024^W4WDSCR:55,1:65)_"%")
 .  W "<td width="""_WD_""" style=""font-size:"_$$^W3FSZ(14)_";text-align:center"">"
 .    W $$^%W1DICT("COURIERSPLANTODATE",%ARG("DAT"))
 .  W "</td>"
 .  I '$G(%ARG("MAIL")) D
 .  .W "<td>"
 .  . D DIVBUT
 .  .W "</td>"
 . W "</tr>",!
 .W "</table>",!
 ;
 W "<p></p>",!
 ;
 S VRMPSL=$$^W4MAIN("VRMPSL") K @VRMPSL
 ;
 S N1="" F  S N1=$O(@$$^W4GL("P1SL")@(N1)) Q:N1=""  D
 .S A=$G(^(N1))
 .S @VRMPSL@($$^W4ABCIND(N1,A))=N1
 .I $$SLCEVA S @VRMPSL@($$^W4ABCIND(N1,A),"CV")=$$CV^W4SL(N1)
 ;
 D VRMHZ S QNORDS=0
 S N="",I=0 F  S N=$O(@VRMHZ@(N)) Q:N=""  S I=I+1
 S QNORDS=I
 ;
 W "<table dir="""_$$^%W1DIR_""" style=""text-align:center;width:40%"" >",!
  W "<tr>"
   W "<td >"_$$^%W1DICT("ORDERQN")_" <span id=""qnords"" style=""font-weight:bold"">"_QNORDS_"</span></td>",!
   W "<td width=""30%"">&nbsp;</td>"
   W "<td>" 
      W "<select id=""psl"" onChange=""ChangePsl()"" "
      W ">",!
       W "<option value=""0"">"_$$^%W1DICT("CHOICECOURIER")_"</option>",!
       S IND="" F  S IND=$O(@VRMPSL@(IND)) Q:IND=""  D
       .S PSL=$G(^(IND)) Q:PSL=""
       .W "<option value="""_PSL_""" "
       .I $G(%ARG("PSL")),PSL=%ARG("PSL") W " selected=""selected"" "
       .W ">"_$$H2U^%L1FRM($G(@$$^W4GL("P1SL")@(PSL)))_"</option>",!
      W "</select>",!
    w "</td>"
  W "</tr>",!
 W "</table>",!
 W "<p></p>",!
 ;
 I $G(%ARG("PSL")),'$G(%ARG("MAIL")) D
 .W $$NBSP^%L1FRM(5)
 .S PSL=%ARG("PSL")
 .W "<input type=""text"" id=""mailpsl"" value="""_$$EMAIL(PSL)_""" size=""40"" />"
 .W "&nbsp;"
 .W "<button style=""color:blue"" onClick=""Send2Psl('')"">"_$$^%W1DICT("SEND2MAIL")_"</button>",! 
 .N PSL,PSL1 S PSL1="" S PSL=%ARG("PSL") I PSL S PSL1=$G(@$$^W4GL("P1SL")@(PSL))
 .N PELE S PELE=$P(PSL1," ") Q:'PELE
 .W "<button style=""color:blue"" onClick=""Send2Psl('"_PELE_"')"">"_$$^%W1DICT("SEND2WHATSAPP")_"</button>",! 
 ;
 W "<p></p>",!
 ;
 W "<table id=""Tbl"" width=""100%"" cellpadding=""3px"">",!
 ;
 W "<tr>"
  W "<th width=""5%"">"_$$^%W1DICT("ORDER")_"</th>"
  W "<th width=""16%"">"_$$^%W1DICT("CUSTOMNAME")_"</th>"
  W "<th width=""20%"">"_$$^%W1DICT("ADDRESS")_"</th>"
  W "<th width=""6%"">"_$$^%W1DICT("QNITEMS")_"</th>"
  W "<th width=""6%"">"_$$^%W1DICT("ORDEREDTOTIME")_"</th>"
  W "<th width=""11%"">"_$$^%W1DICT("HZSLTIM")_"</th>"
  W "<th width=""6%"">"_$$^%W1DICT("RCMDTIME")_"</th>"
  W "<th width=""16%"">"_$$^%W1DICT("COMMENT")_"</th>"
  D  ;I '$G(%ARG("PSL")) D
  .W "<th width=""10%"">"_$$^%W1DICT("COURIER")_"</th>"
 W "</tr>",!
 ;
 S VRM=$$^W4MAIN("VRM") K @VRM
 ;
 S N1="" F  S N1=$O(@$$^W4GL("P1SL")@(N1)) Q:N1=""  D
 .S A=$G(^(N1))
 .S @VRM@($$^W4ABCIND(N1,A))=N1
 ;
 D VRMHZ
 ;
 S INDEX="" F  S INDEX=$O(@VRMHZ@(INDEX)) Q:INDEX=""  D
 .N N S N=$G(^(INDEX)) Q:N=""
 .N SL S SL=$P($G(@GLPLAN@(N)),"\")
 .I $G(%ARG("PSL")),SL'=%ARG("PSL") Q
 .
 .W "<tr id=""tr"_N_""" style=""color:"_$$COLOR(SL)_""" >"
 . W "<td onClick=""ShowOrd('"_N_"')"" style=""cursor:pointer"">"  
 .  W N
 . W "</td>"
 .
 . W "<td>"  
 .  W $$H2U^%L1FRM($$NAME^W4HZMST(N))
 . W "</td>"
 .
 . W "<td>"  
 .  W $$H2U^%L1FRM($$KTVM^W4HZMST(N,.5))
 . W "</td>"
 .
 . W "<td align=""center"">"  
 .  W $$TOTQN^W4HZMST(N)
 . W "</td>"
 .
 . W "<td align=""center"" style=""color:black"" >"
 .  S SHAA=$$SHAA^W4HZMST(N)
 .  S ADSHAA=$$ADSHAA^W4HZMST(N)
 .  I ADSHAA S SHAA=SHAA_"-"_ADSHAA
 .  ;;I $$SMSHAA^W4PRM S SHAA=$$SMSHAA(SHAA) 
 .  W SHAA
 . W "</td>"
 .
 . N I,SLTIME S SLTIME=$P($G(@GLPLAN@(N)),"\",4)
 . W "<td id=""tdtime"_N_""" align=""center"" dir=""LTR"" "
 .  I SLTIME'=0,SLTIME'="",SLTIME'="00:00" D
 .  .W "style=""background-color:lightyellow"" "
 . W ">"
 .  I DT'<P1DZ&'$G(%ARG("PSL")) D SELTIME(N) 
 .  I DT<P1DZ!$G(%ARG("PSL")) W SLTIME
 . W "</td>"
 .
 . W "<td align=""center"" style=""color:grey"" >"
 .  S SHAA=$$SHAA^W4HZMST(N)
 .  S ADSHAA=$$ADSHAA^W4HZMST(N)
 .  I NOINPUT!'$$SF^W4PRM D
 .  . W $$LIFNEY(SHAA,ADSHAA,N)
 .  I 'NOINPUT,$$SF^W4PRM D
 .  . D HREXIT(SHAA,N)
 . W "</td>"
 . ;
 . W "<td align=""center"" id=""tdcmnt"_N_""" >"
 .  N HR S HR=$$HR(N)
 .  I NOINPUT W HR
 .  I 'NOINPUT D
 .  .N SZ S SZ=35 I $$1024^W4WDSCR S SZ=25
 .  .W "<input type=""text"" id=""cmnt"_N_""" value="""_HR_""" size="""_SZ_""" >" 
 . W "</td>",!
 .
 . W "<td align=""center"">"  
 . D
 . . N SL S SL=$P($G(@GLPLAN@(N)),"\")
 . . 
 . . ;
 . . ;;I $$TAKEAWAY^W4HZMST(N),$$DELIS^W4PRM D  Q 
 . . .S SL=66 W $$H2U^%L1FRM($G(@GLSL@(SL)))
 . . .
 . . I NOINPUT D  Q
 . . .I 'SL W "&nbsp;" Q
 . . .W SL_" "_$$H2U^%L1FRM($G(@GLSL@(SL)))
 . . ;
 . .  D SELSL(N)
 .
 . W "</td>"
 .
 .W "</tr>",!
 ;
 W "</table>",!
 ;
 W "<br><br>",!
 D DIVBUT
 W "</div>",!
 ;
 I $$SLCEVA D DIVCV
 ;
 K @VRM
 Q
 ;
 ;
DIVBUT ;
 Q:$G(%ARG("MAIL"))
 W "<div id=""divbut"">",!
  N CLASS S CLASS="" ;"btnrnd"
  I DT'<P1DZ,'$G(%ARG("PSL")) D
  .D ^W4BUTTON("save","SAVE","Save(1)","color:green","",CLASS)
  .D SPACE
  D ^W4BUTTON("print","PRINT","Print()","color:blue","",CLASS)
  D
  .I '$G(@$$^W4PRM@("MAPSHOW")) Q
  .I '$$MAPLAT^W4MAPPRM(1)!'$$MAPLNG^W4MAPPRM(1)!'$$ZOOM^W4MAPPRM(1) Q
  .D SPACE
  .D ^W4BUTTON("rbtmap","MAPDLV","MapDlv()","color:green","",CLASS)
  ;
  ;;D SPACE
  ;;D ^W4BUTTON("send","SEND2MAIL","Send2All()","color:blue","",CLASS)
  ;
  I $D(@$$^W4GL("W4SLPLN0")@(DT))&('$G(%ARG("PSL"))) D
  .D SPACE
  .D ^W4BUTTON("restore","RESTORE","Restore()","color:darkred","",CLASS)
  ;
  D SPACE
  D ^W4BUTTON("back","BACK","Back()","color:red","",CLASS)
 W "</div>",!
 Q
 ;
 ;
SPACE W $$NBSP^%L1FRM(7)
 Q
 ;
 ;
SAVE(PRM) ;
 N (JB,%ARG,PRM)
 N DT S DT=$$^%L1DC($P(PRM,";"),3)
 I 'DT Q "WRONGDATE"
 ;
 D GLPLAN ;;K @GLPLAN
 S COUPLE=$P(PRM,";",2,255)
 S ORD=$P(COUPLE,"^")
 S SL=$P(COUPLE,"^",2)
 S SHAA=$P(COUPLE,"^",3)
 S HR=$$INVH^%L1FRM($P(COUPLE,"^",4))
 S SLSHAA=$P(COUPLE,"^",5)
 I ORD,SL!(HR'="")!(SLSHAA'=""&(SLSHAA'="00:00")&(SLSHAA'="0:0")) D
 .S @GLPLAN@(ORD)=SL_"\"_SHAA_"\"_HR_"\"_SLSHAA
 .I SL S @$$^W4GL("W4SLPLN0")@(DT,ORD)=SL_"\"_SHAA_"\"_HR_"\"_SLSHAA
 ;
 Q 1
 ;
 ;
CLRFLAG(DT)
 S DT=$$^%L1DC(DT,3)
 D GLPLAN
 I $D(@GLPLAN) S @GLPLAN=""
 Q
 ;
TMHZ(HZ) ; 
 N SHAA S SHAA=$$SHAA^W4HZMST(HZ) 
 S SHAA=SHAA*60+$P(SHAA,":",2)
 Q $J(SHAA,4)_$J(HZ,8) 
 ;
LIFNEY(SHAA,ADSHAA,HZ) ; 
 N SHAAMN,ADSHAAMN,NEWSHAA,NEWADSHAA
 S ADSHAA=$G(ADSHAA)
 N IR,CT S IR=$$SPA^%L1FRM($$IR^W4HZMST(HZ))
 N OK,MN S OK=0,MN=0
 N N S N="" F  S N=$O(@$$^W4GL("P1IR")@(N)) Q:N=""  D  Q:OK
 .S CT=$$SPA^%L1FRM($G(^(N)))
 .I IR=CT S OK=N
 I OK S MN=$P($G(@$$^W4GL("P1IR")@(OK,1)),"\",2)
 I 'MN S MN=45 
 S SHAAMN=SHAA*60+$P(SHAA,":",2)
 S ADSHAAMN=ADSHAA*60+$P(ADSHAA,":",2)
 S NEWSHAA=SHAAMN-MN
 S NEWADSHAA=ADSHAAMN-MN
 I NEWSHAA<0 S NEWSHAA=NEWSHAA+(24*60)
 I NEWADSHAA<0 S NEWADSHAA=NEWADSHAA+(24*60)
 ;;W "NEWSHAA="_NEWSHAA_"  NEWADSHAA="_NEWADSHAA,!
 S NEWSHAA=$$J(NEWSHAA\60)_":"_$$J(NEWSHAA#60)
 S NEWADSHAA=$$J(NEWADSHAA\60)_":"_$$J(NEWADSHAA#60)
 I 'ADSHAAMN Q NEWSHAA
 Q NEWSHAA_"-"_NEWADSHAA
 ;
HREXIT(SHAA,HZ) ; 
 D GLPLAN
 ;
 I $D(@GLPLAN@(HZ)) D  Q
 .S SHAA=$P($G(^(HZ)),"\",2)
 .D TIMENEW^%W1DAT("tim"_HZ,SHAA,"",1)
 ;
 N SHAAMN,NEWSHAA
 N IR,CT S IR=$$SPA^%L1FRM($$IR^W4HZMST(HZ))
 N OK,MN S OK=0,MN=0
 N N S N="" F  S N=$O(@$$^W4GL("P1IR")@(N)) Q:N=""  D  Q:OK
 .S CT=$$SPA^%L1FRM($G(^(N)))
 .I IR=CT S OK=N
 I OK S MN=$P($G(@$$^W4GL("P1IR")@(OK,1)),"\",2)
 S SHAAMN=SHAA*60+$P(SHAA,":",2)
 S NEWSHAA=SHAAMN-MN
 I NEWSHAA<0 S NEWSHAA=NEWSHAA+(24*60)
 S NEWSHAA=$$J(NEWSHAA\60)_":"_$$J(NEWSHAA#60)
 D TIMENEW^%W1DAT("tim"_HZ,NEWSHAA,"",1)
 Q
 ;
 ;
J(S) ; 
 Q $TR($J(S,2)," ",0)
 ;
UCI ;
 N MSD S MSD=$$GETP^%W1PRM("MSD")
 I $G(MSD) S UCI=$$TV^%W1UCI(MSD) Q
 S UCI=$$^%W1UCI(JB)
 Q
 ;
GLPLAN ;
 D UCI
 S GLPLAN="^|UCI|W4SLPLAN(DT)"
 Q
 ;
SMSHAA(SHAA) ; 
 N SMSHAA S SMSHAA=$$SMSHAA^W4PRM
 N ADSHAA
 I SHAA'["-" Q $$SMSHAA1(SHAA,SMSHAA)
 S ADSHAA=$P(SHAA,"-",2)
 S SHAA=$P(SHAA,"-")
 Q $$SMSHAA1(SHAA,SMSHAA)_"-"_$$SMSHAA1(ADSHAA,SMSHAA)
 ;
SMSHAA1(SHAA,SMSHAA) ; 
 N SHAA1 S SHAA1=SHAA*60+$P(SHAA,":",2)
 S SHAA1=SHAA1-SMSHAA 
 Q $$DOP(SHAA1\60)_":"_$$DOP(SHAA1#60) 
 ;
DOP(TM) ;
 Q $TR($J(TM,2)," ",0) 
 ;
COLOR(SL) ; 
 I SL Q "black" 
 Q "brown" 
 ;
RESTORE(DAT) ;
 I $G(DAT)="" Q
 N DT S DT=$$^%L1DC(DAT,3) 
 D GLPLAN 
 M @GLPLAN=@$$^W4GL("W4SLPLN0")@(DT) 
 Q
 ;
EMAIL(PSL) ;
 I $G(PSL)="" Q "" 
 N A S A=$G(@$$^W4GL("P1SL")@(PSL,1)) 
 Q $P(A,"\",3) 
 ;
 ;
SNDMAIL(PRM)
 N (JB,%ARG,PRM) D ^%L1TS
 ;
 S %ARG("DAT")=$P(PRM,";",1)
 S %ARG("PSL")=$P(PRM,";",2)
 S HDMAIL=$P(PRM,";",3)
 S EMAIL=$P(PRM,";",4)
 S WHATSAPP=$P(PRM,";",5)
 S HOWSEND=3
 ;
 S EMAIL=$$CLA^%L1FRM(EMAIL)
 I 'WHATSAPP I EMAIL'["@" Q "EMAILWRONG"
 ;
 D PRM^W4MAIL ; --> FROM,SMRP,USER,PSW
 ;
 N WEB S WEB=$$WEB^W3MAIN
 I WEB["//" S WEB=$P(WEB,"//",2,20)
 I $E(WEB,$L(WEB))'="/" S WEB=WEB_"/"
 ;
 S FILE="/tmp/sndmail"_$G(JB)
 O FILE:(NEWVERSION:REWIND:WRITE) U FILE
  W "<html>",!
  S %ARG("MAIL")=1
  D W4SLPLAN
  W "</html>",!
 C FILE
 ;
 D PROCFILE^W4EMAIL(FILE,"",HOWSEND) ;; --> FILE1,FILEC
 ;
 S PRM1=";"_HDMAIL_";"_EMAIL
 J SEND^W4EMAIL(JB,PRM1,SMTP,USER,PSW,FROM,FILE1,FILEC,WHATSAPP)
 Q $ZSY
 ;
 ; 
HR(N) ; 
 N HR S HR=$P($G(@GLPLAN@(N)),"\",3)
 S HR=$$CLRDLM^%L1FRM(HR,"{","}")
 S HR=$$H2U^%L1FRM(HR)
 N CMNT S CMNT=$$CMNT^W4HZMST(N)
 I CMNT["{",CMNT["}" D
 .N CMNT1 S CMNT1=$P($P(CMNT,"{",2),"}")
 .I $L(CMNT1) S HR=HR_" {"_$$H2U^%L1FRM(CMNT1)_"}"
 S HR=$$SPA^%L1FRM(HR)
 Q HR
 ;
 ;
SELSL(N) ; 
 N IND,N1
 I $$SLCEVA D SHOWSLCEVA(N) Q
 ;
 ;;W "<select id=""sl"_N_""" onChange=""ChangeCourier('"_N_"')"" >",!
 W "<select id=""sl"_N_""" >",!
  W "<option value=""0"">"_$$^%W1DICT("CHOICECOURIER")_"</option>",!
  S IND="" F  S IND=$O(@VRM@(IND)) Q:IND=""  D
  .S N1=$G(^(IND)) Q:'N1
  .W "<option value="""_N1_""" "
  .D
  . .I $$TAKEAWAY^W4HZMST(N),$$DELIS^W4PRM S SL=66
  . .I SL,N1=SL W " selected=""selected"" "
  .W ">"
  .  W $$H2U^%L1FRM($G(@GLSL@(N1)))
  .W "</option>",!
  W "</select>",!
 Q  ;
 ;
 ; 
SHOWSLCEVA(HZ) ; 
 N IND,N1,VL,VL1
 S VL=0,VL1=$$^%W1DICT("CHOICECOURIER")
 N SL S SL=$P($G(@GLPLAN@(N)),"\")
 I $$TAKEAWAY^W4HZMST(N),$$DELIS^W4PRM S SL=66
 ; 
 S VL=SL
 I VL S VL1=$$H2U^%L1FRM($G(@GLSL@(VL)))
 ;
 W "<table dir="""_$$^%W1DIR_""" cellspacing=""0"" "
  W " style=""background-color:white;width:80%"" "  
 W ">"
  W "<tr>"
   W "<td id=""sl"_HZ_""" style=""display:none"" >"
    W VL
   W "</td>" 
   W "<td id=""nm"_HZ_""" onClick=""ChangeCourierCv('"_HZ_"',this)"" "
    W "style="""
     N CV,BG,FG S CV=$$CV^W4SL(VL) 
     S BG=$P(CV,":"),FG=$P(CV,":",2)
     I $L(BG) W "background-color:"_BG
     I $L(FG) W ";color:"_FG
    W """ " 
   W ">"
    W VL1
   W "</td>" 
  W "</tr>",! 
 W "</table>",!
 Q 
 ;
 ;
DIVCV ;
 N IND,SL,SL1,CURHZ
 ;
 W "<div id=""divcv"" dir=""$$^%W1DIR_"" "
  W "style=""display:none;position:absolute;height:200px;overflow-y:auto"" "
 W ">",!
  W "<table dir="""_$$^%W1DIR_""" border=""1"" style=""background-color:white;width:100%"" >",! 
  W "<tr "_$$^W4TOUCH_"=""ChoiceSlCeva('0')"" >"
   W "<td id=""clcv0"" style=""border:none;display:none"" "
   W ">0</td>"
   W "<td id=""nmcv0""  style=""border:none"" >"
    W $$^%W1DICT("CHOICECOURIER")
   W "</td>" 
  W "</tr>",!
  S IND="" F  S IND=$O(@VRMPSL@(IND)) Q:IND=""  D
  .S SL=$G(^(IND)) Q:'SL
  .S SL1="" I SL S SL1=$$H2U^%L1FRM($G(@GLSL@(SL)))
  .
  .W "<tr "_$$^W4TOUCH_"=""ChoiceSlCeva('"_SL_"')"" >"
  . W "<td id=""clcv"_SL_""" style=""display:none"" "
  . W ">"
  .  W SL
  . W "</td>" 
  . W "<td id=""nmcv"_SL_"""  style=""border:none"
  .  N BG,FG,CV S CV=$$CV^W4SL(SL)
  .  S BG=$P(CV,":"),FG=$P(CV,":",2)
  .  I $L(BG) W ";background-color:"_BG 
  .  I $L(FG) W ";color:"_FG 
  .  W """ "_$$^%W1ALIGN
  . W ">" 
  .  W $$NBSP^%L1FRM(3)_SL1
  . W "</td>"
  .W "</tr>",!
  W "</table>",!
 W "</div>",!
 Q 
 ;
SLCEVA() ; 
 Q $$SLCEVA^W4PRM
 ;
VRMHZ ; 
 N N,IND
 S VRMHZ=$$^W4MAIN("VRMHZ") K @VRMHZ
 S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 .I $$^W4HZMH(N) Q
 .I $$DEL^W4DEL(N) Q
 .I $$^W4PIZUL(N) Q
 .S IND=$$TMHZ(N)
 .S @VRMHZ@(IND)=N
 ;
 N INDEX D GLPLAN
 S INDEX="" F  S INDEX=$O(@VRMHZ@(INDEX)) Q:INDEX=""  D
 .N N S N=$G(^(INDEX)) Q:N=""
 .N SL S SL=$P($G(@GLPLAN@(N)),"\")
 .I $G(%ARG("PSL")),SL'=%ARG("PSL") K @VRMHZ@(INDEX)
 Q 
 ;
 ;
SELTIME(N) ; 
 N I,SLTIME S SLTIME=$P($G(@GLPLAN@(N)),"\",4)
 W "<select ID=""slshaa"_N_""" onChange=""ChangeTime('"_N_"')"">",!
 F I=0:1:23 D
 . W "<option "
 .  I SLTIME'="",+I=+SLTIME W " selected=""selected"" "
 . W ">"_$TR($J(I,2)," ",0)
 . W "</option>",! 
 W "</select>",! 
 
 W "<select ID=""slmin"_N_""" onChange=""ChangeTime('"_N_"')"">",!
 F I=0:15:45 D
 . W "<option "
 .  I SLTIME'="",+I=+$P(SLTIME,":",2) W " selected=""selected"" "
 . W ">"_$TR($J(I,2)," ",0)
  W "</select>",! 
 Q 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
