W4KB ; [ 27.05.15 13:04 ] [ 06.04.15 21:17 ] [ 25.12.14 13:16 ]
 N (JB,%ARG,%REM)
 S MAXL=8
 D PUT^%W3DEB("W4KB","%ARG=[%ARG")
 I $G(%ARG("MAXL")) D
 .S MAXL=+%ARG("MAXL")
 .I %ARG("MAXL")["!" S %ARG("PSW")=1
 S VL=$G(%ARG("VL"))
 I $G(%ARG("PLUSMIN"))[";" S VL=$P($G(%ARG("PLUSMIN")),";",2)
 D KB(MAXL,VL)
 Q
 ;
KB(MAXL,VL) ;
 D PUT^%W3DEB("W4KB","MAXL=MAXL & VL=VL")
 D NOSELECT^%W1JS
 I $$^W4SMALL G SMALL
 W "<div align=""center"" id=""kbid"" >",!
 N WD S WD=96 I $G(%ARG("WIDTH"))>20&($G(%ARG("WIDTH"))<101) S WD=%ARG("WIDTH")
 W "<table width="""_WD_"%"" >",!
  D DISPLAY
  ;
  D SUBMITKB
  ;
  I $L($G(%ARG("PLUSMIN"))) D PLUSMIN G CNC
  ;
  D NUMPAD
  ;
CNC  I $G(%ARG("BACK")) D BACK G EKB
  ;
  I '$G(%ARG("NOBACK")) D
  .I $G(%ARG("HEAD"))'="SOADIM" D BACK
  .I $G(%ARG("HEAD"))="SOADIM",$$D^W3TMPORD(JB)<10,'$G(VL) D BACK
  ;
EKB W "</table>",!
 W "</div>",!
 Q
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
 N ER S ER=0
 I $G(DL),DL'[":",$L(VL)>DL Q -1
 I DL[":",$L(VL)<DL Q -2
 I DL[":",$L(VL)>$P(DL,";",2) Q -1
 I $G(SUG)="N",VL'?.N Q -3
 I $G(SUG)="N.",VL'?."+-"1N.N.".".N Q -4
 I $G(DIAP),DIAP["-",VL<$P(DIAP,"-")!(VL>$P(DIAP,"-",2)) Q -5
 Q ER
 ;
DIGIT(K,MAXL,COLOR,PROC) ;
 N K1 S K1=K
 I K?.P S K1="\"_K
 I $G(PROC)="" S PROC="ClickDigit('"_K1_"',"_+$G(MAXL)_")"
 W "<td class=""digit"""
 I $G(SPAN) W " colspan="""_SPAN_""" "
 I '$$^W4SMALL,'$D(W4ABC),$L($G(COLOR))!$D(PRTIPAH) D
 .W " style="""
 .I $L($G(COLOR)) W " color:"_COLOR
 .I $D(PRTIPAH) W ";font-size:"_$$^W3FSZ
 .W """"
 I $$^W4SMALL,$D(W4ABC) D
 .W " style=""font-size:"_$$^W3FSZ(14)
 .I $L($G(COLOR)) W ";color:"_COLOR
 .W """"
 I '$$^W4SMALL,$D(W4ABC) D
 .W " style=""font-size:"_$$^W3FSZ(22)
 .I $L($G(COLOR)) W ";color:"_COLOR
 .W """"
 W " onMouseOver=""this.style.cursor='pointer';this.style.backgroundColor='grey'"""
 W " onMouseDown=""this.style.backgroundColor='grey'"""
 W " onMouseUp=""this.style.backgroundColor='#eaeaea';"_PROC_""""
 W " onMouseOut=""this.style.backgroundColor='#eaeaea'"""
 W ">"
 I $L(K)=1 W "&nbsp;&nbsp;"_K_"&nbsp;&nbsp;"
 E  W K
 W "</td>"
 Q
 ;
DISPLAY ;
  I '$G(%ARG("TOPAY")) D
  .W "<tr>"
  . W "<td align=""center"" dir="""_$$^%W1DIR_""" class=""rkvhd"" >"
  .  N HD S HD=$G(%ARG("HEAD")) I HD["-" S HD=$P(HD,"-")
  .  W $$^%W1DICT(HD)
  .  I HD["CUST"!(HD="LKHN")!(HD="COMPANYNUMBER") D
  .  .W "<br><span style=""font-size:10pt;color:darkblue"">"_$$^%W1DICT("TOFINDTYPEBEGNAME")_"</span>",!
  .  .;;I HD["CUSTOMNUMBER" D
  .  ..W "<br><span style=""font-size:10pt;color:red"">"_$$^%W1DICT("TOCUSTERASEPRESS0")_"</span>",!
  . W "</td>"
  .W "</tr>",!
  ;
  W "<tr><td>"
  W " <table dir="""_$$^%W1DIR_""" style=""width:100%;height:100%"">",!
   I $G(%ARG("TOPAY")) D
   .W "<tr >"
   . W "<td style=""font-weight:bold"">"
   .  W $$^%W1DICT("TOPAY")_"<br>"
   .  S VL1=VL I $G(%ARG("DIV")) D
   . . S VL1=$P($$GETP^%W1PRM("DIV"),";")
   . . N HZM S HZM=+$$GETP^%W1PRM("HZM")
   . . N ITRA S ITRA=$$ITRA^W4HZMST(HZM)
   . . I VL1>ITRA&(ITRA>0)!(VL1<ITRA&(ITRA<0)) S VL1=$J(ITRA,2,2)
   .  D DISPINP(VL1,"topayid","white","black")
   . W "</td>"
   .W "</tr>",!
   ;
   W "<tr>"
    W "<td style=""font-weight:bold"">"
     I $G(%ARG("TOPAY")) W $$^%W1DICT("PAY")_"<br>"
     S VL1=VL I $G(%ARG("DIV")) S VL1=$P($$GETP^%W1PRM("DIV"),";",2)
     D DISPINP(VL1,"rkvid")
    W "</td>"
   W "</tr>",!
  W "</table></td></tr>",!
  Q
  ;
  ;
DISPINP(VL,RKVID,BGC,FGC) ;
 I $G(BGC)="" S BGC="darkblue"
 I $G(FGC)="" S FGC="white"
 ;
 S DISPTYPE="text"
 I $G(%ARG("PSW")) S DISPTYPE="password"
 ;
 W "<input type="""_DISPTYPE_""" class=""rkv"" id="""_RKVID_""" "
   W " dir=""LTR"" "
   W " onKeyPress=""OnKeyPress(event)"" "
   W " size=""25"" maxlength="""_MAXL_""""
   I '$G(%ARG("BACK")) W " onClick=""this.select()"" onFocus=""SetRkvFocus(this)"" onBlur=""LostRkvFocus(this)"" "
   I $G(%ARG("BACK")) W " readonly=""readonly"" "
   W " value="""_$G(VL)_""""
   I $L($G(VL))!(MAXL>8) D
   .I MAXL>8,MAXL<13 W " style=""font-size:"_$$^W3FSZ(12)
   .I MAXL>12 W " style=""font-size:"_$$^W3FSZ(10)
   .Q:$G(%ARG("BACK"))
   .I $L($G(VL)),MAXL>8 W ";background-color:"_BGC_";color:"_FGC
   .I $L($G(VL)),MAXL<9 W " style=""background-color:"_BGC_";color:"_FGC
   .I $G(%ARG("COLOR")) W "color:"_%ARG("COLOR")
   .W """"
   W " />"
 Q
SUBMITKB ;
  N SUBMIT
  W "<tr>"
   W "<td align=""center"">"
   S SUBMIT=$$^%W1DICT("SUBMIT")
   I $G(%ARG("CALC"))=1 S SUBMIT="="
   W "<input type=""button"" class=""rkvsbm"" value="""_SUBMIT_""" "
    W " id=""sbm"" "
    W " onKeyPress=""OnKeyPress(event)"" "
    W "onMouseUp=""Sbm()"" >"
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
    D PLMIN("+",MAX) D PLMIN("-",MIN)
    W "</tr></table></td>",!
  W "</tr>",!
  Q
  ;
NUMPAD ;
  W "<tr "
   W "style=""height:50px"" "
  W ">"
   W "<td align=""center"">"
   N PAD S PAD=5
   ;;I $$LINUX^W4POSPRM S PAD=0
   ;
    W "<table border=""1"" cellpadding="""_PAD_""" width=""100%"" height=""100%"">",!
     S K=0
     F I=1:1:3 D
     .W "<tr>",!
     .F J=1:1:3 D
     ..S K=K+1
     ..D DIGIT(K,MAXL)
     .W "</tr>",!
     ;
     W "<tr>"
      D DIGIT(".",MAXL),DIGIT(0,MAXL),DIGIT("Del",MAXL,"red","DelDigit()")
     W "</tr>",!
     ;
     I $G(VT)=1,$G(VZ)="SUM" D
     .W "<tr>"
     . D DIGIT("200",MAXL),DIGIT(100,MAXL),DIGIT("50",MAXL)
     .W "</tr>",!
     ;
     N TIPAH S TIPAH=$$^W4GL("W4TIPAH")
     N COLTIPAH S COLTIPAH=0
     I $G(%ARG("CALC")),$G(VZ)="SUM",$D(@TIPAH)>9 D
     .W "<tr style=""height:50px"">"
     . N I,VL F I=1:1:3 D
     . . S VL=$G(@TIPAH@(I))
     . . I 'VL D DIGIT("",MAXL) Q
     . . N PRTIPAH S PRTIPAH=""
     . . S COLTIPAH=COLTIPAH+1
     . . D DIGIT("+"_VL_"%",MAXL,"green")
     ;
     I $G(%ARG("CALC")),'COLTIPAH!$G(@$$^W4PRM@("TIPFREE")) D
     .W "<tr>"
     . D DIGIT("+",MAXL),DIGIT("-",MAXL),DIGIT("%",MAXL)
     .W "</tr>",!
     .W "<tr>"
     . D DIGIT("*",MAXL),DIGIT("/",MAXL),DIGIT("C",MAXL,"red","ClearDisplay()")
     .W "</tr>",!
     ;
     I $G(%ARG("CALC")),COLTIPAH,'$G(@$$^W4PRM@("TIPFREE")) D
     .W "<tr>"
     . D DIGIT("-",MAXL),DIGIT("/",MAXL),DIGIT("C",MAXL,"red","ClearDisplay()")
     .W "</tr>",!
     ;
     I $G(%ARG("MINUS")) D
     .W "<tr>"
     . S SPAN=2 D DIGIT("-",MAXL),DIGIT("C",MAXL,"red","ClearDisplay()")
     .W "</tr>",!
     ;
     I $G(%ARG("PROC")) D
     .N PROC S PROC=%ARG("PROC")
     .W "<tr>"
     .D
     . I PROC=1 D DIGIT("+",MAXL),DIGIT("%",MAXL),DIGIT("-",MAXL) Q
     . I PROC=2 D DIGIT("-",MAXL,"red"),DIGIT("%",MAXL),DIGIT("C",MAXL,"red","ClearDisplay()") Q
     . I PROC=3 S SPAN=2 D DIGIT("%",MAXL),DIGIT("C",MAXL,"red","ClearDisplay()")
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
 W " onMouseUp=""this.style.backgroundColor='#eaeaea';ClickSign('"_SIGN_"',"_+LIM_")"""
 W " onMouseOut=""this.style.backgroundColor='#eaeaea'"""
 W ">"
 W "&nbsp;&nbsp;"_SIGN_"&nbsp;&nbsp;"
 W "</td>"
 Q
BACK ;
 W "<tr>"
  W "<td align=""center"">"
  W "<input type=""button"" class=""rkvsbm"" style=""color:red"" "
  N BACK S BACK=$$^%W1DICT("BACK")
  I $G(%ARG("CALC"))=1 S BACK=$$^%W1DICT("CLOSE")
  W "value="""_BACK_""" onMouseUp=""Cnc()"" >"
  W "</td>"
 W "</tr>",!
 Q
 ;
SMALL ;
 N HD S HD=$G(%ARG("HEAD"))
 I HD["-" S HD=$P(HD,"-")
 W "<div align=""center"" id=""kbid"">",!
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
      W "<tr>"
       W "<td align=""center"">"
        W "<input type=""text"" class=""rkv"" id=""rkvid"""
         W " size="""_(MAXL-1)_""" maxlength="""_MAXL_""""
         W " onClick=""this.select()"""
         W " value="""_$G(VL)_""""
         I $L($G(VL))!(MAXL>8) D
         .I MAXL>8,MAXL<13 W " style=""font-size:"_$$^W3FSZ(12)
         .I MAXL>12 W " style=""font-size:"_$$^W3FSZ(10)
         .I $L($G(VL)),MAXL>8 W ";background-color:darkblue;color:white"
         .I $L($G(VL)),MAXL<9 W " style=""background-color:darkblue;color:white"
         .W """"
         W " />"
       W "</td>"
      W "</tr>",!
      ;
      W "<tr><td>&nbsp;</td></tr>",!
      ;
      W "<tr>"
       W "<td align=""center"">"
        W "<input type=""button"" class=""rkvsbm"" value="""_$$^%W1DICT("SUBMIT")_""" onMouseUp=""Sbm()"" >"
       W "</td>"
      W "</tr>",!
      ;
      W "<tr><td>&nbsp;</td></tr>",!
      W "<tr><td>&nbsp;</td></tr>",!
      W "<tr><td>&nbsp;</td></tr>",!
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
      ;
CNCSMALL
      I HD'="SOADIM" D BACK
      I HD="SOADIM",$$D^W3TMPORD(JB)<10,'$G(VL) D BACK
      ;
      W "</table>",!
     W "</td>",!
     ;
     I $L($G(%ARG("PLUSMIN"))) G ESMALL
     W "<td>"
      W "<table height=""100%"" width=""100%"">"
       D KBRD
      W "</table>",!
     W "</td>",!
ESMALL ;
 Q
 ;
KBRD ;
  W "<tr>"
   W "<td align=""center"">"
    W "<table border=""1"" >",!
     S K=0
     F I=1:1:3 D
     .W "<tr>",!
     .F J=1:1:3 D
     ..S K=K+1
     ..D DIGIT(K,MAXL)
     .W "</tr>",!
     W "<tr>"
     D DIGIT(".",MAXL) D DIGIT(0,MAXL)
     W "<td class=""digit"" style=""color:red"" onMouseUp=""DelDigit()"""
     W " onMouseOver=""this.style.cursor='pointer';this.style.backgroundColor='gray'"""
     W " onMouseDown=""this.style.backgroundColor='gray'"""
     W " onMouseUp=""this.style.backgroundColor='#eaeaea';DelDigit()"""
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
 I CD,'$$^W4AIN,$$UR^W4MENUBT<3,$L($$BELONG11^W4TSF(CD)) S ER="0:BELONG11"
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
 Q "0-99"
 ;
SETDMSH(VL) ;
 D PUT^%W3DEB("W4KB-SETDMSH","VL=VL")
 N HZM S HZM=$$GETP^%W1PRM("HZM") Q:HZM<1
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
 N HZM S HZM=$$GETP^%W1PRM("HZM")
 I HZM>0,$$CLOSE^W4HZMST(HZM) Q
 I $D(@$$^W4TMPORD)<11 Q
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
 .I HZM>0 D
 ..D PUT^W4HZMST(HZM,"DMSAH",$$FIX(VL))
 ..D PUT^W4HZMST(HZM,"DMSH",$J(DMSH,2,2))
 ..D PUT^W4HZMST(HZM,"TSHL",$J(NEWTSHL,2,2))
 ..D PUT^W4HZMST(HZM,"HNH2",$J(HNH2,2,2))
 ;
 S NEWTSHL=$$TOTORD^W3HZMST(JB)-$$HNH^W3HZMST(JB)+VL
 D
 .N TSHL S TSHL=NEWTSHL D ^W4IGUL S NEWTSHL=TSHL
 .D PUT^W3HZMST(JB,"HNH2",$J(HNH2,2,2))
 D PUT^W3HZMST(JB,"DMSAH","-")
 D PUT^W3HZMST(JB,"DMSH",$$FIX(VL))
 D PUT^W3HZMST(JB,"TSHL",$J(NEWTSHL,2,2))
 ;
 I HZM>0 D
 .D PUT^W4HZMST(HZM,"DMSAH","-")
 .D PUT^W4HZMST(HZM,"DMSH",$$FIX(VL))
 .D PUT^W4HZMST(HZM,"TSHL",$J(NEWTSHL,2,2))
 .D PUT^W4HZMST(HZM,"HNH2",$J(HNH2,2,2))
 Q
 ;
FIX(VL) ;
 Q $J(VL,2,2)_"!"
