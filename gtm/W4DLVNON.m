W4DLVNON(MEDAT,ADDAT) ; [ 29.09.26 06:31 ] [ 25.01.26 12:59 ] [ 15.01.26 15:11 ] 
 N (JB,%ARG,%REM,MEDAT,ADDAT)
 I $G(%ARG("SHOW"))=0 Q
 D ^%W1ARG
 ;;D PUT^%W1PRM("KINDDAT",$G(%ARG("KINDDAT")))
 D PUT^%W1PRM("KINDDAT",1)
 I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))
 ;
 S TKFO=30.5*$G(%ARG("TKFO"))\1
 S ^BB("TKFO")=TKFO
 ;
 D CRVRM(MEDAT,ADDAT,JB)
 ;
 D ^W4DLVNNX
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
 S GLORD=$$^W4GL("W3ORD")
 S VRM=$$^W4MAIN("VRM")
 ;
 S RZ=40,II=0,K=0
 ;
 I '$G(%ARG("MSD")) D
 .S N="" F  S N=$O(@VRM@(N)) Q:N=""  D
 ..N A S A=$G(^(N))
 ..I MINORDS,$G(@VRM@(N,"QN"))<MINORDS Q
 ..S II=II+1,K=K+1
 ..
 ..I II>RZ D
 ...W "</table>",!
 ...I $G(%ARG("PRINT")) D PGBREAK
 ...I '$G(%ARG("PRINT")) W "<p>&nbsp;</p>",!
 ...D OPTBL,OPTBL1
 ...S II=1 
 ..
 ..N LK S LK=N
 ..N LKH1,KTV,PHONES,EMAIL,MSD
 ..S LKH1=$P(A,"~")
 ..S KTV=$P(A,"~",2)
 ..S PHONES=$P(A,"~",3)
 ..S EMAIL=$P(A,"~",4)
 ..
 ..I LKH1="" S LKH1=$$LKH^W3L(LK)
 ..I KTV="" S KTV=$$KTV^W3L(LK)
 ..I PHONES="" S PHONES=$$TELB^W3L(LK)
 ..I EMAIL="" S EMAIL=$$EMAIL^W3L(LK)
 ..
 ..W "<tr>"
 .. W "<td style=""color:grey;font-size:"_$$^W3FSZ(8)_""">"_K_"</td>" 
 .. W "<td>"_N_"</td>" 
 .. W "<td>"_$$H2U^%L1FRM(LKH1)_"</td>"
 .. W "<td>"_$$H2U^%L1FRM(KTV)_"</td>"
 .. W "<td>"_PHONES_"</td>"
 .. W "<td>"_EMAIL_"</td>"
 .. W "<td>"_$G(@VRM@(N,"QN"))_"</td>"
 ..W "</tr>",!
 ;
 ;
 I $G(%ARG("MSD")) D
 .S MSD=%ARG("MSD")
 .N N S N="" F  S N=$O(@VRM@(MSD,N)) Q:N=""  D
 ..N A S A=$G(^(N))
 ..I MINORDS,$G(@VRM@(MSD,N,"QN"))<MINORDS Q
 ..S II=II+1,K=K+1
 ..
 ..I II>RZ D
 ...W "</table>",!
 ...I $G(%ARG("PRINT")) D PGBREAK
 ...I '$G(%ARG("PRINT")) W "<p>&nbsp;</p>",!
 ...D OPTBL,OPTBL1
 ...S II=1 
 ..
 ..N LKH1,KTV,PHONES,EMAIL
 ..S LKH1=$P(A,"~")
 ..S KTV=$P(A,"~",2)
 ..S PHONES=$P(A,"~",3)
 ..S EMAIL=$P(A,"~",4)
 ..
 ..N LK S LK=N
 ..I LKH1="" S LKH1=$$LKH^W3L(LK)
 ..I KTV="" S KTV=$$KTV^W3L(LK)
 ..I PHONES="" S PHONES=$$TELB^W3L(LK)
 ..I EMAIL="" S EMAIL=$$EMAIL^W3L(LK)
 ..
 ..W "<tr>"
 .. W "<td style=""color:grey;font-size:"_$$^W3FSZ(8)_""">"_K_"</td>" 
 .. W "<td>"_MSD_" "_$$H2U^%L1FRM($$MSD^W3R(MSD))_"</td>"
 .. W "<td>"_LK_"</td>" 
 .. W "<td>"_$$H2U^%L1FRM(LKH1)_"</td>"
 .. W "<td>"_$$H2U^%L1FRM(KTV)_"</td>"
 .. W "<td>"_PHONES_"</td>"
 .. W "<td>"_EMAIL_"</td>"
 .. W "<td>"_$G(@VRM@(MSD,LK,"QN"))_"</td>"
 ..W "</tr>",!
 ;
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
CRVRM(METRH,ADTRH,JB) ;
 N (JB,%ARG,METRH,ADTRH,MSDR,TKFO,MINORDS,MAXORDS)
 S GLORD="^|"""_$$^W3MAIN_"""|W3ORD"
 S MEDT=$$^%L1DC(METRH,3)
 S ADDT=$$^%L1DC(ADTRH,3)
 S MEDTO=MEDT-TKFO
 S ADDTO=MEDT-1
 N GL S GL="^|"""_$$^W3MAIN_"""|W3LINKDR"
 N VRM
 S VRM=$$^W4MAIN("VRM")
 K @VRM
 ;
 S KIOSK="0500000000"
 ;
 D  ;
 .N GLI S GLI="^|$$^W3MAIN|W3LINKI"
 .N LK S LK="" F  S LK=$O(@GLI@(LK)) Q:LK=""  D
 ..I '$G(%ARG("MSD")) D  Q
 ...N MSD S MSD="" F  S MSD=$O(@GLI@(LK,MSD)) Q:MSD=""  D VIB(LK,MSD)
 ..
 ..D VIB(LK,%ARG("MSD")) 
 ;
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
ASKMSD ;
 W "<select id=""MSD"" >",! 
  W "<option value=""0"" >-- "_$$^%W1DICT("ALLBRANCH")_" --</option>",!
  N N S N="" F  S N=$O(^|$$^W3MAIN|W3MSDR(MSDR,N)) Q:N=""  D
  .W "<option value="""_N_""" >"_N_" "_$$H2U^%L1FRM($$MSD^W3R(N))_"</option>",!
 W "</select>",! 
 Q
 ;
LK(ORD,GLORD) ; 
 N LK
 S LK=$$LKHN^W3HZMST(ORD,GLORD)
 S LK=$$SPA^%L1FRM(LK)
 I LK="" S LK=$$NMB^W3HZMST(ORD,GLORD)
 Q $TR(LK,"- ","")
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
   I $G(%ARG("MSD")) D
   .W "<th width=""11%"">"_$$^%W1DICT("SNIF")_"</th>"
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
 S LK1=$$LKHN1^W3HZMST(ORD,GLORD)
 S LK1=$$SPA^%L1FRM(LK1)
 I LK1?.P S LK1=$$NAME^W3HZMST(ORD)
 S LK2=$TR(LK1,". ","")
 ;;I LK1?.P!(LK2="TAW")!(LK2="TAKEAWAY") Q; -- 29/09/26
 S ADR=$$KTV^W3HZMST(ORD,GLORD)
 S ADR=$$SPA^%L1FRM(ADR)
 S TEL=$$SPA^%L1FRM($$TELB^W3HZMST(ORD,GLORD))
 I TEL="" S TEL=$$NMB^W3HZMST(ORD,GLORD)
 S TEL=$$TEL(TEL)
 I $G(KIOSK),TEL=KIOSK S TEL=""
 S PELE=$$SPA^%L1FRM($$PELE^W3HZMST(ORD,GLORD))
 S PELE=$$TEL(PELE)
 I PELE,$TR(PELE,"-","")'=$TR(TEL,"-","") S TEL=TEL_$S($L(TEL):",",1:"")_PELE
 I TEL?.P!(TEL=KIOSK) Q
 S MAIL=$$SPA^%L1FRM($$EMAIL^W3HZMST(ORD,GLORD))
 Q
 ;
 ;
VIB(LK,MSD) ;
 I '$D(^|$$^W3MAIN|W3MSDR(MSDR,MSD)) Q
 N ORD S ORD="" F  S ORD=$O(@GLI@(LK,MSD,ORD)) Q:ORD=""  D
 .N DT S DT=$G(^(ORD))
 .I DT'<MEDTO,DT'>ADDTO D
 ..D GETRKV(ORD)
 ..;;I $TR(ADR," .","")="TAW"!($TR(ADR," .")="TAKEAWAY")!(ADR="") Q  ; -- 29.09.26 --> COMMENT
 ..
 ..I '$G(%ARG("MSD")) D
 ...S @VRM@(LK)=LK1_"~"_ADR_"~"_TEL_"~"_MAIL
 ...S @VRM@(LK,"QN")=$G(@VRM@(LK,"QN"))+1
 ..
 ..I $G(%ARG("MSD")) D
 ...S @VRM@(MSD,LK)=LK1_"~"_ADR_"~"_TEL_"~"_MAIL
 ...S @VRM@(MSD,LK,"QN")=$G(@VRM@(MSD,LK,"QN"))+1
 ;
 I $G(MINORDS),'$G(%ARG("MSD")),$G(@VRM@(LK,"QN"))<MINORDS K @VRM@(LK)
 I $G(MINORDS),$G(%ARG("MSD")),$G(@VRM@(MSD,LK,"QN"))<MINORDS K @VRM@(MSD,LK)
 ;
 N ORD S ORD="" F  S ORD=$O(@GLI@(LK,MSD,ORD)) Q:ORD=""  D
 .N DT S DT=$G(^(ORD))
 .I DT'<MEDT,DT'>ADDT D
 ..I '$G(%ARG("MSD")) K @VRM@(LK) 
 ..I $G(%ARG("MSD")) K @VRM@(MSD,LK) 
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
