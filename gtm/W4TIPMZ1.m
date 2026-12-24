W4TIPMZ1 ; [ 18.12.25 17:04 ] [ 29.09.16 15:49 ] [ 07.07.16 18:49 ] 
 N (JB,%ARG,%REM)
 D KILL^%W3DEB("W4TIPMZ1")
 I '$G(JB) Q
 ;
 D TMPS^W4MENUBT
 ;
 S VP="TIPMZ"
 S GL=$$^W4ORD
 ;
 S IND=$G(%ARG("IND")) Q:IND=""
 S DT=$P(IND,"^")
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
 S DT=$P(IND,"^")
 S DAT1=$ZD(DT,"YYMMDD")
 S DAT2=DAT1
 ;
 S STIP=0,SMIN=0,SSLR=0
 ;
 S WAITER="",SW=0
 F  S WAITER=$O(@$$^W4MAIN("VRM")@(WAITER)) Q:WAITER=""  I WAITER D
 .N A S A=$G(^(WAITER))
 .I '$$GET1^W4LEVPR(WAITER,"MTIP") Q
 .S STIP=STIP+$$TIP(A) ; --- KAMA TIPIM ESH LE MELZAR
 .N A,FLSLR S FLSLR=1 S A=$$^W4LEVTIM(WAITER,DAT1,DAT2)
 .S SW=SW+1
 .N MIN S MIN=$P(A,"\")
 .S SMIN(WAITER)=MIN*60+$P(MIN,":",2)
 .S SMIN=SMIN+SMIN(WAITER) ; -- KAMA ZMAN AVDU SAH
 .S SLR(WAITER)=$P(A,"\",3)
 .;
 .I $G(@$$^W4PRM@("TIPMZ","SLR")) D
 ..S SLR(WAITER)=$J(@$$^W4PRM@("TIPMZ","SLR")*SMIN(WAITER)/60,2,2)
 ;
 ;
 S WAITER=""
 F  S WAITER=$O(@$$^W4MAIN("VRM")@(WAITER)) Q:WAITER=""  I WAITER D
 .N A S A=$G(^(WAITER)) S NPP=NPP+1
 .N VL S VL=$J($G(@$$^W4GL("TIPMZ")@(IND,WAITER)),2,2)
 .;
 .S CLICK=$$^W4TOUCH_"=""ClickTip('"_IND_"','"_WAITER_"','"_VL_"')"" "
 .I '$G(%ARG("INPUT")) S CLICK=""
 .
 .W "<tr "_CLICK_" style=""background-color:"
 . W $S(WAITER=$G(@$$^W4MAIN("VRM")@("CURW")):"yellow",$G(%ARG("INPUT")):"lightyellow",1:"white")
 . W $S($G(%ARG("INPUT")):";cursor:pointer",1:"")_""" >"
 .
 . S J=0
 . S J=J+1 W "<td style=""background-color:#fafad2;width:3%"">"_NPP_"</td>"
 . S J=J+1 W "<td "_$$FIXSTYLE(PRMWD,J)_">"_WAITER_"</td>"
 . S J=J+1 W "<td "_$$FIXSTYLE(PRMWD,J)_">"_$$RKV($$^W4NAME(WAITER),"H")_"</td>"
 .
 .;SORDERS\SOPORD\STSHL\SSHUL\SSHULA\SMZM\STIP\SITRA\SSOAD\SDMSH
 .;   1       2     3     4      5     6    7    8     9     10
 .
 .D FRMST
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
KOT ;
 D ^W4IN
 D CRVRM(DT) ; --> ^VRM
 ;
 W "<div align=""center"">",!
 W "<table style="""_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(14)_";width:94%"" "
 W " dir="""_$$^%W1DIR_""" >"
  W "<tr>"
    W "<td width=""30%"">&nbsp;</td>"
    W "<td style=""text-align:center;font-size:"_$$^W3FSZ(20)_";color:"_$$BGCOLOR^W4CSS_""">"
     W $$^%W1DICT("TIPTYPINGDT",$ZD(DT,"DD.MM.YY"))
    W "</td>"
    W "<td width=""10%"">"
     ;W "<input type=""button"" class=""btn"" "
     ; W " style=""width:100%;color:blue"" value="""_$$^%W1DICT("CALCULATOR")_""" "
     ; W " "_$$^W4TOUCH_"=""BOCalc('350px','100px')"">"
     W "<img src=""w3calc.jpg"" "_$$^W4TOUCH_"=""BOCalc('350px','100px')"">"
    W "</td>"
    ;
    W "<td width=""10%"" "_$$INV^%W1ALIGN_" >"
     W "<input type=""button"" class=""btn"" "
      W " style=""width:100%;color:red"" value="""_$$^%W1DICT("EXIT")_""" "
      W " "_$$^W4TOUCH_"=""Back()"">"
    W "</td>"
  W "</tr>",!
 W "</table>",!
 ;
 W "<br >",!
 W "<table id=""TblTip"" style=""table-layout:fixed;text-align:center"" "
 W " dir="""_$$^%W1DIR_""" border=""1"" width=""94%"" cellpadding=""16"" >",!
 ;
 W "<tr "
 W " style=""background-color:"_$$FNFG^W4CSS_";"
 W " color:white"""
 W "  >",!
  D PRMHD
  ;W "PRMHD="_PRMHD,!
  F J=1:1:$L(PRMHD,";")-1 D
  .W "<th "_$$FIXSTYLE(PRMWD,J)_">"_$$^%W1DICT($$SPA^%L1FRM($P(PRMHD,";",J)))_"</th>",!
 W "</tr>",!
 ;
 Q
 ;
 ;
CRVRM(DT) ;
 N (JB,%ARG,%REM,DT)
 D CRVRM^W4CLSDAY(DT)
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
 ;NPP;WAITERNUMBER;WAITERNAME;DMSH;TIP;TIMECALC;TIPCALC;SALARY; ITRA ;TIPMZ ; STIPCALC ; SUM2FULL ;
 ; 2 ;       7    ;   21     ; 9  ; 7 ;    7   ;   9   ;  10  ;  9   ;  9   ;    9     ;    9     ;
 Q  ;
P11 ;
 ;NPP;WAITERNUMBER;WAITERNAME;DMSH;TIPA;TIMECALC;SALARY; ITRA ;TIPMZ ; STIPCALC ; SUM2FULL ;
 ; 2 ;       7    ;   21     ; 9  ; 7  ;    7   ;  10  ;  9   ;  9   ;     9    ;    9     ;
 Q  ;
 ;
TIP(A) ;
 Q $P(A,"\",7)
 ;
 I $$COMMON Q $P(A,"\",7)
 Q $P(A,"\",5)
 ;
 ;
FRMST ; --- INPUT : WAITER, A , PRMWD
 N I F I=10 D  ; --- DMSH
 .S J=J+1
 . W "<td "_$$FIXSTYLE(PRMWD,J)_">"
 .  W $$RKV(+$P(A,"\",I),2)
 . W "</td>"
 ;
 S J=J+1
 S TIP=$$TIP(A)
 W "<td "_$$FIXSTYLE(PRMWD,J)_">"
  W $$RKV(TIP,2)
 W "</td>"
 ;
 S J=J+1
 W "<td "_$$FIXSTYLE(PRMWD,J)_">" ; --  KAMA SHAOT MELZAR AVAD
  D
  .I '$G(SMIN(WAITER)) W "&nbsp;" Q
  .;;W SMIN(WAITER)\60_":"_(SMIN(WAITER)#60)
  .W $J(SMIN(WAITER)/60,2,2)
 W "</td>"
 ;
 S J=J+1 ; -------  TIP MEHUSHAV LEFI ZMAN AVODA
 ;
 S TIPC="" I SMIN D
 .S TIPC=$J(STIP*$G(SMIN(WAITER))/SMIN,2,2)
 ;
 I $$COMMON D
 .S TIPC=$S(SW:STIP\SW,1:0)
 .;
 .W "<td "_$$FIXSTYLE(PRMWD,J)_">"
 . W $$RKV(TIPC,2)
 .W "</td>"
 ;
 S J=J+1 ; -------  SALARY
 W "<td "_$$FIXSTYLE(PRMWD,J)_">"
  W $$RKV($G(SLR(WAITER)),2)
 W "</td>"
 ;
 S J=J+1 ; -------  ITRA
 W "<td "_$$FIXSTYLE(PRMWD,J)_">"
  W $$RKV($G(SLR(WAITER))-TIPC,2)
 W "</td>"
 ;
 W "<td "_$$FIXSTYLE(PRMWD,J)_">"
  W $$RKV(VL,2)
 W "</td>"
 ;
 S J=J+1 ; ------ SAH TIP MEHUSHAV
 W "<td "_$$FIXSTYLE(PRMWD,J)_">"
  W $$RKV(TIPC+VL,2)
 W "</td>"
 ;
 S J=J+1 ; ------ SHUM LE HASLAMA
 W "<td "_$$FIXSTYLE(PRMWD,J)_">"
  D
  .N DOP S DOP=$G(SLR(WAITER))-TIPC-VL
  .I DOP<0 S DOP=""
  .W $$RKV(DOP,2)
 W "</td>"
 ;
 Q
 ;
 ;
COMMON(STAM) ;
 Q '$G(@$$^W4PRM@("NOCOMMONTIP"))
 ;
PRMHD ;
 I '$$COMMON D  Q
 .S PRMHD=$P($T(P11+1),";",2,50)
 .S PRMWD=$P($T(P11+2),";",2,50)
 ;
 S PRMHD=$P($T(P10+1),";",2,50)
 S PRMWD=$P($T(P10+2),";",2,50)
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
