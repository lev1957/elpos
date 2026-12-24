W4RSTGSN(JB,DT)  ; [ 09.02.20 12:04 ] [ 23.01.20 11:10 ] [ 06.01.20 12:12 ] 
 ;-------------------------------------------------------
 ; PARAMETERS :
 ; ^P1PRM("RSTG")=1
 ; ^P1PRM("RSTG","BRANCH")=BRANCH NUMBER
 ; ^P1PRM("RSTG","KEY")=BRANCH KEY
 ;
 ; ^W4RSTGO(1)=alcohol
 ; ^W4RSTGO(2)=drinks
 ; ^W4RSTGO(3)=desserts
 ;
 ; $$TAWMSD^W4PRM - IF TAW INCLUDE TAW OF REST
 ;-------------------------------------------------------
 ;
 N (JB,%ARG,%REM,DT)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 S DT=$$^%L1DC(DT,3)
 ;
 S HZ1=$O(@$$^W4REF@(DT,""))
 S HZ2=$O(@$$^W4REF@(DT,""),-1)
 ;
 I HZ1,HZ2 D
 .S DAT1=$P($P($G(@$$^W4ORD@(HZ1)),"\",4)," ")
 .S DAT2=$P($P($G(@$$^W4ORD@(HZ2)),"\",4)," ")
 .;
 .S DT1=$$^%L1DC(DAT1,3)
 .S DT2=$$^%L1DC(DAT2,3)
 ;
 I 'HZ1!'HZ2 S (DT1,DT2)=DT
 ;
 S Z1=$$^W4GL("Z1")
 S PLUTOT=$$^W4GL("PLUTOT")
 ;
 K @$$^W4MAIN("TMPS111")
 D VRM K @VRM
 D VRM1 K @VRM1
 ;
 D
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
 D PREP^W4LEVD(DT,DT)
 ; 
 D DEPS(DT1,DT2)
 D PAR(DT1,DT2)
 ;
 D OPNJSN(DT,"wrk")
 D WORK(DT)
 D SEND(DT,"wrk")
 ;
 Q
 ;
 ; 
FILEIN(DT,KIND) ;
 Q "/tmp/rstg"_$$BRANCH_"_"_DT_"."_KIND
 ;
FILEOU(DT,KIND) ;
 Q "/tmp/rstg"_$$BRANCH_"_"_DT_KIND_".out"
 ; 
OPNJSN(DT,KIND) ; 
 S FILEIN=$$FILEIN(DT,KIND)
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
 S DT=DT1
 D
 .N DAT S DAT=$ZD(DT,"YYMMDD")
 .D ^W4SUMZRO
 .D ^W4SUM
 .;
 .S RESTSUM=RESTSUM+$G(SUMMSD) ;+$G(SUMAMSD)
 .S DLVSUM=DLVSUM+$G(SUMMSL) ; +$G(SUMMSL)
 .S TAWSUM=TAWSUM+$G(SUMDLP) ; +$G(SUMATAW)+$G(SUMADLP)
 .I $$TAWMSD^W4PRM S TAWSUM=TAWSUM+$G(SUMTAW)
 .S CREDSUM=CREDSUM+$G(SUMAMSD)+$G(SUMAMSL)+$G(SUMADLP)
 .S GUESTS=GUESTS+$G(@$$^W4GL("TOT")@(DAT,"SD",1))
 .S BIT=BIT+$G(@$$^W4GL("TOT")@(DAT,"BIT",1))
 ;
 D OPNJSN(DT,"deps")
 D HD
 D W("income","{",1)
 D W("start_date",$ZD(DT1,"YEAR-MM-DD"))
 D W("end_date",$ZD(DT2,"YEAR-MM-DD"))
 D W("transactions_date",$ZD(DT,"YEAR-MM-DD"))
 ;
 ;;D W("register",$J(RESTSUM,2,2)) ; -- 15/09/19 LEV 
 D W("register",$J(RESTSUM+TAWSUM+DLVSUM,2,2))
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
 D SEND(DT,"deps")
 Q
 ;
 ;
PAR(DT1,DT2) ;
 N (JB,%ARG,%REM,DT1,DT2)
 S DT=DT1
 D ^%L1TS
 D VRM
 D OPNJSN(DT,"itm")
 D HD
 D W("start_date",$ZD(DT1,"YEAR-MM-DD"))
 D W("end_date",$ZD(DT2,"YEAR-MM-DD"))
 D W("transactions_date",$ZD(DT1,"YEAR-MM-DD"))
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
 D SEND(DT,"itm")
 Q
 ;
 ;
WORK(DT) ;
 N (JB,%ARG,%REM,DT) D ^%L1TS
 S TEMP=$$^W4MAIN("TEMP") K @TEMP
 S DT0=DT
 ;;I $P($H,",",2)<(6*3600),'$D(@$$^W4GL("P1DZ")) S DT0=DT-1
 D PREP^W4LEVD(DT0,DT)
 ;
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
 ...S ID=$$GET1^W4LEVPR(OV,"TZ")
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
 I VL?2N.N,$E(VL)="0" Q 0
 I VL?8N.N Q 0
 I VL?."-"1N.N.".".N Q 1
 Q 0
 ;
DATRSTG(DAT) ;
 I $G(DAT)="" Q ""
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
 S TX=$TR(TX,"\]},","/   ")
 I TX["""" S TX=$$RPL^%L1FRM(TX,"""","\""")
 Q $TR(TX,TS0,TS1)
 ;
 ;
SEND(DT,KIND) ;
 N FILEIN S FILEIN=$$FILEIN(DT,KIND)
 C FILEIN
 N URL
 ;;I KIND="deps" S URL="https://www.restigo.co.il/app/api/branch/receive/json/income.php"
 ;;I KIND="itm" S URL="https://www.restigo.co.il/app/api/branch/receive/json/products.php"
 ;;I KIND="wrk" S URL="https://www.restigo.co.il/app/api/branch/receive/json/employeehours.php"
 ;;I KIND="emp" S URL="https://www.restigo.co.il/app/api/elpos/receive/employees.php"
 ;
 I KIND="deps" S URL="https://app.restigo.co.il/api/pos/elpos/receive/income"
 I KIND="wrk" S URL="https://app.restigo.co.il/api/pos/elpos/receive/employees"
 I KIND="itm" S URL=" https://app.restigo.co.il/api/pos/elpos/receive/products"
 I KIND="emp" S URL="https://app.restigo.co.il/api/pos/elpos/receive/employees.php"
 Q:'$L($G(URL))
 ;
 N FILEOU S FILEOU=$$FILEOU(DT,KIND)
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
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
