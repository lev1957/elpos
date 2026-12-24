W4MSGSIT ; [ 31.10.19 17:42 ] [ 29.07.19 14:24 ] [ 28.07.19 16:30 ] 
 W "<br>",!
 W "<div dir="""_$$^%W1DIR_""" align=""center"" >",!
 D DIVBUT
 W "<br>",!
 D TABL 
 ;;W "<br>",!
 ;;D DIVBUT 
 W "</div>",!
 Q
 ;
DIVBUT ;
 W "<table align=""center"" >",!
  W "<tr>"
   W "<td>"
    W $$^%W1DICT("SHOWACTIVEMSGONLY"),"&nbsp;"
    W "<input type=""checkbox"" id=""ACT"" "
    I $G(%ARG("ACT")) W "checked=""checked"" "
    W " onClick=""ClickAct()"" />  ",!
   W "</td>"
   ; 
   W "<td width=""20%"">&nbsp;</td>"
   ;
   W "<td>"
    D ^W4BTN("NEWMSG","NewMsg()","green","",14,6)
   W "</td>"
   ;
   W "<td>&nbsp;</td>"
   W "<td>"
    D ^W4BTN("BACK","Back()","red","",14,6)
   W "</td>"
  W "</tr>",!
 W "</table>",!
 Q
 ;
TABL ;
 N GL D GL
 N IND S IND=+$G(%ARG("IND"))
 ;
 W "<table id=""Tbl"" align=""center"" border=""1"" cellpadding=""3"" width=""80%"" cellspacing=""0"" >",!
   W "<tr>"
    W "<th>"
     W $$^%W1DICT("NPP")
    W "</th>" 
    W "<th>"
     W $$^%W1DICT("MESSAGE")
    W "</th>" 
    W "<th>"
     W $$^%W1DICT("MEDATE")
    W "</th>" 
    W "<th>"
     W $$^%W1DICT("TODATE")
    W "</th>"
    W "<th>"
     W $$^%W1DICT("MESHAA")
    W "</th>"
    W "<th>"
     W $$^%W1DICT("ADSHAA")
    W "</th>"
    W "<th>"
     W $$^%W1DICT("ACTIVE")
    W "</th>"
    W "<th>"
     W $$^%W1DICT("EDIT")
    W "</th>"
   W "</tr>",!
   ; 
   S IND="" F II=1:1 S IND=$O(@GL@(IND),-1) Q:IND=""  D
   .S A=$G(^(IND))
   .D ST(IND,A)
 W "</table>",! 
 Q
 ;
 ;
ST(IND,A) ;
 I $G(%ARG("ACT")),'$$ACT(IND) Q
 ;
 W "<tr "
  D
  .I +IND=+$G(%ARG("IND")) W " style=""background-color:yellow"" " Q 
  .I '$G(%ARG("IND")),II=1 W " style=""background-color:yellow"" " Q 
  .I $$ACT(IND)=0 D
  ..W " style=""background-color:pink"" " Q 
 W ">",!
  ;
  W "<td>"
   W IND
  W "</td>"
  ;
  D PRS(A)
  W "<td width=""50%"">"
    W $$H2U^%L1FRM(TXT)
  W "</td>"
  ;
  W "<td align=""center"" dir=""LTR"">"
   W MEDAT
  W "</td>",!
  ;
  W "<td align=""center"" dir=""LTR"">"
   W ADDAT
  W "</td>",!
  ;
  W "<td align=""center"" dir=""LTR"">"
   W MESHAA
  W "</td>",!
  ;
  W "<td align=""center"" dir=""LTR"">"
   W ADSHAA
  W "</td>",!
  ;
  W "<td align=""center"">"
   W "<input type=""checkbox"" id=""act"_IND_""" "_$S(ACT:"checked=""checked"" ",1:"")_" onClick=""Active('"_IND_"')"" />",!
  W "</td>",!
  ;
  W "<td align=""center"" >"
   D ^W4BTN("EDIT","Edit('"_IND_"')","blue","","11","4")
  W "</td>",!
 W "</tr>",!
 Q
 ;
