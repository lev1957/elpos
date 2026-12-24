W4DCLKS(MEDAT,ADDAT,PRN) ; [ 15.03.20 12:03 ] [ 03.07.18 07:07 ] [ 11.06.18 13:38 ] 
 N (JB,%ARG,%REM,MEDAT,ADDAT,PRN) D ^%L1TS
 I MEDAT?5N S MEDAT=$$^%L1DC(MEDAT,1)
 I ADDAT?5N S ADDAT=$$^%L1DC(ADDAT,1)
 D ^W4MDPPC
 S SM=3
 S DAT1=$$^%L1DC(MEDAT,2)
 S DAT2=$$^%L1DC(ADDAT,2)
 S PRSP=0 I 'DAT1,'DAT2 S PRSP=1
 ;
 S VRM=$$^W4MAIN("VRM") K @VRM
 ;
 S N="" F  S N=$O(@$$^W4GL("NAME")@(N)) Q:N=""  D
 .S SUG=$$SUG^W4LEVSUG(N) Q:SUG=""
 .I '$$GET1^W4LEVPR(N,"PAIL"),$$PRINT Q
 .S SHAOT=""
 .I 'PRSP D  Q
 ..S SUM=0,COMPUT="" 
 ..D TV^W4LEVTYP(N,DAT1,DAT2)
 ..Q:'SUM
 ..S SHAOT=$$T^%L1TIME(SUM)
 ..S @VRM@(SUG,N)=$$^W4NAME(N)_"\"_SHAOT
 .
 .S @VRM@(SUG,N)=$$^W4NAME(N)_"\"_$$GET1^W4LEVPR(N,"TEL")
 ; 
 W "<div align=""center"" dir="""_$$^%W1DIR_""">",!
 ;
 I 'PRSP S KOT=$$TV^%W1DICT($$^%W1LNG,"CLOCKWORKERSREPORT")
 I PRSP S KOT=$$TV^%W1DICT($$^%W1LNG,"WORKERSLIST")
 ;
 S ST=$J("",SM)_$G(%MDP("BB"))_$C(10)_" "_$$CENTRB^%L1FRM(KOT)_$C(10)_$G(%MDP("N")) D W(ST)
 I 'PRSP D
 .N SM S SM=0
 .I MEDAT'=ADDAT S ST=$$CENTR^%L1FRM(ADDAT_" jix`z cr  "_MEDAT_" jix`zn") D W(ST)
 .I MEDAT=ADDAT S ST=$$CENTR^%L1FRM(MEDAT_" jix`zl") D W(ST)
 S ST="" D W(ST)
 ;
 W "<span style=""font-size:"_$$^W3FSZ(18)_""">"
  W $$H2U^%L1FRM(KOT)
 W "</span>",!
 I 'PRSP D
 .W "<span style=""font-size:"_$$^W3FSZ(12)_""">"
 . I MEDAT'=ADDAT W "<br>"_$$H2U^%L1FRM(ADDAT_" jix`z cr  "_MEDAT_" jix`zn ")
 . I MEDAT=ADDAT  W "<br>"_$$H2U^%L1FRM(MEDAT_" jix`zl")
 .W "</span>",!
 W "<br>",!
 W " <table>",!
 S SUG="" F  S SUG=$O(@VRM@(SUG)) Q:SUG=""  D
 .W "<tr><td colspan=""3"" style=""font-size:"_$$^W3FSZ(14)_""">"
 . W "<br>",!
 .  S SUG1=$G(@$$^W4GL("LEVKVZ")@(SUG))
 .  S SUG1=$$CENTRB^%L1FRM(SUG1)
 .  W $$H2U^%L1FRM(SUG1)
 .  S ST=$J("",SM)_$G(%MDP("B"))_$C(10)_SUG1_$C(10)_$G(%MDP("N")) D W(ST)
 . W "<br>",!
 .W "</td></tr>"
 .S N="" F  S N=$O(@VRM@(SUG,N)) Q:N=""  D
 ..S A=$G(^(N))
 ..W "<tr "
 .. I '$$PRINT,'$$GET1^W4LEVPR(N,"PAIL") W " style=""color:grey"" "
 ..W ">"
 .. I 'PRSP W "<td width=""70%"">"_$$H2U^%L1FRM($P(A,"\"))_"</td><td>"_$P(A,"\",2)_"</td>"
 .. I PRSP D
 ... W "<td>"_N_"</td>"
 ... W "<td>"_$$H2U^%L1FRM($P(A,"\"))_"</td>"
 ... W "<td>"_$P(A,"\",2)_"</td>"
 ..W "</tr>",!
 ..I 'PRSP S ST=$J("",SM)_$J($P(A,"\",2),5)_"  "_$$HBR^%L1FRM($P(A,"\"),20) D W(ST)
 ..I PRSP S ST=$J("",SM)_$J($P(A,"\",2),10)_"  "_$$HBR^%L1FRM($P(A,"\"),18)_"  "_N D W(ST)
 W "</table>",!
 W "</div>",!
 ;
 I $$PRINT D ^W4CUT(PRINT,$G(%MDP("CUT")))
 Q
 ;
 ;
W(TXT) ;
 Q:'$$PRINT
 N SM1 S SM1=SM
 D S1^W4PCST
 Q
 ;
PRINT(STAM) ;
 I '$G(PRINT) Q 0
 Q $G(PRN)
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
