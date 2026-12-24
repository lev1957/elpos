W4MAILPR ; [ 11.12.25 12:31 ] [ 28.06.22 11:22 ] [ 25.02.20 05:10 ] 
 ;--- INPUT - DAT1,DAT2
 N (JB,%ARG,%REM)
 ;
 I '$G(%ARG("MEDAT")),'$G(%ARG("ADDAT")) D ASK Q
 ;
 S LKH=$G(%ARG("LKH"))
 ;
 S MEDAT=$G(%ARG("MEDAT"))
 S ADDAT=$G(%ARG("ADDAT"))
 S MEDT=$$^%L1DC(MEDAT,3)
 S ADDT=$$^%L1DC(ADDAT,3)
 ;
 D FRM(MEDT,ADDT,LKH)
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",! 
  D DIVBUT
  D KOT
  D VW
  D DIVBUT
 W "</div>",!
 ;
 Q
 ;
 ;
ASK ;
 W "<div id=""divask"" align=""center"">"
 W "<br />",!
 W "<table dir="""_$$^%W1DIR_""" width="""_$$WDTBL_"%"" border=""0"" cellspacing=""0"">",!
  W "<tr>"
   W " <td width=""25%"">"
    W "<table dir="""_$$^%W1DIR_""" width=""100%"">",!
     D ASKLKH
    W "</table>",!
   W "</td>"
   W " <td dir=""LTR"">"
    D ^%W1DAT("MEDAT",+$H,"<b>&nbsp;"_$$^%W1DICT("FROMDATE")_"&nbsp;</b>")
   W "</td>"
   W " <td dir=""LTR"">"
    D ^%W1DAT("ADDAT",+$H,"<b>&nbsp;"_$$^%W1DICT("TODATE")_"&nbsp;</b>")
   W "</td>"
   W "<td width=""2%"">&nbsp;</td>",!
   W " <td>"
    D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("SUBMIT"),"Submit()","color:green",",,,100")
   W "</td>"
   W "<td>&nbsp;</td>"
   W "<td>"
    D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,100")
   W " </td>"
  W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
ASKLKH ;
  W "<tr>"
     W "<td> "
      W $$^%W1DICT("CUSTCODE")
     W "</td>",!
     W "  <td>"
      S FIND="Find('custcd','custcd','LKH','30%','120px','40%','70%','0')"
      W "<input type=""text"" tabindex=""1"" id=""custcd""  maxlength=""14"" size=""10"" onClick=""this.select()"" onChange="""_FIND_""">",!
      W "&nbsp;<img id=""filter"" src=""w3filter.jpg"" onClick="""_FIND_""" >",!
     W "  </td>",!
  W "</tr>",!
 Q
  ;
VRM S VRM=$$^W4MAIN("VRM")
 Q
 ;
 ;
HDSTYLE(STAM) ;
 Q " style=""color:brown;font-weight:bold"""
 ;
