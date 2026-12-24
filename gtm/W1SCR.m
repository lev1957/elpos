W1SCR ; [ 03.05.26 11:17 ] [ 14.04.26 13:27 ] [ 26.02.26 10:18 ] 
 N (JB,%ARG,%REM)
 K @$$^W4MAIN("W1SCR")
 D ^%W1ARG
 ;
 S SCR=$G(%ARG("SCR"))
 ;
 I $L(SCR) D
 .D PUT^%W1PRM("SCR",SCR)
 .
 I $G(%ARG("OPT"))="" D
 .I $L(SCR),$D(@$$GL@(SCR)) S %ARG("OPT")=2 Q 
 .S %ARG("OPT")=1
 ;
 S OPT=$G(%ARG("OPT"))
 ;
 W "<style>",!
 W "#TblBut tr button { font-size:inherit }",!
 W "</style>",! 
 ;
 W "<div dir=""LTR"" align=""center"">",!
 W "<style>#TblBut button { font-weight:bold }</style>",!
 W "<table id=""TblBut"">",!
  W "<tr style=""font-size:"_$$^W3FSZ(12)_""">",!
   W "<td><button onClick=""CreateScr()"" "_$$STLBUT(OPT,1)_">Create Screen</button></td>"
   W "<td><button onClick=""EditPrm()"" "_$$STLBUT(OPT,2)_">Edit Parameters</button></td>"
   W "<td><button id=""gnp"" onClick=""EditGPrm()"" "_$$STLBUT(OPT,3)_">Edit General G-Parameters</button></td>"
   D
   .N SHP S SHP=SCR_"s"
   .I '$D(@$$^W4GL("SHP")@(SHP)) D  Q
   ..W "<td><button onClick=""CreatePrintForm()"" "_$$STLBUT(OPT,4)_" >Create Print Form</button></td>"
   .W "<td><button onClick=""EditPrintForm()"" "_$$STLBUT(OPT,4)_" >Edit Print Form</button></td>"
   .W "<td><button onClick=""DelPrintForm()"" "_$$STLBUT(OPT,5)_" >Delete Print Form</button></td>"
  W "</tr>",!
 W "</table>",! 
 ;
 I $L($G(%ARG("SCR"))) D
 .I $G(%ARG("OPT"))=1 D ED(SCR) Q
 .
 .I $G(%ARG("OPT"))=2 D EDPRM(SCR) Q
 .
 .I $G(%ARG("OPT"))=4 D EDSHP(SCR) Q
 ;
 W "</div>",!
 Q
 ;
 ;
ED(SCR) ;
 D PREP(SCR)
 D VRM
 S A=""
 S N="" F  S N=$O(@VRM@(N)) Q:N=""  I N D
 .S X=$G(^(N))
 .S A=A_X_$C(10)
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 ;
 S %ARG("TXBOX")="scr"
 D CHN^%W1EDIT
 ;
 ;;S A=$$RPL^%L1FRM(A,"&","&amp;")
 ;
 K %ARG("TXBOX")
 ;
 W "<textarea cols=""80"" rows=""24"" style=""line-height:18px"" id=""scr"" name=""TXTSCR"" >",!
  W A,!
 W "</textarea>",!
 W "<p></p>",!
 W "</div>",!
 ;
DIVBTN ;
 D DIVBTN^%W1EDIT
 Q
 ;
 ;
PREP(SCR) ;
 N %PR,%MAC1,%MAC2,%ORD,FLAG,%PR,VRM
 N MAC S MAC=$$GL_"("""_SCR_""")"
 ;
 S VRM=$$^W4MAIN("VRM") K @VRM
 N I F I=1:1 Q:'$D(@MAC@(I))  D
 .S @VRM@(I)=$$H2U^%L1FRM($G(@MAC@(I)))
 Q
 ;
 ;
VRM ;
 S VRM=$$^W4MAIN("VRM")
 Q
 ;
 ;
SCR(SCR)
 S SCR=$$RPL^%L1FRM(SCR,"$28","(")
 S SCR=$$RPL^%L1FRM(SCR,"$29",")")
 S SCR=$$RPL^%L1FRM(SCR,"$22","""")
 S SCR=$$RPL^%L1FRM(SCR,"$2B","+")
 S SCR=$$RPL^%L1FRM(SCR,"0g","")
 Q SCR
 ;
 ;
GETSCR(STAM)
 N A
 S A=$$GETP^%W1PRM("SCR")
 Q A
 ;
 ;
