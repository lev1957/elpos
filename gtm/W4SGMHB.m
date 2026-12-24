W4SGMHB(LKH) ; [ 16.05.18 15:04 ] [ 18.09.16 06:29 ] [ 13.07.16 15:38 ] 
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 W "<br />",!
 ;
 S WHO=$G(%ARG("WHO"))
 ;
 I '$L(WHO) D  Q
 .W "<table dir="""_$$^%W1DIR_""">"
 . W "<tr>"
 .  W "<td>"
 .   W $$^%W1DICT("OPERATORNAME")
 .  W "</td>",!
 .  W "<td>"
 .   W "<input type=""text"" id=""who"" size=""11"">"
 .  W "</td>",!
 . W " <td>",!
 .   D ROUNDBUT^%W1JS("do",$$^%W1DICT("DO"),"Do()","color:green",",,,80")
 .  W "</td>",!
 .  W "<td>&nbsp;</td>",!
 . W " <td>",!
 .   D ROUNDBUT^%W1JS("back",$$^%W1DICT("BACK"),"Back()","color:red",",,,80")
 .  W "</td>",!
 . W "</tr>",!
 .W "</table>",!
 ;
 ;
 S WHO=$$INVH^%L1FRM($$CNWEB^%L1FRM(WHO))
 W "<span style=""color:darkblue"">"_$$^%W1DICT("OPERATORNAME")_" : "_$$H2U^%L1FRM(WHO)
 W "<br>",!
 ;
 S LKH=$G(LKH)
 ;
 D CUSTCARD^W4LHB(LKH)
 W "</table>",!
 ;
 W "<br />",!
 ;
 I $G(LKH)="" D BUTTONS Q
 ;
 D INVOICESLIST
 ;
 W "</div>",!
 ;
 I 'SHHB D  Q
 .W "<script>",!
 .W " MsgA('NOOPENINVOICESFORTHISCUSTOMER')",!
 .W " Back()",!
 .W "</script>",!
 ;
 ;
 W "<br />",!
 ;
 I '$G(%ARG("PRINT")) D
 .W "<div id=""divbut"" align=""center"">"
 .W "<table dir="""_$$^%W1DIR_""" width=""30%"" border=""0"" cellspacing=""0"">",!
 .W "<tr>",!
 . W " <td>",!
 .   D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("SUBMIT"),"Submit()","color:green",",,,100")
 .  W "<td>&nbsp;</td>",!
 .  W "<td>"
 .   D ROUNDBUT^%W1JS("Print",$$^%W1DICT("PRINT"),"Print()","color:darkblue",",,,100")
 .  W "</td>",!
 .  W "<td>&nbsp;</td>",!
 .  W "<td>",!
 .   D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,100")
 .  W " </td>",!
 . W "</tr>",!
 .W "</table>",!
 .W "</div>",!
 Q
 ;
LINE ;
 W "<tr><td></td><td></td></tr>",!
 Q
 ;
INVOICESLIST ;
 N STRING,TOT S STRING=LKH
 W "<br>",!
 W "<span style=""color:black;font-size:"_$$^W3FSZ(14)_""">"_$$^%W1DICT("INVOICESLIST")_"</span>",!
 W "<br>",!;
 W "<table border=""0""  width=""30%"" cellspacing=""0"" dir="""_$$^%W1DIR_""">",!
 W "  <tr style=""color:darkblue"">",!
 W "  <td ><b>"_$$^%W1DICT("TOTALCLOSED")_" : </b></td>",!
 W "  <td id=""totalclosed"" "_$$STYLEBLACK_" "_$$^%W1ALIGN_">"_$G(TOTCLOSED)_"</td>",!
 W "</tr>",!
 W "</table>",!
 ;
 W "<table id=""listinvoices"" border=""1""  width=""50%"" cellspacing=""0"" dir="""_$$^%W1DIR_""">",!
 W "  <tr>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("INVOICE")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("TODATE")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("SUM")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("BALANCE")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("CLOSE")
 W "   </th>",!
 W "  </tr>",!
 ;
 N KLIN D KLIN
 N GLHB D GLHB
 ;
 S SHHB=0
 D
 .N N,LK,LK0,A
 .N VD F VD="TZ","H","HI" D
 ..S N="" F  S N=$O(@KLIN@(VD,N)) Q:N=""  D
 ...S LK0=$G(^(N)),LK=$P(LK0,"+"),LK=$P(LK,"W"),LK=$P(LK,"^")
 ...I LK=LKH D
 ....D ^W4HSBGET(N,VD) Q:$D(W4HSB)<10
 ....I +W4HSB("TOT")=+W4HSB("PAID") Q
 ....I $$CLOSED(VD,N) Q
 ....N HB S HB=N
 ....I VD="TZ" S HB=-N
 ....I VD="HI" S HB=+HB_"HI"
 ....S SHHB=SHHB+1
 ....D TRSTYLE
 ....W " >",!
 ....W " <td " D SHOWINVOICE(HB,LK0) W " dir=""LTR"" align=""right"">&nbsp;&nbsp;&nbsp;"_+HB_"</td>"
 ....W " <td " D SHOWINVOICE(HB,LK0) W ">&nbsp;&nbsp;"_W4HSB("TODATE")_"</td>",!
 ....W " <td id=""tot"_SHHB_""" " D SHOWINVOICE(HB,LK0) W " dir=""LTR"" align=""right"">&nbsp;"_$J(W4HSB("TOT"),2,2)_"</td>",!
 ....W " <td id=""itra"_SHHB_""" " D SHOWINVOICE(HB,LK0) W " dir=""LTR"" align=""right"">&nbsp;"_$J(W4HSB("TOT")-W4HSB("PAID"),2,2)_"</td>",!
 ....S CHECKED="" I $$CLOSEDNOW(HB) S CHECKED=" checked=""checked"" "
 ....W " <td align=""center"" ><input type=""checkbox"" id=""chk"_HB_""" "_CHECKED_" onClick=""ClickChkBox('"_SHHB_"','"_HB_"')"" ></td>"
 ....W "</tr>",!
 ;
 W " </table>",!
 Q
 ;