DIVBUT ;
 W "<div id=""divbut"">"
 W "<br />",!
 W "<table dir="""_$$^%W1DIR_""" width=""30%"" border=""0"" cellspacing=""0"">",!
  W "<tr>"
   W " <td>"
    D ROUNDBUT^%W1JS("Print",$$^%W1DICT("PRINT"),"Print()","color:green",",,,100")
   W "</td>"
   W "<td>&nbsp;</td>"
   W "<td>"
    D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,100")
   W " </td>"
  W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
FRM(MEDT,ADDT,LKH) ;
 ;;S @$$^W4GL("W4EMPROT")@($$^W4DZ,NOM_"VD"_VD,EMAIL)=$H_";"_$ZSY_";"_PRM
 N (JB,%ARG,MEDT,ADDT,LKH)
 D VRM K @VRM
 S GLPROT=$$^W4GL("W4EMPROT")
 F DT=MEDT:1:ADDT D
 .S NOM="" F  S NOM=$O(@GLPROT@(DT,NOM)) Q:NOM=""  D
 ..I $G(%ARG("NOM")),+$$SPA^%L1FRM(NOM)'=+$$SPA^%L1FRM(%ARG("NOM")) Q
 ..S EMAIL="" F  S EMAIL=$O(@GLPROT@(DT,NOM,EMAIL)) Q:EMAIL=""  D
 ...S A=$G(^(EMAIL))
 ...S FILE=$P(A,"<>",2),A=$P(A,"<>")
 ...S IND=$P(A,";")
 ...S RES=$P(A,";",2)
 ...S IND=$P(IND,",")_$TR($J($P(IND,",",2),5)," ",0)
 ...S VD=$P($P(A,";",6),"^")
 ...S NOM1=NOM
 ...I VD="HMK",$G(@$$^W4ORD@(+NOM,"ETHB")) S NOM1=$G(@$$^W4ORD@(+NOM,"ETHB"))
 ...S LK=$$LK(VD,NOM1)
 ...S LK1=$P(LK,";",2)
 ...S LK=$P(LK,";")
 ...I $G(LKH),$TR(LK,"-","")'=$TR(LKH,"-","") Q
 ...S @VRM@(IND)=LK_";"_LK1_";"_VD_";"_+NOM1_";"_EMAIL_";"_FILE_";"_RES
 Q
 ;
 ;
LK(VD,NOM) ;
 N LK,LK1
 S (LK,LK1)=""
 S NOM=+NOM
 I VD="H"!(VD="HB")!(VD="HY") D
 .S LK=$G(@$$^W4GL("KLIN")@("H",NOM))
 .S LK=$$^W4CLRLK(LK)
 .S LK1=$$LKH^W4L(LK)
 ;
 I VD="HZ"!(VD="HZMH"),$D(@$$^W4ORD@(NOM)) D
 .S LK=$$LKHN^W4HZMST(NOM) Q:LK=""
 .S LK1=$$LKH^W4L(LK)
 ;
 I VD="HMK" I $D(@$$^W4GL("P1HB")@(NOM))#2 D
 .S HZ=$P($G(@$$^W4GL("P1HB")@(NOM)),"\") Q:'HZ
 .S LK=$$LKHN^W4HZMST(HZ)
 .S LK1=$$LKH^W4L(LK)
 ;
 I VD="CB"!(VD="TZ") D
 .S LK=$G(@$$^W4GL("KLIN")@(VD,NOM)) Q:LK=""
 .S LK=$$^W4CLRLK(LK)
 .S LK1=$$LKH^W4L(LK)
 ;
 Q LK_";"_LK1
 ;
 ;
VD1(VD) ;
 N VD1 S VD1=""
 I VD="H"!(VD="HB")!(VD="HY") S VD1="qn zipeayg"
 I VD="TZ"!(VD="HBZ") S VD1="iekif zipeayg"
 I VD="HMK" S VD1="dlaw/qn zipeayg"
 I VD="HZ" S VD1="dpnfd"
 I VD="HZMH" S VD1="xign zrvd"
 I VD="CB" S VD1="dlaw"
 Q VD1
 ;
 ;
KOT ;
 W "<br>",!
 W "<table width="""_$$WD_""" >",!
  W "<tr>"
   W "<td width=""25%"" "_$$^%W1ALIGN_">"
    W $$^%W1DICT("DOCNUMBER")_"&nbsp;"
    W "<input type=""text"" id=""numdoc"" onClick=""this.select()"" size=""8"" value="""_$G(%ARG("NOM"))_""" />"
    W "&nbsp;"
    D ^W4BUTTON("find","FIND","ShowProt()")
   W "</td>",!
   W "<td style=""font-size:"_$$^W3FSZ(14)_""" >"
    W $$^%W1DICT("MAILSENDINGPROTOCOL",MEDAT_"<>"_ADDAT)
   W "</td>",!
   W "<td width=""15%"">"
    W "&nbsp;"
   W "</td>",!
  W "</tr>",!
  W "</table>",!
 W "<br>",!
 Q
 ;
