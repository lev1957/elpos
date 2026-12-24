W4RSTGSN(JB,DT)  ; [ 01.05.22 10:28 ] [ 28.02.22 11:02 ] [ 26.01.22 19:40 ] 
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
 ;;S ^AA("RSTGSN","JB")=JB
 ;;S ^AA("RSTGSN","DT")=DT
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
 ;;I 'HZ1!'HZ2 S (DT1,DT2)=DT
 S (DT1,DT2)=DT
 ;
 S Z1=$$^W4GL("Z1")
 ;
 D PREPPAR
 ; 
 D DEPS(DT,DT)
 D PAR(DT,DT)
 ;
 D OPNJSN(DT,"wrk")
 D WORK(DT)
 D SEND(DT,"wrk")
 ;
 D ^W4MNYSN(JB,DT,DT) ; 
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
 .;;I $$TAWMSD^W4PRM S TAWSUM=TAWSUM+$G(SUMTAW)
 .S TAWSUM=TAWSUM+$G(SUMTAW)
 .S CREDSUM=CREDSUM+$G(SUMAMSD)+$G(SUMAMSL)+$G(SUMADLP)+$G(SUMATAW)
 .S GUESTS=GUESTS+$G(@$$^W4GL("TOT")@(DAT,"SD",1))
 .S BIT=BIT+$G(@$$^W4GL("TOT")@(DAT,"BIT",1))
 ;
 D OPNJSN(DT,"deps")
 D HD
 ;
 I '$G(@$$^W4PRM@("RSTGNEW")) D MNYOLD(DT)
 I $G(@$$^W4PRM@("RSTGNEW")) D MNYNEW(DT)
 ;
 D SEND(DT,"deps")
 Q
 ;
NZ(DT) ;
 N N,Z S Z=""
 S N="" F  S N=$O(@$$^W4GL("Z")@(DT,N)) Q:N=""  S Z=Z_N_","
 Q $E(Z,1,$L(Z)-1)
 ;
 ; 
PREPPAR ;
 D ^W4RSTGP1(DT) Q
 ; --------------------  OLD !!! -------------------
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
 ...S KV=$$SUG^W4P(N) ;;Q:'KV
 ...S QN=$P(A,"*",1)
 ...S SUM=$P(A,"*",2)
 ...S HNP=$P(A,"*",4)
 ...S @VRM1@(DT,"PAR",N,"QN")=$G(@VRM1@(DT,"PAR",N,"QN"))+QN
 ...S @VRM1@(DT,"PAR",N,"SUM")=$G(@VRM1@(DT,"PAR",N,"SUM"))+(SUM-HNP)
 ...S DEPR=+$G(@$$^W4GL("PARSUG")@(+KV,"RSTGO"))
 ...S @VRM1@("DEP",DEPR)=$G(@VRM1@("DEP",DEPR))+(SUM-HNP)
 ...
 ...S @VRM@("PAR",N,"QN")=$G(@VRM@("PAR",N,"QN"))+QN
 ...S @VRM@("PAR",N,"SUM")=$G(@VRM@("PAR",N,"SUM"))+(SUM-HNP)
 ...S @VRM@("DEP",DEPR)=$G(@VRM@("DEP",DEPR))+(SUM-HNP)
 Q
 ;
 ;
