W4MAILZB(DT) ; [ 13.07.17 17:19 ] [ 02.11.16 20:05 ] [ 31.10.16 19:04 ] 
 N (JB,%ARG,%REM,DT)
 ;
 D CRVRM(DT)
 ;
 W "<table dir="""_$$^%W1DIR_""" border=""0"">",!
 ;;W $$TBTR("<span style=""font-size:12pt;text-align:center"">"_$$TR($$^%L1HEAD)_"</span>"),!
 W $$TBTR("<span style=""font-size:14pt"">"_$$H2U^%L1FRM($ZD(DT,"DD.MM.YY")_" jix`zl milehia g""ec")_"</span>"),!
 ;
 W $$TBTR("<hr>"),!
  W "<tr><td>"_$$H2U^%L1FRM("daiq")_"</td>"
  W " <td>"_$$H2U^%L1FRM("`vi")_"</td>"
  W " <td>"_$$H2U^%L1FRM("zenk")_"</td>"
  W " <td>"_$$H2U^%L1FRM("mekq")_"</td>"
  W "</tr>",!
 W $$TBTR("<hr>"),!
 ;
 K SKAM,SSUM
 S (SKAM,SSUM)=0
 S SIBA="" F  S SIBA=$O(@VRM@(SIBA)) Q:SIBA=""  D
 .S SIBA1="" F  S SIBA1=$O(@VRM@(SIBA,SIBA1)) Q:SIBA1=""  D
 ..S EXIT="" F  S EXIT=$O(@VRM@(SIBA,SIBA1,EXIT)) Q:EXIT=""  D
 ...S A=$G(^(EXIT))
 ...W "<tr>"
 ...S SIBA1=$$RPL^%L1FRM(SIBA1,"%20"," ")
 ...S SIBA1=$$RPL^%L1FRM(SIBA1,"%2F","\")
 ...W " <td>"_$$H2U^%L1FRM(SIBA1)_"</td>"
 ...W " <td>"_$$H2U^%L1FRM($S(EXIT:"ok",1:"`l"))_"</td>"
 ...S KAM=-$P(A,"*") S SKAM=SKAM+KAM
 ...S SUM=-$P(A,"*",2) S SSUM=SSUM+SUM
 ...S SKAM(EXIT)=$G(SKAM(EXIT))+KAM
 ...S SSUM(EXIT)=$G(SSUM(EXIT))+SUM
 ...W " <td>"_$J(KAM,0,1)_"</td>"
 ...W " <td>"_$J(SUM,0,2)_"</td>"
 ...W "</tr>",!
 ;
 W $$TBTR("<hr>"),!
  W "<tr>"
  W " <td>"_$$H2U^%L1FRM("k""dq")_"</td><td>&nbsp;</td>"
  W " <td>"_$J(SKAM,1,1)_"</td><td>"_$J(SSUM,2,2)_"</td>"
  W "</tr>",!
 ;
 W $$TBTR("<hr>"),!
  W "<tr>"
  W " <td>"_$$H2U^%L1FRM("`vi k""dq")_"</td><td>&nbsp;</td>"
  W " <td>"_$J($G(SKAM(1)),1,1)_"</td><td>"_$J($G(SSUM(1)),2,2)_"</td>"
  W "</tr>",!
  W "<tr>"
  W " <td>"_$$H2U^%L1FRM("`vi `l k""dq")_"</td><td>&nbsp;</td>"
  W " <td>"_$J($G(SKAM(0)),1,1)_"</td><td>"_$J($G(SSUM(0)),2,2)_"</td>"
  W "</tr>",!
 W $$TBTR("<hr>"),!
 ;
 W "</table>",!
 ;
 S DAT=$ZD(DT,"DD.MM.YY")
 S REF=$$MYIP_"w4mailb.jsp?METRH="_DAT_"&ADTRH="_DAT
 W $$H2U^%L1FRM("hxetn milehia g""ecl wpil"),!
 W REF,!
 K @VRM
 Q
 ;
TBTR(TXT)
 Q "<tr><td colspan=""4"">"_TXT_"</td></tr>"
 ;
 ;
CRVRM(DT1,DT2) ;
 N (JB,%ARG,DT1,DT2,VRM,VRM1)
 I '$G(DT2) S DT2=DT1
 N METRH,ADTRH
 S METRH=$$^%L1DC(DT1,1)
 S ADTRH=$$^%L1DC(DT2,1)
 ;
 S VRM1=$$^W4MAIN("VRM1") K @VRM1
 D TRH^W4DPBITS
 ;
 D ^%W1PCVRM
 N SIBA,SIBA1,EXIT,WHODEL,PAR,SHAA,HZM,A,SKAM,SSUM
 ;
 S SIBA="" F  S SIBA=$O(@VRM@(SIBA)) Q:SIBA=""  D
 .S SIBA1="" F  S SIBA1=$O(@VRM@(SIBA,SIBA1)) Q:SIBA1=""  D
 ..S EXIT="" F  S EXIT=$O(@VRM@(SIBA,SIBA1,EXIT)) Q:EXIT=""  D
 ...S (SKAM,SSUM)=0
 ...S WHODEL="" F  S WHODEL=$O(@VRM@(SIBA,SIBA1,EXIT,WHODEL)) Q:WHODEL=""  D
 ....S DT="" F  S DT=$O(@VRM@(SIBA,SIBA1,EXIT,WHODEL,DT)) Q:DT=""  D
 .....S SHAA="" F  S SHAA=$O(@VRM@(SIBA,SIBA1,EXIT,WHODEL,DT,SHAA)) Q:SHAA=""  D
 ......S HZM="" F  S HZM=$O(@VRM@(SIBA,SIBA1,EXIT,WHODEL,DT,SHAA,HZM)) Q:HZM=""  D
 .......S PAR="" F  S PAR=$O(@VRM@(SIBA,SIBA1,EXIT,WHODEL,DT,SHAA,HZM,PAR)) Q:PAR=""  D
 ........S A=$G(^(PAR))
 ........S SKAM=SKAM+$P(A,"*")
 ........S SSUM=SSUM+$P(A,"*",2)
 ...S @VRM@(SIBA,SIBA1,EXIT)=SKAM_"*"_SSUM
 Q
 ;
MYIP(STAM) ;
 N LINK S LINK=$G(@$$^W4PRM@("MYIP"))
 I LINK="" S LINK=$$WEB^W3MAIN
 Q LINK
 
 
 
 
 
 
 
 
 
 
 
 
 
