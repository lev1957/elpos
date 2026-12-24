W4DLVNO(MEDAT,ADDAT) ; [ 30.09.26 11:30 ] [ 29.09.26 18:11 ] [ 25.01.26 12:59 ] 
 N (JB,%ARG,%REM,MEDAT,ADDAT)
 I $G(%ARG("SHOW"))=0 Q
 D ^%W1ARG
 D PUT^%W1PRM("KINDDAT",1)
 ;
 S TKFO=30.5*$G(%ARG("TKFO"))\1
 ;
 S KIOSK=$$NMBKSK^W4KIOSKO
 D CRVRM(MEDAT,ADDAT,JB)
 ;
 D ^W4DLVNX
 ;
 W "<div align=""center"" dir="""_$$^%W1DIR_""" width=""100%"" >",!
 ;
 D OPTBL 
  W "<tr>"
   W "<td width=""12%"">",!
    S FL="W4DLVNON"_$$^W4MYDVN
    S FLCSV=$$DIRWEB^%W1PCEX_FL_".csv"
    W "<a href="""_FLCSV_"""><img src=""w3excel.png"" > "_FL_".csv</a>",!
   W "</td>",!
   W "<td width=""88%"" >"
    W "&nbsp;"
   W "</td>"
  W "</tr>"
 W "</table>",!
 ;
 D OPTBL2,OPTBL1
 ;
 S VRM=$$^W4MAIN("VRM")
 ;
 S RZ=40,II=0,K=0
 ;
 S N="" F  S N=$O(@VRM@(N)) Q:N=""  D
 .I MINORDS,$G(@VRM@(N,"QN"))<MINORDS Q
 .N A S A=$G(^(N))
 .N LK S LK=$E(N,11,30)
 .S LK=$$SPA^%L1FRM(LK)
 .S II=II+1,K=K+1
 .
 .I II>RZ D
 ..W "</table>",!
 ..I $G(%ARG("PRINT")) D PGBREAK
 ..I '$G(%ARG("PRINT")) W "<p>&nbsp;</p>",!
 ..D OPTBL,OPTBL1
 ..S II=1 
 .
 .N LKH1,KTV,PHONES,EMAIL
 .S LKH1=$P(A,"~")
 .S KTV=$P(A,"~",2)
 .S PHONES=$P(A,"~",3)
 .S EMAIL=$P(A,"~",4)
 .
 .I LKH1="" S LKH1=$$LKH^W4L(LK)
 .I KTV="" S KTV=$$KTVM^W4L(LK)
 .S KTV=$$KTV(KTV)
 .I PHONES="" S PHONES=$$TELB^W4L(LK) I PHONES="" S PHONES=$$PELE^W4L(LK)
 .I EMAIL="" S EMAIL=$$EMAIL^W4L(LK)
 .
 .W "<tr>"
 . W "<td style=""color:grey;font-size:"_$$^W3FSZ(8)_""">"_K_"</td>" 
 . W "<td>"_LK_"</td>" 
 . W "<td>"_$$H2U^%L1FRM(LKH1)_"</td>"
 . W "<td>"_$$H2U^%L1FRM(KTV)_"</td>"
 . W "<td>"_PHONES_"</td>"
 . W "<td>"_EMAIL_"</td>"
 . W "<td>"_$G(@VRM@(N,"QN"))_"</td>"
 .W "</tr>",!
 ;
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
CRVRM(METRH,ADTRH,JB) ;
 N (JB,%ARG,METRH,ADTRH,TKFO,MINORDS,MAXORDS)
 S GLORD=$$^W4ORD
 S MEDT=$$^%L1DC(METRH,3)
 S ADDT=$$^%L1DC(ADTRH,3)
 S MEDTO=MEDT-TKFO
 S ADDTO=MEDT-1
 N GL S GL=$$^W4REF
 N VRM
 S VRM=$$^W4MAIN("VRM")
 K @VRM
 ;
 F DT=MEDTO:1:ADDTO D VIB(DT)
 ;
 F DT=MEDT:1:ADDT D
 .N ORD S ORD="" F  S ORD=$O(@$$^W4REF@(DT,ORD)) Q:ORD=""  D
 ..I '$$HZM^W4MSL(ORD) Q
 ..S LK=$$NMB^W4HZMST(ORD) S:LK=$$NMBKSK^W4KIOSKO LK=$$TELB^W4HZMST(ORD) Q:'LK
 ..I '$$DEL^W4DEL(ORD),'$$^W4HZMH(ORD),$$TSHL^W4HZMST(ORD)'<0 K @VRM@(LK)
 ;
 N LK S LK="" F  S LK=$O(@VRM@(LK)) Q:LK=""  D
 .I $G(MINORDS),$G(@VRM@(LK,"QN"))<MINORDS K @VRM@(LK)
 ;
 N VRM1 S VRM1=$$^W4MAIN("VRM1") K @VRM1
 N LK S LK="" F  S LK=$O(@VRM@(LK)) Q:LK=""  D
 .N QN S QN=+$G(@VRM@(LK,"QN"))
 .S QNI=$J(10000000-QN,10)
 .M @VRM1@(QNI_$J(LK,11))=@VRM@(LK)
 ;
 K @VRM
 M @VRM=@VRM1
 K @VRM1
 Q
 ;
 ;
ASKSEL(VL)
 W "<select id=""TKFO"" name=""TKFO"" >",! 
  W "<option value=""3"" >"_$$^%W1DICT("3MONTHAGO")_"</option>",!
  W "<option value=""6"" >"_$$^%W1DICT("6MONTHAGO")_"</option>",!
  W "<option value=""12"">"_$$^%W1DICT("12MONTHAGO")_"</option>",!
 W "</select>",! 
 Q
 ;
