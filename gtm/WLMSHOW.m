WLMSHOW(GL) ; [ 29.09.25 00:57 ] [ 28.09.25 23:57 ] [ 26.08.25 09:07 ] 
 N (JB,%ARG,%REM,GL)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 I $G(%ARG("HD"))="CUSTHIST" G CUSTHIST
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""" >",!
  ;;I '$G(%ARG("NOBR")) W "<br>"
  I $L($G(%ARG("HD"))) D
  .D ^%L1WEBHD(%ARG("HD"))
  S PAD=6
  I $G(%ARG("PAD")) S PAD=%ARG("PAD")
  ;
  I $$CLOSED($$^WLMPARAM("LKMCARD")) D
  .W "<p style=""color:red; font-size:"_$$^W3FSZ(14)_""">",!
  . W $$^%W1DICT("CUSTCLOSED")
  .W "</p>",!
  ;
  I '$$CLOSED($$^WLMPARAM("LKMCARD")) W "<p>&nbsp;</p>",!
  ;
  W "<table width=""70%"" cellpadding="""_PAD_"px"" style=""font-size:"_$$^W3FSZ(12)
  W ";border:groove 2px grey;background-color:white"" "
  W ">",!
  S N="" F  S N=$O(@GL@(N)) Q:N=""  I N D
  .S A=$G(^(N))
  .S A=$P(A,":",1,2)
  .S NM=$P(A,":",$L(A,":"))
  .S VL=$P(A,":",1,$L(A,":")-1)
  .W "<tr>"
  . W "<td width=""40%"" style="""
  . I $D(@GL@(N,"B")) W "font-weight:bold"
  . W """>"
  .  W $$H2U^%L1FRM(NM)
  . W "</td>",!
  . W "<td style=""color:blue"" >"
  .  W $$H2U^%L1FRM(VL)
  . W "</td>",!
  .W "</tr>",!
  W "</table>",!
  ;
  W "<br>",!
  I '$$^WLMPARAM("ORD") W "<br>",!
  ;
  D BTN
  D HIST
  ;
END ;
 W "</div>",!
 Q
 ;
 ;
BTN ;
 N LKMCARD,GLLKM
 S LKMCARD=$$^WLMPARAM("LKMCARD")
 S GLLKM=$$GL^WLKM
 ;
 W "<div id=""divbtn"" align=""center"" dir="""_$$^%W1DIR_""">",!
  W "<table>",!
   W "<tr>"
    W "<td>"
     N SBMPROC S SBMPROC=$$SPA^%L1FRM($G(%ARG("PROC")))
     ;
     I $$^WLMPARAM("PROC")'="" D
     .S SBMPROC=$$^WLMPARAM("PROC")
     .;;D SET^WLMPARAM("PROC",""); ***
     ;
     D
     .I SBMPROC="" S SBMPROC="Back()"
     .
     .I $G(%ARG("NOBACK")) D  Q
     ..D ^W4BTN("CLOSE",SBMPROC,"green",1)
     .
     .N NM S NM="UPDATE"
     .D ^W4BTN(NM,"LKMCreate('"_LKMCARD_"',0)","blue")
     .W $$NBSP^%L1FRM(5)
     .
     .I $$LKMLOCAL^W4PRM D
     ..N NM S NM="HISTORY"
     ..D ^W4BTN(NM,"LKMHist('"_LKMCARD_"',0)","blue")
     ..W $$NBSP^%L1FRM(5)
     ..
     ..I $$MGR^W4KOTMLZ D
     ...I '$$CLOSED^W4L(LKMCARD,GLLKM) D ^W4BTN("CANCELCARD","Deact()","brown") Q
     ...I $$CLOSED^W4L(LKMCARD,GLLKM) D ^W4BTN("ACTCARD","Act()","brown") Q
     .
     .I $$^WLMPARAM("ORD") D
     ..N NM S NM="SUBMIT"
     ..D ^W4BTN(NM,SBMPROC,"green")
     ;
    W "</td>" ;; -- END SUBMIT
    ;
    I '$G(%ARG("NOBACK")) D
    .W "<td>&nbsp;</td>"
    .W "<td>"
    . D ^W4BTN("BACK","Back()","red")
    .W "</td>"
   W "</tr>",!
  W "</table>",!
  W "</div>",!
  Q
 ;
HIST ;
 W "<div id=""divhist"" dir="""_$$^%W1DIR_""" align=""center"" style=""display:none"" >",!
  W "<table>",!
   W "<tr>",!
    W "<td>"
     D ^%W1DAT("MEDAT","",$$^%W1DICT("MEDATE"))
    W "</td>"
    W "<td>"
     S %ARG("W4SBM")="1"
     D ^W4SBM
    W "</td>"
    W "<td>"
     S W4BCK("PROC")="ToShow()"
     D ^W4BCK
    W "</td>"
   W "</tr>",!
 W "</div>",!
 Q
 ;
 ;
CUSTHIST ;
 N (JB,%ARG)
 S SH=0,TMPS111=$$^W4MAIN("TMPS111") K @TMPS111
 S DL=8
 D DR^WLMREP
 N LK S LK=$$^WLMPARAM("LKMCARD") 
 S MEDAT=$G(%ARG("MEDAT"))
 S ADDAT=$ZD($H,"DD.MM.YY")
 S (MELKH,ADLKH)=LK
 D FRM^WLMREP(JB,MEDAT,ADDAT,MELKH,ADLKH) ;
 D PC^WLMREP
 ; 
 W "<p></p>",!
 W "<div align=""center"">",!
 S W4BCK("PROC")="ToShow('1')"
 D ^W4BCK
 W "</div>",!
 Q
 ;
 ;
CNCCARD(STAM) ;
 N LK,GLLKM
 S LK=$$^WLMPARAM("LKMCARD") I LK="" Q "NOCUST"
 S GLLKM=$$GL^WLKM
 D PUT^W4L(LK,"0","MAZAV",GLLKM)
 Q 1
 ;
 ;
ACTCARD(STAM) ;
 N LK,GLLKM
 S LK=$$^WLMPARAM("LKMCARD") I LK="" Q "NOCUST"
 S GLLKM=$$GL^WLKM
 D PUT^W4L(LK,"1","MAZAV",GLLKM)
 Q 1
 ;
 ;
CLOSED(LK) ;
 I $$LKMLOCAL^W4PRM,$$CLOSED^W4L(LK,$$GL^WLKM) Q 1
 Q 0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
