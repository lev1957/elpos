W4LSMHB ; [ 29.09.15 07:39 ] [ 11.04.11 15:19 ] [ 10.04.11 21:00 ]
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 W "<br />",!
 ;
 S LKH=$G(%ARG("LKH"))
 ;
 I '$G(%ARG("PRINT")) D
 .D CUSTCARD^W4LHB(LKH)
 .W "</table>",!
 ;
 D BUTTONS
 ;
 D INVOICESLIST
 ;
 W "</div>",!
 ;
 I 'SHHB D  Q
 .W "<script>",!
 .W " MsgA('NOCLOSEDINVOICES')",!
 .W " Back()",!
 .W "</script>",!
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
 I '$G(%ARG("PRINT")) D
 .W "<table border=""0""  width=""30%"" cellspacing=""0"" dir="""_$$^%W1DIR_""">",!
 .W "  <tr style=""color:darkblue"">",!
 .W "  <td ><b>"_$$^%W1DICT("TOTALOPENED")_" : </b></td>",!
 .W "  <td id=""totalopened"" "_$$STYLEBLACK_" "_$$^%W1ALIGN_">"_$G(TOTOPENED)_"</td>",!
 .W "</tr>",!
 .W "</table>",!
 ;
 W "<table id=""listinvoices"" border=""1""  width=""60%"" cellspacing=""0"" dir="""_$$^%W1DIR_""">",!
 W "  <tr>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("INVOICE")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("TODATE")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("CUSTOMNUMBER")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("CUSTOMNAME")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("SUM")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("CLOSEDBY")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("CLOSINGDATE")
 W "   </th>",!
 I '$G(%ARG("PRINT")) D
 .W "   <th>",!
 .W "    "_$$^%W1DICT("OPEN")
 .W "   </th>",!
 W "  </tr>",!
 ;
 N KLIN D KLIN
 N GLHB D GLHB,GLCLS
 ;
 S SHHB=0
 D
 .N N,LK,LK0,A
 .N VD F VD="TZ","H" D
 ..S N="" F  S N=$O(@GLCLS@(VD,N)) Q:N=""  D
 ...N ST S ST=$G(^(N))
 ...S LK0=$G(@KLIN@(VD,N))
 ...S LK=$P(LK0,"+"),LK=$P(LK,"W"),LK=$P(LK,"^")
 ...I LK=LKH!(LKH="") D
 ....D ^W4HSBGET(N,VD) Q:$D(W4HSB)<10
 ....N HB S HB=N I VD="TZ" S HB=-N
 ....S SHHB=SHHB+1
 ....D TRSTYLE
 ....W " >",!
 ....W " <td " D SHOWINVOICE(HB,LK0) W ">&nbsp;&nbsp;&nbsp;"_HB_"</td>"
 ....W " <td " D SHOWINVOICE(HB,LK0) W ">&nbsp;&nbsp;"_W4HSB("TODATE")_"</td>",!
 ....W " <td " D SHOWINVOICE(HB,LK0) W ">&nbsp;&nbsp;"_W4HSB("LKH")_"</td>",!
 ....W " <td " D SHOWINVOICE(HB,LK0) W ">&nbsp;&nbsp;"_$$H2U^%L1FRM(W4HSB("LKHNAME"))_"</td>",!
 ....W " <td id=""tot"_SHHB_""" " D SHOWINVOICE(HB,LK0) W ">&nbsp;"_$J(W4HSB("TOT"),2,2)_"</td>",!
 ....W " <td " D SHOWINVOICE(HB,LK0) W ">&nbsp;&nbsp;"_$$H2U^%L1FRM($P(ST,"\",2))_"</td>",!
 ....W " <td " D SHOWINVOICE(HB,LK0) W ">&nbsp;&nbsp;"_$P(ST,"\",1)_"</td>",!
 ....S CHECKED="" I $$OPENEDNOW(HB) S CHECKED=" checked=""checked"" "
 ....I '$G(%ARG("PRINT")) D
 .....W " <td align=""center"" ><input type=""checkbox"" id=""chk"_HB_""" "_CHECKED_" onClick=""ClickChkBox('"_SHHB_"','"_HB_"')"" ></td>"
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
TOTALOPENED ;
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
 D PUT^%W3DEB("W4LSMHB-SUBMIT","PRM=PRM")
 ;
 N WHO,DATSG,TMPCL,GLCLS
 D TMPCL,GLCLS
 ;
 S DATSG=$ZD($H,"DD.MM.YY")
 N N,N1
 S N="" F  S N=$O(@TMPCL@(N)) Q:N=""  D
 .S N1="" F  S N1=$O(@TMPCL@(N,N1)) Q:N1=""  D
 ..K @GLCLS@(N,N1)
 L  ;
 K @TMPCL
 Q 1
 ;
TRSTYLE ;
 W "<tr style=""background-color:"_$S($G(VD)="TZ":"pink",$$ARM(LK0)=1:"lightblue",$$ARM(LK0)=2:"lightyellow",1:"white")_""""
 Q
 ;
OPENEDNOW(HB) ;
 N VD S VD="H"
 I HB<0 S VD="TZ",HB=-HB
 D TMPCL
 I $D(@TMPCL@(VD,HB)) Q 1
 Q 0
 ;
GLCLS ;
 D GLCLS^W4SGMHB
 Q
 ;
TMPCL ;
 S TMPCL=$$^W4MAIN("TMPCL")
 Q
 ;
BUTTONS ;
 Q:$G(%ARG("PRINT"))
 W "<tr>",!
 W " <td colspan=""6"" align=""center"">",!
  W " <table><tr>",!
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
 I HB<0 S VD="TZ",HB=-HB
 K @TMPCL@(VD,HB)
 Q 1
 ;
OPEN(PRM) ;
 N HB,VD
 D TMPCL
 S HB=$P(PRM,";")
 S VD="H"
 I HB<0 S VD="TZ",HB=-HB
 S @TMPCL@(VD,HB)=""
 Q 1
