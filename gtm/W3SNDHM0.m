W3SNDHMH ; [ 13.11.16 10:11 ] [ 13.03.15 13:09 ] [ 24.02.15 09:59 ]
 N (JB,%ARG,%REM)
 W "<div align=""center"" dir="""_$$^%W1DIR_""" >",!
 ;
 W "<span style=""font-size:"_$$^W3FSZ(14)_";color:red"">"_$$^%W1DICT("CHOICEKINDOFSENDING")_"</span>",!
 W "<br><br>",!
 ;
 W " <table width=""70%"" style=""font-size:"_$$^W3FSZ(12)_";font-weight:bold"" dir="""_$$^%W1DIR_""" border=""0"" cellspacing=""0"">",!
 W "  <tr>"
 W "   <td ><input type=""radio"" id=""sndfax"" name=""sndkind"" checked=""checked"" onClick=""ClickRadio()"" />"_$$^%W1DICT("FAX")_"</td>",!
 W "  </tr>",!
 W "  <tr>"
 W "   <td><input type=""text"" id=""fax"" size=""10"" maxlength=""12"" value="""_$$FAX^W3HZMST(JB)_"""/></td>",!
 W "  </tr>",!
 W "  <tr><td></td></tr>",!
 W "  <tr>"
 W "   <td><input type=""radio"" id=""sndmail"" name=""sndkind"" onClick=""ClickRadio()"" />"_$$^%W1DICT("EMAIL")_"</td>",!
 W "  </tr>",!
 W "  <tr>"
 W "   <td><input type=""text"" id=""email"" size=""50"" maxlength=""50"" onKeyUp=""EnglishOnly()"" value="""_$$EMAIL^W3HZMST(JB)_"""/></td>",!
 W "  </tr>",!
 W "  <tr>"
 W "   <td><input type=""checkbox"" id=""adds"" />&nbsp;"_$$^%W1DICT("WITHADDS")_"</td>",!
 W "  </tr>",!
 W "  <tr>"
 W "   <td><input type=""checkbox"" id=""sndmenu"" />&nbsp;"_$$^%W1DICT("SENDMENU")_"</td>",!
 W "  </tr>",!
 W "  <tr>"
 W "   <td><input type=""checkbox"" id=""sndkashrut"" />&nbsp;"_$$^%W1DICT("SENDKASHRUT")_"</td>",!
 W "  </tr>",!
 W "  <tr>"
 W "   <td>"
  W $$^%W1DICT("COMMENTS"),"<br>",!
  W "<textarea rows=""3"" cols=""60"" id=""mailtext"" ></textarea>"
 W "   </td>"
 W "  </tr>",!
 W "  <tr>"
 W "  <tr><td>&nbsp;</td></tr>",!
 W "   <td style=""color:red""><input type=""radio"" id=""back"" name=""sndkind"" onClick=""ClickRadio()""/>"_$$^%W1DICT("NOSEND")_"</td>",!
 W "  </tr>",!
 ;
 W " </table>",!
 W "<br>",!
 W " <table width=""70%"" border=""0"" dir="""_$$^%W1DIR_""">",!
  W "<tr><td colspan=""2"" style=""text-align:center"">"
   D ROUNDBUT^%W1JS("submit",$$^%W1DICT("SUBMIT"),"Submit()","color:green","wh,22")
  W "</td>",!
  W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
SNDFAX(FAX) ;
 N MSD,HZ,DET S DET=0
 I FAX[";" S DET=$P(FAX,";",3),FAX=$P(FAX,";")
 S FAX=$TR(FAX,"- ","")
 S HZ=$$GET^%W1PRM("ORD") I 'HZ Q "NOTORDERNUMBER"
 I $L(FAX)<7!(FAX'?1N.N) Q "FAXNUMBERISWRONG"
 ;
 D PUT^W3HZMST(HZ,"FAX",FAX,$$^W3ORD)
 S MSD=$$MSD^W3HZMST(HZ) I 'MSD Q "RESTNOTEXIST"
 S @$$^W3ORD(HZ)@(HZ,"DBF")="2\"_$H
 D ^W3FAXHTM(HZ,MSD,"2-"_DET)
 D ^W3REGFAX(HZ)
 S ^[$$^W3MAIN]W3TSTORD(HZ)=MSD_"\"_$H_"\F"
 Q 1
 ;
SNDMAIL(PRM) ;
 N HZ,MSD,ZSY,ISHUR
 S HZ=$$GET^%W1PRM("ORD") I 'HZ Q "NOTORDERNUMBER"
 S MSD=$$MSD^W3HZMST(HZ) I 'MSD Q "RESTNOTEXIST"
 S ISHUR=$P(PRM,";",6)
 N TOT S TOT=$$TOTORD^W3HZMST(HZ,"",$$^W3ORD)
 ;
 I '$$^W3PRCOFR(HZ),TOT>0 S ISHUR=1
 I $$^W3PRCOFR(HZ),TOT'>0 S ISHUR=0
 ;
 S ZSY=$$SNDM(MSD,HZ,PRM,ISHUR)
 I 'ZSY S:ISHUR'?1N @$$^W3ORD(HZ)@(HZ,"EMAIL")=$H Q 1
 Q "ERROR : "_ZSY
 ;
 ;
SNDM(MSD,HZ,PRM,ISHUR) ;
 D PUT^%W3DEB("W3SNDHMH-SNDM","MSD=MSD&HZ=HZ&PRM=PRM")
 N SNIF,HZRSD,MKBL,MKBN
 S SNIF="" I $G(HZ) S SNIF=$G(@$$^W3ORD(HZ)@(HZ,"SNIF"))
 I MSD=1 S SNIF=$S(SNIF=1:1000,1:1001)
 S (HZRSD,MKBL,MKBN)=""
 I $G(HZ) D
 .S HZRSD=$G(@$$^W3ORD(HZ)@(HZ,"HZRSD"))
 .S MKBL=$P($G(@$$^W3ORD(HZ)@(HZ)),"~",18)
 .S MKBN=$G(@$$^W3ORD(HZ)@(HZ,"MKBN"))
 .S MKBN=$P(MKBN,";",2)
 ;
 N MSG,EMAIL,LINK,FROM,SMTP,USER,PSW,FILE,LOGO,DET
 N SNDMENU,KASHRUT,TXT,HDMAIL
 ;
 S EMAIL=$P(PRM,";")
 S EMAIL=$$CNWEB^%L1FRM(EMAIL)
 S LINK=$P(PRM,";",2)
 S LINK=$$CNWEB^%L1FRM(LINK)
 S DET=$P(PRM,";",3)
 S SNDMENU=$P(PRM,";",4)
 S KASHRUT=$P(PRM,";",5)
 S TXT=$$CNWEB^%L1FRM($P(PRM,";",7))
 S LINK=LINK_"&COMPRVIEW="_'DET
 S ^AL(JB,"PRM")=EMAIL_"\"_LINK_"\"_HZ_"\"_MSD_"\"_DET_"\"_ISHUR_"\"_SNDMENU_"\"_KASHRUT
 I $G(ISHUR)'?1N D
 .D PUT^W3HZMST(HZ,"EMAIL",EMAIL,$$^W3ORD)
 S FROM=$P($$EMAIL^W3R(MSD),",")
 S SMTP=$$SMTP^W3R(MSD) ;"out.bezeqint.net"
 S USER=$$USER^W3R(MSD) ;"sfactory@5666666.co.il"
 S PSW=$$PSWMAIL^W3R(MSD) ;"s5858585"
 ;;S LOGO=$$LOGO^W3R(MSD) ;"w3sflogo.jpg"
 S LOGO="w3sfsite.jpg"
 S HDMAIL=$$HDMAIL^W3R(MSD) ;"w3sflogo.jpg"
 I HDMAIL="" S HDMAIL="Bid" I MSD=1 S HDMAIL="Hazaat mahir online"
 D ^%L1TS
 ;;S HDMAIL=HDMAIL_"-"_HZ_" ( "_HZRSD_" ) "_MKBN
 S HDMAIL=HDMAIL_" "_HZRSD_" "_MKBN
 S KASHRUTFILE="http://www.sandwich-factory.co.il/images/kosher.pdf"
 ;
 S FILE="/tmp/sndmail"_$G(JB)
 O FILE:(NEWVERSION:REWIND:WRITE) U FILE
  I MSD=1 D SFHEAD
  I MSD'=1 D HEAD
 C FILE
 ;
 I SNDMENU D MENUFILE
 ;
 S MSG="/pos/sbin/smail.py -m """_SMTP_""" -u """_USER_""" -p """_PSW_""" -j """_HDMAIL_"""  -s """_FROM_""" -y """_FROM_""" -r """_EMAIL_""" -b """_FILE_""""
 ;
 I SNDMENU D
 .S MSG=MSG_" -a """_MENUFILE_""""
 ;
 S ^AL(JB,"MSG")=$E(MSG,1,800)
 zsy MSG
 S ^AL(JB,"ZSY")=$ZSY
 Q $ZSY
 ;
 ;
ORDCONTENT(ORD) ;
 N (%ARG,%REM,ORD,TSTORD,DET,JB)
 S W3FAXHTM=1,W3FAXHTM("SNDMAIL")=""
 S W3ORDLS=ORD
 S VW=1
 I $P($G(TSTORD),"-",2)=0!'$G(DET) S VW=1.5,COMPRVIEW=1,W3FAXHTM("COMPRESS")=""
 D ^W3ORDVW(VW)
 Q
 ;
 ;
MENUFILE ;
 S MENUFILE="/tmp/sndmenu"_$G(JB)_".html"
 I $G(ISHUR)?1N Q
 O MENUFILE:(NEWVERSION:REWIND:WRITE) U MENUFILE
  W "<html><body style="""_$$FONTFM^W3CSS_""" >"
   N %ARG
   S %ARG("MSD")=MSD
   S %ARG("CDKV")="ALL"
   S %ARG("SNDMAIL")=1
   D ^W3PRTPC
  W "</html></body>",!
 C MENUFILE
 Q
 ;
CMNT(TXT) ;
 N ST
 S ST="<br><span style=""color:red;font-size:14pt"">"
 S ST=ST_$$H2U^%L1FRM(TXT)_"</span>"
 Q ST
 ;
SFSITE(IMG) ;
 N WEB S WEB=$$WEB^W3MAIN
  W " <a href=""http://www.5666666.co.il"">"
   W " <img src="""_WEB_IMG_""" "_IMGSIZE_" alt=""Sandwich factory site"" />"
  W " </a>",!
 Q
 ;
SFTBL ;
 W "<table align=""center"" width=""55%"" >",!
 Q
 ;
SFHEAD ;
  W "<html><body>"
   W "<div align=""center"" dir="""_$$^%W1DIR_""">"
   N CLICK S CLICK=$$^%W1DICT("CLICKTHEBID")
   I ISHUR S CLICK=$$^%W1DICT("CLICKCONFIRM")
   ;
   N IMGSIZE S IMGSIZE=" width=""150px"" height=""50px"" "
   ;
   N WEB S WEB=$$WEB^W3MAIN
   ;
   D SFTBL
    W "<tr>"
     ;
     W "<td colspan=""3"" >",! ; 3
      W "<img src="""_WEB_"w3sfpress.jpg"" alt=""To view offer price throuth browser press here"" />"
     W "</td>",!
     ;
     D SFHDHMH
    W "</tr>",!
    ;
    W "<tr>"
     D SFHDMENU
     ;
     D SFHDKASHRUT
     ;
     D SFHDCATERING
   W "</tr>",!
   ;
   W "<tr>",!
    D SFHDORD
    ;
    D SFHDSITE
   ;
    D SFHDMAIL
   W "</tr>",!
   ;
   W "<tr>"
    W "<td colspan=""6"" align=""center"" >" ; 6
     W "<img src="""_WEB_"w3sfview.jpg"" alt=""To view offer price scroll down"" />"
    w "</td>"
   w "</tr>",!
   ;
   W "</table>",!
   ;
   S TXT=$$INVH^%L1FRM(TXT)
   S TXT=$TR(TXT,"_",$C(10))
   S TXT=$TR(TXT,$C(9),$C(10))
   ;
   I ISHUR=1 D
   .I $$^%W1LNG="H" D
   ..W $$CMNT("! dxye` mkly dpnfd ")
   ..W $$CMNT("! ixehwt 'uieecpqn dax dcez")
   ;
   I ISHUR=0 D
   .I $$^%W1LNG="H" D
   ..W $$CMNT("! dlhea dpnfd ")
   ..;;W $$CMNT(TXT_" : daiqn")
   ;
   I ISHUR'?1N D
   .W $$CMNT(TXT)
   ;
   D ORDCONTENT(HZ)
   ;
   W "</div>",!
  W "</html></body>",!
 Q
 ;