PAR(DT1,DT2) ;
 ;;I $G(@$$^W4PRM@("NEWRSTG")) D ^W4RSTGP2($G(DT1),$G(DT2)) Q
 D ^W4RSTGP2($G(DT1),$G(DT2)) Q
 N (JB,%ARG,%REM,DT1,DT2)
 S DT=DT1
 D ^%L1TS
 D VRM
 ;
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
 I $P($H,",",2)<(6*3600),'$D(@$$^W4GL("P1DZ")) S DT0=DT-1
 D PREP^W4LEVD(DT0,DT)
 ;
 D HD
 D W("employees","[",1)
 ;
 S SUG="" F  S SUG=$O(@TEMP@(SUG)) Q:SUG=""  D
 .S OV="" F  S OV=$O(@TEMP@(SUG,OV)) Q:OV=""  D
 ..S SHURA="" F  S SHURA=$O(@TEMP@(SUG,OV,SHURA)) Q:SHURA=""  D
 ...S A=$G(^(SHURA))
 ...S DATIN=$P(A,"*") ;;I 'DATIN Q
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
 ;;U 0 ; ***
 I '$$NUM(VL),$E(VL)'="""",VL'?1P,$G(PR)'<0 S VL=""""_VL_""""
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
 ;;U 0 ; ***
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
 I KIND="deps" S URL="https://app.restigo.co.il/api/pos/elpos/receive/income"
 I KIND="itm" S URL="https://app.restigo.co.il/api/pos/elpos/receive/products"
 I KIND="wrk" S URL="https://app.restigo.co.il/api/pos/elpos/receive/employees"
 I KIND="emp" S URL="https://app.restigo.co.il/api/pos/elpos/receive/employees"
 Q:'$L($G(URL))
 ;
 N FILEOU S FILEOU=$$FILEOU(DT,KIND)
 N FLIN S FLIN=FILEIN_".utf"
 ZSY "iconv -c -f cp1255 -t utf-8 "_FILEIN_" -o "_FLIN
 ;
 S CMD="curl -m 15 -s -w ""%{http_code}"" -H ""content-type:application/json"" -d@"_FLIN_" "_URL_" -o "_FILEOU
 ZSY CMD
 ;
 N H S H=+$H
 N SH S SH=$O(@$$^W4GL("W4RSTGPR")@(H,99999),-1)+1
 S @$$^W4GL("W4RSTGPR")@(H,SH,"CMD")=CMD
 S @$$^W4GL("W4RSTGPR")@(H,SH,"ZSY")=$ZSY
 ;;S @$$^W4GL("W4RSTGPR")@(H,SH,"ZS")=$ZS
 Q
 ;
 ;
MNYOLD(DT) ; 
 D W("income","{",1)
 D W("start_date",$ZD(DT1,"YEAR-MM-DD"))
 D W("end_date",$ZD(DT2,"YEAR-MM-DD"))
 D W("transactions_date",$ZD(DT,"YEAR-MM-DD"))
 N NZ S NZ=$$NZ(DT)
 D W("z",NZ)
 ;
 D W("register",$J(RESTSUM+TAWSUM+DLVSUM,2,2))
 ;;D W("take_away",$J(TAWSUM,2,2))
 D W("take_away",$J(0,2,2))
 ;;D W("delivery",$J(DLVSUM,2,2))
 D W("delivery",$J(0,2,2))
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
 Q
 ;
 ; 
MNYNEW(DT) ;
 N M S M(1)="xwea"
 S M(2)="axr"
 ; 
 N SOAD
 D W("income","{",1)
 D W("startDate",$ZD(DT1,"YEAR-MM-DD"))
 D W("endDate",$ZD(DT2,"YEAR-MM-DD"))
 D W("transactionsDate",$ZD(DT,"YEAR-MM-DD"))
 N NZ S NZ=$$NZ(DT)
 D W1("""zNumber"":"""_NZ_""",")
 S SOAD=$$QNPAY(DT)
 D W("totalCustomers",SOAD)
 ;
 D W("breakdownShifts","[",1)
 S MAXSHIFT=$S($G(@$$^W4PRM@("SHIFT2")):2,1:1)
 F SHIFT=1:1:MAXSHIFT D
 .D W1("{")
 .D W("shiftType","shiftID-"_SHIFT)
 .D W("shiftName",$$HB(M(SHIFT)))
 .D W("totalCharged",$$TOT(DT,"SHOV",SHIFT))
 .D W("totalRefunded",$$TOT(DT,"SZIC",SHIFT))
 .D W("breakdownOrders","[",1)
 .D W1("{")
 .D PAYM(DT,SHIFT,2,"dcrqn")
 .D W1(",{")
 .D PAYM(DT,SHIFT,1,"TAKEAWAY")
 .D W1(",{")
 .D PAYM(DT,SHIFT,3,"migelyn")
 D W1("]}]}}}")
 Q  ; 
 ; 
 ;
