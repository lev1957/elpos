W4ACNT ; [ 31.03.13 08:21 ] [ 08.01.12 09:34 ] [ 22.12.10 20:22 ]
 N (JB,%ARG,%REM)
 N BN,SN,T,HS,I
 K @$$^W4MAIN("TMP")
 S STRING=$G(%ARG("STRING")) Q:STRING=""
 S CODDOC="CB"
 I $$HMK^W4LHB S CODDOC="HMK"
 D ACNT
 I '$D(@ACNT) D CRACNT(STRING)
 ;
 S I=0
 S BN="" F  S BN=$O(@ACNT@(BN)) Q:BN=""  D
 .S SN="" F  S SN=$O(@ACNT@(BN,SN)) Q:SN=""  D
 ..S T="" F  S T=$O(@ACNT@(BN,SN,T)) Q:T=""  D
 ...S HS="" F  S HS=$O(@ACNT@(BN,SN,T,HS)) Q:HS=""  D
 ....S I=I+1
 ....S @$$^W4MAIN("TMP")@(I)=$TR($J(BN,2)," ",0)_";"_$TR($J(SN,3)," ",0)_";"_T_";"_HS
 ;
 W "<table width=""100%"" cellspacing=""0"" border=""1"" dir="""_$$^%W1DIR_""" >",!
 W "<tr>"
 W " <th>"_$$^%W1DICT("BANK")_"</th>"
 W " <th>"_$$^%W1DICT("SNIF")_"</th>"
 W " <th>"_$$^%W1DICT("TZ")_"</th>"
 W " <th>"_$$^%W1DICT("ACCOUNT")_"</th>"
 W "</tr>"
 F I=1:1 Q:'$D(@$$^W4MAIN("TMP")@(I))  D
 .N A S A=$G(^(I))
 .W " <tr style=""cursor:pointer"" onClick=""Click('"_I_"')"" >",!
 .F J=1:1:$L(A,";") D
 ..W "<td>"_$P(A,";",J)_"</td>"
 .W "</tr>",!
 W "</table>",!
 Q
CHOICE(NST) ;
 Q $G(@$$^W4MAIN("TMP")@(NST))
 ;
CRACNT(STRING) ;
 N N,I,BANK,SNIF,TZ,HESBON
 S N="" F  S N=$O(@$$^W4GL("KLF")@(STRING,"CB",N)) Q:N=""  D CRACNTN(STRING,N,"CB")
 S N="" F  S N=$O(@$$^W4GL("KLF")@(STRING,"HMK",N)) Q:N=""  D CRACNTN(STRING,N,"HMK")
 Q
 ;
CRACNTN(STRING,NUMBER,CODDOC) ;
 D ACNT
 N I,BANK,SNIF,TZ,HESBON
 I CODDOC="CB" D
 .F I=1:1 Q:'$D(@$$^W4GL("KLF")@(STRING,"CB",NUMBER,I))  D CRACNTN1
 I CODDOC="HMK" D
 .F I=1:1 Q:'$D(@$$^W4GL("KLF")@(STRING,"HMK",NUMBER,"CB",I))  D CRACNTN1
 Q
 ;
CRACNTN1 ;
 S A=$G(^(I)) Q:A=""
 D G^W4SCV("KLINC",A)
 I BANK=11,SNIF=111 Q
 I BANK,SNIF,HESBON S @ACNT@(+BANK,+SNIF,+TZ,+HESBON)=""
 Q
 ;
ACNT ;
 S ACNT=$$^W4GL("KLCH")_"(STRING)"
 Q