EDPRM(SCR) ;
 N (JB,%ARG,SCR)
 N GL S GL=$$GL
 W "<div dir=""RTL"">",!
  W "<table>",!
  S ST=""
  F I=1:1 Q:'$D(@GL@(SCR,I))  S ST=$G(^(I)) Q:ST["$"  D EDPRM1(ST)
  W "</table>",!
  ;
  I ST["$" D
  .N LN S LN=0
  .F I1=I+1:1 Q:'$D(@GL@(SCR,I1))  S ST=$G(^(I1)) Q:ST["$"  I ST[":" S LN=$L(ST,":")
  .S WD=8*LN I WD>100 S WD=100
  .I LN D
  ..W "<p></p>",! 
  ..W "<table border=""1"" cellspacing=""0"" cellpadding=""0"" "
  ..W " width="""_WD_"%"" "
  ..W ">",!
  ..F I1=I+1:1 Q:'$D(@GL@(SCR,I1))  S ST=$G(^(I1)) Q:ST["$"  D
  ...N J
  ...W "<tr>"
  ... I ST[":" D  Q
  .... D EDPRM2(ST)
  ...
  ... F J=LN-2:-1:1 W "<td>&nbsp;</td>"
  ..W "</tr>",!
  ..
  ..I ST["$" D
  ...W "</table>",!
  ...W "<p></p>",! 
  ..
  ..W "<table>",!
  ..F I2=I1+1:1 Q:'$D(@GL@(SCR,I2))  S ST=$G(^(I2)) D EDPRM1(ST)
  ..W "</table>",!
 W "</div>",! 
 Q
 ;
 ;
EDPRM1(ST) 
 N (JB,ST,SCR)
 I ST'["}" W "<tr><td align=""center"">"_$$H2U^%L1FRM(ST)_"</td></tr>",! Q
 W "<tr><td>" 
  S J=$L(ST,"}")
  W $$H2U^%L1FRM($P(ST,"}",J))
EDPRMC ;
  S PRM=$P($P(ST,"{",J),"}") 
  D BTN(PRM)
  S J=J-1
  W $$H2U^%L1FRM($P($P(ST,"}",J),"{"))
  I J'>1 W "</td></tr>",! Q
 G EDPRMC
 ;
 ;
EDPRM2(ST) ;
 N GL S GL=$$GL
 S @GL@(SCR,"G","STG")=ST
 ;
 N J,K
 S K=0
 F J=LN-2:-1:1 D
 .S K=K+1
 .W "<td align=""center"">" 
 . N SHEM S SHEM=$P(ST,":",J+1)
 . S @GL@(SCR,"G",K,"SHEM")=SHEM
 . W $$H2U^%L1FRM(SHEM)
 .
 .W "</td>"
 W "</tr>",!
  ;
  S K=0
  W "<tr>"
   F J=LN-2:-1:1 D
   .W "<td align=""center"">" 
   . S K=K+1
   . S BGCOLOR="lightyellow"
   . I $G(@$$GL@(SCR,"G","NM",K))'="" S BGCOLOR="yellow"
   . W "<input type=""button"" style=""width:90%;background-color:"_BGCOLOR_""" onclick=""ClickPrmG('"_K_"')"" value="""_K_""" />",!
   .W "</td>"
  W "</tr>",!
 Q
 ;
 ;
BTN(PRM) ;
 I $G(SCR)="" Q
 N LN S LN=$L(PRM)+2
 N NOM S NOM=$TR(PRM," ","") Q:'NOM
 N BGCOLOR S BGCOLOR="lightgrey"
 I $G(@$$GL@(SCR,"P","NM",+NOM))'="" S BGCOLOR="white"
 W "<input type=""button"" style=""width:"_$$^W4KF(20*LN)_"px;background-color:"_BGCOLOR_";color:black"" onclick=""ClickPrm('"_+NOM_"')"" value="""_NOM_""" />",!
 Q
 ;
STLBUT(OPT,I) ;
 I OPT=I Q "style=""background-color:yellow"" "
 Q ""
 ;
GL() ;
 Q $$^W4GL("SCR")
 ;
GLSHP() ;
 Q $$^W4GL("SHP")
 ;
EDSHP(SCR) ;
 N A,N,X,SHP
 S SHP=SCR_"s"
 D PREPSHP(SHP)
 D VRM
 S A=""
 S N="" F  S N=$O(@VRM@(N)) Q:N=""  I N D
 .S X=$G(^(N))
 .S A=A_X_$C(10)
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 ;
 N GLED S GLED=""
 S %ARG("TXBOX")="shp"
 D CHN^%W1EDIT
 ;
 ;;S A=$$RPL^%L1FRM(A,"&","&amp;")
 ;
 K %ARG("TXBOX")
 ;
 W "<textarea style=""unicose-bidi:bidi-override"" cols=""80"" rows=""24"" style=""line-height:18px"" id=""shp"" name=""TXTSHP"" >",!
  W A,!
 W "</textarea>",!
 W "<p></p>",!
 W "</div>",!
 ;
 D ^W4SBMBCK("SubmitShp()")
 Q
 ;
 ;
PREPSHP(SHP) ;
 N %PR,%MAC1,%MAC2,%ORD,FLAG,%PR,VRM
 N MAC S MAC=$$GLSHP_"("""_SHP_""")"
 ;
 S VRM=$$^W4MAIN("VRM") K @VRM
 N I F I=1:1 Q:'$D(@MAC@(I))  D
 .S @VRM@(I)=$$H2U^%L1FRM($G(@MAC@(I)))
 Q
 ;
DELSHP()
 N SCR S SCR=$$GETP^%W1PRM("SCR") 
 I SCR="" Q "SCREEN NAME NOT DEFINED !"
 N SHP S SHP=SCR_"s"
 K @$$^W4GL("SHP")@(SHP)
 Q 1
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
