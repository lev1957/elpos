W4TIPMZ3 ; [ 18.12.25 17:04 ] [ 22.09.17 09:26 ] [ 21.09.17 13:58 ] 
 N (JB,%ARG,%REM)
 D KILL^%W3DEB("W4TIPMZ3")
 I '$G(JB) Q
 ;
 D TMPS^W4MENU
 ;
 S VP="TIPMZ"
 S GL=$$^W4ORD
 ;
 S P1DZ=$$^W4DZ
 S IND=P1DZ_"^"_$$^W4FZ
 S DT=P1DZ
 ;
 I $G(%REM) D PUT^%W1PRM("REM",%REM)
 ;
 D KOT ; --> ^VRM
 ;
 N J S J=0 S WAITER=""
 F  S WAITER=$O(@$$^W4MAIN("VRM")@(WAITER)) Q:WAITER=""  I WAITER S J=J+1
 ;
 S NPP=0
 D PRMHD
 ;
 S DAT1=$ZD(DT,"YYMMDD")
 S DAT2=DAT1
 ;
 S WAITER=""
 F  S WAITER=$O(@$$^W4MAIN("VRM")@(WAITER)) Q:WAITER=""  I WAITER D
 .N A S A=$G(^(WAITER))
 .I $$^W4NAME(WAITER)="" Q
 .S NPP=NPP+1
 .N VL S VL=$J($G(@$$^W4GL("TIPMZ")@(IND,WAITER)),2,2)
 .;
 .S CLICK=$$^W4TOUCH_"=""ClickTip('"_IND_"','"_WAITER_"','"_VL_"')"" "
 .
 .W "<tr style=""background-color:"
 . W $S(WAITER=$G(@$$^W4MAIN("VRM")@("CURW")):"yellow",1:"lightyellow",1:"white")
 . W ";cursor:pointer"" >"
 .
 . S J=0
 . S J=J+1 W "<td "_CLICK_" style=""background-color:#fafad2;width:3%"">"_NPP_"</td>"
 . S J=J+1 W "<td "_CLICK_" "_$$FIXSTYLE(PRMWD,J)_">"_WAITER_"</td>"
 . S J=J+1 W "<td "_CLICK_" "_$$FIXSTYLE(PRMWD,J)_">"_$$RKV($$^W4NAME(WAITER),"H")_"</td>"
 .
 .;SORDERS\SOPORD\STSHL\SSHUL\SSHULA\SMZM\STIP\SITRA\SSOAD\SDMSH
 .;   1       2     3     4      5     6    7    8     9     10
 .
 .D FRMST
 .
 . S J=J+1 W "<td>" D ^W4BTN("SHOW","Show('"_WAITER_"')") W "</td>"
 .;
 .W "</tr>",!
 ;
EN W "</table>",!
 W "<br>",!
 ;
 W "</div>",!
 W "<br /><br /><br />",!
END Q
 ;
 ;
RKV(FLD,REG) ;
 I $G(REG)="H",FLD'="" Q $$H2U^%L1FRM(FLD)
 I $G(REG)?1N.N Q $J(FLD,REG,REG)
 I FLD="" Q "&nbsp;"
 Q FLD
 ;
SETCUR(ORD) ;
 Q:$D(@$$^W4MAIN("VRM"))<10
 S @$$^W4MAIN("VRM")@("CUR")=ORD
 Q
 ;
 ;
KOT ;
 D ^W4IN
 D CRVRM(DT) ; --> ^VRM
 ;
 W "<div align=""center"">",!
 W "<table style="""_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(14)_";width:60%"" "
 W " dir="""_$$^%W1DIR_""" >"
  W "<tr>"
    W "<td width=""30%"">&nbsp;</td>"
    W "<td style=""text-align:center;font-size:"_$$^W3FSZ(20)_";color:"_$$BGCOLOR^W4CSS_""">"
     W $$^%W1DICT("TIPTYPINGDT",$ZD(DT,"DD.MM.YY"))
    W "</td>"
    W "<td width=""10%"">"
     W "<img src=""w3calc.jpg"" "_$$^W4TOUCH_"=""BOCalc('350px','100px')"">"
    W "</td>"
    ;
    W "<td width=""10%"" "_$$INV^%W1ALIGN_" >"
     W "<input type=""button"" class=""btn"" "
      W " style=""width:100%;background-color:white;color:red"" value="""_$$^%W1DICT("EXIT")_""" "
      W " "_$$^W4TOUCH_"=""Back()"">"
    W "</td>"
  W "</tr>",!
 W "</table>",!
 ;
 W "<br >",!
 W "<table id=""TblTip"" style=""table-layout:fixed;text-align:center"" "
 W " dir="""_$$^%W1DIR_""" border=""1"" width=""60%"" cellpadding=""16"" >",!
 ;
 W "<tr "
 W " style=""background-color:"_$$FNFG^W4CSS_";"
 W " color:white"""
 W "  >",!
  D PRMHD
  F J=1:1:$L(PRMHD,";")-1 D
  .W "<th "_$$FIXSTYLE(PRMWD,J)_">"_$$^%W1DICT($$SPA^%L1FRM($P(PRMHD,";",J)))_"</th>",!
 W "</tr>",!
 ;
 Q
 ;
 ;
CRVRM(DT) ;
 N (JB,%ARG,%REM,DT)
 ;
 D CRVRM^W4CLSDAY(DT)
 ;
 N VRM S VRM=$$^W4MAIN("VRM")
 N N S N=""
 F  S N=$O(@$$^W4GNAME@(N)) Q:N=""  D
 .I '$$SHOW^W4HZGMLZ(N) Q
 .I '$D(@VRM@(N)) D
 ..S @VRM@(N)=""
 Q
 ;
TOT(RKV) ;
 Q:$G(RKV) ""
 Q:$G(RKV)="" ""
 Q $G(@$$^W4MAIN("VRM")@(RKV))
 ;
FIXSTYLE(PRMWD,J) ;
 N WD S WD=$P(PRMWD,";",J)
 S WD=$$SPA^%L1FRM(WD)_"%"
 Q " style=""width:"_WD_""""
 ;
P10 ;
 ;NPP;WAITERNUMBER;WAITERNAME;TIPMZ; SHOW ;
 ; 2 ;       7    ;   21     ;  9  ;  10  ;
 Q  ;
 ;
TIP(A) ;
 Q $P(A,"\",7)
 ;
 ;
FRMST ; --- INPUT : WAITER, A , PRMWD
 S J=J+1 ; ------ SHUM LE HASLAMA
 W "<td "_CLICK_" "_$$FIXSTYLE(PRMWD,J)_">"
  W $$RKV(VL,2)
 W "</td>"
 ;
 Q
 ;
 ;
PRMHD ;
 S PRMHD=$P($T(P10+1),";",2,50)
 S PRMWD=$P($T(P10+2),";",2,50)
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
