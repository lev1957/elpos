W4PIC4GR ; [ 10.08.21 12:15 ] [ 18.12.18 06:23 ] [ 23.09.18 18:31 ] 
 N (JB,%ARG)
 W "<div align=""center"" dir="""_$$^%W1DIR_""" >",!
 ;
 K @$$^W4MAIN("VRM")
 K @$$^W4MAIN("VRMT")
 ;
 W "<br>",!
 ;
 W "<table>",!
  W "<tr>"
   W "<td>"
    D SORTSUG^W4SPIDK("")
   W "</td>"
   W "<td>&nbsp;</td>"
   W "<td>"
    D ^W4BUTTON("back","BACK","Back()","color:red")
   W "</td>" 
  W "</tr>",!
 W "</table>",!
 ;
 W "<br><br>",!
 ;
 W "<table border=""1"" cellspacing=""1"" cellpadding=""10px"">"
  W "<tr>"
   W "<th>"
    W $$^%W1DICT("GROUP")
   W "</th>"
   W "<th>"
    W $$^%W1DICT("PICTURE")
   W "</th>"
  W "</tr>",!
  ;
 S GL=$$^W4GL("PARSUG")
 N GLOBT S GLOBT=GL
 S GLOBT=$$CRGLOBT^W4SPIDK(GL)
 ;
 ;;W "GLOBT="_GLOBT 
 ;
 S N0="" F  S N0=$O(@GLOBT@(N0)) Q:N0=""  D
 .S N=N0
 .I $G(%ARG("SORT"))=2!($G(%ARG("SORT"))=3) S N=$G(@GLOBT@(N0)) Q:N=""
 .S A=$G(@GL@(N))
 .I '$$^W4VWGR(N) Q
 .I $$^W4ELPOS,$$NODLVORD^W4PRM,$G(@$$^W4GL("W3SUG")@(N))=3 Q
 .I '$$^W4ELPOS,$G(@$$^W4GL("W3SUG")@(N))=2 Q
 .
 .W "<tr >"
 . W "<td style=""font-size:"_$$^W3FSZ(12)_";font-weight:bold"" >"
 .  W N_$$NBSP^%L1FRM(3)
 .  W $$H2U^%L1FRM(A)
 . W "</td>"
 .
 . W "<td "
 .  W " onClick=""ShowPictures('"_N_"')"" "
 .  W " style="""_$$STYLE("w4grp"_N)_";cursor:pointer;text-align:center"" "
 . W ">"
 . W "</td>"
 .W "</tr>",!
 ;
 W "</table>",!
 W "</div>",!
 ;
 K @$$^W4MAIN("VRM")
 K @$$^W4MAIN("VRMT")
 Q
 ;
PIC(N) ;
 Q $$^W4PIC("grp","w4grp",N)
 ;
CLICK(PRM) ;
 S GR=$P(PRM,";")
 S CD=$P(PRM,";",2)
 I $G(GR)="" Q "WRONGGROUPCODE"
 S @$$^W4MAIN("VRM")@(GR)=CD
 N PIC,PIC1
 S PIC=$$PICL^W4PIC("grp","pic"_$TR($J(CD,3)," ",0))
 S PIC1=$$PICL^W4PIC("grp","w4grp"_GR)
 N CMD S CMD="cp "_PIC_" "_PIC1
 ZSY CMD
 Q $ZSY
 ;
 ;
DEL(GR) ;
 I $G(GR)="" Q "WRONGGROUPCODE"
 N PIC,PIC1
 S PIC=$$PICL^W4PIC("grp","w4grp"_GR)
 N CMD S CMD="rm "_PIC
 ZSY CMD
 Q $ZSY
 ;
 ;
SHOWPIC ;
 N GR
 S GR=$G(%ARG("GR")) Q:GR=""
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 ;
 W "<br>",!
 W "<table >"
  W "<tr>"
   W "<td style=""font-size:"_$$^W3FSZ(16)_""">"
    W GR_" "_$$H2U^%L1FRM($G(@$$^W4GL("PARSUG")@(GR)))
   W "</td>"
   ;
   W "<td "
   S FILE="w4grp"_GR
   I $$EXIST^W4PIC("grp",FILE) D
   .W " style="""_$$STYLE(FILE)_";border:3px ridge grey"" "
   .W ">"
   .W "</td>"
   .
   .D TDSPACE
   . 
   .W "<td>"
   . D ^W4BUTTON("del","DELETE","Delete('"_GR_"')","color:red")
   .W "</td>"
   ;
   I '$$EXIST^W4PIC("grp",FILE) D
   .W ">"
   ;
   D TDSPACE
   ;
   W "<td>"
    D ^W4BUTTON("close","CLOSE","Close()","color:red")
   W "</td>",!
 W "</tr>" 
 W "</table>",!
 W "<br>",!
 ;
 W "<table border=""1"" dir=""LTR"" >"
 ;
 N RC,SRC0,SRC,IND,J,MSRC
 S SRC0=$$WEBL^W3MAIN_$$GETP^%W1PRM("MSD")_"/grp/pic*.jpg"
 ;
 F  S SRC=$ZSEARCH(SRC0) Q:SRC=""  S MSRC(SRC)=""
 ;
 S J=0 S COL=5,SRC=""
 W "<tr>"
 ;
SRC S SRC=$O(MSRC(SRC)) I SRC="" G TRE
 S J=J+1 I J>COL S J=1 W "</tr><tr>",!
 W "<td "
  S IND=$ZPARSE(SRC,"NAME")
  S IND=$P(IND,"pic",2)
  W " style="""_$$STYLE("pic"_IND)_""" "
  W " onClick=""ClickOnPicture('"_GR_"','"_IND_"')"" "
 W ">" 
 W "</td>"
 G SRC
 ;
TRE ;
 W "</tr>",!
TBLE ;
 W "</table>",!
 W "</div>",!
 Q
 ;
TDSPACE ;
 W "<td>&nbsp;</td>"
 Q
 ; 
STYLE(FILE) ;
 Q $$SIZE_";background-size:cover;background-image: url('"_$$PIC^W4PIC("grp",FILE)_"')"
 ;
SIZE(STAM) ;
 Q "width:180px;height:120px;"
 ;
SELSORT(VL)
 Q $$SELSORT^W4SPIDK(VL) 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
