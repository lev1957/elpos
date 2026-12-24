W4CBHB(LKH,NOMCB,SHOW) ; [ 29.01.26 12:45 ] [ 04.02.24 15:34 ] [ 10.06.20 11:53 ] 
 D DR
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 W "<br />",!
 I $$PRINT!$G(SHOW) S ETEK=1
 ;
 I $G(ETEK)!$$PRINT D
 .W "<span dir="""_$$^%W1DIR_""" style=""color:black;font-size:"_$$^W3FSZ_""">"_$$^%W1DICT("APP2RECEIPTNMB")_" "_NOMCB_"</span>",!
 ;
 I '$G(ETEK),'$$PRINT D
 .W "<span dir="""_$$^%W1DIR_""" style=""color:red;font-size:"_$$^W3FSZ(12)_";font-weight:bold"">"_$$^%W1DICT("SIGNINVOICE2PAY")_"</span>",!
 W "<br />",!
 W "<br />",!
 ;
 D INVOICESLIST
 ;
 W "</div>",!
 ;
 ;;I 'SHHB D  Q
 .W "<script>",!
 .W " Back()",!
 .W "</script>",!
 ;
 W "<br />",!
 ;
 I '$$PRINT^W4LCBCR D
 .W "<div id=""divbut"" align=""center"">"
 .W "<table dir="""_$$^%W1DIR_""" width=""30%"" border=""0"" cellspacing=""0"">",!
 .W "<tr>",!
 . W " <td>",!
 .  I '$G(ETEK) D
 .  . D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("SUBMIT"),"Submit('"_LKH_"','"_NOMCB_"','0')","color:green",",,,100")
 .  I $G(ETEK) D
 .  . D ROUNDBUT^%W1JS("Print",$$^%W1DICT("PRINT"),"Print()","color:green",",,,100")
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
 W "<table border=""0""  width=""80%"" cellspacing=""0"" dir="""_$$^%W1DIR_""">",!
 W "  <tr>",!
 S TOT=$J($$TOT^W4LCBCR(NOMCB),DR,DR),TOTPAID=$J($$TOTALPAID(NOMCB),DR,DR)
 W "  <td width=""18%""><b>"_$$^%W1DICT("TOTALINRECEIPT")_" : </b></td>",!
 W "  <td id=""totalcb"" "_$$STYLEBLACK_" >"_$J(TOT,DR,DR)_"</td>",!
 W "  <td width=""16%""><b>"_$$^%W1DICT("TOTALPAID")_" : </b></td>",!
 W "  <td id=""totalpaid"" "_$$STYLEBLACK_">"_TOTPAID_"</td>",!
 W "  <td width=""10%""><b>"_$$^%W1DICT("BALANCE")_" : </b></td>",!
 W "  <td id=""itracb"" "_$$STYLEBLACK_" >"_$J(TOT-TOTPAID,DR,DR)_"</td>",!
 W "</tr>",!
 W "</table>",!
 ;
 W "<br />",!
 ;
 W "<span style=""color:black;font-size:"_$$^W3FSZ(14)_""">"_$$^%W1DICT("INVOICESLIST")_"</span>",!
 ;
 W "<table width=""80%"" cellspacing=""0"" dir="""_$$^%W1DIR_""">",!
  W "<tr><td "_$$INV^%W1ALIGN_" >"
   W $$^%W1DICT("SIGNALL")
   W $$NBSP^%L1FRM(2)
   W "<input type=""checkbox"" id=""sgnall"" onClick=""SignAll(this)"" >",!
  W "</td>"
  W "</tr>",!
 W "</table>",!
 ;
 W "<table id=""listinvoices"" border=""1""  width=""80%"" cellspacing=""0"" dir="""_$$^%W1DIR_""">",!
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
 W "    "_$$^%W1DICT("PAIDBEFORE")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("PAIDINRECEIPT")
 W "   </th>",!
 W "   <th>",!
 W "    "_$$^%W1DICT("BALANCE")
 W "   </th>",!
 I '$G(ETEK) D
 .W "   <th>",!
 .W "    "_$$^%W1DICT("PAY")
 .W "   </th>",!
 W "  </tr>",!
 ;
 N KLIN D KLIN
 N GLHB D GLHB
 ;
 S SHHB=0
 I '$G(ETEK) D
 .N N,LK,LK0,A
 .N VD F VD="TZ","H","HI" D
 ..S N="" F  S N=$O(@KLIN@(VD,N)) Q:N=""  D
 ...S LK0=$G(^(N)),LK=$P(LK0,"+"),LK=$P(LK,"W"),LK=$P(LK,"^")
 ...I LK=LKH D SHOWINVC(N,VD,LK0)
 ;
 I $G(ETEK) D
 .D GLCBHB,KLIN
 .N HB,A,N,W4HSB,VD
 .S N="" F  S N=$O(@GLCBHB@(NOMCB,N)) Q:N=""  D
 ..S VD="H",HB=N
 ..S HB=$$VDHB(N)
 ..D ^W4HSBGET(HB,VD) Q:$D(W4HSB)<10
 ..S SHHB=SHHB+1
 ..S LK0=$G(@KLIN@(VD,HB))
 ..D TRSTYLE
 ..W " >",!
 ..W " <td " D SHOWINVOICE(N,LK0) W ">&nbsp;&nbsp;&nbsp;"_N_$$HBHI(VD,LK0)_"</td>"
 ..W " <td " D SHOWINVOICE(N,LK0) W ">&nbsp;&nbsp;"_W4HSB("TODATE")_"</td>",!
 ..W " <td dir=""LTR"" "_$$^%W1ALIGN D SHOWINVOICE(N,LK0) W ">&nbsp;"_$J(W4HSB("TOT"),DR,DR)_"</td>",!
 ..I '$G(W4HSB("PAID")),$$PAIDCB(NOMCB,HB) S W4HSB("PAID")=$$PAIDCB(NOMCB,HB)
 ..W " <td dir=""LTR"" "_$$^%W1ALIGN D SHOWINVOICE(N,LK0) W ">&nbsp;"_$J(W4HSB("PAID")-$$PAIDCB(NOMCB,HB),DR,DR)_"</td>",!
 ..W " <td dir=""LTR"" "_$$^%W1ALIGN D SHOWINVOICE(N,LK0) W ">&nbsp;<span id=""paid"_N_""" style=""color:black"">"_$J($$PAIDCB(NOMCB,N),DR,DR)_"</span></td>",!
 ..W " <td dir=""LTR"" "_$$^%W1ALIGN D SHOWINVOICE(N,LK0) W ">&nbsp;<span id=""itrahb"_N_""">"_$J(W4HSB("TOT")-W4HSB("PAID"),DR,DR)_"</span></td>",!
 ..W "</tr>",!
 ;
 W " </table>",!
 Q
 ;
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
 W " style=""cursor:pointer"" "
 ;
 I $E($$SPA^%L1FRM(N))="[" D  Q  ; -- HI
 .W " onClick=""ShowArmInvoice('"_$$CLRHI(N)_"HI','"_LK_"',self,'','0')"" "
 ;
 I '$$ARM(LK0) W " onClick=""ShowInvoice('"_N_"','"_LK_"','ifr')"""
 ;
 I $$ARM(LK0)=1 D
 .W " onClick=""ShowArmInvoice('"_N_"','"_LK_"','ifr')"""
 ;
 I $$ARM(LK0)=2 D
 .W " onClick=""ShowItemsInvoice('"_N_"','"_LK_"','ifr')"""
 Q
 ;
 ;
