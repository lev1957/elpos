W4VVHBMS ; [ 03.07.25 09:41 ] [ 04.06.25 10:33 ] [ 05.12.24 13:31 ] 
 N (JB,%ARG,%REM)
 ;
 I $$VVOD D
 .S MK("HB")=1
 .S MK("HBMAS")=2
 ;
 I '$$VVOD D
 .S MK("HB")=1
 .S MK("CUSTTZ")=2
 .S MK("OPRTRTZ")=3
 ;
 D PUT^%W1PRM("VIRTKB",1)
 ;
 W "<div dir="""_$$^%W1DIR_""" align=""center"" >",!
 D ^%W1HD("HBMASAUTH")
 ;
 W "<p></p>",!
 ;;W "<p>&nbsp;</p>",!
 W "<table>",!
 ;
 W "<tr>"
  W "<td>"
   W "<span>"_$$^%W1DICT("CHOICEKINDOFINVOICE")_"</span>"_$$NBSP^%L1FRM(5)
   W "<select id=""coddoc"" onChange=""OnChangeSel()"">",!
    W "<option value=""HMK"">"
     W $$^%W1DICT("INVOICERECEIPT")
    W "</option>"
    W "<option value=""H"">"
     W $$^%W1DICT("INVOICE")
    W "</option>"
    W "<option value=""TZ"">"
     W $$^%W1DICT("DEBINVOICE2CUST")
    W "</option>"
   W "</select>",!
  W "</td>"
 W "</tr>",!
 ; 
 W "<tr><td>&nbsp;</td></tr>",!
 ;
 ;
 W "<tr>"
  W "<td>"
    W "<span>"_$$^%W1DICT("INVOICENUMBERNOTORDER!")_"</span><BR><BR>"
   D ^W4BUTTON("list","ERRORHBMASLIST","ErrorHbMasList()","color:darkpink")
   W "<BR><BR>"
   D INP("HB")
   W $$NBSP^%L1FRM(2)
   D ^W4BUTTON("show","SHOW","ShowInvoice()","color:blue")
  W "</td>"
 W "</tr>",!
 ;
 W "<tr><td id=""infhb"" style=""color:green"">&nbsp;</td></tr>",!
 ;
 W "<tr>",!
  W "<td>"
  ;
  I '$$VVOD D
  . W "<span>"_$$^%W1DICT("CUSTBUSINESSID")_"</span><BR>"
  . D INP("CUSTTZ") W "<BR><BR>"
  . W "<span>"_$$^%W1DICT("OPRTRTZ")_"</span><BR>"
  . D INP("OPRTRTZ")
  ;
  I $$VVOD D
  . W "<span>"_$$^%W1DICT("HBMAS9")_"</span><BR><BR>"
  . D INP("HBMAS")
 W "</tr>",!
 ;
 W "</table>",!
 ;
 W "<p></p>",! 
 ;
 W "<div id=""divbut"" align=""center"">",!
  D ^W4SBMBCK
 W "</div>",!
 ;
 W "<p></p>",!
 ;
 I '$$VVOD D
 .W "<p>"
 . W "<span>"_$$^%W1DICT("DORESULT")_"</span><BR><BR>"
 . W "<input id=""hbmasres"" readonly=""readonly"" size=""50"" style=""text-align:center"" >",!
 .W "</p>"
 .
 .W "<span>"_$$^%W1DICT("HBMAS9")_"</span><BR><BR>"
 .W "<input id=""HBMAS"" readonly=""readonly"" size=""9"">",!
 .W "</div>",!
 Q
 ;
 ;
INP(ID) ;
 N K,SCRN
 I $$VVOD S SCRN="W4VVHBMS"
 E  S SCRN="W4VVHBM1"
 S K=$G(MK(ID))
 W "<input type=""text"" id="""_ID_""" "
 N ONFOC S ONFOC="this.style.backgroundColor='lightyellow';ShowVirtKB(this,'"_SCRN_"','N','9',"_K_")"
 I ID="HBMAS",$$VVOD S ONFOC=ONFOC_";OnChangeHb()"
 I ID="HB"!(ID="CUSTTZ")!(ID="OPRTRTZ") S ONFOC=ONFOC_";OnChnHb()"
 W "onFocus="""_ONFOC_""" "
 ;
 I ID="OPRTRTZ" D
 .W " value="""_$$OPRTRTZ^W4HSBGET_""" "
 ;
 W " onChange=""OnInput('"_ID_"')"" "
 ;;W " onKeyUp=""OnKeyUpHb('"_ID_"')"" "
 W " onBlur =""this.style.backgroundColor='white';this.setSelectionRange(0,0)"" "
 W "style=""font-size:"_$$^W3FSZ(22)_""" size=""9"" >"
 Q
 ;
 ;
SBM(PRM) ;
 N (JB,%ARG,%REM,PRM)
 S CODDOC=$P(PRM,";")
 S HB=$P(PRM,";",2)
 S TZ=$P(PRM,";",3)
 S VVOD=$P(PRM,";",4)
 S HBMAS=$P(PRM,";",5)
 S OPRTRTZ=$P(PRM,";",6)
 ;
 I 'HB Q "INVALIDINVOICENUMBER"
 ;
 I CODDOC="HMK",'$D(@$$^W4GL("P1HB")@(HB)) Q "INVOICENOTEXIST"
 I CODDOC'="HMK" D ^W4HSBGET(HB,CODDOC) I $D(W4HSB)<10 Q "INVOICENOTEXIST"
 ;
 I TZ S @$$^W4GL("W4HBMAS")@(CODDOC,HB,"VATLK")=TZ
 I OPRTRTZ S @$$^W4GL("W4HBMAS")@(CODDOC,HB,"OPRTRTZ")=OPRTRTZ
 ;
 S ER=""
 ;
 I VVOD,$L(HBMAS)<9 Q "HBMAS9MIN"
 ;
 I VVOD D  Q "OK"
 .S @$$^W4GL("W4HBMAS")@(CODDOC,HB)=HBMAS
 ;
 S HBMAS=$$GETNOM^W4HBMAS(HB,CODDOC)
 I HBMAS K @$$^W4GL("W4HBMAS")@(CODDOC,HB,"ERROR") Q "OK"
 ;
 I CODDOC="HMK" D  G END
 .S HZM=$P($G(@$$^W4GL("P1HB")@(HB)),"\")
 .I 'HZM S ER="ORDERNUMBERNOTFOUND" Q
 .D HBMAS^W4MKR(HZM,HB)
 .S ER="OK"
 ;
 D HBMAS^W4LHBNEW(HB,CODDOC)
 S ER="OK"
END Q ER
 ;
 ;
VVOD() ;
 Q +$G(%ARG("VVOD"))
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
