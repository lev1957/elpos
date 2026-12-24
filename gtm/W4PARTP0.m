W4PARTPY(HZM) ; [ 05.11.16 08:16 ] [ 16.10.16 12:54 ] [ 22.09.16 20:21 ] 
 N (JB,%ARG,HZM)
 N I,J,K,STS,SSHUL,SSHULA,ITR S (K,STS,SSHUL,SSHULA,ITR)=0
 W "<div dir="""_$$^%W1DIR_""" align=""center"">",!
  W "<br>",!
  ;
  S NTS="" F  S NTS=$O(@$$^W4ORD@(HZM,"PART",NTS)) Q:NTS=""  D
  .I '$O(@$$^W4ORD@(HZM,"PART",NTS,999),-1) D
  ..K @$$^W4ORD@(HZM,"PART",NTS)
  ;
  S LAST=$O(@$$^W4ORD@(HZM,"PART",999),-1)
  N COLX S COLX=6,COLY=3
  ;
  W "<table width=""90%"" height=""90%"" border=""1"" style=""background-color:white"" >"
   F I=1:1:COLY D
    .W "<tr style=""height:180px;width:180px"">"
    .F J=1:1:COLX D
    ..S K=K+1
    ..I K>LAST D
    ...S ITR=$$TSHL^W4HZMST(HZM)-$G(STS)
    ...I ITR>0&(ITR<.6)!(ITR<0&(ITR>-.6)) D
    ....N HNH2 S HNH2=$$HNH2^W4HZMST(HZM)+ITR
    ....D PUT^W4HZMST(HZM,"HNH2",HNH2)
    ....S ITR=0
    ..W "<td width="""_(100\COLX)_"%"" "
    .. ; 
    .. I (K=(LAST+2)&ITR)!(K=(LAST+1)&'ITR) D
    ... W " style=""background-color:yellow;text-align:center;font-weight:bold;cursor:pointer;font-size:"_$$^W3FSZ(12)_""" "
    ... W " onMouseUp=""PaymTotal()"" "
    .. I $$KDEL(K) D
    ... W " style=""background-color:red;color:white;text-align:center;font-weight:bold;cursor:pointer;font-size:"_$$^W3FSZ(12)_""" "
    ... W " onMouseUp=""DelPart()"" "
    ..W ">"
    .. I K'>LAST D SUBBILL(HZM,K)
    .. I K=(LAST+1) D
    ... I 'ITR D PAYMTOTAL Q
    ... D SUBBILL(HZM,0)
    .. I K=(LAST+2),ITR D
    ... D PAYMTOTAL
    .. I $$KDEL(K) D
    ... D DELALLPARTS
    .. I K>(LAST+2-(+ITR=0)) W "&nbsp;" Q
    ..W "</td>"
    .W "</tr>",!
  W "</table>",!
 W "</div>",!
 ;
 Q
 ;
SUBBILL(HZM,K)
 N TS,SHUL
 I K=0 D
 .D KORD^W4TMPORD(JB)
 ;
 I K,'$D(@$$^W4ORD@(HZM,"PART",K)) W "&nbsp;" Q
 N HZ I K S HZ=$$^W4PARTGT(HZM,K) I 'HZ W "&nbsp;" Q
 W "<table width=""100%"" onMouseUp=""ClickPartBill('"_HZM_"','"_K_"')"" "
  W " style=""cursor:pointer;font-size:"_$$^W3FSZ(12)
  I $D(@$$^W4ORD@(HZM,"PART",K,"DELORD"))!$D(@$$^W4ORD@(HZM,"PART",K,"DELBY")) W ";background-color:pink"
  W """ "
  W " cellpadding=""4"" "
  W ">",!
  W "<tr style=""font-weight:bold;color:"_$S('K:"red",1:"green")_""" >"
   W "<td colspan=""2"" align=""center"" >"
    W $S(K=0:$$^%W1DICT("REMAINDBILL"),1:$$^%W1DICT("SUBBILL",K))
   W "</td>"
  W "</tr>",! 
  ;
  W "<tr>"
   W $$TDNM_$$^%W1DICT("TOPAY")_"</td>"
   S TS=$S(K=0:$$TSHL^W4HZMST(HZM)-$G(STS),1:$$TSHL^W4HZMST(HZ))
   I K S STS=STS+TS
   W $$TDRKV_$J(TS,2,2)_"</td>"
  W "</tr>",!
  ;
  W "<tr>"
   W $$TDNM_$$^%W1DICT("PAID")_"</td>"
   I K D
   .S SHUL=$$SSHUL^W4HZMST(HZ)
   W $$TDRKV_$J($S(K=0:0,1:SHUL),2,2)_"</td>"
  W "</tr>",!
  ;
  W "<tr>"
   W $$TDNM_$$^%W1DICT("CREDIT")_"</td>"
   I K D
   .S SHULA=$$SAS^W4HZMST(HZ)
   W $$TDRKV_$J($S(K=0:0,1:SHULA),2,2)_"</td>"
  W "</tr>",!
  ;
  W "<tr>"
   W $$TDNM_$$^%W1DICT("ITRA")_"</td>"
   N ITRA S ITRA=$$ITRA^W4HZMST(HZM)
   W $$TDRKV($S(K=0:"RED",1:"BROWN"))_$J($S(K=0:TS,1:$$ITRA^W4HZMST(HZ)),2,2)_"</td>"
  W "</tr>",!
  ;
  W "<tr>"
   D
   .I 'K W "<td colspan=""2"">&nbsp;</td>",! Q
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
DELALLPARTS ;
 W $$^%W1DICT("DELALLPARTS")
 Q
 ;
KDEL(K) ; 
 I K=(LAST+3)&ITR!(K=(LAST+2)&'ITR),$$ITRA^W4HZMST(HZM) Q 1
 Q 0 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
