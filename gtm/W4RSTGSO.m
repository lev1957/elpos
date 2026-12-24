W4RSTGSN(JB,DT1,DT2)  ; [ 14.03.19 18:26 ] [ 12.03.19 13:56 ] [ 11.03.19 18:50 ] 
 ;-------------------------------------------------------
 ; PARAMETERS : ^P1PRM("RSTG")=1
 ; ^P1PRM("RSTG","BRANCH")=BRANCH NUMBER
 ; $$TAWMSD^W4PRM - IF TAW INCLUDE TAW OF REST
 ;-------------------------------------------------------
 ;
 N (JB,%ARG,%REM,DT1,DT2)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 S DT1=$$^%L1DC(DT1,3)
 S DT2=$$^%L1DC(DT2,3)
 S Z1=$$^W4GL("Z1")
 S PLUTOT=$$^W4GL("PLUTOT")
 ;
 K @$$^W4MAIN("TMPS111")
 D VRM K @VRM
 D VRM1 K @VRM1
 ;
 F DT=DT1:1:DT2 D
 .N DAT S DAT=$ZD(DT,"YYMMDD")
 .S MRK="" F  S MRK=$O(@PLUTOT@(DAT,MRK)) Q:MRK=""  D
 ..S N="" F  S N=$O(@PLUTOT@(DAT,MRK,N)) Q:N=""  D
 ...S A=$G(^(N))
 ...S KV=$$SUG^W4P(N) Q:'KV
 ...S QN=$P(A,"*",1)
 ...S SUM=$P(A,"*",2)
 ...S HNP=$P(A,"*",4)
 ...S @VRM1@(DT,"PAR",N,"QN")=$G(@VRM1@(DT,N,"QN"))+QN
 ...S @VRM1@(DT,"PAR",N,"SUM")=$G(@VRM1@(DT,N,"SUM"))+(SUM-HNP)
 ...S DEPR=+$G(@$$^W4GL("PARSUG")@(KV,"RSTGO"))
 ...S @VRM1@("DEP",DEPR)=$G(@VRM1@(DEPR))+(SUM-HNP)
 ...
 ...S @VRM@("PAR",N,"QN")=$G(@VRM@(N,"QN"))+QN
 ...S @VRM@("PAR",N,"SUM")=$G(@VRM@(N,"SUM"))+(SUM-HNP)
 ...S @VRM@("DEP",DEPR)=$G(@VRM@(DEPR))+(SUM-HNP)
 ;
 D PREP^W4LEVD(DT1,DT2)
 ; 
 D DEPS(DT1,DT2)
 D PAR(DT1,DT2)
 ;
 D OPNJSN(DT2,"wrk")
 D WORK(DT1,DT2)
 D SEND(DT2,"wrk")
 ;
 Q
 ;
 ; 
FILEIN(DT2,KIND) ;
 Q "/tmp/rstg"_$$BRANCH_"_"_DT2_"."_KIND
 ;
OPNJSN(DT2,KIND) ; 
 S FILEIN=$$FILEIN(DT2,KIND)
 C FILEIN:(DELETE)
 O FILEIN:(WRITE:REWIND:NEWVERSION)
 U FILEIN
 Q
 ;
 ;
