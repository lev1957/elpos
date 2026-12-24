W4BIO ; [ 26.03.20 14:51 ] [ 23.03.20 21:32 ] [ 22.03.20 12:27 ] 
 N (JB,%ARG)
 W "<br><br><br>",!
 W "<table align=""center"" dir="""_$$^%W1DIR_""" "
  W " cellpadding=""30px"" width=""80%"" "
  W "style=""background-color:yellow;font-size:"_$$^W3FSZ(16)_";border:3px brown solid"" "
 W ">",!
  W "<tr>"_$$TDC_$$^%W1DICT("PUTYOURFINGER2DEV"),"</td></tr>",!
  W "<tr>"_$$TDC
   W "<input type=""text"" id=""rkvid"" size=""10"" "
   W " readonly=""readonly"" "
   W "style=""font-size:"_$$^W3FSZ(26)_";text-align:center"" />"
  W "</td></tr>",!
  W "<tr>"
   W "<td id=""resmsg"" dir=""LTR"" style=""text-align:center;font-size:"_$$^W3FSZ(16)_"""></td>",!
  W "</tr>",!
  W "<tr>"_$$TDC
   D ^W4BTN("IMREADY","Ready()","GREEN","",22,10)
   W $$NBSP^%L1FRM(5)
   D ^W4BTN("BACK","Back()","RED","",22,10)
  W "</td></tr>",!
 W "</table>",! 
 Q
 ;
 ;
TRSP ;
 W "<tr><td>&nbsp;</td></tr>",!
 Q
 ;
TDC(STAM) ;
 Q "<td align=""center"">"
 ;
GET(STAM) ;
 N (JB)
 S A=$$CMD("verify")
 I A["ERROR" Q A
 ;
GET1 ;
 S OV=""
 I A["emp :" D  Q OV
 .S OV=$$EXTR(A,"emp :")
 .I OV="null" S OV=$$^%W1DICT("WORKERNOTINBIOTABLE") Q
 .S OV=$$DOP^W4NAME(OV)
 ;
 I A["message:" D  Q OV
 .S OV=$$EXTR("message:")
 Q OV
 ;
USBIO(STAM) ; 
 I $$BIO^W4PRM&($G(%ARG("VZ"))="WORKERNUMBER") Q 1
 Q 0 
 ;
ADDWORK(OV) ;
 N (JB,OV)
 S FL="FINGER"_$$^W4MYDVN
 C FL:(DELETE)
 S CMD="finger.sh ""-enroll "_$E(OV,2,5)_""" "
 ZSY CMD_" > "_FL
 I $ZSY Q "ERROR "_$ZSY
 ;
 O FL:(REWIND:READONLY)
 U FL
 R A
 C FL:(DELETE)
 ;
 I A["message:" D  Q MSG
 .S MSG=$P($P(A,"message:",2),"}")
 .S MSG=$$SPA^%L1FRM(MSG) 
 .I $E(MSG)="""" S MSG=$E(MSG,2,$L(MSG)-1)
 .S MSG=$$FUNC^%UCASE(MSG)
 ;
 Q "ERROR" 
 ;
 ; 
CMD(CMD) ; 
 N FL,A
 S FL="FINGER"_$$^W4MYDVN
 C FL:(DELETE)
 S CMD="finger.sh ""-"_CMD_""""
 ZSY CMD_" > "_FL
 I $ZSY Q "ERROR "_$ZSY
 ;
 O FL:(REWIND:READONLY)
 U FL
 R A
 C FL:(DELETE)
 Q A
 ; 
 ; 
EXTR(A,DLM) ; 
 N OV
 S OV=$P($P(A,DLM,2),"}")
 S OV=$$SPA^%L1FRM(OV) 
 I $E(OV)="""" S OV=$E(OV,2,$L(OV)-1)
 S OV=$$FUNC^%UCASE(OV)
 Q OV
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