SFHDHMH ;
  W "<td>",!
  W "<a href=""http://"_LINK_""">"
   W "<img src="""_WEB_"w3sfprice.jpg"" alt=""Offer price"" "_IMGSIZE_" />"
  W "</a>",!
  W "</td>",!
  Q
 ;
SFHDMENU ;
  W "<td>",!
   W "<a href=""http://www.2order.org/mumps-examples/jsp/w3prtpc.jsp?MSD="_MSD_""">"
    W "<img src="""_WEB_"w3sfmenu.jpg"" alt=""Menu"" "_IMGSIZE_" />"
   W "</a>",!
  W "</td>",!
 Q  ;
 ;
SFHDKASHRUT ;
 W "<td>",!
  W " <a href="""_KASHRUTFILE_""">"
   W "<img src="""_WEB_"w3sfkashrut.jpg"" alt=""Kashrut document"" "_IMGSIZE_" />"
  W " </a>",!
 W "<td>",!
 Q  ;
 ;
SFHDCATERING ;
 W "<td>",!
  W "<a href=""http://www.Sf-catering.co.il"">"
   W "<img src="""_WEB_"w3sfcatering.jpg"" alt=""Catering"" "_IMGSIZE_" />"
  W "</a>",!
 W "</td>",!
 Q  ;
  ;
