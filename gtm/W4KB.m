W4KB ; [ 27.01.26 03:58 ] [ 02.09.25 19:34 ] [ 25.08.25 08:25 ] 
 N (JB,%ARG,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 S MAXL=8
 D PUT^%W3DEB("W4KB","%ARG=[%ARG")
 I $G(%ARG("MAXL")) D
 .S MAXL=+%ARG("MAXL")
 .I %ARG("MAXL")["!" S %ARG("PSW")=1
 ;
 I $G(%ARG("HEAD"))="QUANTITY",$$VVMSK^W4PRM D
 .S %ARG("MAXL")=14 S MAXL=%ARG("MAXL")
 ;
 S VL=$G(%ARG("VL"))
 I $P($G(%ARG("PLUSMIN")),";",2) S VL=$P($G(%ARG("PLUSMIN")),";",2)
 D KB(MAXL,VL)
 Q
 ;
 ;
KB(MAXL,VL) ;
 I $G(%ARG("CALC"))=1 S MAXL=999
 D PUT^%W3DEB("W4KB","MAXL=MAXL & VL=VL")
 D NOSELECT^%W1JS ; ***
 ;
 I $$^W4SMALL G SMALL ; --- !!!!!!!!!!!!!!!!!!!!!
 ;
 W "<div align=""center"" id=""kbid"" height=""100%"" >",!
 N WD S WD=$$^W4KF(300,2)_"px"
 D
 .I $G(%ARG("WIDTH"))["%" S WD=%ARG("WIDTH") Q
 .I $G(%ARG("WIDTH"))>20&($G(%ARG("WIDTH"))<101) S WD=%ARG("WIDTH")_"%" Q
 .I $G(%ARG("WIDTH"))>100 S WD=%ARG("WIDTH") Q
 ; 
 I $G(%ARG("VT"))=3,$G(%ARG("VZ"))="SUM",$$EMV^W4PRM,'$$EMVARM^W4PAYKB D CHKARM
 I $G(%ARG("VT"))=7,$G(%ARG("VZ"))="SUM",$$GETP^%W1PRM("NP")=1,$$CIBEMV^W4PRM,'$$EMVARM^W4PAYKB D CHKARM
 I $G(%ARG("VT"))=9,$G(%ARG("VZ"))="SUM",$$GETP^%W1PRM("NP")=1,'$$EMVARM^W4PAYKB D CHKARM
 I $G(%ARG("VT"))=10,$G(%ARG("VZ"))="SUM",$$GETP^%W1PRM("NP")=1,$$TNBEMV^W4PRM,'$$EMVARM^W4PAYKB D CHKARM
 ;
 I $G(%ARG("VT"))=3,$G(%ARG("VZ"))="SUM",$$ASKCAPC^W4PRM D
 .N RZ S RZ=40
 .W "<input type=""checkbox"" id=""capc"" style=""display:none"" onClick=""ChangeCaPc('"_RZ_"')"" />"
 . W "<label id =""lbcapc"" for=""capc"" >"
 .  W "<img src=""w4chkboxn.png"" height="""_RZ_"px"" width="""_RZ_"px"">"
 . W "</label>",!
 .
 .W "<span style=""color:green;text-decoration:underline;font-size:"_$$^W3FSZ(12)_""">"
 . W $$^%W1DICT("PRINTCARD?")_" &nbsp;&nbsp;"
 .W "</span><br>",!
 ;
 W "<table id=""tbkb"" width="""_WD_""" border=""0"">",!
  D DISPLAY
  ;
  I $$^W4TABLET=2 D SPACE
  D SUBMITKB
  ;
  I $$^W4TABLET=2!($G(%ARG("VT"))'=1!($G(%ARG("VZ"))'="SUM")) D
  .I $$^W4TABLET'=1 D SPACE
  I $$^W4TABLET=2 D SPACE
  ;
  I $L($G(%ARG("PLUSMIN"))) D PLUSMIN G CNC
  ;
  D NUMPAD
  ;
CNC I $G(%ARG("VP"))="GCOUP"!($$GETP^%W1PRM("VP")="GCOUP"),$G(%ARG("VZ"))="PAY",$$GCOUPIT^W4PRM,$$GETP^%W1PRM("NP")=1,'$G(%ARG("W4OPT")) G EKB
  ;
  I $G(%ARG("VP"))="FNDORD",$G(%ARG("VZ"))="ORDNMB" D MYORDERS
  ;
  I $G(%ARG("BACK")) D BACK G EKB
  ;
  I '$G(%ARG("NOBACK")) D
  .I $G(%ARG("HEAD"))'="SOADIM" D BACK
  .I $G(%ARG("HEAD"))="SOADIM",$$D^W3TMPORD(JB)<10,'$G(VL) D BACK
  ;
  I $$TEMPCRED^W4PRM,$G(%ARG("VZ"))="CUST" D ACKCREDIT
  ;
EKB ;
  I $L($G(%ARG("FOOT"))) D
  .W "<tr><td align=""center"">"
  .W "<span style=""color:darkblue;font-size:"_$$^W3FSZ(12)_";font-weight:bold"">"
  . W $$^%W1DICT(%ARG("FOOT"))
  .W "</span>",! 
  .W "</td></tr>" 
  W "</table>",!
  ;
  W "<script>",!
   W "FocSelTO('rkvid')",!
  W "</script>",!
 W "</div>",!
 Q
 ;
 ;
SBM(PRM) ;
 D PUT^%W3DEB("W4KB-SBM","PRM=PRM")
 N VL,NM,DL,SUG,IND,ER
 S VL=$P(PRM,";")
 S NM=$P(PRM,";",2)
 S DL=$P(PRM,";",3)
 S SUG=$P(PRM,";",4)
 S IND=$P(PRM,";",5)
 S DIAP=$P(PRM,";",6)
 S ER=$$VLD(VL,DL,SUG)
 I ER'=0 Q ER
 D PUT^W4TMPORD(NM,VL,IND)
 Q 0
 ;
VLD(VL,DL,SUG)
 ;;S ^AA("W4KB","VL")=VL
 ;;S ^AA("W4KB","DL")=DL
 ;;S ^AA("W4KB","SUG")=SUG
 N ER S ER=0
 I $G(DL),DL'[":",$L(VL)>DL Q -1
 I DL[":",$L(VL)<DL Q -2
 I DL[":",$L(VL)>$P(DL,";",2) Q -1
 I $G(SUG)="N",VL'?.N Q -3
 I $G(SUG)="N.",VL'?."+-"1N.N.".".N Q -4
 I $G(DIAP),DIAP["-",VL<$P(DIAP,"-")!(VL>$P(DIAP,"-",2)) Q -5
 Q ER
 ;
 ;
DIGIT(K,MAXL,COLOR,PROC,FSZ) ;
 I '$G(FSZ) S FSZ=$S($D(W4ABC):22,1:20)
 I $$1024^W4WDSCR S FSZ=FSZ-3
 N K1 S K1=K
 I K?.P,K'=" " S K1="\"_K
 I $G(PROC)="" S PROC="ClickDigit('"_K1_"',"_+$G(MAXL)_")"
 W "<td class=""digit"""
 D
 .I (+K=200)!(+K=100)!(+K=50) W " padding=""0px"" " Q
 .I (+K=20)!(+K=10) W " padding=""0px"" " Q
 .N PAD S PAD=$G(%ARG("PAD")) I PAD<7 S PAD=$S($$1024^W4WDSCR:3,1:7)
 .W " padding="""_PAD_"px"" "
 ;
 I $G(SPAN) W " colspan="""_SPAN_""" "
 ;
 I '$$^W4SMALL,$$^W4TABLET'=2,'$D(W4ABC),$L($G(COLOR))!$D(PRTIPAH) D  G DIGIT1
 .W " style="""
 .I $L($G(COLOR)) W " color:"_COLOR
 .I $D(PRTIPAH) W ";font-size:"_$$^W3FSZ(FSZ)
 .W """"
 ;
 I $$^W4TABLET=2 D  G DIGIT1
 .W " style="""
 .I $L($G(COLOR)) W ";color:"_COLOR
 .W ";font-size:"_$$^W3FSZ(30)_";height:"_$$HG_";width:80px"
 .W """"
 ;
 I $$^W4SMALL,$D(W4ABC) D  G DIGIT1
 .W " style=""font-size:"_$$^W3FSZ(14)
 .I $L($G(COLOR)) W ";color:"_COLOR
 .W """"
 ;
 I $$^W4SMALL,'$D(W4ABC) D  G DIGIT1
 .W " style=""font-size:"_$$^W3FSZ(40)
 .I $L($G(COLOR)) W ";color:"_COLOR
 .W """"
 ;
 ;;I '$$^W4SMALL,$D(W4ABC) D  G DIGIT1
 I '$$^W4SMALL D  G DIGIT1
 .W " style=""font-size:"_$$^W3FSZ(FSZ)
 .I $L($G(COLOR)) W ";color:"_COLOR
 .W """"
 ;
DIGIT1 ;
 N BC S BC="#eaeaea"
 I $$ARROW(K) S BC="lightblue"
 ;
 W " onMouseOver=""this.style.cursor='pointer';this.style.backgroundColor='grey'"""
 W " onMouseDown=""this.style.backgroundColor='grey'"""
 N ACT S ACT="this.style.backgroundColor='"_BC_"';"_PROC
 I $L($G(%ARG("ELTO"))) S ACT="DigitElTo('"_$G(%ARG("ELTO"))_"');"_ACT
 W " "_$$^W4TOUCH_"="""_ACT_""" "
 W " onMouseOut=""this.style.backgroundColor='"_BC_"'"""
 W ">"
 I $L(K)=1 W "&nbsp;&nbsp;"_K_"&nbsp;&nbsp;"
 E  D
 .I K="Up" W "<img src=""w4up.jpg"" />" Q
 .I K="Down" W "<img src=""w4down.jpg"" />" Q
 .I +K=200 W "<img src=""w4200.png"" width=""100%"" height=""80%""/>" Q
 .I +K=100 W "<img src=""w4100.png"" width=""100%"" height=""80%""/>" Q
 .I +K=50 W "<img src=""w450.png"" width=""100%"" height=""80%""/>" Q
 .I K="20+" W "<img src=""w420.png"" width="""_$$^W4KF(50)_"px"" height="""_$$^W4KF(36)_"px"" />" Q
 .I K="10+" W "<img src=""w410.png"" width="""_$$^W4KF(40)_"px"" height="""_$$^W4KF(40)_"px"" />" Q
 .W K
 W "</td>"
 Q
 ;
DISPLAY ;
  I '$G(%ARG("TOPAY")) D
  .W "<tr>"
  . W "<td align=""center"" dir="""_$$^%W1DIR_""" class=""rkvhd"" >"
  .  D
  .  .I $G(%ARG("VP"))="VCARD"&($G(%ARG("VZ"))="DETAILS")&($G(%ARG("HD"))="GETDETAILSCARD")&$$SUPER^W3PRM D
  .  .. W $$^%W1DICT("CARDNUMBER")
  .  .. I $G(@$$^W4TMPORD@("VC",1,"CARD")) D
  .  ... W "<br><span style=""font-size:"_$$^W3FSZ(9)_";color:darkblue"">"_$$^%W1DICT("TODELPREVCARDPRESSSUBMIT")_"</span>",!
  .  .
  .  .N HD S HD=$G(%ARG("HEAD")) I HD["-" S HD=$P(HD,"-") Q:HD="" 
  .  .I HD="" S HD=$G(%ARG("VZ"))
  .  .D 
  .  ..I $E(HD)="!" W $$H2U^%L1FRM($E(HD,2,255)) Q
  .  ..I $G(%ARG("VZ"))="SUM",$G(%ARG("VT"))=1 S HD="CASHSUM"
  .  ..W $$^%W1DICT(HD)
  .  .I HD["CUST"!(HD="LKHN")!(HD="COMPANYNUMBER"),'$G(%ARG("NOFIND")) D
  .  ..W "<br><span style=""font-size:"_$$^W3FSZ(10)_";color:darkblue"">"_$$^%W1DICT("TOFINDTYPEBEGNAME")_"</span>",!
  . W "</td>"
  .W "</tr>",!
  ;
  W "<tr><td>"
  W " <table dir="""_$$^%W1DIR_""" style=""width:100%;height:100%"">",!
   I $G(%ARG("TOPAY")) D
   .W "<tr >"
   . W "<td style=""font-weight:bold"">"
   .  D
   .  .N TOPAY S TOPAY="TOPAY"
   .  .I $G(%ARG("VZ"))="SUM",$G(%ARG("VT"))=1 S TOPAY="CASHSUM"
   .  .W $$^%W1DICT(TOPAY)_"<br>"
   .
   .  S HZM=$$GETP^%W1PRM("HZM") 
   .  D
   .  .I HZM S VL1=$$ITRA^W4HZMST(HZM) Q
   .  .S VL1=VL 
   .  D DISPINP(VL1,"topayid","white","black")
   . W "</td>"
   .W "</tr>",!
   ;
   W "<tr>"
    W "<td style=""font-weight:bold"">"
     I $G(%ARG("TOPAY")) W $$^%W1DICT("PAY")_"<br>"
     S VL1=VL
     I $$PRDIV S VL1=$$DIV(VL,2)
     D DISPINP(VL1,"rkvid")
    W "</td>"
   W "</tr>",!
  W "</table></td></tr>",!
  Q
  ;
PRDIV(STAM) ;
 I $G(%ARG("DIV")) Q 1
 I $G(%ARG("VT"))>1,$G(%ARG("VT"))'=6,$G(%ARG("VT"))'=5,$G(%ARG("VZ"))="SUM",$P($$GETP^%W1PRM("DIV"),";",2) Q 1
 Q 0
  ;
DIV(VL,NRZ) ;
 N VL1,VL10
 S VL10=$$GETP^%W1PRM("DIV")
 S VL1=$P(VL10,";",NRZ)
 N HZM S HZM=+$$GETP^%W1PRM("HZM")
 N ITRA S ITRA=$$ITRA^W4HZMST(HZM)
 ;
 I NRZ=1 D
 .S VL1=ITRA
 .I $P(VL10,";",3)>1 S VL1=$P(VL10,";")
 .I VL1>ITRA S VL1=ITRA
 ;
 I NRZ=2 D
 .I ITRA>0,VL1>ITRA,VL1-1'>ITRA S VL1=VL1-1
 .I ITRA<0,VL1<ITRA,VL1+1'<ITRA S VL1=VL1+1
 ;
 ;;I (VL1+1)'<ITRA&(ITRA>0)!((VL1-1)'>ITRA&(ITRA<0)) D
 .S VL1=$J(ITRA,2,2)
 .I NRZ=2 S VL1=$P(VL10,";",2)
 Q VL1
 ;
 ;
DISPINP(VL,RKVID,BGC,FGC) ;
 I $G(BGC)="" S BGC="lightblue"
 I $G(FGC)="" S FGC="black" ; -- WAS WHITE 12/10/19
 ;
 S DISPTYPE="text"
 I $G(%ARG("PSW")) S DISPTYPE="password"
 ;
 W "<input type="""_DISPTYPE_""" class=""rkv"" id="""_RKVID_""" "
   W " dir=""LTR"" "
   W " onKeyPress=""OnKeyPress(event)"" "
   I $$^W4MHNKD W " onInput=""OnInput('"_RKVID_"',event)"" "
   W " size=""28"" "
   I $G(%ARG("CALC"))'=1 W "maxlength="""_MAXL_""""
   ;;I '$G(%ARG("BACK")),'$$^W4SMALL W " onClick=""this.select()"" onFocus=""SetRkvFocus(this)"" onBlur=""LostRkvFocus(this)"" "
   I '$G(%ARG("BACK")),'$$^W4SMALL W " onClick=""this.select();SetRkvFocus(this)"" "
   I $G(%ARG("BACK"))!$$^W4TBTABC D
   .W " readonly=""readonly"" "
   W " value="""_$G(VL)_""""
   ;
   I $L($G(VL))!(MAXL>8) D
   .D
   ..I $G(%ARG("VZ"))="SUM" W " style=""font-size:"_$$FSZ(14) Q
   ..I MAXL<9 W " style=""font-size:"_$$FSZ(14) Q
   ..I MAXL>8,MAXL<13 W " style=""font-size:"_$$FSZ(12) Q
   ..I MAXL>12 W " style=""font-size:"_$$FSZ(10) Q
   .Q:$G(%ARG("BACK"))
   .I $L($G(VL)),MAXL>8 W ";background-color:"_BGC_";color:"_FGC
   .I $L($G(VL)),MAXL<9 W " style=""background-color:"_BGC_";color:"_FGC
   .I $G(%ARG("COLOR")) W "color:"_%ARG("COLOR")
   .W """"
   W " />"
 Q
 ;
 ;
SUBMITKB ;
  N SUBMIT
  W "<tr "
   I $$^W4TABLET=2 W "height=""80px"" "
  W ">"
   W "<td align=""center"" >"
    S SUBMIT=$$^%W1DICT("SUBMIT")
    I $G(%ARG("CALC"))=1 S SUBMIT="="
    N HG S HG=$$HG I $$^W4TABLET=1 S HG=45
     W "<input type=""button"" class=""rkvsbm"" style=""height:"_HG_"px"" value="""_SUBMIT_""" "
      W " id=""sbm"" "
      W " "_$$^W4TOUCH_"=""Sbm()"" "
     W ">"
   W "</td>"
  W "</tr>",!
  Q
  ;
MYORDERS ;
  D SPACE
  W "<tr>"
   W "<td align=""center"">"
   N CONT,PRM S CONT="MYORDERS",PRM=0
   I $$MGR^W4KOTMLZ S CONT="DAYORDERS",PRM=1
   W "<input type=""button"" class=""rkvsbm"" "
    W " style=""color:brown;height:"_$$^W4KF(46)_""" "
    W " value="""_$$^%W1DICT(CONT)_""" "
    W $$^W4TOUCH_"=""OrdersList('"_PRM_"')"" >"
   W "</td>"
  W "</tr>",!
  Q
  ;
PLUSMIN ;
  W "<tr>"
   W "<td align=""center"">"
    W "<table border=""1"" width=""100%""><tr>",!
    N MAX,MIN
    S MIN=$P(%ARG("PLUSMIN"),":",1)
    S MAX=$P(%ARG("PLUSMIN"),":",2)
    D PLMIN("+",MAX)
    D PLMIN("-",MIN)
    W "</tr></table></td>",!
  W "</tr>",!
  W "<tr><td>&nbsp;</td></tr>",!
  Q
  ;
NUMPAD ;
  I $$^W4TABLET,$G(@$$^W4PRM@("NOTBLTKB")) Q
  ;
  I '$D(VZ),$G(%ARG("VZ"))'="" S VZ=%ARG("VZ")
  W "<tr "
   D TRDGSTYLE
  W ">"
   W "<td align=""center"">"
   N PAD S PAD=4 ;;5
   ;
    W "<table class=""tblbut"" border=""0"" "
     W "cellpadding="""_PAD_""" width=""100%"" height=""100%"" "
     W " cellspacing="""_$S($$^W4TABLET=2:16,1:4)_""" " 
    W ">",!
     S K=0
     F I=1:1:3 D
     .D TRHG
     .F J=1:1:3 D
     ..S K=K+1
     ..D DIGIT(K,MAXL)
     .W "</tr>",!
     ;
     D TRHG
      D
      .N NKD S NKD="." I $G(%ARG("ZW")) S NKD="*"
      .I $$^W4MHNKD S NKD="00"
      .D DIGIT(NKD,MAXL),DIGIT(0,MAXL),DIGIT("Del",MAXL,"red","DelDigit()")
     W "</tr>",!
     ;
     I $G(VT)=1,$G(VZ)="SUM" D
     .D TRHG
     . D DIGIT("200+",MAXL),DIGIT("100+",MAXL),DIGIT("50+",MAXL)
     .W "</tr>",!
     .I $$^W4TABLET'=1 D
     ..D TRHG
     .. D DIGIT("20+",MAXL),DIGIT("10+",MAXL),DIGIT("+",MAXL)
     ..W "</tr>",!
     ;
     N TIPAH S TIPAH=$$^W4GL("W4TIPAH")
     N COLTIPAH S COLTIPAH=0
     I $G(%ARG("CALC")),$G(VZ)="SUM",$D(@TIPAH)>9,'$$NOTIPALL^W4PRM D
     .;;I $G(@$$^W4PRM@("TIPFREE")),$$^W4TABLET=1 Q
     .D TRHG
     . N I,VL F I=1:1:3 D
     . . S VL=$G(@TIPAH@(I))
     . . I 'VL D DIGIT("",MAXL) Q
     . . N PRTIPAH S PRTIPAH=""
     . . S COLTIPAH=COLTIPAH+1
     . . D DIGIT("+"_VL_"%",MAXL,"green")
     .W "</tr>",!
     ;
     I $G(%ARG("CALC")),'COLTIPAH!$G(@$$^W4PRM@("TIPFREE")) D
     .D TRHG
     . D DIGIT("+",MAXL),DIGIT("-",MAXL)
     . I '$$^W4MHNKD D DIGIT("%",MAXL)
     . I $$^W4MHNKD D DIGIT("00",MAXL)
     .W "</tr>",!
     .D TRHG
     . D DIGIT("*",MAXL)
     . D DIGIT("/",MAXL)
     . D DIGIT("C",MAXL,"red","ClearDisplay()")
     .W "</tr>",!
     ;
     I $G(%ARG("CALC")),COLTIPAH,'$G(@$$^W4PRM@("TIPFREE")) D
     .D TRHG
     . D DIGIT("-",MAXL),DIGIT("/",MAXL),DIGIT("C",MAXL,"red","ClearDisplay()")
     .W "</tr>",!
     ;
     I $G(%ARG("MINUS")),'$G(%ARG("CALC")) D
     .D TRHG
     . S SPAN=2 D DIGIT("-",MAXL),DIGIT("C",MAXL,"red","ClearDisplay()")
     .W "</tr>",!
     ;
     I $G(%ARG("PROC")) D
     .N PROC S PROC=%ARG("PROC")
     .D TRHG
     .D
     .. I PROC=1 D DIGIT("+",MAXL),DIGIT("%",MAXL),DIGIT("-",MAXL) Q
     .. I PROC=2 D DIGIT("-",MAXL,"red"),DIGIT("%",MAXL),DIGIT("C",MAXL,"red","ClearDisplay()") Q
     .. I PROC=3 S SPAN=2 D DIGIT("%",MAXL),DIGIT("C",MAXL,"red","ClearDisplay()")
     .W "</tr>",!
    W "</table>",!
   W "</td>"
  W "</tr>",!
  Q
  ;
PLMIN(SIGN,LIM) ;
 W "<td width=""50%"" class=""digit"""
 W " onMouseOver=""this.style.cursor='pointer';this.style.backgroundColor='gray'"""
 W " onMouseDown=""this.style.backgroundColor='gray'"""
 W " "_$$^W4TOUCH_"=""this.style.backgroundColor='#eaeaea';ClickSign('"_SIGN_"',"_+LIM_")"""
 W " onMouseOut=""this.style.backgroundColor='#eaeaea'"""
 W ">"
 W "&nbsp;&nbsp;"_SIGN_"&nbsp;&nbsp;"
 W "</td>"
 Q
SPACE ;
 ;;W "<tr><td>"_$S($$^W4TABLET=1:"",1:"&nbsp;")_"</td></tr>",!
 W "<tr><td></td></tr>",!
 Q
 ;
BACK ;
 I $G(%ARG("VT"))'=1,$$^W4TABLET'=1 D
 .W "<tr><td>"_$S($$^W4TABLET=1:"",1:"&nbsp;")_"</td></tr>",!
 ;
 N HG S HG=$$HG
 I $$^W4TABLET=1 S HG=40
 W "<tr>"
  W "<td align=""center"" >"
   W "<input type=""button"" class=""rkvsbm"" style=""color:red;height:"_HG_""" "
   N BACK S BACK=$$^%W1DICT("BACK")
   I $G(%ARG("CALC"))=1 S BACK=$$^%W1DICT("CLOSE")
   W "value="""_BACK_""" "_$$^W4TOUCH_"=""Cnc()"" >"
  W "</td>"
 W "</tr>",!
 Q
 ;
 ;
SMALL ;
 N HD S HD=$G(%ARG("HEAD"))
 I HD["-" S HD=$P(HD,"-")
 ;
 W "<div align=""center"" id=""kbid"" width=""90%"" >",!
 W "<table>",!
  W "<tr>"
   W "<td>"
    W "<table>"
      W "<tr>"
        W "<td align=""center"" dir="""_$$^%W1DIR_""" class=""rkvhd"" >"
         W $$^%W1DICT(HD)
        W "</td>"
      W "</tr>",!
      ;
      I $G(HD)="SOADIM" S VL=""
      ;
      W "<tr>"
       W "<td align=""center"">"
        W "<input type=""text"" class=""rkv"" id=""rkvid"""
         W " size="""_(MAXL-1)_""" maxlength="""_MAXL_""""
         ;;W " onFocus=""this.value=''"""
         W " value="""_$G(VL)_""""
         I $G(HD)["QNAT" W " readonly=""readonly"" "
         W " style="""
         I $L($G(VL)) W "background-color:lightblue;color:black"
         I MAXL>5,MAXL<13 W ";font-size:"_$$FSZ(12)
         I MAXL>12 W ";font-size:"_$$FSZ(10)
         W """"
         W " />"
       W "</td>"
      W "</tr>",!
      ;
      ;;W "<tr><td>&nbsp;</td></tr>",!
      ;
      W "<tr>"
       W "<td align=""center"">"
        W "<input type=""button"" class=""rkvsbm"" value="""_$$^%W1DICT("SUBMIT")_""" "_$$^W4TOUCH_"=""Sbm()"" >"
       W "</td>"
      W "</tr>",!
      ;
      ;;W "<tr><td>&nbsp;</td></tr>",!
      ;
      I $L($G(%ARG("PLUSMIN"))) D  G CNCSMALL
      .W "<tr>"
      .W "<td align=""center"">"
      . W "<table border=""1"" width=""100%""><tr>",!
      . N MAX,MIN
      . S MIN=$P(%ARG("PLUSMIN"),":",1)
      . S MAX=$P(%ARG("PLUSMIN"),":",2)
      . D PLMIN("+",MAX) D PLMIN("-",MIN)
      . W "</tr></table></td>",!
      .W "</tr>",!
      .W "<tr><td>&nbsp;</td></tr>",!
      ;
      I $$^W4SIMUL D TRSP D KBRD D TRSP ; -- ???
CNCSMALL
      I HD'="SOADIM" D BACK
      I HD="SOADIM",$$D^W3TMPORD(JB)<10,'$G(VL) D BACK
      ;
      W "</table>",!
     W "</td>",!
     ;
     I $L($G(%ARG("PLUSMIN"))) G ESMALL
ESMALL ;
 W " </tr>",!
 W "</table>",!
 ;
 W "<br>"
 W "<div id=""cmnt"" align=""center"" dir="""_$$^%W1DIR_""">",!
 W "</div>",!
 W "</div>",!
 Q
 ;
 ;
KBRD ;
  W "<tr>"
   W "<td align=""center"">"
    W "<table border=""0"" >",!
     S K=0
     F I=1:1:3 D
     .W "<tr>",!
     .F J=1:1:3 D
     ..S K=K+1
     ..D DIGIT(K,MAXL)
     .W "</tr>",!
     W "<tr>"
     D DIGIT(".",MAXL) D DIGIT(0,MAXL)
     W "<td class=""digit"" style=""color:red"" "_$$^W4TOUCH_"=""DelDigit()"""
     W " onMouseOver=""this.style.cursor='pointer';this.style.backgroundColor='gray'"""
     W " onMouseDown=""this.style.backgroundColor='gray'"""
     W " onMouseOut=""this.style.backgroundColor='#eaeaea'"""
     W ">Del</td></tr>",!
    W "</table>",!
   W "</td>"
  W "</tr>",!
 Q
 ;
CHECKREMAIND(PRM) ;
 N SH,QN,MSG,ER,CD
 S SH=$P(PRM,";")
 S QN=$P(PRM,";",2)
 S ER=""
 S CD=$$CDST^W3HZMST(JB,SH)
 I CD,'$$^W4AIN,$$UR^W4MENU<3,$L($$BELONG11^W4TSF(CD)) S ER="0:BELONG11"
 I $L(ER) Q ER
 ;
 S MSG=$$MSG^W4ITEND("SH="_SH,QN)
 I MSG'="" Q "0:"_MSG
 Q 1
 ;
DIAPSD(STAM) ;
 N NMB S NMB=$$GET^%W1PRM("NMB")
 N SUGS S SUGS=$$SUGS^W4L(NMB) I SUGS="" Q ""
 I $L($G(@$$^W4PRM@("DIAPSD",SUGS))) Q $G(^(SUGS))
 Q "0-999"
 ;
SETDMSH(VL) ;
 D PUT^%W3DEB("W4KB-SETDMSH","VL=VL")
 N HZM S HZM=$$GETP^%W1PRM("HZM") Q:'$$^W4ISORD(HZM)
 D PUT^W4HZMST(HZM,"DMSAH",VL)
 I $$DTMPORD D
 .D PUT^W3HZMST(JB,"DMSAH",VL)
 N DMSH S DMSH=$$TOT^W4HZMST(HZM)*VL*.01
 D PUT^W4HZMST(HZM,"DMSH",DMSH)
 I $$DTMPORD D
 .D PUT^W3HZMST(JB,"DMSH",DMSH)
 N DMSHOLD
 S DMSHOLD=$$DMSH^W4HZMST(HZM)
 N NEWTSHL S NEWTSHL=$J($$TSHL^W4HZMST(HZM)+DMSH-DMSHOLD,2,2)
 D PUT^W4HZMST(HZM,"TSHL",NEWTSHL)
 I $$DTMPORD D
 .D PUT^W3HZMST(JB,"TSHL",NEWTSHL)
 Q
 ;
DTMPORD(STAM) ;
 Q $D(@$$^W4TMPORD)=11
 ;
CHNDLV(VL) ;
 D PUT^%W3DEB("W4KB-CHNDLV","VL=VL")
 D PUT^%W1PRM("SAVEORD",.5)
 N HZM S HZM=$$GETP^%W1PRM("HZM")
 I $$^W4ISORD(HZM),$$CLOSE^W4HZMST(HZM) Q
 ;;I $D(@$$^W4TMPORD)<11,'$P($G(@$$^W4TMPORD),"~",9) Q  ; -- 22.10.20 -> COMMENT
 N NEWTSHL
 ;
 N DMSH
 ;
 I VL["%" D  Q
 .N TOT S TOT=$$TOTORD^W3HZMST(JB)
 .D PUT^W3HZMST(JB,"DMSAH",$$FIX(VL))
 .S DMSH=$J(TOT*VL*.01,2,2)
 .D PUT^W3HZMST(JB,"DMSH",$J(DMSH,2,2))
 .S NEWTSHL=$$TOTORD^W3HZMST(JB)-$$HNH^W3HZMST(JB)+DMSH
 .N TSHL S TSHL=NEWTSHL D ^W4IGUL S NEWTSHL=TSHL
 .D PUT^W3HZMST(JB,"TSHL",$J(NEWTSHL,2,2))
 .D PUT^W3HZMST(JB,"HNH2",$J(HNH2,2,2))
 .I $$^W4ISORD(HZM) D
 ..D PUT^W4HZMST(HZM,"DMSAH",$$FIX(VL))
 ..D PUT^W4HZMST(HZM,"DMSH",$J(DMSH,2,2))
 ..D PUT^W4HZMST(HZM,"TSHL",$J(NEWTSHL,2,2))
 ..D PUT^W4HZMST(HZM,"HNH2",$J(HNH2,2,2))
 ;
 S NEWTSHL=$$TOTORD^W3HZMST(JB)-$$HNH^W3HZMST(JB)+VL
 D
 .N TSHL S TSHL=NEWTSHL D ^W4IGUL S NEWTSHL=TSHL
 .D PUT^W3HZMST(JB,"HNH2",$J(HNH2,2,2))
 ;
 D PUT^W3HZMST(JB,"DMSAH","-")
 D PUT^W3HZMST(JB,"DMSH",$$FIX(VL))
 D PUT^W3HZMST(JB,"TSHL",$J(NEWTSHL,2,2))
 ;
 I $$^W4ISORD(HZM) D
 .D PUT^W4HZMST(HZM,"DMSAH","-")
 .D PUT^W4HZMST(HZM,"DMSH",$$FIX(VL))
 .D PUT^W4HZMST(HZM,"TSHL",$J(NEWTSHL,2,2))
 .D PUT^W4HZMST(HZM,"HNH2",$J(HNH2,2,2))
 Q
 ;
FIX(VL) ;
 Q $J(VL,2,2)_"!"
 ;
ARROW(VL) ;
 I VL="Up"!(VL="Down") Q 1
 Q 0
 ;
ACKCREDIT ;
 N HZM,LK
 S HZM=+$$GETP^%W1PRM("HZM")
 N NMB S NMB=$$NMB^W4HZMST(HZM)
 I $$^W4MSD(NMB) Q
 I $$ISCR^W4L(NMB) Q
 D SPACE
 W "<tr>"
 W " <td align=""center"">"
 W "  <input type=""button"" class=""rkvsbm"" style=""color:brown"" "
 N CR S CR=$$^%W1DICT("ACKCREDIT")
 I $$TEMPCRED^W4PRM S CR=$$^%W1DICT("ACKTEMPCREDIT")
 W "  value="""_CR_""" "_$$^W4TOUCH_"=""AckCredit()"" >"
 W " </td>"
 W "</tr>",!
 Q
 ;
HG(STAM) ; 
 Q $S($$^W4TABLET=1:$S($G(%ARG("VZ"))="SUM":30,1:45),$$^W4TABLET=2:"60",$$1024^W4WDSCR:"46",1:"55")
 ;
TRSP ; 
 W "<tr><td>&nbsp;</td></tr>",! 
 Q 
 ;
FSZ(NOM) ; 
 I $$^W4TABLET S NOM=NOM+2
 Q $$^W3FSZ(NOM) 
 ;
TRHG ;
 W "<tr style=""height:"_$$HG_"px"" >",!
 Q 
 ;
CHKARM ;
 N RZ S RZ=40
 W "<input type=""checkbox"" id=""arm"" style=""display:none"" onClick=""ChangeArm('"_RZ_"')"" />"
  W "<label id =""lbarm"" for=""arm"" >"
   W "<img src=""w4chkboxn.png"" height="""_RZ_"px"" width="""_RZ_"px"">"
  W "</label>",!
 
 W "<span style=""color:green;text-decoration:underline;font-size:"_$$^W3FSZ(12)_""">"
  W $$^%W1DICT("TYPECARD")_" &nbsp;&nbsp;"
 W "</span><br>",!
 Q
 ;
SVTMPORD() 
 K ^|$$^W3MAIN|TMPORD0(JB)
 M ^|$$^W3MAIN|TMPORD0(JB)=^|$$^W3MAIN|TMPORD(JB)
 Q 1 
 ;
TRDGSTYLE ; 
  W "style=""height:"_$$^W4KF($S($$^W4TABLET=1:"45",$$^W4TABLET=2:"60",$$1024^W4WDSCR:48,1:"55"))_"px"_""" "
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
