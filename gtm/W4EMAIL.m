W4EMAIL(LKHN,NUMBER,VD,WD) ; [ 31.12.26 13:42 ] [ 21.05.26 19:21 ] [ 25.02.26 20:21 ] 
 N (JB,%ARG,LKHN,NUMBER,VD,WD,HZM)
 W "<div id=""divmail"" dir="""_$$^%W1DIR_""">",!
 W "<table dir="""_$$^%W1DIR_""" border=""0"" "
  I $G(WD) W " width="""_WD_"%"" "
 W ">",!
  W "<tr>"
  ; 
   D HOWSEND
  ;
  I $$^W4TABLET=2 D
   .W "</tr>",!,"<tr>"
 
   W " <td id=""selmail"" align=""center"">"
     W $$SELMAIL($G(LKHN))
    W "</td>"
    ;
    W "<td>"
     D ADDMAILBUT(LKHN)
    W "</td>"
    ;
    W "<td>"
     D DELMAILBUT(LKHN)
    W "</td>"
    ;
    W "<td>&nbsp;</td>"
    W "<td>"
     D OPENMAIL
    W "</td>"
    ;
    W "<td width=""5%"">&nbsp;</td>"
    ;
    W "<td width=""10%"" id=""mail"" >"
     S HDMAIL=$$HDMAIL($G(VD),NUMBER)
     D ^W4BUTTON("sendmail",$$^%W1DICT("SEND2MAIL"),"SendMail('"_HDMAIL_"','"_NUMBER_"','"_$G(VD)_"')","color:blue")
    W "</td>"
    ;
    I $$MYMAIL^W4PRM'="",$$MYMAIL^W4PRM["@",$$MYMAIL^W4PRM["." D SEND2SELF
    ;
   W "</tr>",!
   ;
   D COMMENT2MAIL
   ; 
   D CRNEWMAIL(LKHN,5)
   ; 
  W "</table>",!
  W "<br><br>",!
 W "</div>",! 
 Q
 ;
 ;
ADDMAILBUT(LKHN) ;
   D ^W4BUTTON("addmail",$$^%W1DICT("ADDMAIL"),"AddMail()","color:green")
 Q
 ;
DELMAILBUT(LKHN,SELMAILID) ;
  I $G(SELMAILID)="" S SELMAILID="Email"
  D ^W4BUTTON("delmail",$$^%W1DICT("DELMAIL"),"DelMail('"_LKHN_"','"_SELMAILID_"')","color:red")
 Q
 ;
OPENMAIL ;
  ;;D ^W4BUTTON("openmail",$$^%W1DICT("OPENMAIL"),"OpenMail()","color:blue")
  W "<div id=""divopenmail"">",!
   W "<a href=""mailto:"_$G(SELEMAIL)_""">"_$$^%W1DICT("OPENMAIL")_"</a>"
  W "</div>",!
 Q
 ;
HDMAIL(VD,NUMBER) ;
 N DOP S DOP=""
 I $$SF^W4PRM S DOP="SFactory "
 N HDMAIL S HDMAIL=DOP_"Invoice "_NUMBER
 I $G(VD)="HZMH" S HDMAIL=DOP_$S($$SF^W4PRM:"Order ",1:"Bid ")_NUMBER
 I $G(VD)="HZ" S HDMAIL=DOP_"Order "_NUMBER
 I $G(VD)="HMK",$$^W4ELPOS S HDMAIL=DOP_"Invoice for order "_NUMBER
 I $G(VD)="CB" S HDMAIL=DOP_"Receipt "_DOP_NUMBER
 Q HDMAIL
 ;
HOWSEND ;
 W "<td>" 
   W $$^%W1DICT("HOWSENDDOC")_"&nbsp;"
   W "<select id=""howsend"" onChange=""Comment2Mail()"">",!
    W "<option value=""1"" "_$$SELECTED(1)_" >"_$$^%W1DICT("INBODYMAIL")_"</option>",!
    W "<option value=""2"" "_$$SELECTED(2)_" >"_$$^%W1DICT("ATTACHEDFILE")_"</option>",!
    W "<option value=""3"" "_$$SELECTED(3)_" >"_$$^%W1DICT("PDFFILE")_"</option>",!
   W "</select>",!
 W "</td>"
 Q
 ;
CRNEWMAIL(LKHN,COLS,COLSP)
 N SELMAILID S SELMAILID="Email"
 I LKHN[";" S SELMAILID=$P(LKHN,";",2),LKHN=$P(LKHN,";")
 I '$G(COLS) S COLS=1
 ;;W "<table>",!
 W "<tr>"
  I $G(COLSP) W "<td colspan="""_COLSP_""">&nbsp;</td>"
  ;
  W "<td colspan="""_COLS_""">"
   W "<table id=""tblnewmail"" value="""" dir="""_$$^%W1DIR_""" style=""visibility:hidden;border:1px solid grey"" >",! 
    W "<tr>"
     W "<td align=""center"">"
      S SZ=50 I $$^W4TABLET=2 S SZ=42 
      W "<input dir=""LTR"" id=""newmail"" type=""text"" size="""_SZ_""" maxlength=""60"" "
        W " onKeyUp=""EnglishOnly(event,'newmail')"""   
      W " />"
     W "</td>",!
     W "<td>"
       D ^W4BUTTON("sbmnewmail",$$^%W1DICT("SUBMIT"),"SubmitNewMail('"_LKHN_"','"_SELMAILID_"')","color:green")
     W "</td>",!
     W "<td>" 
       D ^W4BUTTON("cncnewmail",$$^%W1DICT("CANCEL"),"CancelNewMail()","color:red")
     W "</td>",!
    W "</tr>",!
   W "</table>",!
  W "</td>"
  
  W "<td>&nbsp;</td>" 
  
 W "</tr>",!
 ;;W "</table>",!
 Q
 ;
 ;
