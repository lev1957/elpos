WLMCARD ;  [ 29.09.25 00:42 ] [ 23.09.25 04:42 ] [ 22.09.25 16:14 ] 
 N (JB,%ARG,%REM)
 S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ERWB^%L1X"
 S (LKMCARD,LKMNAME)=""
 S LKMCARD=$$^WLMPARAM("LKMCARD") 
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""" style=""width:98%;height:98%;border:2px solid grey"" >",!
  ;
  I $L($G(%ARG("HD"))) D
  .D ^%L1WEBHD(%ARG("HD"))
  ;
  W "<table style=""font-size:"_$$^W3FSZ(12)_";font-weight:bold"" width=""60%"" cellpadding=""20px"" align=""center"" >",!
   D CARD
   ;
   W "<tr>"
    W "<td>"
     D ^W4BTN("SEARCH","LKMSearch()","blue")
    W "</td>"
    ;
    W "<td>"
     D ^W4BTN("CREATENEWCUST","Create()","darkblue")
    W "</td>"
    ;
    W "<td>"
     D
     .D ^W4BTN("BACK","Back()","red")
    W "</td>"
   W "</tr>",!
  W "</table>",!
 W "</div>",!
 Q
 ;
 ;
CARD ;
 W "<tr>"
  W "<td colspan=""3"">"
   W "<span style=""color:brown"">"_$$^%W1DICT("MOVECARD")_"</span>"
   W "<br>"
   W "<input type=""text"" size=""50"" id=""card"" "
   W " value="""_LKMCARD_""" "
   W " onClick=""this.select()"" "
   W " onKeyPress=""OnKeyPress(event)"" "
   I $$^W4TABLET W " readonly=""readonly"" "
   W " style=""font-size:"_$$^W3FSZ(12)_""">"
   W "&nbsp;&nbsp;&nbsp;"
   D ^W4BTN("SHOW","Sbm()","green")
   W "<br><br>"
   S %ARG("NODOT")=1
   D ^W4NUMKB("card",50)
  W "</td>"
 W "</tr>"
 Q
 ;
 ;
GETVL(CODE,RKV) ;
 N GL S GL=$$GL^WLKM
 N A S A="S "_RKV_"=$$"_RKV_"^W4L("""_CODE_""",GL)"
 X A
 Q $G(@RKV)
 ;
MSG(MSG) ;
 Q $$CLWEB^%L1FRM(MSG)
 ;
INIT ;
 D ^W3CSS
 D ^W4CSS
 D KILL^%W1PRM("KBRKVTO")
 Q
 ;
SETCARD(CARD) ;
 D SET^WLMPARAM("LKMCARD",CARD)
 Q
 ;
CLRLKMCARD ;
 D SET^WLMPARAM("LKMCARD","")
 D SET^WLMPARAM("LKMNAME","")
 Q
 ;
SETORD ;
 N CARDOLD S CARDOLD=$G(@$$^W4TMPORD@("LKM","CARD"))
 I CARDOLD'=LKMCARD D CLRMVC^WLMSALE
 K @$$^W4TMPORD@("LKM")
 S @$$^W4TMPORD@("LKM","CARD")=LKMCARD
 S @$$^W4TMPORD@("LKM","NAME")=LKMNAME
 S @$$^W4TMPORD@("LKM","NKD0")=LKMNKD
 S @$$^W4TMPORD@("NEW")=$H
 Q
 ;
 ;
QCKID(CODE) ;
 N (JB,%ARG,%REM,CODE)
 ;
 D ^WLMGET(CODE,1,.WLMGET,.LKMER)
 ;;S ^AA("WLMCARD","LKMER")=$G(LKMER)
 ;
 S LKMCARD=""
 I $G(LKMER)'=0 D  Q LKMER
 .D SET^WLMPARAM("LKMCARD","")
 .D SET^WLMPARAM("LKMNAME","")
 .S:$P(LKMER,"\")'="ERR" LKMER="ERR\"_LKMER
 ;
 ;;S ^AA("WLMCARD","CODE")=CODE
 S LKMCARD=CODE
 D SET^WLMPARAM("LKMCARD",LKMCARD)
 ;
 I $$^WLMPARAM("ORD") D
 .D SET^WLMPARAM("PROC","SetLk2Ord()")
 Q 1
 ;
 ;
SBMID(STAM) ;
 N LKMCARD,LKMNAME,LKMNKD0
 S LKMCARD=$$^WLMPARAM("LKMCARD")
 S LKMNAME=$$VLTMP^WLKM("LKMNAME")
 S LKMNKD=$$VLTMP^WLKM("LKMNKD")
 ;
 I $$CLOSED^WLMSHOW(LKMCARD) Q "CUSTCLOSED"
 ;
 I $$^WLMPARAM("ORD") D
 .N HZM S HZM=$$GETP^%W1PRM("HZM")
 .D SETORD
 ;
 K @$$TMP^WLKM; -- 22/9/25
 Q 1
 ;
 ;
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