DEPS(DT1,DT2) ;
 N (JB,%ARG,%REM,DT1,DT2)
 D VRM,VRM1
 S (RESTSUM,TAWSUM,DLVSUM,CREDSUM,GUESTS,BIT)=0
 ;
 F DT=DT1:1:DT2 D
 .N DAT S DAT=$ZD(DT,"YYMMDD")
 .D ^W4SUMZRO
 .D ^W4SUM
 .;
 .S RESTSUM=RESTSUM+$G(SUMMSD) ;+$G(SUMAMSD)
 .S DLVSUM=DLVSUM+$G(SUMMSL) ; +$G(SUMMSL)
 .S TAWSUM=TAWSUM+$G(SUMDLP) ; +$G(SUMATAW)+$G(SUMADLP)
 .I $$TAWMSD^W4PRM S TAWSUM=TAWSUM+$G(SUMTAW)
 .S CREDSUM=CREDSUM+$G(SUMAMSD)+$G(SUMAMSL)+$G(SUMADLP)+$G(SUMAMSL)
 .S GUESTS=GUESTS+$G(@$$^W4GL("TOT")@(DAT,"SD",1))
 .S BIT=BIT+$G(@$$^W4GL("TOT")@(DAT,"BIT",1))
 ;
 D OPNJSN(DT2,"deps")
 D HD
 D W("income","{",1)
 D W("start_date",$ZD(DT1,"YEAR-MM-DD"))
 D W("end_date",$ZD(DT2,"YEAR-MM-DD"))
 D W("transactions_date",$ZD($H,"YEAR-MM-DD"))
 ;
 D W("register",$J(RESTSUM,2,2))
 D W("take_away",$J(TAWSUM,2,2))
 D W("delivery",$J(DLVSUM,2,2))
 D W("credit",CREDSUM)
 ; 
 S N="" F  S N=$O(@$$^W4GL("W4RSTGO")@(N)) Q:N=""  D
 .S DEP=$G(^(N))
 .S SUM=$G(@VRM1@(DT,"DEP",N))
 .D W(DEP,$J(SUM,2,2))
 ;
 D W("cancel",BIT)
 D W("customers",GUESTS,1)
 D W1("}")
 ;
 D RSTGEND
 D SEND(DT2,"deps")
 Q
 ;
 ;
PAR(DT1,DT2) ;
 N (JB,%ARG,%REM,DT1,DT2)
 D ^%L1TS
 D VRM
 D OPNJSN(DT2,"itm")
 D HD
 D W("start_date",$ZD(DT1,"YEAR-MM-DD"))
 D W("end_date",$ZD(DT2,"YEAR-MM-DD"))
 D W("transactions_date",$ZD($H,"YEAR-MM-DD"))
 D W("products","[",1)
 S N="" F  S N=$O(@VRM@("PAR",N)) Q:N=""  D
 .D W1("{")
 .D W("id",N)
 .S NM=$$SHEM^W4P(N)
 .S NM=$$HB(NM)
 .S QN=$G(@VRM@("PAR",N,"QN"))
 .S SUM=$J($G(@VRM@("PAR",N,"SUM")),2,2)
 .D W("name",NM)
 .D W("sold",QN)
 .D W("total",SUM,1)
 .D W1("}")
 .I $O(@VRM@("PAR",N))'="" D W1(",")
 ;
 D W1("]")
 ;
 D RSTGEND
 D SEND(DT2,"itm")
 Q
 ;
 ;
WORK(DT1,DT2) ;
 N (JB,%ARG,%REM,DT1,DT2) D ^%L1TS
 S TEMP=$$^W4MAIN("TEMP") K @TEMP
 D PREP^W4LEVD(DT1,DT2)
 D HD
 D W("employees","[",1)
 ;
 S SUG="" F  S SUG=$O(@TEMP@(SUG)) Q:SUG=""  D
 .S OV="" F  S OV=$O(@TEMP@(SUG,OV)) Q:OV=""  D
 ..S SHURA="" F  S SHURA=$O(@TEMP@(SUG,OV,SHURA)) Q:SHURA=""  D
 ...S A=$G(^(SHURA))
 ...S DATIN=$P(A,"*") I 'DATIN Q
 ...S TIMEIN=$P(A,"*",3)
 ...S DATOU=$P(A,"*",4)
 ...S TIMEOU=$P(A,"*",6)
 ...D W1("{")
 ...D W("number",OV)
 ...S OV1=$$^W4NAME(OV)
 ...D W("full_name",$$HB(OV1))
 ...D W("start_date",$$DATRSTG(DATIN))
 ...D W("end_date",$$DATRSTG(DATOU))
 ...D W("start_time",$$TIMERSTG(TIMEIN))
 ...D W("end_time",$$TIMERSTG(TIMEOU))
 ...S ID=$$GET1^W4LEVPR("TZ",OV)
 ...D W("identifier",ID,1)
 ...D W1("}")
 ...I $O(@TEMP@(SUG))="",$O(@TEMP@(SUG,OV))="",$O(@TEMP@(SUG,OV,SHURA))="" Q
 ...D W1(",")
 ;
 D W1("]")
 ;
 D RSTGEND
 Q
 ;