STYLEBLACK(STAM) ;
 Q " style=""color:black;font-weight:bold;text-align:right"""
 ;
TOTALPAID(NOMCB) ;
 I '$G(NOMCB) Q 0
 D GLCBHB N N,SUM S SUM=0
 S N="" F  S N=$O(@GLCBHB@(NOMCB,N)) Q:N=""  D
 .S SUM=SUM+$G(^(N))
 Q SUM
 ;
PAIDCB(NOMCB,NOMHB) ;
 I '$G(NOMCB) Q 0
 D GLCBHB
 Q +$G(@GLCBHB@(NOMCB,NOMHB))
 ;
GLCBHB ;
 S GLCBHB=$$^W4GL("P1CHB")
 Q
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
PUT(PRM) ;
 D DR
 N GLCBHB D GLCBHB,KLIN,GLHB,GLHBY,GLHBW
 N STRING,LKH,NOMCB,STR,I
 S (STRING,LKH)=$P(PRM,";")
 S NOMCB=$P(PRM,";",2) I NOMCB D CLR(NOMCB)
 I 'NOMCB D
 .S NOMCB=$$PUT^W4LCBCR(STRING_";"_$$GETP^%W1PRM("TZ"))
 .D PUT^%W1PRM("MKRYD",NOMCB_"CB")
 I 'NOMCB Q "RECEIPTNUMBERISWRONG"
 I 'LKH Q "CUSTOMERNUMBERISWRONG"
 ;
 S STR=$P(PRM,";",3,$L(PRM,";")-1)
 D PUT^%W3DEB("W4CBHB-PUT","LKH=LKH & NOMCB=NOMCB & STR=STR")
 N SSUM S SSUM=0
 ;
 L +@GLCBHB@(NOMCB):2
 ;
 F I=1:1:$L(STR,";") D
 .N A,HB,SUM
 .S A=$P(STR,";",I)
 .S HB=$P(A,"~")
 .S SUM=$P(A,"~",2)
 .I HB?.P Q
 .S SSUM=SSUM+SUM
 .N HBKL,VD S HBKL=HB,VD="H"
 .S HBKL=$$VDHB(HB)
 .
 .N ARM S ARM=$$ARM(@KLIN@(VD,HBKL))
 .I VD="TZ" S ARM=-ARM
 .
 .I 'ARM D
 ..N SUMO S SUMO=$P($G(@GLHB@(LKH,HB)),"\",5)
 ..S NCBO=$P($G(@GLHB@(LKH,HB)),"\",6)
 ..Q:'SUM
 ..L +@GLHB@(LKH,HB):1
 ..S $P(@GLHB@(LKH,HB),"\",5)=SUMO+SUM
 ..S $P(@GLHB@(LKH,HB),"\",6)=$S($L(NCBO):NCBO_",",1:"")_NOMCB
 ..D ^%S3GLSV(GLHB_"("""_LKH_""","""_HB_""")",$$^W4FGIB)
 ..L -@GLHB@(LKH,HB)
 .;
 .I ARM=1!(ARM=-1) D
 ..N SUMO S SUMO=$P($G(@GLHBY@(LKH,VD,HBKL)),"\",5)
 ..S NCBO=$P($G(@GLHBY@(LKH,VD,HBKL)),"\",6)
 ..Q:'SUM
 ..L +@GLHBY@(LKH,VD,HBKL):1
 ..S $P(@GLHBY@(LKH,VD,HBKL),"\",5)=SUMO+SUM
 ..S $P(@GLHBY@(LKH,VD,HBKL),"\",6)=$S($L(NCBO):NCBO_",",1:"")_NOMCB
 ..D ^%S3GLSV(GLHBY_"("""_LKH_""","""_VD_""","""_HBKL_""")",$$^W4FGIB)
 ..L -@GLHBY@(LKH,VD,HBKL)
 .
 .I ARM=2!(ARM=-2) D
 ..I ARM=-2,HBKL'["Z" S HBKL=HBKL_"Z"
 ..S NOM=$$NOM^W4DOC(HBKL) Q:'NOM
 ..N SUMO S SUMO=$P($G(@GLHBW@(NOM)),"\",19)
 ..S NCBO=$P($G(@GLHBW@(NOM)),"\",20)
 ..Q:'SUM
 ..L +@GLHBW@(NOM):1
 ..S $P(@GLHBW@(NOM),"\",19)=SUMO+SUM
 ..S $P(@GLHBW@(NOM),"\",20)=$S($L(NCBO):NCBO_",",1:"")_NOMCB
 ..D ^%S3GLSV(GLHBW_"("_NOM_")",$$^W4FGIB)
 ..L -@GLHBW@(NOM)
 .
 .S @GLCBHB@(NOMCB,HB)=SUM_$S(ARM:"",1:"+")
 ;
 N TOT S TOT=$$TOT^W4LCBCR(NOMCB)
 S @GLCBHB@(NOMCB)=LKH_"\"_$$DAT^W4LCBCR(NOMCB)_"\"_$J(TOT,DR,DR)_"\"_$J(SSUM,DR,DR)_"\"_$J(TOT-SSUM,DR,DR)
 ;
 D ^%S3GLSV(GLCBHB_"("""_NOMCB_""")",$$^W4FGIB)
 L  ;
 Q NOMCB
 ;
 ;
TRSTYLE ;
 W "<tr style=""background-color:"_$S($G(VD)="TZ":"pink",$G(VD)="HI":"lightgreen",$$ARM(LK0)=1:"lightblue",$$ARM(LK0)=2:"lightyellow",1:"white")_""""
 Q
 ;
CLR(NOMCB) ;
 N LK0,SUM,ARM,LK0,LK,VD,HB,HBKL,NOM,NCBO
 ;
 N GLCBHB,KLIN,GLHB,GLHBY,GLHBW
 D GLCBHB,KLIN,GLHB,GLHBY,GLHBW
 ;
 S HB="" F  S HB=$O(@GLCBHB@(NOMCB,HB)) Q:HB=""  D
 .S SUM=+$G(@GLCBHB@(NOMCB,HB))
 .S VD="H",HBKL=HB
 .S HBKL=$$VDHB(HB)
 .S LK0=$G(@KLIN@(VD,HBKL)) Q:'LK0 NCBO
 .S ARM=$$ARM(LK0)
 .S LK=$$LK^W4LHB(LK0)
 .I 'ARM D
 ..L +@GLHB@(LK,HBKL):1
 ..S $P(@GLHB@(LK,HBKL),"\",5)=$P($G(@GLHB@(LK,HBKL)),"\",5)-SUM
 ..S NCBO=$P($G(@GLHB@(LK,HBKL)),"\",6)
 ..S $P(@GLHB@(LK,HBKL),"\",6)=$$CLRNCB(NCBO,NOMCB)
 ..L -@GLHB@(LK,HBKL)
 .I ARM=1!(ARM=-1) D
 ..L +@GLHBY@(LK,VD,HBKL):1
 ..S $P(@GLHBY@(LK,VD,HBKL),"\",5)=$P($G(@GLHBY@(LK,VD,HBKL)),"\",5)-SUM
 ..S NCBO=$P($G(@GLHBY@(LK,VD,HBKL)),"\",6)
 ..S $P(@GLHBY@(LK,VD,HBKL),"\",6)=$$CLRNCB(NCBO,NOMCB)
 ..L -@GLHBY@(LK,VD,HBKL)
 .I (ARM=2)!(ARM=-2) D
 ..I ARM=-2,HBKL'["Z" S HBKL=HBKL_"Z"
 ..S NOM=$$NOM^W4DOC(HBKL) Q:'NOM
 ..L +@GLHBW@(NOM):1
 ..S $P(@GLHBW@(NOM),"\",19)=$P($G(@GLHBW@(NOM)),"\",19)-SUM
 ..S NCBO=$P($G(@GLHBW@(NOM)),"\",20)
 ..S $P(@GLHBW@(NOM),"\",20)=$$CLRNCB(NCBO,NOMCB)
 ..L -@GLHBW@(NOM)
 .K @GLCBHB@(NOMCB,HB)
 Q
 ;
CLRNCB(NCBO,NOMCB) ;
 N NCBO1,NCBO2
 S NCBO1=","_NCBO_","
 S NCBO2=","_NOMCB_","
 S NCBO=$P(NCBO1,NCBO2,1)_$P(NCBO1,NCBO2,2)
 I $E(NCBO)="," F  S NCBO=$E(NCBO,2,$L(NCBO)) Q:$E(NCBO)'=","
 I $E(NCBO,$L(NCBO))="," D
 .F  S NCBO=$E(NCBO,1,$L(NCBO)-1) Q:$E(NCBO,$L(NCBO))'=","
 Q NCBO
 ;
VDHB(HB) ;
 I HB<0 S VD="TZ",HB=-HB
 I $E(HB)="[" S VD="HI",HB=$$CLRHI(HB)
 Q HB
 ;
CLRHI(HB) ;
 Q +$TR(HB,"[] ","")
 ;
HBHI(VD,LK) ; 
 I VD="HI" Q ""
 S LK=$$^W4CLRLK(LK)
 I $G(W4HSB("HBHI"))="" Q ""
 N HBHI S HBHI=""
 N HI,HIJ,J S HI=$G(W4HSB("HBHI"))
 ;
 F J=1:1:$L(HI,",") D
 .S HIJ=$P(HI,",",J)
 .S HBHI=HBHI_"<span style=""color:green;font-size:"_$$^W3FSZ(8)_""" "
 .S HBHI=HBHI_" onClick=""ShowArmInvoice('"_HIJ_"HI','"_LK_"')"">"_HIJ_"</span>"
 .I J<$L(HI,",") S HBHI=HBHI_","
 I HBHI'="" Q " ["_HBHI_"]"
 Q ""
 ;
PRINT(STAM) ; 
 Q $$PRINT^W4LCBCR 
 ;
SHOWINVC(N,VD,LK0) ; 
 D ^W4HSBGET(N,VD) Q:$D(W4HSB)<10
 I '$G(NOMCB),$G(W4HSB("TOT"))<($G(W4HSB("PAID"))+.1),$G(W4HSB("TOT"))>0 Q
 I '$G(NOMCB),$G(W4HSB("TOT"))>($G(W4HSB("PAID"))-.1),$G(W4HSB("TOT"))<0 Q
 I '$G(NOMCB),$$^W4CLOSED(VD,N) Q
 N HB S HB=N I HB>0&(VD="TZ") S HB=-HB
 I VD="HI",$G(W4HSB("HBHI")) Q
 I VD="HI" S HB="["_N_"]"
 I $G(NOMCB),$J(W4HSB("TOT"),1,1)=$J(W4HSB("PAID"),1,1),'$$PAIDCB(NOMCB,HB) Q
 S SHHB=SHHB+1
 D TRSTYLE
 W " >",!
 W " <td " D SHOWINVOICE(+HB,LK0) W ">&nbsp;&nbsp;&nbsp;"_HB_$$HBHI(VD,LK0)_"</td>"
 W " <td " D SHOWINVOICE(+HB,LK0) W ">&nbsp;"_W4HSB("TODATE")_"</td>",!
 W " <td " D SHOWINVOICE(+HB,LK0) W ">&nbsp;"_$J(W4HSB("TOT"),DR,DR)_"</td>",!
 N PAIDBF S PAIDBF=$G(W4HSB("PAID"))-$$PAIDCB(NOMCB,HB)
 I PAIDBF<0 S PAIDBF=0
 W " <td " D SHOWINVOICE(+HB,LK0) W ">&nbsp;"_$J(PAIDBF,DR,DR)_"</td>",!
 W " <td " D SHOWINVOICE(+HB,LK0) W ">&nbsp;<span id=""paid"_HB_""" style=""color:black"">"_$$PAIDCB(NOMCB,HB)_"</span></td>",!
 W " <td " D SHOWINVOICE(+HB,LK0) W ">&nbsp;<span id=""itrahb"_HB_""">"_$J(W4HSB("TOT")-W4HSB("PAID"),DR,DR)_"</span></td>",!
 S CHECKED="" I $G(NOMCB),$$PAIDCB(NOMCB,HB) S CHECKED=" checked=""checked"" "
 W " <td align=""center"" ><input type=""checkbox"" id=""chkbox"_HB_""" "_CHECKED_" onClick=""ClickChkBox(this,'"_HB_"')"" ></td>"
 W "</tr>",!
 Q
 ;
DR ; 
 S DR=1 
 Q 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