VW ;
 D VRM
 W "<table width=""96%"" "
 W ">",!
 W " <tr>" 
  W "<th>"_$$^%W1DICT("MAILTIME")_"</th>",! 
  W "<th>"_$$^%W1DICT("CUSTOMNUMBER")_"</th>",! 
  W "<th>"_$$^%W1DICT("CUSTOMNAME")_"</th>",! 
  W "<th>"_$$^%W1DICT("KINDOFDOCUMENT")_"</th>",! 
  W "<th>"_$$^%W1DICT("DOCNUMBER")_"</th>",! 
  W "<th>"_$$^%W1DICT("EMAIL")_"</th>",!
  W "<th>"_$$^%W1DICT("FILE")_"</th>",! 
  W "<th>"_$$^%W1DICT("RESULT")_"</th>",! 
 W " </tr>" 
  ;
  S N="" F  S N=$O(@VRM@(N)) Q:N=""  D
  .S A=$G(^(N))
  .S LK=$P(A,";")
  .S LK1=$$H2U^%L1FRM($P(A,";",2))
  .S VD=$P(A,";",3)
  .S VD1=$$H2U^%L1FRM($$VD1(VD))
  .S NOM=+$P(A,";",4)
  .S EMAIL=$P(A,";",5)
  .S FILE=$P(A,";",6)
  .S RES=$P(A,";",7)
  . 
  .W "<tr id=""tr"_N_""" "
  .W ">"
  . W "<td "
  .   W " id=""td"_N_""" "
  . W ">"
  .  S TM=$E(N,1,5)_","_+$E(N,6,10)
  .  W $ZD(TM,"DD.MM.YY  24:60")
  . W "</td>",!
  .
  . W "<td>" 
  .  W LK
  . W "</td>" 
  .
  . W "<td>" 
  .  W LK1
  . W "</td>" 
  .
  . W "<td>" 
  .  W VD1
  . W "</td>" 
  .
  . W "<td " 
  .  W " style=""cursor:pointer"" "
  .  W " onClick=""ShowDoc('"_N_"');"_$$VWDOC(VD,NOM,LK)_""" "
  . W ">"
  .  W NOM
  . W "</td>" 
  .
  . W "<td>" 
  .  W EMAIL
  . W "</td>" 
  .
  . N ADR S ADR="./"_$$GETP^%W1PRM("MSD")_"/"_FILE
  . W "<td " 
  . I $L(FILE) D
  ..  W " style=""cursor:pointer"" "
  ..  W " onClick=""ShowFile('"_ADR_"','"_N_"')"" "
  . W ">"
  .   I $L(FILE) W $$^%W1DICT("SHOW")
  .   I '$L(FILE) W "&nbsp;"
  . W "</td>" 
  .
  . W "<td>" 
  .  W $$H2U^%L1FRM($S(RES:RES_" d`iby",1:"dglvda xcey"))
  . W "</td>" 
  .W "</tr>",!
 W "</table>",!
 Q
 ;
 ;
VWDOC(VD,NOM,LKH)
 N LK S LK=LKH
 I VD="H"!(VD="HB")!(VD="HY") D
 .S LK=$G(@$$^W4GL("KLIN")@("H",NOM))
 .I LK["+" S VD="HB"
 .E  S VD="HY"
 ;
 I VD="TZ"!(VD="HBZ") D
 .S LK=$G(@$$^W4GL("KLIN")@("TZ",NOM))
 .I LK["+" S VD="HBZ"
 .E  S VD="TZ"
 ;
 I VD="HZ"!(VD="HZMH"),$D(@$$^W4ORD@(NOM)) Q "ShowOrd('"_NOM_"')"
 I VD="HMK",$D(@$$^W4GL("P1HB")@(NOM))#2 Q "ShowOrd('"_+$P($G(@$$^W4GL("P1HB")@(NOM)),"\")_"')"
 ;;I VD="HMK",$$^W4ELPOS Q "ShowOrd('"_NOM_"')"
 I VD="HB" Q "ShowInvoice('"_NOM_"','"_LKH_"','ifr')"
 I VD="HY" Q "ShowArmInvoice('"_NOM_"','"_LKH_"','ifr','0','1')"
 I VD="TZ" Q "ShowArmInvoice('"_NOM_"','"_LKH_"','ifr','1','1')"
 I VD="HBZ" Q "ShowInvoice('"_NOM_"TZ','"_LKH_"','ifr')"
 I VD="CB" Q "ShowReceipt('"_NOM_"','"_LKH_"','ifr')"
 Q ""
 ;
WDTBL(STAM) ; 
 I $$1024^W4WDSCR Q 100 
 Q 84 
 ;
WD() ; 
 I $$^W4TABLET=2 Q "98%"
 I $$1024^W4WDSCR Q "90%"
 Q "80%" 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