PAYM(DT,SHIFT,SUG,SUG1)
 D W("orderType",SUG)
 D W("orderName",$$HB(SUG1))
 D W("totalCharged",$$TOT(DT,"SHOV",SHIFT,SUG))
 D W("totalRefunded",$$TOT(DT,"SZIC",SHIFT,SUG))
 D W("breakdownPayments","[",1)
 D PAYMKND(SUG,SHIFT,"credit","i`xy`")
 D W1(",")
 D PAYMKND(SUG,SHIFT,"cash","onefn")
 D W1(",")
 D PAYMKND(SUG,SHIFT,"wolt","hlee")
 D W1("]}")
 Q
 ;
 ;
PAYMKND(SUG,SHIFT,VT,VT1)
 N CODTS S CODTS=0
 I VT="credit" S CODTS=3
 I VT="cash" S CODTS=1
 I VT="wolt" S CODTS=4
 ;
 D W1("{") 
 D W("paymentType",VT)
 D W("paymentName",$$HB(VT1))
 D W("totalCharged",$$TOT(DT,"SHOV",SHIFT,SUG,CODTS))
 D W("totalRefunded",$$TOT(DT,"SZIC",SHIFT,SUG,CODTS))
 D W("totalCustomers",$$QNPAY(DT,SHIFT,SUG,CODTS))
 D W1("""calcInTotalZ"":true}")
 Q
 ;
 ; 
TOT(DT,HOV,SHIFT,SUG,CODTS) ; 
 I $G(DT)="" Q 0 
 I $G(HOV)="" Q 0 
 I $G(SHIFT)="" Q 0 
 N GL S GL=$$^W4GL("TOT")
 N SUM S SUM=0
 N N,N1
 N DAT S DAT=$ZD(DT,"YYMMDD")
 S N="" F  S N=$O(@GL@(DAT,HOV,SHIFT,N)) Q:N=""  D
 .S N1="" F  S N1=$O(@GL@(DAT,HOV,SHIFT,N,N1)) Q:N1=""  D
 ..I $G(CODTS)="",N1="LKH" Q
 ..I '$$DEF($G(SUG),$G(CODTS),N,N1) Q
 ..N SUMHZ S SUMHZ=$G(^(N1))
 ..I $G(CODTS)=1,CODTS="T" S SUMHZ=-SUMHZ
 ..S SUM=SUM+SUMHZ
 Q SUM
 ;
 ;
QNPAY(DT,SHIFT,SUG,CODTS) ; 
 I $G(DT)="" Q 0 
 N GL S GL=$$^W4GL("TOT")
 ;
 N SUM S SUM=0
 N N,N1
 N DAT S DAT=$ZD(DT,"YYMMDD")
 N HOV F HOV="#SHOV","#SZIC" D
 .S SH="" F  S SH=$O(@GL@(DAT,HOV,SH)) Q:SH=""  D
 ..I $G(SHIFT),SH'=SHIFT Q
 ..S N="" F  S N=$O(@GL@(DAT,HOV,SH,N)) Q:N=""  D
 ...S N1="" F  S N1=$O(@GL@(DAT,HOV,SH,N,N1)) Q:N1=""  D
 ....I $G(CODTS)="",N1="LKH" Q
 ....I '$$DEF($G(SUG),$G(CODTS),N,N1) Q
 ....N QN S QN=$G(^(N1)) I HOV="#SZIC" S QN=-QN
 ....S SUM=SUM+QN
 Q SUM
 ;
 ;
DEF(SUG,CODTS,N,N1) ;
 I $G(SUG),SUG'=N Q 0
 I $G(CODTS)=1,N1'="F",N1'="T" Q 0
 I $G(CODTS)=2,N1'="G",N1'="GO",N1'="GB" Q 0
 I $G(CODTS)=3,$E(N1)'="V" Q 0
 I $G(CODTS)=4,$E(N1)'="H" Q 0
 Q 1
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