SFHDORD ;
 W "<td>",!
  W "<a href="""_WEB_"w3menu.jsp?MSD="_MSD_"&NEWPAGE=1"">"
   W "<img src="""_WEB_"w3sford.jpg"" alt=""Online order"" "_IMGSIZE_" />"
  W "</a>",!
 W "</td>",!
 Q
 ;
SFHDSITE ;
 W "<td>",!
 I WEB[".2order.org" S WEB="https://"_$P(WEB,"//",2,20)
 D SFSITE("w3sfsite.jpg")
 W "</td>",!
 Q
 ;
SFHDMAIL ;
 W "<td>",!
   W "<a href=""mailto:SFACTORY@5666666.CO.IL"">"
    W "<img src="""_WEB_"w3sfmail.jpg"" alt=""E-Mail"" "_IMGSIZE_" />"
   W "</a>",!
 W "</td>",!
 Q
 ;
HEAD ;
  W "<html><body>"
   W "<div align=""center"" dir="""_$$^%W1DIR_""">"
   N CLICK S CLICK=$$^%W1DICT("CLICKTHEBID")
   I ISHUR S CLICK=$$^%W1DICT("CLICKCONFIRM")
   W "<a href=""http://"_LINK_""">"_CLICK_"</a>",!
   W "<br>"
   W "<a href="""_$$WEB^W3MAIN_"w3menu.jsp?MSD="_MSD_"&NEWPAGE=1"">"_$$^%W1DICT("CLICKTOORDERONLINE")_"</a>",!
   ;I KASHRUT D
   W "<br>"
   W "<a href="""_KASHRUTFILE_""">"_$$^%W1DICT("SHOWKASHRUTFILE")_"</a>"
   W "<br>",!
   W "<a href=""http://www.2order.org/mumps-examples/jsp/w3prtpc.jsp?MSD="_MSD_""">"_$$^%W1DICT("SHOWWEBMENU")_"</a>"
   W "<br>",!
   W "<a href=""http://www.5666666.co.il"">"_$$^%W1DICT("SHOWWEBSITE")_"</a>"
   W "<br>",!
   I $$^W3PRCOFR(HZ) D
   .W "<a href=""http://www.Sf-catering.co.il"">"_$$H2U^%L1FRM("o`k ugl bpixhiiw zwlgn zbvnl")_"</a>"
   W "<br>",!
   ;
   I $L(LOGO) D
   .N WEB S WEB=$$WEB^W3MAIN
   .I WEB[".2order.org" S WEB="https://"_$P(WEB,"//",2,20)
   .W "<br><img src="""_WEB_LOGO_""" >",!
   ;
   ;
   S TXT=$$INVH^%L1FRM(TXT)
   S TXT=$TR(TXT,"_",$C(10))
   S TXT=$TR(TXT,$C(9),$C(10))
   ;
   I ISHUR=1 D
   .I $$^%W1LNG="H" D
   ..W $$CMNT("! dxye` mkly dpnfd ")
   ..W $$CMNT("! ixehwt 'uieecpqn dax dcez")
   ;
   I ISHUR=0 D
   .I $$^%W1LNG="H" D
   ..W $$CMNT("! dlhea dpnfd ")
   ..;;W $$CMNT(TXT_" : daiqn")
   ;
   I ISHUR'?1N D
   .W $$CMNT(TXT)
   ;
   D ORDCONTENT(HZ)
   W "</div>",!
  W "</html></body>",!
  Q
 