M1 ;
 N (JB,%ARG,%REM)
 D GL
 S IND=+$G(%ARG("IND"))
 ;
 W "<div dir="""_$$^%W1DIR_""" align=""center"" >",!
 W "<br>",!
 W "<span style=""color:brown;font-size:"_$$^W3FSZ(16)_""">"
 D
 .I 'IND W $$^%W1DICT("NEWMSG") Q
 .W $$^%W1DICT("MESSAGENUMBER",IND)
 ;
 W "</span>",!
 W "<br><br>",!
 W "<table align=""center"" >",!
  W "<tr>",!
   W "<td colspan=""8"">",!
    W "<table width=""100%"">",!
     W "<tr>",!
      W "<td>",!
        W $$^%W1DICT("MESSAGE")
      W "</td>",!
      D TDSP
      ;
      W "<td width=""70%"">",!
       W "<textarea id=""msg"" cols=""60"" rows=""3"" >"
         W $$H2U^%L1FRM($$MSG(IND))
        W "</textarea>",!
       W "</td>",!
      W "</tr>",!
     W "</table>",!
   W "</td>",!
  W "</tr>",!
  ;
  D TRSP
  ;
  W "<tr>",!
   W "<td>",!
    W $$^%W1DICT("MEDAT")
   W "</td>",!
   ;
   W "<td dir=""LTR"" "_$$^%W1ALIGN_""">",!
    D ^%W1DAT("medat",$$MEDAT(IND))
   W "</td>",!
   ;
   D TDSP
   ;
   W "<td>",!
    W $$^%W1DICT("ADDAT")
   W "</td>",!
   W "<td dir=""LTR"" "_$$^%W1ALIGN_""">",!
    D ^%W1DAT("addat",$$ADDAT(IND))
   W "</td>",!
   W "</tr>",!
   ;
   D TRSP 
   ;
   W "<tr>",!
    W "<td>",!
     W $$^%W1DICT("MESHAA")
    W "</td>",!
   ;
   W "<td>",!
    W "<table>",!
     W "<tr >",!
      S %W1DAT("TDTM")=""
      D TIME^%W1DAT("meshaa",$$MESHAA(IND))
     W "</tr>",!
    W "</table>",!
   W "</td>",!
   ;
   D TDSP,TDSP
   ;
   W "<td>",!
    W $$^%W1DICT("ADSHAA")
   W "</td>",!
   W "<td>",!
    W "<table>",!
     W "<tr >",!
      S %W1DAT("TDTM")=""
      D TIME^%W1DAT("adshaa",$$ADSHAA(IND))
     W "</tr>",!
    W "</table>",!
   W "</td>",!
   D TDSP
   W "</tr>",!
   D TRSP
   D TRSP
   W "<tr>"
    W "<td colspan=""8"" align=""center"" >",!
     D ^W4BTN("SUBMIT","Submit()","green","",14,6)
     W $$NBSP^%L1FRM(10) 
     D ^W4BTN("BACK","Back()","red","",14,6)
    W "</td>",!
   W "</tr>",!
  W "</table>",!
  W "<br><br>",!
  W "</div>",!
  ;
 Q  ;
 ;
GL ;
 S GL=$$^W4GL("W4MSGSIT")
 Q
 ;
PRS(A) ;
 D PRS^%L1FRM(A,"TXT\MEDAT\ADDAT\MESHAA\ADSHAA\ACT","\")
 Q
 ;
GETA(IND)
 N GL,A D GL
 N A S A=$G(@GL@(IND))
 D PRS(A)
 Q
 ;
MSG(IND) ; 
 N TXT,MEDAT,ADDAT,MESHAA,ADSHAA,ACT
 D GETA(IND)
 Q TXT
 ;
MEDAT(IND) ; 
 N TXT,MEDAT,ADDAT,MESHAA,ADSHAA,ACT
 D GETA(IND)
 Q MEDAT
 ;
ADDAT(IND) ; 
 N TXT,MEDAT,ADDAT,MESHAA,ADSHAA,ACT
 D GETA(IND)
 Q ADDAT
 ;
MESHAA(IND) ; 
 N TXT,MEDAT,ADDAT,MESHAA,ADSHAA,ACT
 D GETA(IND)
 Q MESHAA
 ;
ADSHAA(IND) ; 
 N TXT,MEDAT,ADDAT,MESHAA,ADSHAA,ACT
 D GETA(IND)
 Q ADSHAA
 ;
ACT(IND) ;
 N TXT,MEDAT,ADDAT,MESHAA,ADSHAA,ACT
 D GETA(IND)
 I $$^%L1DC(ADDAT,3)<$$^W4DZ S ACT=0
 Q ACT
 ;
TDSP ;
 W "<td>&nbsp;</td>",!
 Q
TRSP ;
 W "<tr>",!
  D TDSP
 W "</tr>",!
 Q
 ;
SET(PRM) ;
 N (JB,%ARG,PRM)
 D PRS^%L1FRM(PRM,"IND~MSG~MEDAT~ADDAT~MESHAA~ADSHAA~ACT","~")
 D GL
 I 'IND S IND=$O(@GL@(99999),-1)+1
 S MSG=$$INVH^%L1FRM(MSG)
 I MSG="" Q "NOTMSG"
 I MEDAT=""!(ADDAT="") Q "NOTDATE"
 I (MESHAA="00:00"!(MESHAA=" 0:00"))&(ADSHAA="00:00"!(ADSHAA=" 0:00")) D
 .S (MESHAA,ADSHAA)=""
 ;
 I ACT="" S ACT=1
 I $$^%L1DC(ADDAT,3)<$$^W4DZ S ACT=0
 S @GL@(IND)=MSG_"\"_MEDAT_"\"_ADDAT_"\"_MESHAA_"\"_ADSHAA_"\"_ACT
 Q 1
 ;
 ;
SETACT(PRM) ;
 N IND,VL,GL D GL
 S IND=$P(PRM,";")
 S VL=$P(PRM,";",2)
 S $P(@GL@(IND),"\",6)=VL
 Q 1
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
