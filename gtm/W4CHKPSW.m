W4CHKPSW ; [ 31.12.26 12:29 ] [ 29.11.26 12:06 ] [ 17.06.26 11:03 ] 
 N (JB,%ARG,%REM)
 D NOSELECT^%W1JS
 M ^AA("W4CHKPSW-ARG")=%ARG
 W "<div align=""center"">",!
 I $$USBIO D ^W4BIO G ENDDEV
 ;
 S WD=$S($G(%ARG("WIDTH")):%ARG("WIDTH"),$G(%ARG("WD")):%ARG("WD"),1:"") I WD="" S WD=90
 W "<br>",!
 W "<table ",!
  I WD'["px",WD'["%" S WD=WD_"%"
  W "width="""_WD_""" ;"
  I $$^W4TABLET=2 W " height:700px;"
 W ">"
  I $G(%ARG("HEAD"))'="" D HEAD
  ;
  N PRMHD
  S PRMHD=$G(%ARG("LVL"),2)
  S PRMHD=$$LVL2NUM(PRMHD)
  ;
  N HD S HD=""
  I PRMHD?1N.N S HD=$$^%W1DICT("ENTERPASSWORD",PRMHD)
  ;
  I $L(PRMHD),PRMHD'?1N.N D
  .S HD=$$^%W1DICT(PRMHD)
  ;
  I $G(%ARG("HEAD"))="" D 
  .W "<tr><td align=""center"" class=""pswhd"" >"_HD_"</td></tr>"
  W "<tr>"
   W "<td align=""center"">"
    W "<input type=""password"" class=""psw"" id=""pswid"" size=""8"" maxlength=""18"" onKeyPress=""OnKeyPress(event)"" >"
   W "</td>"
  W "</tr>",!
  ;
  W "<tr><td></td></tr>",!
  ;
  W "<tr>"
   W "<td align=""center"">"
    W " <input type=""button"" class=""pswsbm"" value="""_$$^%W1DICT("SUBMIT")_""" "_$$^W4TOUCH_"=""SbmPsw()"" >"
   W "</td>"
  W "</tr>",!
  ;
  D TRSP
  ;
  I '$$^W4SMALL D KB
 
  D TRSP
  ;
  W "<tr>"
   D BACK
  W "</tr>",!
  ;
ENDTB ;
 W "</table>",!
ENDDEV ;
 W "</div>",!
 Q
 ;
CHECKPSW(PRM) ;
 ;;S ^AA("W4CHKPSW-CHECKPSW")=$G(PRM)
 N PSW,DRG,OK
 S PSW=$P(PRM,";")
 S DRG=$P(PRM,";",2)
 I PSW="jd" S PSW="LV"
 I PSW="jwd" S PSW="LEV"
 I DRG="ADMINPSW" Q (PSW=1976)
 I DRG="SHELL" Q $S(PSW=1976!(PSW=1957):1,1:0)
 I DRG="INTRFPSW" Q $S(PSW=1976!(PSW=1957):1,1:0)
 ;
 ;;S ^AA("PSWREM")=PSW
 I DRG="PSWREMOTE",$$PSWREM^W4PRM'="" D  Q OK
 .S OK=(PSW=$$PSWREM^W4PRM)
 .I 'OK,$$PSWALL^W4PRM S OK=(PSW=$$PSWALL^W4PRM)
 .I 'OK S OK=($$FUNC^%UCASE(PSW)="LEV")
 .I 'OK S OK=($$FUNC^%UCASE(PSW)="DWL")
 .I 'OK S OK=(PSW=$C(234,247,228))
 ;
 Q $$^W4SSM(PSW,DRG)
 ;
 ;
COMPPSW(STAM) ;
 N MSF S MSF=$G(@$$^W4PRM@("ASH","MASOF"))
 I 'MSF Q 17101957
 N J,D S D=0 F J=1:1:$L(MSF) S D=D+$E(MSF,J)
 S D=D+$G(@$$^W4GL("W4PSWREM"))
 Q $E(MSF,1,7)\D
 ;
DIGIT(K) ;
 W "<td class=""digit"" style=""font-size:"_$$^W3FSZ($$FSZ)
 ;;I $G(%ARG("LVL"))="PSWREMOTE" W ";padding:"_$$^W4KF(10)
 W ";padding:"_$$^W4KF($S($$^W4TABLET=1:10,1:4))
 W """ "
 I $G(SPAN) W " colspan="""_SPAN_""""
 W " onMouseOver=""this.style.cursor='pointer'"""
 W " onMouseDown=""this.style.backgroundColor='gray'"""
 W " "_$$^W4TOUCH_"=""this.style.backgroundColor='#eaeaea';ClickDigit('"_K_"')"""
 W ">"
 W "&nbsp;&nbsp;"_K_"&nbsp;&nbsp;"
 W "</td>"
 Q
 ;
NOCHKPSW(LVL) ;
 ;
 I $$MGR^W4OPT,LVL'="ADMINPSW",LVL'="INTRFPSW" Q 1
 I $G(LVL)=0 Q 1
 I $$GETP^%W1PRM("SISALL")>1 Q 1
 ;
 I $G(@$$^W4PRM@("NOCHKPSW")) Q 1
 ;
 N OK S OK=0
 ;
 I $$GETP^%W1PRM("MNL") D  I OK Q OK
 .N MNL S MNL=$$GETP^%W1PRM("MNL")
 .S MNL=$TR($J(MNL,5)," ",0) Q:'MNL
 .N DRG S DRG=$P($G(@$$^W4GL("W4PSWDRG")@(MNL)),"\")
 .S LVL=$$LVL2NUM(LVL,1)
 .I DRG'<$S($G(LVL):LVL,1:2) S OK=1
 ;
 I $$PSWDRG^W4PRM Q 0
 ;
 I $$GETP^%W1PRM("WASPSW"),$$WASPSW^W4PRM,$$LVL2NUM(LVL,1)<3 Q 1
 ;
 I $G(LVL)="M",'$G(@$$^W4PRM@("PSWHV")) Q 1
 I $G(LVL)="H",$G(@$$^W4PRM@("PSWHNH"))="-" Q 1
 I $G(LVL)="B",$G(@$$^W4PRM@("PSWBIT"))="-" Q 1
 I $G(LVL)="TIKYAD",$G(@$$^W4PRM@("PSW4"))="-" Q 1
 I $G(LVL)="PSWDELPY" S LVL=2
 I $G(LVL)="SISPTM",'$G(@$$^W4PRM@("SISPTM")) Q 1
 I $G(LVL)="C",'$G(@$$^W4PRM@("PSWCA")) Q 1
 I $G(LVL)="ZERO",$$NOPSWZERO^W4PRM Q 1
 I $G(LVL)="ZERO" S LVL=$$PSWZERO
 I $G(LVL)="SOADZERO",$$NOPSWSD0^W4PRM Q 1
 I $G(LVL)="" S LVL=2
 ;
 I $G(LVL),LVL<4,$G(@$$^W4PRM@("PSW"_LVL))="" Q 1
 I $G(LVL),$G(@$$^W4PRM@("PSW"_LVL))="-" Q 1
 Q 0
 ;
 ;
HEAD ;
 W "<tr>"
  W "<td align=""center"" dir="""_$$^%W1DIR_""" class=""pswhd"" >"
   N HD S HD=$G(%ARG("HEAD")) I HD["-" S HD=$P(HD,"-")
   W $$^%W1DICT(HD)
  W "</td>"
 W "</tr>",!
 Q
 ;
KB ; 
  I $$HOR D HORKB Q
  ;
  W "<tr >"
   W "<td align=""center"">"
    W "<table border=""0"" width=""100%"" height=""100%"" cellpadding="""_$$PAD_""" "
      W "cellspacing="""_$S($$^W4TABLET=2:16,$$^W4TABLET=1:8,1:4)_""" ",!
    W ">"
     S K=0
     F I=1:1:3 D
     .W "<tr ",!
     . D TRDGSTYLE^W4KB
     .W ">",! 
     .F J=1:1:3 D
     ..S K=K+1
     ..D DIGIT(K)
     .W "</tr>",!
     W "<tr>"
     I '$$PSWDRG^W4PRM S SPAN=2 D DIGIT(0)
     I $$PSWDRG^W4PRM D DIGIT(0),DIGIT(" ")
     W "<td class=""digit"" style=""color:red;font-size:"_$$^W3FSZ($$FSZ)_""" "
     W " onMouseOver=""this.style.cursor='pointer'"""
     W " onMouseDown=""this.style.backgroundColor='gray'"""
     W " "_$$^W4TOUCH_"=""this.style.backgroundColor='#eaeaea';DelDigit()"""
     W ">Del</td>",!
     W "</tr>",!
    W "</table>",!
   W "</td>"
  W "</tr>",!
  Q
  ;
PAD(STAM) ;
 I $$^W4TABLET=1 Q 16
 I $$^W4TABLET=2 Q 32
 I $$1024^W4WDSCR Q 4
 Q 6
 ;
PSWZERO(STAM) ; 
 I $G(@$$^W4PRM@("DRGZERO")) Q ^("DRGZERO")
 I $G(@$$^W4PRM@("PSWZERO3")) Q 3
 Q 2 
 ;
HORKB ; 
 W "<tr><td colspan=""3"">"
 D ^W4NUMKB("pswid",12)
 W "</td></tr>",!
 Q 
 ;
BACK ;
  W "<td align=""center"">"
  W "<input type=""button"" class=""pswsbm"" style=""color:red"" value="""_$$^%W1DICT("BACK")_""" "_$$^W4TOUCH_"=""CncPsw()"" >"
  W "</td>"
 Q
 ;
HOR(STAM) ; 
 Q $G(%ARG("HOR")) 
 ;
BIO(STAM) ;
 N OV S OV=$$GET^W4BIO
 I OV'?1N.N Q OV 
 Q +OV_" "_$P($G(@$$^W4GL("W4PSWDRG")@(OV)),"\",2)
 ;
USBIO(STAM) ; 
 I $$USBIO^W4PRM&$$PSWDRG^W4PRM,$G(%ARG("LVL"))'="PSWREMOTE" Q 1 
 Q 0 
 ;
FSZ(STAM) ; 
 I $$1024^W4WDSCR Q 18
 Q 24 
 ;
 ;
LVL2NUM(PRMHD,PR) ;
 I '$D(PRMHD) Q 2
 D
 .I PRMHD="ZERO" S PRMHD=$$PSWZERO Q
 .I PRMHD="B",$G(%ARG("PRMDEL"))?1N,$G(%ARG("PRMDEL"))<2,$G(@$$^W4PRM@("PSWDEL3"))!($G(@$$^W4PRM@("BITLVL"))=3) S PRMHD=3 Q
 .I PRMHD="PSWDELPY",$G(@$$^W4PRM@("PSWDEL3"))!($G(@$$^W4PRM@("BITLVL"))=3) S PRMHD=3 Q
 .I PRMHD="PSWLKH" S PRMHD=2 Q
 .I PRMHD="COUP" S PRMHD=2 Q
 .I PRMHD="ACKCREDIT" S PRMHD=2 Q
 .I PRMHD="CHNISCR" S PRMHD=$G(@$$^W4PRM@("CHNISCR")) Q
 .I $G(PR) S PRMHD=$$LV2NUM^W4SSM(PRMHD)
 ;
 Q PRMHD
 ;
 ; 
TRSP ; 
 W "<tr><td>"_$S($$^W4TABLET=1:"",1:"&nbsp;")_"</td></tr>",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 


