W4HSBYVW ; [ 25.11.24 11:51 ] [ 07.05.24 07:28 ] [ 01.05.24 12:19 ] 
 N (JB,%ARG,%REM)
 I $$^W4NOBACK S %ARG("SHOW")=1
 N NOM S NOM=$G(%ARG("NOM"))
 I 'NOM S ER="INVALIDINVOICENUMBER" G MSGER
 S KLIN=$$^W4GL("KLIN")
 S W4HSBYVW=""
 ;
 S NOM0=NOM
 S CODDOC=$$CODDOC^W4HSBYAD
 I $TR(NOM,"1234567890","")="H"!($TR(NOM,"1234567890","")="HY")!($TR(NOM,"1234567890","")="HBW") D
 .S CODDOC="H",%ARG("VD")="H",NOM=+NOM
 ;
 I $TR(NOM,"1234567890","")="HI" D
 .S CODDOC="HI",%ARG("VD")="HI",NOM=+NOM
 ;
 ;;W "CODDOC="_CODDOC_"  NOM="_NOM,!
 I '$D(@KLIN@(CODDOC,NOM)) S ER="INVOICENOTEXIST" G MSGER
 ;
 S LK0=$G(^(NOM)) I LK0["+" Q
 S LKH=$$LK^W4LHB(LK0)
 ;;W "LKH="_LKH_" ARG(LKH)="_$G(%ARG("LKH")),!
 I $G(%ARG("LKH")),LKH'=%ARG("LKH") D  Q
 .W "<script>",!
 .W "MsgA(""CUSTOMNUMBERISWRONG"")",!
 .W "</script>",!
 I LKH="" S ER="INVOICENOTEXIST" G MSGER
 S STRING=LKH
 ;
 D GLHB
 S A=$G(@$$GLHBN(NOM0))
 ;;W "A="_A_" NOM="_NOM,!
 I A="" S ER="INVOICENOTEXIST" G MSGER
 ;
 S DAT=$$^%L1DC($P(A,"\",4),1)
 ;
 D ^W4KOTHSB(NOM,LKH,DAT,$$VD^W4HSBYAD)
 ;
 D GETHSB(CODDOC,NOM0)
 ;
 W "<br>",!
 D DAF1(NOM)
 ;
 D
 .S TEMPL=$$^W4MAIN("TEMPL")
 .N N,I,A S I=0
 .S N="" F  S N=$O(^KLIN(CODDOC,NOM,LKH,N)) Q:N=""  S A=$G(^(N)) D
 ..S I=I+1
 ..S @TEMPL@(I)=N_"\"_LKH_"\"_$$LKH^W4L(LKH)_"\"_$ZD($P(A,"\",2),"DD.MM.YY")_"\"_$P(A,"\",4)_"\"_$J($P(A,"\"),2,2)
 ;
 D ^W4HSBGET(NOM,CODDOC)
 ;
 I $$HI,$G(W4HSB("HBHI")) D
 .W $$^%W1DICT("INVOICETXLIST")_" : "_W4HSB("HBHI")
 .W "&nbsp;&nbsp;"
 I $$HI D
 .W $$^%W1DICT("INVOICEBALANCE")_" : "_$J(W4HSB("TOT")-W4HSB("HBHITOT"),2,2)
 .W "&nbsp;&nbsp;"
 .W $$^%W1DICT("ITRA2PAY")_" : "_$J(W4HSB("TOT")-W4HSB("PAID"),2,2)
 .W !,"<br><br>",!
 ;
 I '$$HI,$G(W4HSB("HBHI")) D
 .W $$^%W1DICT("DEALINVOICE")_" : "
 .N HI S HI=W4HSB("HBHI")
 .W "<span onClick=""ShowArmInvoice('"_HI_"HI','"_LKH_"','ifr')"" style=""cursor:pointer"" >"
 . W HI
 .W "</span>",!
 .W !,"<br><br>",!
 ;
 D DIVSIGN^W4LHBVW
 ;
 I '$$PRINT D
 .D DIVBUT
 .D TBLCOPY
 ;
 ;;I $$PRINT D DIVSIGN^W4LHBVW
 I $$HI,$G(W4HSB("HBHI")) D
 .W "<p style=""page-break-before:always"">",!
 .D SHOWHBTAX(LKH,NOM)
 ;
 Q
 ;
 ;
MSGER ;
 W "<script>",!
 W "MsgA('"_ER_"');",!
 W " Back()",!
 W "</script>",!
 Q
 ;
 ;
TD W "<td width=""30%"">"
 Q
 ;
DAF1(NOM) ;
 D DAF1^W4HSBYAD(NOM)
 Q
 ;
GLHB D GLHB^W4HSBYAD
 Q
GLHBN(NOM) Q $$GLHBN^W4HSBYAD(NOM)
 ;
SUMHZ(NOM,LKH) ;
 N HZ,SUM
 S HZ="",SUM=0
 F  S HZ=$O(@KLIN@($$CODDOC^W4HSBYAD,NOM,LKH,HZ)) Q:HZ=""  S SUM=SUM+$G(^(HZ))
 Q SUM
 ;
GETHSB(CODDOC,NOM) ; --> CMNT(),BFTAX(),AFTAX(),SHUM,LMAM,MAM,STRING
 ;;Q:'$G(NOM)
 N I,J,A,B,KLIN,LKH,LK0
 I '$G(NOM) S STRING=$G(%ARG("LKH")) G GETHSB1
 S KLIN=$$^W4GL("KLIN")
 S LK0=$G(@KLIN@(CODDOC,+NOM))
 S STRING=$$LK^W4LHB(LK0)
GETHSB1 ;
 K CMNT,BFTAX,AFTAX,SHUM,LMAM,MAM,BFMAM
 N COPYSUM S COPYSUM=+$G(%ARG("COPYSUM"))
 N %ARG S %ARG("VD")=$S(CODDOC="TZ":"HBZ",1:CODDOC)
 S (SHUM,LMAM,MAM)=0
 S I="" F  S I=$O(@$$GLHBN(NOM)@(I))  Q:I=""  I I D
 .S B=$G(^(I))
 .S CMNT(I)=$P(B,"\",2)
 .S BFTAX(I)=$P(B,"\"),LMAM=LMAM+BFTAX(I)
 .I 'COPYSUM D
 ..S AFTAX(I)=$P(B,"\",3)
 .I COPYSUM D
 ..S AFTAX(I)=$J(BFTAX(I)*(100+$G(@$$^W4PRM@("MAM")))*.01,2,2)
 .S SHUM=SHUM+AFTAX(I)
 ;
 S BFMAM=LMAM
 ;
 N HD S HD=$G(@$$GLHBN(NOM))
 S MAM=$P(HD,"\",3)
 S AHMAM=$P(HD,"\",11)
 I HD="" S AHMAM=$G(@$$^W4PRM@("MAM"))
 S DISCPRC=$P(HD,"\",12)
 I HD="",$G(STRING) S DISCPRC=$$AH^W4L(STRING)
 S DISCA=$P(HD,"\",13)
 S DISCNIS=$P(HD,"\",14)
 S DMSH=$P(HD,"\",15)
 S SHUMTDI=$P(HD,"\",2)
 S IGUL=$P(HD,"\",10)
 S SHUMTD=SHUMTDI-IGUL
 ;
 I COPYSUM D
 .S AHMAM=$J($G(@$$^W4PRM@("MAM")),2,2)
 .S SHUMTD=LMAM*(100+AHMAM)*.01
 .S SHUMTD=(SHUMTD*(100-DISCPRC)*.01)-DISCNIS+DMSH
 .S IGUL=0,SHUMTDI=SHUMTD
 .I '$$^W4NOIGUL D
 ..S IGUL=$J($J(SHUMTD,0,0)-$J(SHUMTD,2,2),2,2)
 ..S SHUMTDI=$J($J(SHUMTD,0,0),2,2)
 .S MAM=$J(SHUMTDI*AHMAM/(100+AHMAM),2,2)
 Q
 ;
 ;
TBLCOPY ;
 N WD,WD1 S WD=55,WD1=30
 I $D(W4DOC) S WD=42,WD1=38
 W "<br>",!
 I $$MAILMKR D  Q
 . W "<input type=""button"" id=""printmail"" value="""_$$^%W1DICT("PRINT")_"""  onClick=""Print()"" style=""color:green"" >"
 ;
 W "<table width="""_WD_"%"" id=""tblcopy"" border=""0"" style=""visibility:hidden"" dir="""_$$^%W1DIR_""" width=""35%"" border=""0"" cellspacing=""0"">",!
  W "<tr>"
   N COPY S COPY=$$^%W1DICT("INVOICE2DATE")
   I $G(%ARG("NUMBER"))["T" S COPY=$$^%W1DICT("DLVDOC2DATE")
   W "<td width="""_WD1_"%"">"_COPY_"</td>",!
   ;
   W "<td>"
     W $$^W4SELDAT($$^%L1DC($H,1))
   W "</td>"
   ;
   I '$D(W4DOC) D
   .W "<td width=""27%"" >"
   .  W $$^%W1DICT("COPYSUMTOO")
   .  W "<input type=""checkbox"" id=""copysum"" >"
   .W "</td>"
   ;
   N NOM1 S NOM1=$$NOM1(NOM)
   W "<td>"
     D ROUNDBUT^%W1JS("Do",$$^%W1DICT("DO"),"DoCopy('"_NOM1_"')","color:green",",,,100")
   W "</td>"
  W "</tr>"
 W "</table>",!
 Q  ;
 ;
 ;
PRINTCSR(PRM) ;
 N (JB,%ARG,%REM,PRM)
 S NUMBER=$P(PRM,";")
 S ETEK='$P(PRM,";",2)
 S CODDOC=$P(PRM,";",3)
 I NUMBER<0 S NUMBER=-NUMBER
 ;
 D GETHSB(CODDOC,NUMBER)
 ;
 I CODDOC="H" S VD="HY"
 I CODDOC="TZ" S VD="HBZ"
 I CODDOC="HI" S VD="HI"
 S %ARG("VD")=VD
 ;
 D ^W4HSBGET(NUMBER,CODDOC)
 S STRING=$G(W4HSB("LKH")) I 'STRING Q -1
 D KOT^W4KOTHSB ;
 D GETKOT^W4KOTHSB(STRING,NUMBER,VD)
 D DOPKOT^W4KOTHSB(STRING)
 ;
M K %L1SCPC
 ;
 I 'ETEK D
 .S $P(@$$^W4GL("KLF")@(STRING,CODDOC,NUMBER),"\",7)=$ZD($H,"DD.MM.YY 24:60")
 .I $G(TZ),'$$TZ^W4L(STRING) D PUT^W4L(STRING,TZ,"TZ")
 ;
 S %L1SCPC(3)=NUMBER
 I $G(@$$^W4PRM@("ITRA")) S %L1SCPC(44)=": melyzl dxzi",%L1SCPC(17)=""
 I '$G(@$$^W4PRM@("ITRA")) S %L1SCPC(44)="",%L1SCPC(17)=""
 ;
 S %L1SCPC(1)="qn zipeayg"
 I CODDOC="TZ" S %L1SCPC(1)="iekif qn zipeayg"
 ;
 S %L1SCPC(2)=MYKTV
 D ^W4MDPPC I $G(PRINT)<0 Q -2
 ;
 D ^W4PCESEK(MYNAME,4,GWPC,$G(%MDP("B")),$G(%MDP("N")))
 ;
 S %L1SCPC(5)=$G(W4HSB("TODATE"))
 S %L1SCPC(7)=STRING
 S %L1SCPC(8)=LKHNAME
 ;
 S SIGN=1
 I CODDOC="TZ" S SIGN=-1
 ;
 S LMAM=$G(W4HSB("LMAM"))*SIGN
 S MAM=$G(W4HSB("MAM"))*SIGN
 S TOT=$G(W4HSB("TOT"))*SIGN
 ;
 S %L1SCPC(11)=DISCPRC
 S %L1SCPC(12)=$J(DISCA,2,2)
 S %L1SCPC(13)=$J(DISCNIS,2,2)
 S %L1SCPC(14)=$J(DMSH,2,2)
 ;
 S %L1SCPC(15)=$J(IGUL,2,2)
 S %L1SCPC(16)=$J(LMAM,2,2)
 S %L1SCPC(18)=$J(MAM,2,2)
 S %L1SCPC(19)=$J(TOT,2,2)
 ;
 S %L1SCPC(24)=$G(W4HSB("HBMAS"))_" : d`vwd 'qn"
 I $$USSUM^W4HBMAS($G(W4HSB("LMAM"))),'$G(W4HSB("HBMAS")) D
 .S %L1SCPC(24)="ef zipeayg oiba zeneyz qn zekpl oi`"
 ;
 S %L1SCPC(71)=MYTEL
 S %L1SCPC(74)=$$FUNC^%UCASE(MYEMAIL)
 S %L1SCPC(77)=MYESEK
 ;
 S %L1SCPC(73)=LKHKTV
 S %L1SCPC(75)=LKHTEL
 ;
 S %L1SCPC(79)=""
 I ETEK S %L1SCPC(79)=$G(W4HSB("ISSUETIME"))_" : xewn zwtd onf"
 S PRATIM=$G(@$$GLHBHRN^W4HSBYAD(NUMBER))
 ;
 S %L1SCPC(80)=$$TZ^W4L(STRING)
 ;
 I '$$PRV^W4HSBYAD(NUMBER) D
 .N PRT S PRT=$J(PRATIM,100)
 .S %L1SCPC(70)=$E(PRT,51,100)
 .S %L1SCPC(30)=$E(PRT,1,50)
 ;
 I 'ETEK S %L1SCPC(78)="xewn"
 E  S %L1SCPC(78)=" wzrd"
 ;
 S TMPPC=$$^W4MAIN("TMPSCPC")
 D GLHB
 K @TMPPC
 N SUMLF S SUMLF=0
 N SUMM S SUMM=0
 F I=1:1 Q:'$D(@GLHB@(NUMBER,I))  D
 .N ST S ST=$G(^(I))
 .
 .S ST=$J($P(ST,"\",1),2,2)_"\"_$P(ST,"\",2)_"\"_$J($P(ST,"\",3),2,2)
 .S SUMLF=SUMLF+$P(ST,"\",1)
 .S SUMM=SUMM+$P(ST,"\",3)
 .S @TMPPC@(I)=ST
 ;
 S %L1SCPC(9)=$J(SUMLF,2,2)
 S %L1SCPC(10)=$J(SUMM,2,2)
 ;
 I $$^W4PCMK("TZK1")'="OK" Q -3
 I 'ETEK S ETEK=1 G M
 ;
 Q 1
 ;
 ;
LINESPACE ;
 W "<tr><td colspan='5'>&nbsp;</td></tr>"
 Q 
 ; 
DIVBUT ;
 I $$MAIL Q
 I $$MAILMKR Q
 ;
 W "<div id=""divbut"" align=""center"">"
 D ^W4EMAIL(LKH,+NOM,$S($G(%ARG("VD"))="HBZ":"HBZ",1:"HY"),96)
 ;
 W "<table dir="""_$$^%W1DIR_""" width=""96%"" border=""0"" cellspacing=""0"">",!
  I '$$HI D
  .I $G(W4HSB("HBHI")) D  Q
  .. W "<tr>" D DELDEAL(+NOM,W4HSB("HBHI")) W "</tr>"
  .. D LINESPACE
  .
  .D LINESPACE
  .W "<tr>"
  . D ASC2DEAL(LKH,+NOM)
  .W "</tr>",!
  .D LINESPACE
  ;
  W "<tr>"
   W "<td>"
     D ROUNDBUT^%W1JS("Submit",$$^%W1DICT("PRINT"),"PrintAndBack('0')","color:green",",,,80")
   W "</td>"
   ;;W "<td>&nbsp;</td>"
   ;
   I $$CSR^W4LCBCR D
   .W "<td>"
   .  D ROUNDBUT^%W1JS("SubmitCSR",$$^%W1DICT("PRINTCSR"),"PrintAndBack('1')","color:green",",,,160")
   .W "</td>"
   .W "<td>&nbsp;</td>"
   ;
   I '$$VIEWONLY^W3PRM,'$G(%ARG("SHOW")),$$HB,$$GETP^%W1PRM("VD")'="HBZ",$G(W4HSB("TOT"))>0 D
   .N NOM1 S NOM1=$$NOM1(NOM)
   .W "<td>"
   .  N C2N S C2N="COPY2NEWINVOICE"
   .  I $$HI S C2N="COPY2NEWDEALINVOICE"
   .  D ROUNDBUT^%W1JS("Copy",$$^%W1DICT(C2N),"Copy2NewInvoice('"_NOM1_"')","color:darkblue",",,,180")
   .W "</td>"
   .I '$$^W4NOBACK D
   ..W "<td>&nbsp;</td>"
   .
   .I $$HI D
   ..I $G(W4HSB("HBHI")) Q
   ..W "<td>"
   ..  D ROUNDBUT^%W1JS("CPHI2HB",$$^%W1DICT("CPHI2HB"),"Copy2NewInvoice('"_+NOM_"','HI2HB')","color:blue",",,,180")
   ..W "</td>"
   ..I $G(W4HSB("PAID")) Q
   ..I '$G(W4HSB("TOT")) Q
   ..W "<td id=""deliska"" >"
   ..  D ROUNDBUT^%W1JS("DELETE",$$^%W1DICT("CANCEL"),"DelIska('"_+NOM_"')","color:red",",,,200")
   ..W "</td>"
   .
   ;
   I $G(W4HSB("TOT"))>0,'$G(W4HSB("PAID")) D
   .W "<td>"
   .  D ROUNDBUT^%W1JS("Pay",$$^%W1DICT("PAY"),"Pay('"_NOM_"','"_LKH_"','"_$G(W4HSB("TOT"))_"')","color:blue",",,,80")
   .W "</td>"
   ;
   ;
   I '$$^W4NOBACK D
   .W "<td>&nbsp;</td>"
   .W "<td>"
   .  D ROUNDBUT^%W1JS("Back",$$^%W1DICT("BACK"),"Back()","color:red",",,,80")
   .W "</td>"
   ;
   W "<td>&nbsp;</td>"
   ;
  W "</tr>",!
 W "</table>",!
 ;
 ;;D CRNEWMAIL^W4EMAIL(LKH,3)
 ;
 W "</div>",!
 Q
 ;
 ;
PRINT(STAM) ;
 Q ($G(%ARG("PRINT"))!$$MAIL)
 ;
MAIL(STAM) ;
 Q $G(%ARG("MAIL"))
 ;
HB(STAM) ;
 I $G(%ARG("VD"))="H"!($$GETP^%W1PRM("VD")="H")!($$GETP^%W1PRM("VD")="") Q 1
 I $$HI Q 1
 Q 0
 ;
HI(STAM) ;
 I $G(%ARG("VD"))="HI"!($TR($G(%ARG("NOM")),"1234567890","")="HI") Q 1
 Q 0
 ;
NOM1(NOM) ;
 N NOM1 S NOM1=+NOM I $G(%ARG("VD"))="HI" S NOM1=NOM_"HI"
 Q NOM1
 ;
 ;
SHOWHBTAX(LKH,HINOM) ;
 W "<div dir="""_$$^%W1DIR_""" align=""center"">",!
 D
 .W " <span style=""color:black;font-size:"_$$^W3FSZ(14)_""">"_$$^%W1DICT("DEALINVOICEAPPX",HINOM)_"</span><br>",!
 .
 .W " <span style=""color:black;font-size:"_$$^W3FSZ(12)_""">"_$$^%W1DICT("INVOICETXLIST")_"</span>"
 .I $$^W4ISCDLK($G(LKH)) D
 ..W " <br><span style=""color:black;font-size:"_$$^W3FSZ(12)_""">"_LKH_" "_$$H2U^%L1FRM($$LKH^W4L(LKH))_"</span><br><br>"
 ;
 W "<table id=""TblInvcList"" dir="""_$$^%W1DIR_""" width=""40%"" border=""1"" cellspacing=""0"">",!
 W "<tr>"
  W "<th>"_$$^%W1DICT("INVOICETX")_"</th>"
  W "<th>"_$$^%W1DICT("DATE")_"</th>"
  W "<th>"_$$^%W1DICT("SUM")_"</th>"
 W "</tr>",!
 ;
 N SHB,SHUM,HB,LHB
 S SHB=0,SHUM=0
 S LHB=$G(W4HSB("HBHI"))
 ;
 N W4HSB
 ;
 N I F I=1:1:$L(LHB,",") D
 .S HB=$P(LHB,",",I) Q:HB=""
 .D ^W4HSBGET(HB,"H")
 .N TOT S TOT=$G(W4HSB("TOT")) Q:'TOT
 .W "<tr onClick=""ShowArmInvoice('"_HB_"','"_LKH_"','ifr')"" style=""cursor:pointer"" >"
 .W " <td>"_$$RKV(HB)_"</td>"
 .W " <td>"_$$RKV($G(W4HSB("TODATE")))_"</td>"
 .W " <td dir=""LTR"" align=""right"">"_$$RKV(TOT,"N")_"</td>"
 .S SHUM=SHUM+TOT,SHB=SHB+1
 .W "</tr>",!
 ;
 W "<tr style=""font-weight:bold"">"
  W "<td>"_$$^%W1DICT("TOTALINVOICESTX")
   W " : <span style=""color:black;font-size:"_$$^W3FSZ(12)_""">"_SHB_"</span>"
  W "</td>"
  W "<td "_$$INV^%W1ALIGN_">"_$$^%W1DICT("TOTAL")_"&nbsp;</td>"
  W "<td dir=""LTR"" "
   W "style=""color:black;font-size:"_$$^W3FSZ(12)_";text-align:right"">"
   W $$RKV(SHUM,"N")
  W "</td>"
 W "</tr>",!
 W "</table>",!
 W "</div>",!
 Q
 ;
RKV(VL,PR) ;
 I $G(VL)="" Q "&nbsp;"
 I $G(PR)="H" Q $$H2U^%L1FRM(VL)
 I $G(PR)["N" Q $S(VL<0!(PR="NZ"):"<span style=""color:red"">",1:"")_$J(VL,2,2)_$S(VL<0!(PR="NZ"):"</span>",1:"")
 Q VL
 ;
ASC2DEAL(LKH,HB) ;
 N LK,N,TMPHI,W4HSB,I,A,HI,DAT,SUM
 S TMPHI=$$^W4MAIN("TMPHI") K @TMPHI
 D ^W4HSBGET(HB,"H") S SUM=$G(W4HSB("TOT"))
 N DTHB S DTHB=$G(W4HSB("DT"))
 K W4HSB
 ;
 S I=0
 S N="" F  S N=$O(@KLIN@("HI",N)) Q:N=""  D
 .S LK=$G(^(N)) I LK'=LKH Q
 .D ^W4HSBGET(N,"HI")
 .I (","_$G(W4HSB("HBHI"))_",")[(","_HB_",") Q
 .I $G(W4HSB("DT"))>DTHB Q
 .I '($G(W4HSB("TOT"))-$G(W4HSB("HBHITOT"))) Q
 .;;I $G(W4HSB("TOT"))-$G(W4HSB("HBHITOT"))<SUM Q
 .S I=I+1,@TMPHI@(I)=N_"\"_$G(W4HSB("TOT"))_"\"_$G(W4HSB("HBHITOT"))_"\"_$G(W4HSB("TODATE"))
 ;
 I $D(@TMPHI)<10 Q
 ;
 W "<td colspan=""2"">"
  ;;W $$^%W1DICT("DEALINVOICESLIST")_" "
  W "<select id=""asc2deal"">",!
  W "<option value="""">-- "_$$H2U^%L1FRM("jeiyl dwqr zipeayg xga")_" --</option>",!
   F I=1:1 Q:'$D(@TMPHI@(I))  D
   .S A=$G(^(I))
   .S HI=$P(A,"\"),DAT=$P(A,"\",4)
   .W "<option value="""_HI_""">"
   .  W HI_" [ "_DAT_" ]  "_$$H2U^%L1FRM("mekq")_" : "_$J($P(A,"\",2),2,2)_" "_$$H2U^%L1FRM("dxzi")_" : "_$J($P(A,"\",2)-$P(A,"\",3),2,2)
   .W "</option>",!
  W "</select>",!
 W "&nbsp;"
 W "</td>"
 W "<td>"
  D ROUNDBUT^%W1JS("showdeal",$$^%W1DICT("SHOWDEAL"),"ShowDeal()","color:green",",,,100")
 W "</td> "
 W "<td> ",!
  N PROC S PROC="Asc2Deal('"_+NOM_"')"
  D ROUNDBUT^%W1JS("ascdeal",$$^%W1DICT("ASC2DEAL"),PROC,"color:green",",,,100")
 W "</td>",!
 K @TMPHI
 Q
 ;
 ;
SBMASC2DEAL(PRM) ;
 N LK,HB,HI,GLHB,GLHI,W4HSB,SUM,HITOT,HBHI,SUM
 S LK=$P(PRM,";")
 S HB=$P(PRM,";",2)
 S HI=$P(PRM,";",3)
 ;
 D ^W4HSBGET(HB,"H")
 S SUM=$G(W4HSB("TOT"))
 ;
 S GLHI=$$^W4GL("KLF")_"(LK,""HI"","""_HI_""")"
 S GLHB=$$^W4GL("KLF")_"(LK,""H"","""_HB_""")"
 ;
 N HD S HD=$G(@GLHI)
 K W4HSB
 ;
 D ^W4HSBGET(HI,"HI")
 ;
 S HBHI=$G(W4HSB("HBHI"))
 S HITOT=$G(W4HSB("HBHITOT"))
 I $L(HBHI),$E(HBHI,$L(HBHI))'="," S HBHI=HBHI_","
 S HBHI=HBHI_HB
 S HITOT=HITOT+SUM
 ;
 S $P(@GLHI,"\",22)=HBHI
 S $P(@GLHI,"\",23)=HITOT
 S $P(@GLHB,"\",22)=HI
 ;
 N NCB S NCB=$P($G(@GLHI),"\",6)
 I NCB D
 .I $G(W4HSB("TOT"))>0,W4HSB("TOT")>W4HSB("PAID") Q
 .N PYHI S PYHI=$G(@$$^W4GL("P1CHB")@(NCB,"["_HI_"]"))
 .K @$$^W4GL("P1CHB")@(NCB,"["_HI_"]")
 .S @$$^W4GL("P1CHB")@(NCB,HB)=PYHI
 ;
 Q 1
 ;
 ;
HICHK(PRM) ;
 N SUM,W4HSB
 N HB S HB=$P(PRM,";")
 N HI S HI=$P(PRM,";",2)
 D ^W4HSBGET(HB,"H")
 S SUM=$G(W4HSB("TOT"))
 K W4HSB
 D ^W4HSBGET(HI,"HI")
 N ITRA S ITRA=$G(W4HSB("TOT"))-$G(W4HSB("HBHITOT"))
 I ITRA'<SUM Q "OK"
 Q $J(SUM,2,2)_"<>"_$J(ITRA,2,2)
 ;
DELDEAL(MOM,HI) ;
 W "<td>"
  D ROUNDBUT^%W1JS("deldeal",$$^%W1DICT("DELLINK2DEAL"),"DelLink2Deal('"_+NOM_"','"_HI_"')","color:red",",,,180")
 W "</td> "
 Q
 ;
SBMDELDEAL(HB) ;
 N W4HSB,HBHI
 D ^W4HSBGET(HB,"H")
 N LK S LK=$G(W4HSB("LKH")) Q:'LK "CUSTOMNOTDEFINED"
 N SUM S SUM=$G(W4HSB("TOT"))
 N HI,GLHI,GLHB
 S HI=+$G(W4HSB("HBHI")) Q:'HI "DEALNOTDEFINED"
 ;
 S GLHI=$$^W4GL("KLF")_"(LK,""HI"","""_HI_""")"
 S GLHB=$$^W4GL("KLF")_"(LK,""H"","""_HB_""")"
 ;
 K W4HSB
 D ^W4HSBGET(HI,"HI")
 ;
 S HBHI=$G(W4HSB("HBHI"))
 N HBHI1 S HBHI1=","_HBHI_","
 I HBHI1'[(","_HB_",") Q "NOTINVOICETODELETE"
 S HBHI1=$P(HBHI1,","_HB_",")_$P(HBHI1,","_HB_",",2)
 ;
 I $E(HBHI1)="," S HBHI1=$E(HBHI1,2,$L(HBHI1))
 I $E(HBHI1,$L(HBHI1))="," S HBHI1=$E(HBHI1,1,$L(HBHI1)-1)
 ;
 S $P(@GLHI,"\",22)=HBHI1
 S $P(@GLHI,"\",23)=$G(W4HSB("HBHITOT"))-SUM
 ;
 S $P(@GLHB,"\",22)=""
 ;
 N NCB S NCB=$P($G(@GLHI),"\",6)
 I NCB D
 .I $G(W4HSB("TOT"))>0,W4HSB("TOT")>W4HSB("PAID") Q
 .N PYHI S PYHI=$G(@$$^W4GL("P1CHB")@(NCB,HB))
 .S @$$^W4GL("P1CHB")@(NCB,"["_HI_"]")=PYHI
 .K @$$^W4GL("P1CHB")@(NCB,HB)
 Q 1
 ;
DELISKA(NOM) ;
 N I,I1,I2,J,B,CMNT,BFTAX,AFTAX S I1=""
 S I="" F  S I=$O(@$$GLHBN(NOM)@(I))  Q:I=""  I I S I1=I
 ;
 S I="" F  S I=$O(@$$GLHBN(NOM)@(I))  Q:I=""  I I'>I1 D
 .S B=$G(^(I))
 .S CMNT=$P(B,"\",2)
 .S BFTAX=$P(B,"\")
 .S AFTAX=$P(B,"\",3)
 .S I2=I1+I
 .S @$$GLHBN(NOM)@(I2)=-BFTAX_"\"_CMNT_"\"_-AFTAX
 ;
 F J=1,2,3,10,12,13,14,15 S $P(@$$GLHBN(NOM),"\",J)=0
 N STRING S STRING=$$LK^W4STRING("HI",+NOM)
 D PUT^%W1PRM("LHBCUR",NOM_";"_STRING)
 Q 1
 ;
 ;
MAILMKR(STAM) ;
 Q $G(%ARG("MKRYD"))
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
