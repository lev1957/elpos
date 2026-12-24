W4KLUP ; UPDATE    [ 01.05.10 11:54 ] [ 25.12.08 18:34 ] [ 19.11.08 02:40 ]
 ; FUNCTION : CREATE USER CREDIT TRANZACTION FILE ^KLF
 ;            UPDATE USER REMAINDER
 ; INPUT    : TRANZACTION'S DATA (DATE - YYMMDD)
 ;            TRANZACTION'S CODE (CODDOC)
 ;            TRANZACTION'S NUMBER (NUMBER)
 ;            USER CODE (CUSN)
 ; OUTPUT   : GLOBAL ^KLF(USER CODE,"KP",DATA,CODE,NUMBER)
 ;---------------------------------------------------------
 N N
 I DATE'?6N.N S OK=0,ER=7 Q
 I CODDOC="TSHL"!(CODDOC="HZ") G M
M N KLDATE S KLDATE=DATE N DATE S DATE=$E(KLDATE,1,6)_"0001"
 I $E($O(@$$^W4GL("KLF")@(CUSN,"KP",$E(DATE,1,6)_"0000")),1,6)=$E(DATE,1,6) D
 .S KLDATE=$O(^($E(DATE,1,6)_9999),-1)
 .S DATE=$E(KLDATE,1,6)_$TR($J($E(KLDATE,7,10)+1,4)," ",0)
 ;
 N DATEOLD,SUMOLD,SUM1
 S SUMBUY=0,SUMPAY=0
 ;
 I COD=CODBUY,+SUM'=0 D
 .S $P(@$$^W4GL("KLF")@(CUSN,"KPM",$E(DATE,1,4)),"*",1)=$P($G(@$$^W4GL("KLF")@(CUSN,"KPM",$E(DATE,1,4))),"*",1)+SUM
 .S $P(@$$^W4GL("KLF")@(CUSN,"KP",DATE,CODDOC,NUMBER),"\",2)=SUM
 .O "#KLF":(APPEND) U "#KLF" W "S $P(@$$^W4GL(""KLF"")@("""_CUSN_""",""KP"","""_DATE_""","""_CODDOC_""","""_NUMBER_"""),""\"",2)="_SUM,! C "#KLF"
 .D ^%S2GLSV($$^W4GL("KLF")_"("""_CUSN_""",""KP"","""_DATE_""","""_CODDOC_""","""_NUMBER_""")",$$^W4FGIB)
 .S @$$^W4GL("KLF")@(CUSN,"KP",$E(DATE,1,6))=$G(@$$^W4GL("KLF")@(CUSN,"KP",$E(DATE,1,6)))+SUM
 ;
 I COD=CODPAY,+SUM'=0 D
 .S $P(@$$^W4GL("KLF")@(CUSN,"KPM",$E(DATE,1,4)),"*",2)=$P($G(@$$^W4GL("KLF")@(CUSN,"KPM",$E(DATE,1,4))),"*",2)+SUM
 .S $P(@$$^W4GL("KLF")@(CUSN,"KP",DATE,CODDOC,NUMBER),"\",1)=SUM ;+$P($G(@$$^W4GL("KLF")@(CUSN,"KP",DATE,CODDOC,NUMBER)),"\",1)
 .O "#KLF":APPEND U "#KLF" W "S $P(@$$^W4GL(""KLF"")@("""_CUSN_""",""KP"","""_DATE_""","""_CODDOC_""","""_NUMBER_"""),""\"",1)="_SUM,! C "#KLF"
 .D ^%S2GLSV($$^W4GL("KLF")_"("""_CUSN_""",""KP"","""_DATE_""","""_CODDOC_""","""_NUMBER_""")",$$^W4FGIB)
 .S @$$^W4GL("KLF")@(CUSN,"KP",$E(DATE,1,6))=$G(@$$^W4GL("KLF")@(CUSN,"KP",$E(DATE,1,6)))-SUM
 ;
 N GL D GL^W4L
 I COD=CODPAY!(COD=CODBUY) D
 .N DT,DT1 S DT=$E(DATE,1,6) S DT1=$E(DT,1,4) I DT1<9000 S DT1=DT1+10000
 .S ITRA0=0
 .
 .S N="" F  S N=$O(@$$^W4GL("KLF")@(CUSN,"KPM",N)) Q:N=""  D
 ..I N'>DT1 S ITRA0=ITRA0+^(N)-$P(^(N),"*",2)
 .
 .I $G(@$$^W4PRM@("ITRAHZ")) D
 ..S $P(@GL@(CUSN,2),"*",4)=ITRA0
 .
 .I '$G(@$$^W4PRM@("ITRAHZ")) D
 ..N STRING,DAT0 S STRING=CUSN,DAT0=DT D ^W4KLOST
 ..S $P(@GL@(CUSN,2),"*",4)=ITRA0
 .
 .S $P(@GL@(CUSN,1),"*",11)=$$^%L1DC(DT,4)
 .Q
 ;
 I COD'="A",COD'=CODBUY&(COD'=CODPAY),+SUM'=0 D  Q
 .S $P(@$$^W4GL("KLF")@(CUSN,"KP",DATE,CODDOC,NUMBER),"\",1)=SUM ;+$P($G(@$$^W4GL("KLF")@(CUSN,"KP",DATE,CODDOC,NUMBER)),"\",1)
 .S $P(@$$^W4GL("KLF")@(CUSN,"KP",DATE,CODDOC,NUMBER),"\",2)=SUM ;+$P($G(@$$^W4GL("KLF")@(CUSN,"KP",DATE,CODDOC,NUMBER)),"\",2)
 .S @$$^W4GL("KLF")@(CUSN,"KP",$E(DATE,1,6))=$G(@$$^W4GL("KLF")@(CUSN,"KP",$E(DATE,1,6)))+0
 .O "#KLF":APPEND U "#KLF" W "S $P(@$$^W4GL(""KLF"")@("""_CUSN_""",""KP"","""_DATE_""","""_CODDOC_""","""_NUMBER_"""),""\"",2)="_SUM_"\"_SUM,! C "#KLF"
 .D ^%S2GLSV($$^W4GL("KLF")_"("""_CUSN_""",""KP"","""_DATE_""","""_CODDOC_""","""_NUMBER_""")",$$^W4FGIB)
 ;
 I COD="A" I +SUM'=0,$G(NUMBER) D
 .S $P(@$$^W4GL("KLF")@(CUSN,"KP",DATE,CODDOC,NUMBER),"\",3)=SUM
 .O "#KLF":APPEND U "#KLF" W "S $P(@$$^W4GL(""KLF"")@("""_CUSN_""",""KP"","""_DATE_""","""_CODDOC_""","""_NUMBER_"""),""\"",2)="_SUM_"\"_SUM,! C "#KLF"
 .D ^%S2GLSV($$^W4GL("KLF")_"("""_CUSN_""",""KP"","""_DATE_""","""_CODDOC_""","""_NUMBER_""")",$$^W4FGIB)
 Q
