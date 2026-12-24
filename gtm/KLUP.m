KLUP ; UPDATE    [ 25.09.05 13:53 ] [ 10.10.02  3:44 PM ] [ 03.01.01 11:22 AM ]
 ; FUNCTION : CREATE USER CREDIT TRANZACTION FILE ^KLF
 ;            UPDATE USER REMAINDER
 ; INPUT    : TRANZACTION'S DATA (DATE - YYMMDD)
 ;            TRANZACTION'S CODE (CODDOC)
 ;            TRANZACTION'S NUMBER (NUMBER)
 ;            USER CODE (CUSN)
 ; OUTPUT   : GLOBAL ^KLF(USER CODE,"KP",DATA,CODE,NUMBER)
 ; !!!!! *** SHINUJ MI- MER,MSM: TIDK - $P(^LKH(LKH,1),"*",11) A NE 10 *** !!!
 ;---------------------------------------------------------
 N N
 I DATE'?6N.N S OK=0,ER=7 Q
 I CODDOC="TSHL"!(CODDOC="HZ") G M
 ;;I $D(^PROV(DATE,CODDOC_NUMBER)),CODDOC'="IT",CODDOC'="HV" S OK=0,ER=92 Q
 ;;I CODDOC'="CUP" S ^PROV(DATE,CODDOC_NUMBER)=""
M N KLDATE S KLDATE=DATE N DATE S DATE=$E(KLDATE,1,6)_"0001"
 I $E($O(^KLF(CUSN,"KP",$E(DATE,1,6)_"0000")),1,6)=$E(DATE,1,6) S KLDATE=$O(^($E(DATE,1,6)_9999),-1) N DATE S DATE=$E(KLDATE,1,6)_$TR($J($E(KLDATE,7,10)+1,4)," ",0)
 N DATEOLD,SUMOLD,SUM1
 S SUMBUY=0,SUMPAY=0
 I COD=CODBUY,+SUM'=0 D
 .S $P(^KLF(CUSN,"KPM",$E(DATE,1,4)),"*",1)=$P($G(^KLF(CUSN,"KPM",$E(DATE,1,4))),"*",1)+SUM
 .S $P(^KLF(CUSN,"KP",DATE,CODDOC,NUMBER),"\",2)=SUM ;+$P($G(^KLF(CUSN,"KP",DATE,CODDOC,NUMBER)),"\",2)
 .O "#KLF":(APPEND) U "#KLF" W "S $P(^KLF("""_CUSN_""",""KP"","""_DATE_""","""_CODDOC_""","""_NUMBER_"""),""\"",2)="_SUM,! C "#KLF"
 .D ^%S2GLSV("^KLF("""_CUSN_""",""KP"","""_DATE_""","""_CODDOC_""","""_NUMBER_""")",$$^P1FGIB)
 .S ^KLF(CUSN,"KP",$E(DATE,1,6))=$G(^KLF(CUSN,"KP",$E(DATE,1,6)))+SUM
 I COD=CODPAY,+SUM'=0 D
 .S $P(^KLF(CUSN,"KPM",$E(DATE,1,4)),"*",2)=$P($G(^KLF(CUSN,"KPM",$E(DATE,1,4))),"*",2)+SUM
 .S $P(^KLF(CUSN,"KP",DATE,CODDOC,NUMBER),"\",1)=SUM ;+$P($G(^KLF(CUSN,"KP",DATE,CODDOC,NUMBER)),"\",1)
 .O "#KLF":APPEND U "#KLF" W "S $P(^KLF("""_CUSN_""",""KP"","""_DATE_""","""_CODDOC_""","""_NUMBER_"""),""\"",1)="_SUM,! C "#KLF"
 .D ^%S2GLSV("^KLF("""_CUSN_""",""KP"","""_DATE_""","""_CODDOC_""","""_NUMBER_""")",$$^P1FGIB)
 .S ^KLF(CUSN,"KP",$E(DATE,1,6))=$G(^KLF(CUSN,"KP",$E(DATE,1,6)))-SUM
 ;
 I COD=CODPAY!(COD=CODBUY) D
 .N DT,DT1 S DT=$E(DATE,1,6) S DT1=$E(DT,1,4) I DT1<9000 S DT1=DT1+10000
 .S ITRA0=0
 .S N="" F  S N=$O(^KLF(CUSN,"KPM",N)) Q:N=""  D
 ..I N'>DT1 S ITRA0=ITRA0+^(N)-$P(^(N),"*",2)
 .I $G(^P1PRM("ITRAHZ")) D
 ..S $P(^LKH(CUSN,2),"*",4)=ITRA0
 .I '$G(^P1PRM("ITRAHZ")) D
 ..N STRING,DAT0 S STRING=CUSN,DAT0=DT D ^KLOST
 ..S $P(^LKH(CUSN,2),"*",4)=ITRA0
 .S $P(^LKH(CUSN,1),"*",11)=$$^%L1DC(DT,4)
 .Q
 ;
 I COD'="A",COD'=CODBUY&(COD'=CODPAY),+SUM'=0 D  Q
 .S $P(^KLF(CUSN,"KP",DATE,CODDOC,NUMBER),"\",1)=SUM ;+$P($G(^KLF(CUSN,"KP",DATE,CODDOC,NUMBER)),"\",1)
 .S $P(^KLF(CUSN,"KP",DATE,CODDOC,NUMBER),"\",2)=SUM ;+$P($G(^KLF(CUSN,"KP",DATE,CODDOC,NUMBER)),"\",2)
 .S ^KLF(CUSN,"KP",$E(DATE,1,6))=$G(^KLF(CUSN,"KP",$E(DATE,1,6)))+0
 .O "#KLF":APPEND U "#KLF" W "S $P(^KLF("""_CUSN_""",""KP"","""_DATE_""","""_CODDOC_""","""_NUMBER_"""),""\"",2)="_SUM_"\"_SUM,! C "#KLF"
 .D ^%S2GLSV("^KLF("""_CUSN_""",""KP"","""_DATE_""","""_CODDOC_""","""_NUMBER_""")",$$^P1FGIB)
 ;
 I COD="A" I +SUM'=0,$G(NUMBER) D
 .S $P(^KLF(CUSN,"KP",DATE,CODDOC,NUMBER),"\",3)=SUM
 .O "#KLF":APPEND U "#KLF" W "S $P(^KLF("""_CUSN_""",""KP"","""_DATE_""","""_CODDOC_""","""_NUMBER_"""),""\"",2)="_SUM_"\"_SUM,! C "#KLF"
 .D ^%S2GLSV("^KLF("""_CUSN_""",""KP"","""_DATE_""","""_CODDOC_""","""_NUMBER_""")",$$^P1FGIB)
 Q