HD ;
 N KEY S KEY=$$KEY ;
 W !
 D W1("{")
 D W("restigo","{",1)
 D W("branch_id",$$BRANCH)
 D W("key",KEY)
 Q
 ;
KEY(STAM) ;
 ;"y$10$jCYx3tTVhkCDfrCwcrrGROh4E4WaNmNV5DvSPv7NePU7o98A7UIpi$2"
 Q $G(@$$^W4PRM@("RSTGO","KEY"))
 ;
BRANCH(STAM) ;
 Q $G(@$$^W4PRM@("RSTGO","BRANCH"))
 ;
W(TAG,VL,PR) ;
 I '$$NUM(VL),$E(VL)'="""",VL'?1P S VL=""""_VL_""""
 W """"_TAG_""": "_VL I '$G(PR) W ","
 W !
 N SH,S1
 S S1=$$^W4MAIN("TMPS111")
 S SH=$O(@S1@(999999),-1)+1
 S @S1@(SH)=""""_TAG_""": "_VL
 I '$G(PR) S @S1@(SH)=@S1@(SH)_","
 Q
 ;
W1(VL) ;
 W VL,!
 N SH,S1
 S S1=$$^W4MAIN("TMPS111")
 S SH=$O(@S1@(999999),-1)+1
 S @S1@(SH)=VL
 Q
 ;
NUM(VL)
 I VL?."-"1N.N.".".N Q 1
 Q 0
 ;
DATRSTG(DAT) ;
 N DT S DT=$$^%L1DC(DAT,3)
 Q $ZD(DT,"YEAR-MM-DD")
 ;
TIMERSTG(TIME) ;
 Q TIME
 ;
VRM ;
 S VRM=$$^W4MAIN("VRM")
 Q
VRM1 ;
 S VRM1=$$^W4MAIN("VRM1")
 Q
 ;
RSTGEND ;
 D W1(" }")
 D W1("}")
 Q
 ;
HB(TX) ;
 I '$D(TS0)!'$D(TS1) D ^%L1TS
 S TX=$$INVH^%L1FRM(TX)
 S TX=$TR(TX,"\","/")
 I TX["""" S TX=$$RPL^%L1FRM(TX,"""","\""")
 Q $TR(TX,TS0,TS1)
 ;
 ;
SEND(DT2,KIND) ;
 N FILEIN S FILEIN=$$FILEIN(DT2,KIND)
 C FILEIN
 N URL
 I KIND="deps" S URL="https://www.restigo.co.il/app/api/branch/receive/json/income.php"
 I KIND="itm" S URL="https://www.restigo.co.il/app/api/branch/receive/json/products.php"
 I KIND="wrk" S URL="https://www.restigo.co.il/app/api/branch/receive/json/employeehours.php"
 I KIND="emp" S URL="https://www.restigo.co.il/app/api/elpos/receive/employees.php"
 Q:'$L($G(URL))
 ;
 N FILEOU S FILEOU="/tmp/rstg"_$$BRANCH_"_"_DT2_KIND_".out"
 N FLIN S FLIN=FILEIN_".utf"
 ZSY "iconv -c -f cp1255 -t utf-8 "_FILEIN_" -o "_FLIN
 ;;D
 .S BZLTMP=$$^WBTMP_"bztmp"_+$$^W4MYDVN
 .O BZLTMP:(NEWVERSION:REWIND:GROUP="rw")
 .U BZLTMP W $C(239,187,191) C BZLTMP
 .S CMD0="/usr/bin/iconv -c -f cp862 -t utf-8 "_FILEIN_" >> "_BZLTMP_";/bin/cp "_BZLTMP_" "_FLIN
 .ZSY CMD0
 ;
 S CMD="curl -m 30 -s -d@"_FLIN_" "_URL_" -o "_FILEOU
 ZSY CMD
 ;
 N H S H=+$H
 N SH S SH=$O(@$$^W4GL("W4RSTGPR")@(H,99999),-1)+1
 S @$$^W4GL("W4RSTGPR")@(H,SH,"CMD")=CMD
 S @$$^W4GL("W4RSTGPR")@(H,SH,"ZSY")=$ZSY
 ;;S @$$^W4GL("W4RSTGPR")@(H,SH,"ZS")=$ZS
 Q
 ;
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