SELMAIL(LKHN,SELMAILID) ;
 S LKHN=$G(LKHN)
 I $G(SELMAILID)="" S SELMAILID="Email"
 N SEL
 S SELEMAIL=""
 S SEL="<select dir=""LTR"" id="""_SELMAILID_""" onChange=""ChangeMail('"_SELMAILID_"')"">"
  N N,EMAIL S EMAIL=$$SPA^%L1FRM($$EMAIL^W4L(LKHN))
  I EMAIL["@" S SEL=SEL_"<option value='"_EMAIL_"'>"_EMAIL_"</option>",SELEMAIL=EMAIL
  N EMAIL1 S EMAIL1=$$SPA^%L1FRM($$EMAIL1^W4L(LKHN))
  I EMAIL1["@" S SEL=SEL_"<option value='"_EMAIL1_"'>"_EMAIL1_"[*****]</option>"
  ;
  I $G(LKHN)'="" S N="" F  S N=$O(@$$^W4GL("LKH")@(LKHN,"E",N)) Q:N=""  D
  . N N1 S N1=$$SPA^%L1FRM(N) Q:N1=""  Q:N1'["@"
  . I N1=EMAIL!(N1=EMAIL1) Q
  . S SEL=SEL_"<option "
  . I $$SELECTEDMAIL(N1) S SEL=SEL_" selected=""selected"" ",SELEMAIL=N1
  . S SEL=SEL_" value='"_N1_"'>"_N1_"</option>"
 S SEL=SEL_"</select>"
 Q SEL
 ;
EMST(EMAIL) ;
 Q $$FUNC^%UCASE($$SPA^%L1FRM(EMAIL))
 ;
SELECTEDMAIL(N1) ;
 S N1=$$EMST(N1)
 N OK S OK=0
 I $G(%ARG("NEWMAIL"))'="" Q (N1=$$EMST(%ARG("NEWMAIL")))
 ;
 N HZM S HZM=$$GETP^%W1PRM("HZM")
 ;
 I $G(HZM)<1 D  Q OK
 .N EM S EM=$$EMST($$EMAIL^W3HZMST(JB))
 .I $L(EM),EM=N1 S OK=1
 ;
 N EM S EM=$O(@$$^W4ORD@(HZM,"SENT2MAIL",""))
 S EM=$$EMST(EM)
 I $L(EM),$O(@$$^W4ORD@(HZM,"SENT2MAIL",EM))="" Q (EM=N1)
 ;
 S EM=$$EMST($$EMAIL^W3HZMST(JB))
 I $L(EM) Q (EM=N1)
 ;
 S EM=$$EMAIL^W4HZMST(HZM)
 I $L(EM) Q (EM=N1)
 ;
 Q 0
 ;
 ;
NEWMAIL(PRM) ;
 N MAIL,LKH
 S MAIL=$P(PRM,";",1,1)
 I MAIL'["@"!(MAIL'[".") Q "EMAILADDRISWRONG"
 S MAIL=$$SPA^%L1FRM(MAIL)
 S MAIL=$$FUNC^%UCASE(MAIL)
 S LKH=$P(PRM,";",2,2)
 I LKH'="" D  ; ,$D(@$$^W4GL("LKH")@(LKH)) D
 .I $$EMAIL^W4L(LKH)'["@" D PUT^W4L(LKH,MAIL,"EMAIL")
 .I MAIL'=$$EMAIL^W4L(LKH) D
 ..S @$$^W4GL("LKH")@(LKH,"E",MAIL)=$H
 Q 1
 ;
DELMAIL(PRM) ;
 N MAIL,LKH
 S MAIL=$P(PRM,";",1,1) I MAIL="" Q "NOTMAIL"
 S LKH=$P(PRM,";",2,2)
 I LKH="" Q "CUSTOMERNOTEXIST"
 I MAIL=$$EMAIL^W4L(LKH),$D(@$$^W4GL("LKH")@(LKH))=11 D PUT^W4L(LKH,"","EMAIL")
 I MAIL=$$EMAIL1^W4L(LKH),$D(@$$^W4GL("LKH")@(LKH))=11 D PUT^W4L(LKH,"","EMAIL1")
 N HZM S HZM=$$GETP^%W1PRM("HZM")
 I HZM>0 D
 .N EMAIL S EMAIL=$$EMAIL^W4HZMST(HZM)
 .I $$SPA^%L1FRM(EMAIL)'=$$SPA^%L1FRM(MAIL) Q
 .K @$$^W4ORD@(HZM,"EMAIL")
 K @$$^W4GL("LKH")@(LKH,"E",MAIL)
 Q 1
 ;
 ;
COMMENT2MAIL ;
  N VSB S VSB="visible"
  I $$SEL(1) S VSB="collapse"
  ;
  W "<tr id=""trcmnt2mail"" style=""visibility:"_VSB_""" >"
   W "<td colspan=""2"">",!
    W "<span style=""color:grey"">"_$$^%W1DICT("COMMENT2MAIL")_" : <BR>"
    W "</span>",!
    W "<textarea id=""cmnt2mail"" cols=""60"" rows=""2"" " 
     I $$1024^W4WDSCR W "style=""font-size:"_$$^W3FSZ(9)_""" "
    W " >"
     I $$PCHBP,$G(HZM) D
     .W $$H2U^%L1FRM($G(@$$^W4ORD@(HZM,"COMMENT2MAIL")))
    W "</textarea>",! 
   W "</td>",! 
   ;
   D WHENCOMM
   ;
   N PELE 
   S PELE=$$PELE(LKHN)
   K %ARG("WHATSAPP") ; -- 01.02.26
   ;
   I $$IFWHATSAPP D  D WHATSAPP($G(VD),NUMBER,PELE)
   .I '$G(HZM) W "<td>&nbsp;</td>"
  W "</tr>",!
 Q
 ;
 ;
PELE(LKHN) ;
 S PELE=""
 I $G(HZM)="" S HZM=$$GETP^%W1PRM("HZM")
 ;
 I $G(HZM) D
 .S PELE=$$PELE^W4HZMST(HZM)
 .I PELE="",$E($$TELB^W4HZMST(HZM),1,2)="05"!($E($$TELB^W4HZMST(HZM))=5) S PELE=$$TELB^W4HZMST(HZM)
 ;
 I PELE=""!($G(VD)="H"!($G(VD)="HB")),$G(LKHN) S PELE=$$PELE^W4L(LKHN)
 I 'PELE,$G(LKHN),$E($$TELB^W4L(LKHN),1,2)="05"!($E($$TELB^W4L(LKHN))=5) S PELE=$$TELB^W4L(LKHN)
 ; 
 I $E(PELE)=5 S PELE="0"_PELE
 S PELE=$TR(PELE,"-","")
 Q PELE
 ;
 ;
SEND2SELF ; 
 W "<td id=""tdsend2self"" colspan=""2"" >"
  N HDMAIL1 S HDMAIL1=HDMAIL 
  I $$DELIS^W4PRM S HDMAIL1="Send2Self "_HDMAIL
  D ^W4BUTTON("send2self","SEND2SELF","SendMail('"_HDMAIL1_"','"_NUMBER_"','"_$G(VD)_"','1')","green")
 W "</td>"
 Q
 ;
 ;
WHENCOMM ;
 I '$G(HZM) W "<td colspan=""3"">&nbsp;</td>" Q
 I $G(HZM),$$HZM^W4MSD(HZM) W "<td colspan=""3"">&nbsp;</td>" Q
 ;
 N ZMANCOM S ZMANCOM=$G(@$$^W4ORD@(HZM,"WHENCOMM"))
 N DATCOM,TIMECOM,SHAACOM,MINCOM S DATCOM=$P(ZMANCOM," ")
 S TIMECOM=$P(ZMANCOM," ",2)
 S SHAACOM=+TIMECOM
 S MINCOM=+$P(TIMECOM,":",2)
 ;
 I 'DATCOM S DATCOM="00.00.00"
 I TIMECOM="" S TIME="00:00"
 ;
 I '$G(HZM) W "<td colspan=""3"">&nbsp;</td>" Q
 I '$$^W4HZMH(HZM) W "<td colspan=""3"">&nbsp;</td>" Q
 ;
 W "<td colspan=""5"">"
  W $$^%W1DICT("WHENCOMMUNICATE"),"&nbsp;&nbsp;"
  W "<select id=""datcomm"" onChange=""SaveCommDat()"" >",!
  N I F I=0,+$H:1:$H+180 D
  .W "<option "
  .D
  ..I I=0,'DATCOM W "selected=""selected"" " Q 
  ..I I=$$^%L1DC(DATCOM,3) W "selected=""selected"" " 
  .N BHAR S BHAR=$$^%W1DICT("CHOICEDAT")
  .W "value="""_I_""" >"_$S('I:BHAR,1:$ZD(I,"DD.MM.YY"))_" "_$S(I:$$H2U^%L1FRM($$^%L1DC(I,9)),1:"")_"</option>"
  W "</select>",!
  W "</td>"
  ;
  W "<td>"
   W "<select id=""timecomm"" onChange=""SaveCommDat()"" >",!
   F I=0,7:1:22 D
   .F J=0,30 D
   .. W "<option "
   .. I I=SHAACOM,J=MINCOM W " selected=""selected"" "
   .. W ">"_$TR($J(I,2)," ",0)_":"_$TR($J(J,2)," ",0)_"</option>"
   W "</select>"
  W "</td>"
 Q
 ;
 ;
EMAILCONT(PRM) ;
 N VD S VD=$P($P(PRM,";",4),"^")
 I $$PCHBP Q $$EMAILCONT^W4PCHBP(PRM)
 I VD="HB"!(VD="HY")!(VD="HBZ")!(VD="CB") Q $$EMAILHB(PRM)
 Q "NOTVD"
 ;
 ;
EMAILHB(PRM)
 N (JB,%ARG,PRM) D ^%L1TS
 ;
 D PARSEPRM(PRM) ; --> NOM,HDMAIL,EMAIL,VD
 ;
 S EMAIL=$$CLA^%L1FRM(EMAIL)
 I EMAIL'["@",$G(%ARG("WHATSAPP"))="" Q "EMAILWRONG"
 ;
 D PRM^W4MAIL ; --> FROM,SMRP,USER,PSW
 ;
 N WEB S WEB=$$WEB^W3MAIN
 I WEB["//" S WEB=$P(WEB,"//",2,20)
 I $E(WEB,$L(WEB))'="/" S WEB=WEB_"/"
 ;
 S FILE="/tmp/sndmail"_$G(JB)
 O FILE:(NEWVERSION:REWIND:WRITE) U FILE
  W "<html>",!
  D ECONT(VD,NOM)
  W "</html>",!
 C FILE
 ;
 D PROCFILE(FILE,COMMENT,HOWSEND) ;; --> FILE1,FILEC
 ;
 I $G(%ARG("WHATSAPP"))'="" D  Q $ZSY
 .N PELE S PELE=$G(%ARG("WHATSAPP"))
 .D SNDWHATSAPP^W4PCHBP($G(HDMAIL),FILE1,PELE)
 ;
 N WHATSAPP S WHATSAPP=0
 I $$DELIS^W4PRM,$$GETP^%W1PRM("MKRYD") S WHATSAPP=1
 ;
 D SEND(JB,PRM,SMTP,USER,PSW,FROM,FILE1,FILEC,WHATSAPP)
 ;
 Q $ZSY
 ;
 ;
SEND(JB,PRM,SMTP,USER,PSW,FROM,FILE1,FILEC,WHATSAPP) ;
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 N NOM,HDMAIL,EMAIL,HOWSEND,PSEUDO
 S NOM=$P(PRM,";",1)
 S HDMAIL=$P(PRM,";",2)
 S EMAIL=$P(PRM,";",3)
 I EMAIL["[" S EMAIL=$P(EMAIL,"[")
 N VD S VD=$P(PRM,";",4)
 S HOWSEND=$P(PRM,";",7)
 I 'HOWSEND S HOWSEND=3
 S PSEUDO=FROM
 I $$SF^W4PRM S PSEUDO="SFactory@5666666.co.il"
 ;
 L +^AL:10
 ;
 S MSG="/pos/sbin/smail.py -m """_SMTP_""" -u """_USER_""" -p """_PSW_""" "
 S MSG=MSG_" -j """_HDMAIL_"""  -s """_FROM_""" -y """_PSEUDO_""" "
 S MSG=MSG_" -r """_EMAIL_""" "
 I HOWSEND=1,$G(FILE1)'="" S MSG=MSG_" -b """_FILE1_""" "
 ;
 I HOWSEND=2!(HOWSEND=3) D
 .I $G(FILE1)'="" S MSG=MSG_" -a """_FILE1_""" "
 .I $G(FILEC)'="" S MSG=MSG_" -b """_FILEC_""" "
 ;
 S ^AL(JB,"MSG")=$E(MSG,1,800)
 zsy MSG H 3 ; -- H 3 -- 21/05/26
 ; 
 S ^AL(JB,"ZSY")=$ZSY
 N MKRMAIL S MKRMAIL=$$GETP^%W1PRM("MKRMAIL")
 ;
 I MKRMAIL["W4FAXHTM" D
 .N HZ S HZ=$P(MKRMAIL,";",2) Q:'HZ
 .D MAILRES(HZ,EMAIL)
 ;
 D KILL^%W1PRM("MKRMAIL")
 ;
 L -^AL
 ;
 ;;S ^AA("W4EMAIL-SEND","VD")=VD
 ;;S ^AA("WHATSAPP-END","WHATSAPP")=$G(WHATSAPP)
 ;
 I $E($G(WHATSAPP),1,2)="05" D  G CF
 .N PELE S PELE=WHATSAPP
 .D SNDWHATSAPP^W4PCHBP($G(HDMAIL),FILE1,PELE)
 ;
 I $G(WHATSAPP),VD="H"!(VD="HB")!(VD="HBZ")!(VD="HY"),NOM D
 .N PRTZ S PRTZ=0
 .N LK I VD="H"!(VD="HB")!(VD="HY") S LK=$G(@$$^W4GL("KLIN")@("H",NOM))
 .I VD="HBZ"!(VD="TZ") S LK=$G(@$$^W4GL("KLIN")@("TZ",NOM)),PRTZ=1
 .I LK["+" S LK=$P(LK,"+")
 .N PELE S PELE=$$PELE(LK)
 .;;S ^AA("W4EMAIL-SEND","LK")=LK
 .;;S ^AA("W4EMAIL-SEND","PELE")=PELE
 .
 .I $L(PELE)>9 D
 ..D SNDWHATSAPP^W4PCHBP($G(HDMAIL),FILE1,PELE)
 ;
CF C FILE1:(DELETE)
 C FILEC:(DELETE)
 ;
 D PROT(PRM,FILE1)
 Q
 ;
 ;
ECONT(VD,NOM) ;
 S %ARG("NOM")=NOM
 S %ARG("MAIL")=1
 S %ARG("VD")=VD
 ;
 W "<div align=""center"" style="""_$$FONTFM^W3CSS_""">",!
 I '$$LOGO^W4KOTHSB D ^W4MSDNAM
 ;
 I VD="HB" D ^W4LHBVW
 ;
 I VD="HY"!(VD="HBZ") D ^W4HSBYVW
 ;
 I VD="CB" D
 .S %ARG("NOBACK")=1
 .S %ARG("MAIL")=1
 .D ^W4LCBCR
 W "</div>",!
 ;
 K %ARG("NOM")
 K %ARG("MAIL")
 K %ARG("VD")
 Q
 ;
 ;
PARSEPRM(PRM) ;
 S NOM=$P(PRM,";")
 S HDMAIL=$P(PRM,";",2)
 S EMAIL=$P(PRM,";",3)
 S VD=$P(PRM,";",4)
 S HOWSEND=$P(PRM,";",7)
 S %ARG("ORDCONT")=$P(PRM,";",8)
 S %ARG("WHATSAPP")=$P(PRM,";",14)
 S COMMENT=$P(PRM,";",15,1000)
 Q
 ;
PCHBP(STAM) ; 
 I $$^W4ELPOS,VD="HZMH"!(VD="HZ")!(VD="HMK")!(VD="TM") Q 1
 Q 0 
 ;
PROT(PRM,FILE) ; 
 D PARSEPRM(PRM)
 I $G(EMAIL)="" Q
 N FILEA S FILEA=$$FILEA(JB,VD,NOM)
 ZSY "cp "_FILE_" "_$$WEBL^W3MAIN_$$GETP^%W1PRM("MSD")_"/"_FILEA
 S @$$^W4GL("W4EMPROT")@($$^W4DZ,NOM_"VD"_VD,EMAIL)=$H_";"_$ZSY_";"_PRM_"<>"_FILEA
 I $E(VD,1,2)="HZ" D
 .S @$$^W4ORD@(+NOM,"SENT2MAIL",EMAIL,"FILE")=FILEA
 .S @$$^W4ORD@(+NOM,"SENT2MAIL",EMAIL,"FILE",+$H_$TR($J($P($H,",",2),5)," ",0))=FILEA
 Q
 ;
FILEA(JB,VD,NOM)
 Q "AEM"_$ZD($H,"YYMMDD")_$TR($J($P($H,",",2),5)," ",0)_"JB"_JB_"VD"_VD_"NOM"_NOM
 ;
PROCCOMMENT(COMMENT)
 S COMMENT=$$INVH^%L1FRM(COMMENT)
 S COMMENT=$$CNWEB^%L1FRM(COMMENT)
 ;
 I $$CMNTMAIL^W4PRM,$G(ORD),'$$TAKEAWAY^W4HZMST(ORD) Q $$NEWPROCCOMMENT(COMMENT,ORD)  ; -- ORD FROM W4PCHBP
 ;
 S TX=""
 I $$SF^W4PRM D
 .S TX="<BR> xfeg liina xy`le mipekp dpnfdd ihxty `ceel yi <BR>"
 ;
 I '$$DELIS^W4PRM D
 .S TX="<BR> sxevn uaew geztl `p jnqna ditvl <BR> epil` mzipty dcez"
 ;
 I $G(ORD),$$TAWREADY(ORD),$G(@$$^W4PRM@("SENDREADY")) D
 .S TX=TX_"<BR> </H2> dpken jly dpnfd <H2> <BR>"
 .I $$TAKEAWAY^W4HZMST(ORD) D
 ..S TX=TX_"<BR> </H2> zgwl `eal `p <BR> <H2>"
 ; 
 S COMMENT=$$H2U^%L1FRM(TX)_"<BR>"_$$H2U^%L1FRM(COMMENT)
 G PROCCOMMENT2 ;
PROCCOMMENT1(COMMENT) ; 
PROCCOMMENT2 ;
 S COMMENT=$$RPL^%L1FRM(COMMENT,"_"," <BR> ")
 ;
 S COMMENT="<div "_$$^%W1ALIGN_" dir="""_$$^%W1DIR_""" >"_COMMENT_"</div><BR>"
 ;
 S COMMENT=COMMENT_"<BR><HR><div align=""center"" dir="""_$$^%W1DIR_""">"
 ;
 I $L($G(@$$^W4PRM@("MELEL")))>1 D
 .N MELEL S MELEL=^("MELEL")
 .S COMMENT=COMMENT_"<BR>"
 .N J F J=$L(MELEL,"_"):-1:1 D
 ..N ST,STN S ST=$P(MELEL,"_",J)
 ..S COMMENT=COMMENT_$$H2U^%L1FRM(ST)_"<BR>"
 .S COMMENT=COMMENT_"<HR>"
 ;
 N EMAIL S EMAIL=$G(@$$^W4PL@("ESEK",6))
 S COMMENT=COMMENT_$$H2U^%L1FRM("l`ec")_" : <a href='mailto:"_EMAIL_"'>"_EMAIL_"</a> <BR> "
 ;
 S COMMENT=COMMENT_$$H2U^%L1FRM($G(@$$^W4PL@(2)))_" <BR> "
 S COMMENT=COMMENT_$$H2U^%L1FRM("lh")_" "_$G(@$$^W4PL@("ESEK",3))_" "
 S COMMENT=COMMENT_$$^%W1DICT("FAX")_" "_$G(@$$^W4PL@("ESEK",5))_" <BR> " 
 N SITE S SITE=$G(@$$^W4PL@("ESEK",8))
 ;
 I $L(SITE) D
 .S COMMENT=COMMENT_"<a href='"_SITE_"' style='font-size:"_$$^W3FSZ(14)_"'>"
 . S COMMENT=COMMENT_SITE
 .S COMMENT=COMMENT_"</a>"
 ;
 I $$DELIS^W4PRM D
 .S COMMENT=COMMENT_"<BR><BR><SPAN STYLE=""TEXT-ALIGN:CENTER;COLOR:RED"">"
 .S COMMENT=COMMENT_$$H2U^%L1FRM("df liinl aiydl oi`")_"</SPAN>"
 ; 
 S COMMENT=COMMENT_"</div>"
 Q COMMENT
 ;
 ;
SELECTED(I) ; 
 I $$SEL(I) Q " selected=""selected"" "
 Q "" 
 ;
SEL(I) ; 
 Q +I=$G(@$$^W4PRM@("HOWSEND"),3)
 ;
 ;
PROCFILE(FILE,COMMENT,HOWSEND) ; --> FILE1,FILEC
 N DV S DV=$$^W4MYDVN
 S FILEC="/tmp/sndmailc"_DV_"_"_$G(JB)_"_"_$P($H,",",2)
 ;
 O FILEC:(NEWVERSION:REWIND:WRITE) U FILEC ; -- COMMENT FILE
  S COMMENT=$$PROCCOMMENT(COMMENT)
  W COMMENT,!
 C FILEC
 ;
 N FILE0 S FILE0="/tmp/sndmail1"_DV_"_"_$G(JB)
 S FILE1=FILE0_".html"
 C FILE1:(DELETE)
 ZSY "rm "_FILE1
 O FILE1:(NEWVERSION:REWIND:WRITE)
 O FILE:(REWIND:READONLY)
 F  U FILE R A Q:$ZEOF  U FILE1 W A
 C FILE:(DELETE) C FILE1
 ;
 I HOWSEND=3 D
 .N FILE2 S FILE2=FILE0_".pdf"
 .ZSY "rm "_FILE2
 .ZSY "/pos/sbin/htmltopdf -q "_FILE1_" "_FILE2
 . 
 .I '$$SGNPDF^W4PRM!($G(HDMAIL)'["Invoice") D
 ..I $ZSY S ^AL(JB,"ZSY")=$ZSY_";"_FILE1_";"_FILE2_";ERRORPDFCNV" Q
 ..S FILE1=FILE2
 .
 .I $$SGNPDF^W4PRM,$G(HDMAIL)["Invoice" D
 ..S VD=$P($G(VD),"^")
 ..;;I '(VD="HB"!(VD="HY")!(VD="HBZ")!(VD="CB")) Q
 ..N FILE3 S FILE3=FILE0_"sgn.pdf"
 ..ZSY "rm "_FILE3
 ..ZSY "/pos/sbin/pdfsign.sh "_FILE2_" "_FILE3
 ..I $ZSY S ^AL(JB,"ZSY")=$ZSY_";"_FILE1_";"_FILE2_";"_FILE3_";ERRORPDFCNV" Q
 ..S FILE1=FILE3
 Q
 ;
 ;
HB(TX) ; 
 Q $$HB^W4SNDINV(TX) 
 ;
NEWPROCCOMMENT(COMMENT,ORD) ;
 N ST S ST="<div dir="""_$$^%W1DIR_""" align=""center"" >"
  S ST=ST_"<BR>"_$$H2U^%L1FRM("sxevn uaew geztl `p jnqna ditvl")
  S ST=ST_"<BR>"_$$H2U^%L1FRM("epil` mzipty dcez")_"<BR><HR>"
  S ST=ST_"<table>"
  S ST=ST_$$ROW("dpnfd 'qn",ORD)
  S ST=ST_$$ROW("'lh",$$TELB^W4HZMST(ORD))
  S ST=ST_$$ROW("ciip 'lh",$$PELE^W4HZMST(ORD))
  I $$SOAD^W4HZMST(ORD)>1 D
  .S ST=ST_$$ROW("micreq 'qn",$$SOAD^W4HZMST(ORD))
  S ST=ST_$$ROW(" : gelynl zaezk",$$KTVM^W4HZMST(ORD))
  S ST=ST_$$ROW("dnew",$$KOMA^W4HZMST(ORD))
  S ST=ST_$$ROW("jix`z",$$TRH^W4HZMST(ORD))
  S ST=ST_$$ROW("dry",$$SHAA^W4HZMST(ORD))
  S ST=ST_$$ROW("melyzl k""dq",$J($$TSHL^W4HZMST(ORD),2,2))
  ; 
  N CODTS,CODTS1 S CODTS=$$CODTS^W4HZMST(ORD),CODTS1=""
  I CODTS S CODTS1=$$^W3SHOWTS(CODTS)
  S ST=ST_$$ROW("melyz zxev",CODTS1)
 S ST=ST_"</table><br>"
 ;
 S ST=ST_$$PROCCOMMENT1($$H2U^%L1FRM(COMMENT))_"</div>"
 Q ST
 ;
 ;
ROW(TX,RKV) ; 
 Q "<tr><td>"_$$H2U^%L1FRM(TX)_"</td><td>"_$$H2U^%L1FRM(RKV)_"</td></tr>"
 ;
TAWREADY(ORD) ; 
 N TAWR S TAWR=$G(@$$^W4ORD@(ORD,"READY"))
 I TAWR="" Q 0 
 N H S H=+$H+$P($H,",",2)
 N HRD S HRD=TAWR+$P(TAWR,",",2)
 I H-HRD<120 Q 1
 I H-HRD<0 D  Q RES
 .I $H-TAWR'=1 S RES=0 Q
 .I $P($H,",",2)+86400-$P(TAWR,",",2)>120 S RES=0
 .S RES=1 
 Q 0 
 ;
 ;
MAILRES(HZ,EMAIL) ;
 S $P(@$$^W4ORD@(HZ,"DBF"),"\",10)=EMAIL_"~"_$ZSY_"~"_$H
 ;
 I '$ZSY D  Q
 .D SETOK^W4FAXHTM(HZ)
 .S @$$^W4ORD@(HZ,"EMAIL")=EMAIL_"~"_$H
 .S @$$^W4ORD@(HZ,"EMAIL",EMAIL)=$H
 ;
 S $P(@$$^W4ORD@(HZ,"DBF"),"\",6)=$ZSY
 Q
 ;
 ;
IFWHATSAPP() ;
 I '$G(@$$^W4PRM@("WHATSAPP")) Q 0
 Q 1  ; *** 21/01/24
 N HZM S HZM=$$GETP^%W1PRM("HZM")
 I 'HZM Q 0
 I '$$^W4HZMH(HZM) Q 0
 Q 1
 ;
WHATSAPP(VD,NUMBER,PELE) ; 
 S HDMAIL=$$HDMAIL($G(VD),NUMBER)
 W "<td id=""tdsend2whatsapp"" "
  W "colspan=""3"" "
 W ">"
  W $$^%W1DICT("WHATSAPPNUMBER")_"&nbsp;" 
  W "<input id=""whatsappnmb"" size=""11"" value="""_PELE_""" "
   W "onClick=""this.select()"" "
  W ">" 
  W $$NBSP^%L1FRM(2)
  D ^W4BUTTON("sendwhatsapp",$$^%W1DICT("SEND"),"SendMail('"_HDMAIL_"','"_NUMBER_"','"_$G(VD)_"','','1')","color:blue")
 W "</td>"
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