ARM(LK0) ;
 I LK0["W" Q 2
 I LK0'["+" Q 1
 Q 0
 ;
SPAN(STAM) ;
 Q " <span style=""color:black"""
 ;
SHOWINVOICE(N,LK0) ;
 N LK
 S LK=$$LK^W4LHB(LK0)
 I '$$ARM(LK0) W " style=""cursor:pointer"" onClick=""ShowInvoice('"_N_"','"_LK_"')"""
 I $$ARM(LK0)=1 D
 .W " style=""cursor:pointer"" onClick=""ShowArmInvoice('"_N_"','"_LK_"')"""
 I $$ARM(LK0)=2 D
 .W " style=""cursor:pointer"" onClick=""ShowItemsInvoice('"_N_"','"_LK_"')"""
 Q
 ;
STYLEBLACK(STAM) ;
 Q " style=""color:black;font-weight:bold;text-align:right"""
 ;
TOTALCLOSED ;
 D TMPCL N N,SUM S SUM=0
 S N="" F  S N=$O(@TMPCL@(N)) Q:N=""  D
 .S SUM=SUM+$G(^(N))
 Q SUM
 ;
KLIN ;
 S KLIN=$$^W4GL("KLIN")
 Q
 ;
GLHB ;
 S GLHB=$$^W4GL("P1LHB")
 Q
GLHBY ;
 S GLHBY=$$^W4GL("KLF")
 Q
GLHBW ;
 S GLHBW=$$^W4GL("W4DOC")
 Q
 ;
SUBMIT(PRM) ;
 D PUT^%W3DEB("W4SGMHB-SUBMIT","PRM=PRM")
 ;
 N WHO,DATSG,TMPCL,GLCLS
 D TMPCL,GLCLS
 ;
 S WHO=$P(PRM,";",2)
 S WHO=$$INVH^%L1FRM($$CNWEB^%L1FRM(WHO))
 S DATSG=$ZD($H,"DD.MM.YY")
 N N,N1
 S N="" F  S N=$O(@TMPCL@(N)) Q:N=""  D
 .S N1="" F  S N1=$O(@TMPCL@(N,N1)) Q:N1=""  D
 ..S @GLCLS@(N,N1)=DATSG_"\"_WHO
 L  ;
 K @TMPCL
 Q 1
 ;
TRSTYLE ;
 W "<tr style=""background-color:"_$S($G(VD)="HI":"lightgreen",$G(VD)="TZ":"pink",$$ARM(LK0)=1:"lightblue",$$ARM(LK0)=2:"lightyellow",1:"white")_""""
 Q
 ;
CLOSED(VD,HB) ;
 D GLCLS
 I $D(@GLCLS@(VD,HB)) Q 1
 Q 0
 ;
CLOSEDNOW(HB) ;
 N VD D DEFVD
 D TMPCL
 I $D(@TMPCL@(VD,HB)) Q 1
 Q 0
 ;
GLCLS ;
 S GLCLS=$$^W4GL("P1SGMHB")
 Q
 ;
TMPCL ;
 S TMPCL=$$^W4MAIN("TMPCL")
 Q
 ;
BUTTONS ;
 W "<tr>",!
 W " <td colspan=""6"" align=""center"">",!
  W " <table><tr>",!
   W " <td>"
    D ROUNDBUT^%W1JS("closeinvoices",$$^%W1DICT("CLOSEINVOICES"),"CloseInvoices()","color:green","wh,22")
   W " </td>",!
   ;
   W " <td align=""center"">",!
         D ROUNDBUT^%W1JS("clear",$$^%W1DICT("SHOWCUSTREPORT"),"ShowCustReport()","color:darkblue","wh,22")
   W " </td>",!
   ;
   W " <td align=""center"">",!
         D ROUNDBUT^%W1JS("clear",$$^%W1DICT("FULLCUSTCARD"),"ShowCustCard()","color:brown","wh,22")
   W " </td>",!
   ;
   W " <td align=""center"">",!
         D ROUNDBUT^%W1JS("clear",$$^%W1DICT("CLEAR"),"ClearHrf()","color:blue","wh,22")
   W " </td>",!
  ;
  W "  <td align=""center"">",!
   D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")
  W "  </td>",!
  W " </tr></table>",!
 W " </td>",!
 W "</tr>",!
 Q
 ;
INIT ;
 D ^W3CSS
 I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")
 I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))
 I $G(%ARG("FIRST")) D
 .D TMPCL
 .K @TMPCL
 Q
 ;
CLOSE(PRM) ;
 N HB,VD
 D TMPCL
 S HB=$P(PRM,";")
 S SUM=$P(PRM,";",2)
 S VD="H"
 D DEFVD
 S @TMPCL@(VD,HB)=SUM
 Q 1
 ;
OPEN(PRM) ;
 N HB,VD
 D TMPCL
 S HB=$P(PRM,";")
 D DEFVD
 K @TMPCL@(VD,HB)
 Q 1
 ;
DEFVD ;
 S VD="H"
 I HB<0 S VD="TZ",HB=-HB
 I HB["HI" S VD="HI",HB=+HB
 Q
 
 
 
 
 
 
 
 