MINORDS(VL)
 W $$^%W1DICT("QNMINORDS")_$$NBSP^%L1FRM(2)
 W "<select id=""MINORDS"" name=""MINORDS"" >",! 
  N I F I=1:1:50 D
  .W "<option"
  .I I=5 W " selected=""selected"" "
  .W ">"_I_"</option>",!
 W "</select>",! 
 Q
 ;
MAXORDS(VL)
 W $$^%W1DICT("QNMAXORDS")_$$NBSP^%L1FRM(2)
 W "<select id=""MAXORDS"" name=""MAXORDS"" >",! 
  N I F I=0:1:2000 D
  .W "<option"
  .I I=2000 W " selected=""selected"" "
  .W ">"_I_"</option>",!
 W "</select>",! 
 Q
 ;
TEL(TEL) ; 
 S TEL=$TR(TEL,"- ","") 
 I $E(TEL,1,3)=972 S TEL="0"_$E(TEL,4,20)
 I $E(TEL,1,4)="+972" S TEL="0"_$E(TEL,5,20) 
 I $E(TEL,1,2)="05" S TEL=$E(TEL,1,3)_"-"_$E(TEL,4,20)
 E  S TEL=$E(TEL,1,2)_"-"_$E(TEL,3,20) 
 Q TEL 
 ;
OPTBL ;
 S MEDT=$$^%L1DC(MEDAT,3)
 S ADDT=$$^%L1DC(ADDAT,3)
 S MEDTO=MEDT-TKFO
 S ADDTO=MEDT-1
 S MEDATO=$ZD(MEDTO,"DD.MM.YY")
 S ADDATO=$ZD(ADDTO,"DD.MM.YY")
 W " <span style=""font-size:"_$$^W3FSZ(16)_""">",!
  W $$^%W1DICT("CUSTOMLISTDLVNOT<>"_MEDAT_"<>"_ADDAT_"<>"_MEDATO_"<>"_ADDATO)
  W " </span>",!
 W " </span>",!
 W "<p></p>",!
 ;
 D OPTBL2
 Q
 ;
 ;
OPTBL1 ;
  W "<tr>"
   W "<th width=""2%"">"_$$^%W1DICT("NPP")_"</th>"
   W "<th width=""7%"">"_$$^%W1DICT("CUSTOMNUMBER")_"</th>"
   W "<th width=""15%"">"_$$^%W1DICT("CUSTOMNAME")_"</th>"
   W "<th width=""20%"">"_$$^%W1DICT("ADDRESS")_"</th>"
   ;;W "<th width=""8%"">"_$$^%W1DICT("CITY")_"</th>"
   W "<th width=""15%"">"_$$^%W1DICT("PHONES")_"</th>"
   ;;W "<th width=""8%"">"_$$^%W1DICT("FAX")_"</th>"
   W "<th width=""20%"">"_$$^%W1DICT("EMAIL")_"</th>"
   W "<th width=""10%"">"_$$^%W1DICT("QNORDSPER")_"</th>"
 W "</tr>"
 ;
 Q
 ;
 ;
OPTBL2 ;
 W "<table dir="""_$$^%W1DIR_""" width=""99%"" border=""0"" cellspacing=""0"">",!
 Q
 ;
PGBREAK ;
 W "<p style=""page-break-before:always"">",!
 Q
 ;
SCRIPT(DAT) ; 
 Q
 W "<script>",! 
  W "GetId(""wait"",parent.hd).innerHTML='"_DAT_"'",!
 W "</script>",! 
 Q 
 ;
 ;
GETRKV(ORD) ; 
 N KIOSK S KIOSK=$$NMBKSK^W4KIOSKO
 S LK=$$NMB^W4HZMST(ORD)
 S LK1=$$NAME^W4HZMST(ORD)
 S LK1=$$SPA^%L1FRM(LK1)
 ;;I LK1?.P!(LK2="TAW")!(LK2="TAKEAWAY") Q
 S ADR=$$KTVM^W4HZMST(ORD)
 S ADR=$$SPA^%L1FRM(ADR)
 S ADR=$$KTV(ADR)
 S TEL=$$SPA^%L1FRM($$TELB^W4HZMST(ORD))
 S TEL=$$TEL(TEL)
 I $G(KIOSK),TEL=KIOSK S TEL=""
 S PELE=$$SPA^%L1FRM($$PELE^W4HZMST(ORD))
 S PELE=$$TEL(PELE)
 I PELE,$TR(PELE,"-","")'=$TR(TEL,"-","") S TEL=TEL_$S($L(TEL):",",1:"")_PELE
 I TEL?.P!(TEL=KIOSK) Q
 S MAIL=$$SPA^%L1FRM($$EMAIL^W4HZMST(ORD))
 Q
 ;
 ;
VIB(DT) ;
 N ORD S ORD="" F  S ORD=$O(@$$^W4REF@(DT,ORD)) Q:ORD=""  D
 .I '$$HZM^W4MSL(ORD) Q
 .D GETRKV(ORD) Q:'LK
 .
 .S @VRM@(LK)=LK1_"~"_ADR_"~"_TEL_"~"_MAIL
 .S @VRM@(LK,"QN")=$G(@VRM@(LK,"QN"))+1
 Q
 ;
KTV(ADR) 
 I $TR(ADR,"., ","")="TAW"!(ADR="TAKE AWAY")!(ADR="TAKEAWAY")!(ADR="") Q "zgwl"
 Q ADR
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
