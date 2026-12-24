W4PARTPY(HZM) ; [ 29.10.20 16:32 ] [ 30.11.18 09:32 ] [ 29.11.18 17:10 ] 
 N (JB,%ARG,HZM)
 N I,J,K,STS,SSHUL,SSHULA,ITR S (K,STS,SSHUL,SSHULA,ITR)=0
 S NP="",FIRST=1
 ;
 W "<div dir="""_$$^%W1DIR_""" align=""center"">",!
  W "<br>",!
  ;
  S NP="" F  S NP=$O(@$$^W4ORD@(HZM,"PART",NP)) Q:NP=""  D
  .I '$O(@$$^W4ORD@(HZM,"PART",NP,999),-1) D
  ..K @$$^W4ORD@(HZM,"PART",NP)
  ;
  S NP="",K=0 F  S NP=$O(@$$^W4ORD@(HZM,"PART",NP)) Q:NP=""  S K=K+1
  S KLAST=K,K=0
  ;
  S LAST=$O(@$$^W4ORD@(HZM,"PART",999),-1)
  N COLX S COLX=6,COLY=3
  ;
  W "<table width=""90%"" height=""90%"" border=""1"" style=""background-color:white"" >"
   F I=1:1:COLY D
    .W "<tr style=""height:180px;width:180px"">"
    .F J=1:1:COLX D
    ..S K=K+1
    ..I NP!FIRST S NP=$O(@$$^W4ORD@(HZM,"PART",NP)) S FIRST=0 I 'NP D
    ...S KLAST=K-1 
    ..I K=(KLAST+1) D
    ...S ITR=$$TSHL^W4HZMST(HZM)-$G(STS)
    ...I ITR>0&(ITR<.6)!(ITR<0&(ITR>-.6)) D
    ....N HNH2 S HNH2=$$HNH2^W4HZMST(HZM)+ITR
    ....D PUT^W4HZMST(HZM,"HNH2",HNH2)
    ....S ITR=0
    ..W "<td width="""_(100\COLX)_"%"" "
    .. ; 
    .. I (K=(KLAST+2)&ITR)!(K=(KLAST+1)&'ITR) D
    ... W " style=""background-color:yellow;text-align:center;font-weight:bold;cursor:pointer;font-size:"_$$^W3FSZ(12)_""" "
    ... W " "_$$^W4TOUCH_"=""PaymTotal()"" "
    .. I $$KDEL(K) D
    ... W " style=""background-color:red;color:white;text-align:center;font-weight:bold;cursor:pointer;font-size:"_$$^W3FSZ(12)_""" "
    ... W " "_$$^W4TOUCH_"=""DelPart()"" "
    ..W ">"
    .. I K'>KLAST D SUBBILL(HZM,NP)
    .. I K=(KLAST+1) D
    ... I 'ITR D PAYMTOTAL Q
    ... D SUBBILL(HZM,0)
    .. I K=(KLAST+2),ITR D
    ... D PAYMTOTAL
    .. I $$KDEL(K) D
    ... D DELALLPARTS
    .. I K>(KLAST+2-(+ITR=0)) W "&nbsp;" Q
    ..W "</td>"
    .W "</tr>",!
  W "</table>",!
 W "</div>",!
 ;
 Q
 ;
 ;
SUBBILL(HZM,NP)
 N TS,SHUL
 I NP=0 D
 .D KORD^W4TMPORD(JB)
 ;
 I NP,'$D(@$$^W4ORD@(HZM,"PART",NP)) W "&nbsp;" Q
 N HZ S HZ=HZM I NP S HZ=$$^W4PARTGT(HZM,NP) I 'HZ W "&nbsp;" Q
 ;
 W "<table width=""100%"" "_$$^W4TOUCH_"=""ClickPartBill('"_HZM_"','"_NP_"')"" "
  W " style=""cursor:pointer;font-size:"_$$^W3FSZ(12)
  I $D(@$$^W4ORD@(HZM,"PART",NP,"DELORD"))!$D(@$$^W4ORD@(HZM,"PART",NP,"DELBY")) W ";background-color:pink"
  W """ "
  W " cellpadding=""4"" "
  W ">",!
  W "<tr style=""font-weight:bold;color:"_$S('NP:"red",1:"green")_""" >"
   W "<td colspan=""2"" align=""center"" >"
    W $S(NP=0:$$^%W1DICT("REMAINDBILL"),1:$$^%W1DICT("SUBBILL",NP))
   W "</td>"
  W "</tr>",! 
  ;
  W "<tr>"
   W $$TDNM_$$^%W1DICT("TOPAY")_"</td>"
   S TS=$S(NP=0:$$TSHL^W4HZMST(HZM)-$G(STS),1:$$TSHL^W4HZMST(HZ))
   I NP S STS=STS+TS
   W $$TDRKV_$J(TS,2,2)_"</td>"
  W "</tr>",!
  ;
  W "<tr>"
   W "<td style=""color:brown;font-weight:bold"" >"_$$^%W1DICT("PAID")_"</td>"
   I NP D
   .S SHUL=$$SSHUL^W4HZMST(HZ)+$$SODEFMZ^W4HZMST(HZ)
   W $$TDRKV_$J($S(NP=0:0,1:SHUL),2,2)_"</td>"
  W "</tr>",!
  ;
  I NP D
  .S ODEF=$$SODEFMZ^W4HZMST(HZ)
  .I ODEF D
  ..W "<tr>"
  .. W $$TDNM_$$^%W1DICT("ODEF")_"</td>"
  .. W $$TDRKV_$J(ODEF,2,2)_"</td>"
  ..W "</tr>",!
 ;
  W "<tr>"
   W $$TDNM_$$^%W1DICT("CREDIT")_"</td>"
   I NP D
   .S SHULA=$$SAS^W4HZMST(HZ)
   W $$TDRKV_$J($S(NP=0:0,1:SHULA),2,2)_"</td>"
  W "</tr>",!
  ;
  W "<tr>"
   W $$TDNM_$$^%W1DICT("ITRA")_"</td>"
   N ITRA S ITRA=$$ITRA^W4HZMST(HZM)
   W $$TDRKV($S(NP=0:"RED",1:"BROWN"))_$J($S(NP=0:TS,1:$$ITRA^W4HZMST(HZ)),2,2)_"</td>"
  W "</tr>",!
  ;
  W "<tr>"
   D
   .I 'NP W "<td colspan=""2"">&nbsp;</td>",! Q
   .I '$$TIP^W4HZMST(HZ) W "<td colspan=""2"">&nbsp;</td>",! Q
   .W $$TDNM_$$^%W1DICT("TIP")_"</td>"
   .W $$TDRKV("BROWN")_$$TIP^W4HZMST(HZ)_"</td>",!
  W "</tr>",!
 W "</table>",!
 ;
 Q
 ;
TDNM(STAM) ;
 Q "<td>"
 ;
TDRKV(COLOR) ;
 N ST S ST="<td "
  S ST=ST_"style=""font-weight:bold"
  I $L($G(COLOR)) S ST=ST_";color:"_COLOR
  S ST=ST_""""
 S ST=ST_" >"
 Q ST
 ;
PAYMTOTAL ;
 W $$^%W1DICT("PAYMTOTAL")
 Q
NEWSUBBILL ;
 W $$^%W1DICT("NEWSUBBILL")
 Q
DELALLPARTS ;
 W $$^%W1DICT("DELALLPARTS")
 Q
 ;
KDEL(K) ; 
 I $$MGR1^W4OPT,K=(KLAST+3)&ITR!(K=(KLAST+2)&'ITR),$$ITRA^W4HZMST(HZM) Q 1
 Q 0 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
