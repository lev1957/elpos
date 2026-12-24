W4MAILZH(DT) ; [ 17.09.25 06:07 ] [ 04.06.17 13:38 ] [ 09.03.16 13:57 ] 
 N (JB,%ARG,%REM,DT)
 ;
 D CRVRM(DT)
 ;
 W "<table dir="""_$$^%W1DIR_""" border=""0"">",!
 ;;W $$TBTR("<span style=""font-size:12pt;text-align:center"">"_$$TR($$^%L1HEAD)_"</span>"),!
 W $$TBTR("<span style=""font-size:14pt"">"_$$H2U^%L1FRM($ZD(DT,"DD.MM.YY")_" jix`zl zegpd g""ec")_"</span>"),!
 ;
 S VRM1=$$^W4MAIN("VRM1")
 ;
 G RKZ
 ;
 W $$TBTR("<hr>"),!
  W "<tr><td>"_$$H2U^%L1FRM("daiq")_"</td>"
  W " <td>"_$$H2U^%L1FRM("dpnfd")_"</td>"
  W " <td>"_$$H2U^%L1FRM("mihixtl dgpd")_"</td>"
  W " <td>"_$$H2U^%L1FRM("oeaygl dgpd")_"</td>"
  W "</tr>",!
 ;
 W $$TBTR("<hr>"),!
 K SSUM,SSUMP
 S SSUM=0,SSUMP=0
 S SIBA="" F  S SIBA=$O(@VRM1@(DT,SIBA)) Q:SIBA=""  D
 .S SIBA1="" F  S SIBA1=$O(@VRM1@(DT,SIBA,SIBA1)) Q:SIBA1=""  D
 ..S HZM="" F  S HZM=$O(@VRM1@(DT,SIBA,SIBA1,HZM)) Q:HZM=""  D
 ...S A=$G(@VRM1@(DT,SIBA,SIBA1,HZM)) Q:A=""
 ...W "<tr>"
 ...W " <td>"_$$H2U^%L1FRM(SIBA1)_"</td>"
 ...W " <td>"_HZM_"</td>"
 ...S SUMP=+A S SSUMP=SSUMP+SUMP
 ...W " <td>"_$J(SUMP,0,2)_"</td>"
 ...S SUM=$P(A,"*",2) S SSUM=SSUM+SUM
 ...W " <td>"_$J(SUM,0,2)_"</td>"
 ...W "</tr>",!
 ;
 W $$TBTR("<hr>"),!
  W "<tr>"
  W "<td></td>"
  W " <td>"_$$H2U^%L1FRM("k""dq")
  W " <td>"_$J(SSUMP,2,2)_"</td>"
  W " <td>"_$J(SSUM,2,2)_"</td>"
  W "</tr>",!
 ;
 W "</table>",!
 ;
 D LINK
 K @VRM1
 Q
 ;
 ;
TBTR(TXT)
 Q "<tr><td colspan=""3"">"_TXT_"</td></tr>"
 ;
 ;
CRVRM(DT) ;
 N METRH,ADTRH
 S METRH=$$^%L1DC(DT,1)
 S ADTRH=$$^%L1DC(DT,1)
 D TRH^W4DHNHA
 ;
 Q
 ;
RKZ ;
 W $$TBTR("<hr>"),!
  W "<tr><td>"_$$H2U^%L1FRM("daiq")_"</td>"
  W " <td>"_$$H2U^%L1FRM("mihixtl dgpd")_"</td>"
  W " <td>"_$$H2U^%L1FRM("oeaygl dgpd")_"</td>"
  W "</tr>",!
 W $$TBTR("<hr>"),!
 ;
 D RKZVRM1
 ;
 S (SSUM,SSUMP)=0
 S SIBA="" F  S SIBA=$O(@VRM1@(DT,SIBA)) Q:SIBA=""  D
 .S SIBA1="" F  S SIBA1=$O(@VRM1@(DT,SIBA,SIBA1)) Q:SIBA1=""  D
 ..S A=$G(@VRM1@(DT,SIBA,SIBA1)) Q:A=""
 ..S SUMP=+A S SSUMP=SSUMP+SUMP
 ..W "<tr>"
 ..W " <td>"_$$H2U^%L1FRM(SIBA1)_"</td>"
 ..W " <td>"_$J(SUMP,0,2)_"</td>"
 ..S SUM=$P(A,"*",2) S SSUM=SSUM+SUM
 ..W " <td>"_$J(SUM,0,2)_"</td>"
 ..W "</tr>",!
 ;
 W $$TBTR("<hr>"),!
  W "<tr>"
  W " <td>"_$$H2U^%L1FRM("k""dq")
  W " <td>"_$J(SSUMP,2,2)_"</td>"
  W " <td>"_$J(SSUM,2,2)_"</td>"
  W "</tr>",!
 ;
 W "</table>",!
 ;
 D LINK
 K @VRM1
 Q
 ;
RKZVRM1 ;
 N SSUM,SSUMP,SUMP,SUM,SIBA,SIBA1,HZM,A
 S (SSUM,SSUMP)=0
 S SIBA="" F  S SIBA=$O(@VRM1@(DT,SIBA)) Q:SIBA=""  D
 .S SIBA1="" F  S SIBA1=$O(@VRM1@(DT,SIBA,SIBA1)) Q:SIBA1=""  D  S @VRM1@(DT,SIBA,SIBA1)=$G(SSUMP)_"*"_$G(SSUM)
 ..S SSUM=0,SSUMP=0
 ..S HZM="" F  S HZM=$O(@VRM1@(DT,SIBA,SIBA1,HZM)) Q:HZM=""  D
 ...S A=$G(@VRM1@(DT,SIBA,SIBA1,HZM)) Q:A=""
 ...S SUMP=+A S SSUMP=SSUMP+SUMP
 ...S SUM=$P(A,"*",2) S SSUM=SSUM+SUM
 Q
 ;
LINK ;
 S DAT=$ZD(DT,"DD.MM.YY")
 S REF=$$MYIP_"w4mailh.jsp?METRH="_DAT_"&ADTRH="_DAT
 W $$H2U^%L1FRM("hxetn zegpd g""ecl wpil"),!
 W REF,!
 Q
 ;
MYIP(STAM) ;
 Q $$MYIP^W4MAILZB
 
 
 
 
