W4RSTGSN(JB,DT)  ; [ 27.11.26 12:34 ] [ 26.11.26 07:19 ] [ 09.11.26 13:27 ] 
 ;-------------------------------------------------------
 ; PARAMETERS :
 ; ^P1PRM("RSTG")=1
 ; ^P1PRM("RSTG","BRANCH")=BRANCH NUMBER
 ; ^P1PRM("RSTG","KEY")=BRANCH KEY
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
 D SNDWORK(DT,1)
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
 D ^W4RSTGP2($G(DT1),$G(DT2))
 Q
 ;
 ;
SNDWORK(DT,ALLWORK) ;
 D OPNJSN(DT,"wrk")
 D WORK(DT,1,$G(ALLWORK))
 D SEND(DT,"wrk")
 Q  ;
 ;
 ;
WORK(DT,COMPTIP,ALLWORK) ;
 N (JB,%ARG,%REM,DT,COMPTIP,ALLWORK,EMPCONT) D ^%L1TS
 S EMPCONT=0
 S TEMP=$$^W4MAIN("TEMP") K @TEMP
 S DT0=DT
 ;;I $P($H,",",2)<(6*3600),'$D(@$$^W4GL("P1DZ")) S DT0=DT-1; -- 04.12.25 --> COMMENT
 S DT2=$O(@$$^W4GL("Z")@(DT))
 S DT2=$S(DT2="":DT,1:DT2-1)
 I DT2<DT0 S DT2=DT0
 ;
 D PREP^W4LEVD(DT0,DT2)
 ;
 K MTIP
 ;
 I $G(COMPTIP) D
 .S N="" F  S N=$O(@$$^W4REF@(DT,N)) Q:N=""  D
 ..S SL=$$PSL^W4HZMST(N)
 ..S OVN=$$SL2OV^W4CLKVW(SL)
 ..S OVN=$$DOP^W4NAME(OVN)
 ..I 'OVN S OVN=99999
 ..I 'SL S SL=9999,OVN=99999
 ..S N1="" F  S N1=$O(@$$^W4ORD@(N,"CB","V",N1)) Q:N1=""  D
 ...S A=$G(^(N1)),TIP=$P(A,"*",27)
 ...S MTIP(OVN)=$G(MTIP(OVN))+TIP
 ;
 D HD
 D W("employees","[",1)
 ;
 S FIRST=1
F S SUG="" F  S SUG=$O(@TEMP@(SUG)) Q:SUG=""  D
 .S OV="" F  S OV=$O(@TEMP@(SUG,OV)) Q:OV=""  D
 ..S SHURA="" F  S SHURA=$O(@TEMP@(SUG,OV,SHURA)) Q:SHURA=""  D
 ...N SGOVD S SGOVD=0
 ...S A=$G(^(SHURA))
 ...S SGOVD=+$G(@TEMP@(SUG,OV,SHURA,"SGOVD"))
 ...N OVD S OVD=$$DOP^W4NAME(OV)
 ...S WASEMP=0
 ...D EMPSTR(OV,A,$G(MTIP(OVD)),SGOVD)
 ...I '$G(COMPTIP),$O(@TEMP@(SUG))="",$O(@TEMP@(SUG,OV))="",$O(@TEMP@(SUG,OV,SHURA))="" Q
 ...;;I 'WASEMP D W1(",")
 ;
 I $G(COMPTIP) D
 .S OV=99999
 .I $G(MTIP(OV)) D
 ..S A=DT_"**00:00*"_DT_"**00:01"
 ..D EMPSTR(OV,A,$G(MTIP(OV)))
 ;
 D W1("]")
 ;
 D RSTGEND
 Q
 ;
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
 I '$$NUM(VL),$E(VL)'="""",VL'?1P,$G(PR)'<0,VL'="true",VL'="false" S VL=""""_VL_""""
 W """"_TAG_""": "_VL I '$G(PR) W ","
 W !
 N SH,S1
 ;;S S1=$$^W4MAIN("TMPS111")
 ;;S SH=$O(@S1@(999999),-1)+1
 ;;S @S1@(SH)=""""_TAG_""": "_VL
 ;;I '$G(PR) S @S1@(SH)=@S1@(SH)_","
 ;
 I $G(WASEMP)'="0",'$G(ALLWORK) Q
 D
 .I TAG["restigo"!(TAG["branch_id")!(TAG["key")!(TAG["employees") Q
 .N H S H=+$H
 .N SHW S SHW=$O(@$$^W4GL("W4RSTGPW")@(H,9999999),-1)+1
 .S @$$^W4GL("W4RSTGPW")@(H,SHW)=""""_TAG_""": "_VL_"\"_$H
 Q
 ;
W1(VL) ;
 ;;U 0 ; ***
 W VL,!
 N SH,S1
 ;;S S1=$$^W4MAIN("TMPS111")
 ;;S SH=$O(@S1@(999999),-1)+1
 ;;S @S1@(SH)=VL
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
 I KIND="deps" S URL="https://api.restigo.co.il/api/pos/elpos/receive/income"
 I KIND="itm" S URL="https://api.restigo.co.il/api/pos/elpos/receive/products"
 I KIND="wrk" S URL="https://api.restigo.co.il/api/pos/elpos/receive/employees"
 I KIND="emp" S URL="https://api.restigo.co.il/api/pos/elpos/receive/employees"
 Q:'$L($G(URL))
 ;
 N FILEOU S FILEOU=$$FILEOU(DT,KIND)
 N FLIN S FLIN=FILEIN_".utf"
 ZSY "iconv -c -f cp1255 -t utf-8 "_FILEIN_" -o "_FLIN
 ;
 S CMD="curl -m 25 -s -w ""%{http_code}"" -H ""content-type:application/json"" -d@"_FLIN_" "_URL_" -o "_FILEOU
 ZSY CMD
 ;
 N H S H=+$H
 N SH S SH=$O(@$$^W4GL("W4RSTGPR")@(H,99999),-1)+1
 S @$$^W4GL("W4RSTGPR")@(H,SH,"CMD")=CMD
 S @$$^W4GL("W4RSTGPR")@(H,SH,"ZSY")=$ZSY
 S @$$^W4GL("W4RSTGPR")@(H,SH,"TIME")=$ZD($H,"DD.MM.YY 24:60")
 ;
 I KIND="wrk"!(KIND="emp") D
 .I $G(WASEMP),'$G(ALLWORK) Q
 .N SHW S SHW=$O(@$$^W4GL("W4RSTGPW")@(H,9999999),-1)+1
 .S @$$^W4GL("W4RSTGPW")@(H,SHW)="CMD  : "_CMD
 .S SHW=SHW+1
 .S @$$^W4GL("W4RSTGPW")@(H,SHW)="ZSY  : "_$ZSY
 .S SHW=SHW+1
 .S @$$^W4GL("W4RSTGPW")@(H,SHW)="TIME : "_$ZD($H,"DD.MM.YY 24:60")
 . 
 .O FLIN:(REWIND:READONLY)
 .N A F  U FLIN R A Q:$ZEOF  D
 ..N SHW S SHW=$O(@$$^W4GL("W4RSTGPW")@(H,9999999),-1)+1
 ..S @$$^W4GL("W4RSTGPW")@(H,SHW)="CONT : "_$E(A,1,2000)
 .C FLIN
 .
 .I '$$EXIST^%L1ZOS(FILEOU) Q
 .O FILEOU:(REWIND:READONLY)
 .N A F  U FILEOU R A Q:$ZEOF  D
 ..N SHW S SHW=$O(@$$^W4GL("W4RSTGPW")@(H,9999999),-1)+1
 ..I A="" Q
 ..S @$$^W4GL("W4RSTGPW")@(H,SHW)="RESP : "_$E(A,1,2000)
 .C FILEOU
 ;
 I $$PAPJ^W4PRM D
 .N URL1 S URL1="https://webhook.restomate.co.il/papa-johns/webhook/"_$P(URL,"/",$L(URL,"/"))
 .N FILEOU1 S FILEOU1=FILEOU_".1"
 .S CMD="curl -m 25 -s -w ""%{http_code}"" -H ""content-type:application/json"" -d@"_FLIN_" "_URL1_" -o "_FILEOU1
 .ZSY CMD
 ;
 H 2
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
 D SCOMP^W4TOT(DT,DT)
 ;
 N M S M(1)="xwea"
 S M(2)="axr"
 ; 
 ;
 D 
 .N (JB,%ARG,%REM,DT,AVRPREP,DLVPREPN)
 .S (D1,D2)=DT N DT
 .D FRM^W4TMPREP
 .S AVRPREP=$G(AVR(D1))
 ;
 S AVRLEAV=$$AVR(DT,4,"*")
 ;
 N SOAD
 D W("income","{",1)
 D W("startDate",$ZD(DT,"YEAR-MM-DD"))
 D W("endDate",$ZD(DT,"YEAR-MM-DD"))
 D W("transactionsDate",$ZD(DT,"YEAR-MM-DD"))
 N NZ S NZ=$$NZ(DT)
 D W1("""zNumber"":"""_NZ_""",")
 S SOAD=$$QNPAY(DT)
 I SOAD["\" S SOAD=$P(SOAD,"\",2)
 D W("totalCustomers",SOAD)
 D W("AvgLeaveTime",AVRLEAV) ; -- 15.08.24
 ;
 S PREPORD=0 D
 .N TMPPC S TMPPC=$$^W4MAIN("TMPPC")
 .N N,K S N="",K=0 F  S N=$O(@TMPPC@(N)) Q:N=""  S K=K+1
 .S PREPORD=K
 D W("Sumorderprep",PREPORD) ; -- 15.08.24
 ;
 D W("Prepontime",+$G(DLVPREPN)) ; -- 15.08.24
 D W("Sumorderdelivery",+$G(DLVQS)) ; -- 15.08.24
 D W("Deliverontime",+$G(DLVQ30)) ; -- 15.08.24
 
 D W("breakdownShifts","[",1)
 S MAXSHIFT=$S($G(@$$^W4PRM@("SHIFT2")):2,1:1)
 F SHIFT=1:1:MAXSHIFT D
 .D W1("{")
 .D W("shiftType","shiftID-"_SHIFT)
 .D W("shiftName",$$HB(M(SHIFT)))
 .D W("totalCharged",$$TOT(DT,"SHOV",SHIFT))
 .D W("totalRefunded",$$TOT(DT,"SZIC",SHIFT)) ; -- 01/01/24
 .D W("countRefunded",$$TOT(DT,"#SZIC",SHIFT)) ; -- 23/01/26
 .;;D W("countRefundedcash",$$TOT(DT,"#SZIC",SHIFT,"",1)) ; -- 18/03/26
 .D BITHNH(DT,SHIFT)
 .;;D W("numberItemsRefunded",SQNBIT) ; -- 15.08.24
 .;;D W("sumItemsRefunded",SBITP) ; -- 15.08.24
 .D W("Totaldiscount",QHNH+QHNHP)
 .D W("Sumdiscount",SHNH+SHNHP)
 .D W("breakdownOrders","[",1)
 .D W1("{")
 .D PAYM(DT,SHIFT,2,"dcrqn")
 .D W1(",{")
 .D PAYM(DT,SHIFT,1,"TAKEAWAY")
 .D W1(",{")
 .D PAYM(DT,SHIFT,4,"WOLT")
 .D W1(",{")
 .D PAYM(DT,SHIFT,5,"HAAT")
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
 D W("totalOrders",$$QNORDS(DT,SHIFT,SUG))
 I SUG'=2 D
 .;;D W("AvgPrepTime",$$AVRTIMPREP(DT,SHIFT,SUG))
 I SUG'=1,SUG'=2 D
 .;;D W("AvgDeliveryTime",$$AVRTIMDLV(DT,SHIFT,SUG))
 D W("breakdownPayments","[",1)
 D PAYMKND(SUG,SHIFT,"credit","i`xy`")
 D W1(",")
 D PAYMKND(SUG,SHIFT,"cash","onefn")
 D W1(",")
 D PAYMKND(SUG,SHIFT,"checks","miwiy")
 D W1(",")
 ;
 F II=51:1:59 D  ; -- GIFT
 .N VT1 S VT1=$G(@$$^W4GL("W4SLK")@(II)) Q:VT1=""
 .D PAYMKND(SUG,SHIFT,II) D W1(",")
 ;
 ;;D W1(",")
 D PAYMKND(SUG,SHIFT,"EFT","zi`wpa dxard")
 N GL S GL=$$^W4GL("TOT")
 N DAT S DAT=$ZD(DT,"YYMMDD")
 N M,N1
 S N1="" F  S N1=$O(@GL@(DAT,"SHOV",SHIFT,SUG,N1)) Q:N1=""  I N1?4N.N  D
 .S M(N1)=""
 S N1="" F  S N1=$O(@GL@(DAT,"SZIC",SHIFT,SUG,N1)) Q:N1=""  I N1?4N.N  D
 .S M(N1)=""
 ;
 I $D(M)>9 D W1(",")
 ;
 S N1="" F  S N1=$O(M(N1)) Q:N1=""  D
 .D PAYMKND(SUG,SHIFT,N1,$$LKH^W4L(N1))
 .I $O(M(N1)) W ","
 ;
 D W1("]}")
 Q
 ;
 ;
PAYMKND(SUG,SHIFT,VT,VT1)
 N CODTS S CODTS=0
 I VT="credit" S CODTS=3
 I VT="cash" S CODTS=1
 I VT="checks" S CODTS=2
 ;
 I VT>50,VT<100 S CODTS=VT,VT1=$G(@$$^W4GL("W4SLK")@(VT)) Q:VT1=""  S CODTS="GFC"_VT
 ;
 I VT="EFT" S CODTS="2B"
 ;
 I VT?4N.N,SUG=5 D
 .S VT=$G(@$$^W4PRM@("WEB","HAAT"))
 .I 'VT,$$PAPJ^W4PRM S VT=12345
 ;
 I VT?4N.N S CODTS=VT
 ;
 D W1("{") 
 D W("paymentType",VT)
 D W("paymentName",$$HB(VT1))
 N TOTH S TOTH=$$TOT(DT,"SHOV",SHIFT,SUG,CODTS)
 D W("totalCharged",TOTH)
 N TOTZ S TOTZ=$$TOT(DT,"SZIC",SHIFT,SUG,CODTS)
 D W("totalRefunded",TOTZ)
 I CODTS=1 D
 .D W("countRefundedcash",$$TOT(DT,"#SZIC",SHIFT,SUG,1)) ; -- 18/03/26
 N QNPAY S QNPAY=$$QNPAY(DT,SHIFT,SUG,CODTS)
 N QNSD S QNSD=QNPAY I QNPAY["\" S QNSD=$P(QNPAY,"\",2)
 D W("totalCustomers",QNSD)
 D W("totalOrders",+QNPAY)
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
 ;
 S N="" F  S N=$O(@GL@(DAT,HOV,SHIFT,N)) Q:N=""  D
 .S N1="" F  S N1=$O(@GL@(DAT,HOV,SHIFT,N,N1)) Q:N1=""  D
 ..N SUMHZ S SUMHZ=$G(^(N1))
 ..I $G(CODTS)="",N1="LKH"!(N1="H") Q
 ..I $G(CODTS)="",N1="T",$$TIPMIN^W4TIPPD(DT) S SUMHZ=$S($$PAPJ^W4PRM:0,1:-SUMHZ)
 ..I $G(CODTS)="",N1="T",'$$TIPMIN^W4TIPPD(DT) S SUMHZ=0
 ..I '$$DEF($G(SUG),$G(CODTS),N,N1) Q
 ..I $G(CODTS)=1,N1="T",$$TIPMIN^W4TIPPD(DT) S SUMHZ=$S($$PAPJ^W4PRM:0,1:-SUMHZ)
 ..I $G(CODTS)=1,N1="T",'$$TIPMIN^W4TIPPD(DT) S SUMHZ=0
 ..S SUM=SUM+SUMHZ
 ;
 I SUM["." S SUM=$J(SUM,2,2)
 Q SUM
 ;
 ;
QNPAY(DT,SHIFT,SUG,CODTS) ; 
 I $G(DT)="" Q 0 
 N GL S GL=$$^W4GL("TOT")
 ;
 N SUM,SUMSD S SUM=0,SUMSD=0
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
 ....N SD S SD=$G(^(N1,"SD")) I HOV="#SZIC" S SD=-SD
 ....S SUM=SUM+QN
 ....S SUMSD=SUMSD+SD
 Q SUM_"\"_SUMSD
 ;
 ;
DEF(SUG,CODTS,N,N1) ;
 I $G(SUG),SUG'=N Q 0
 I $G(CODTS)=1,N1'="F",N1'="T" Q 0
 I $G(CODTS)=2,N1'="GO" Q 0
 I $G(CODTS)="2B",N1'="GB" Q 0
 ;;I $G(CODTS)=37,N1'="GFC" Q 0
 I CODTS?1"GFC"2N,N1'=CODTS Q 0
 I $G(CODTS)=3,$E(N1)'="V" Q 0
 I $G(CODTS)=4,$E(N1)'="H" Q 0
 I CODTS?4N.N,N1'=CODTS Q 0
 Q 1
 ;
QNORDS(DT,SHIFT,SUG) ; 
 N QNORDS S QNORDS=0
 S (STIMPREP,SHPREP)=0
 N HZ S HZ="" F  S HZ=$O(@$$^W4REF@(DT,HZ)) Q:HZ=""  D
 .I $$SHIFT^W4SUM(HZ)'=SHIFT Q
 .I $$VHZ^W4SUM(HZ)'=SUG Q
 .S QNORDS=QNORDS+1
 Q QNORDS
 ;
 ;
AVRTIMPREP(DT,SHIFT,SUG) ; 
 N TMPC,TMPREP,DIF,STIMPREP,SHPREP,AVRTIMPREP
 S (STIMPREP,SHPREP)=0
 N HZ ;;S HZ="" F  S HZ=$O(@$$^W4REF@(DT,HZ)) Q:HZ=""  D  ; -- 25.08.24
 S HZ="" F  S HZ=$O(@$$^W4GL("W4LINKD")@(DT,HZ)) Q:HZ=""  D
 .I '$$HZM^W4MSL(HZ) Q  ; -- ?
 .I $G(SHIFT),$$SHIFT^W4SUM(HZ)'=SHIFT Q
 .I $G(SUG),$$VHZ^W4SUM(HZ)'=SUG Q
 .S TMPC=$$TMPC^W4TMPREP(HZ,DT) ;;($G(@$$^W4ORD@(HZ,"PCAFTPAY"))
 .S TMPREP=$$TMRD^W4TMPREP(HZ,DT)
 .I TMPC=""!(TMPREP="") Q
 .S DIF=$$DIF^%L1TIME(TMPREP,TMPC,1) Q:'DIF
 .S DIF=$J(DIF/60,2,2)
 .I TMPC,TMPREP S STIMPREP=STIMPREP+DIF,SHPREP=SHPREP+1 
 ;
 S AVRTIMPREP=""
 I SHPREP S AVRTIMPREP=$J(STIMPREP/SHPREP,2,2)
 Q AVRTIMPREP 
 ;
 ;
AVRTIMDLV(DT,SHIFT,SUG) ; 
 N STIMDLV,SHTIMDLV,AVRTIMDLV
 S STIMDLV=0,SHTIMDLV=0
 N HZ S HZ="" F  S HZ=$O(@$$^W4REF@(DT,HZ)) Q:HZ=""  D
 .N TIME
 .I '$$HZM^W4MSL(HZ) Q
 .I $$PSL^W4HZMST(HZ)<1 Q
 .I $$IR^W4HZMST(HZ)="TAKEAWAY" Q
 .I $$DEL^W4DEL(HZ) Q
 .I $$SHIFT^W4SUM(HZ)'=SHIFT Q
 .I $$VHZ^W4SUM(HZ)'=SUG Q
 .S TIME=$P($$TIMDLV^W4TOT(HZ),"\",2) I 'TIME Q  ; -- ,"\",2 -- 18/08/24
 .I $G(@$$^W4PRM@("MAXTIME"),180),TIME>^("MAXTIME") Q 
 .S STIMDLV=STIMDLV+TIME,SHTIMDLV=SHTIMDLV+1
 ;
 S AVRTIMDLV=""
 I SHTIMDLV S AVRTIMDLV=$J(STIMDLV/SHTIMDLV,2,2)
 Q AVRTIMDLV 
 ;
 ;
BITHNH(DT,SHIFT) 
 N SHIFTHZ S SQNBIT=0,SHNH=0,SHNHP=0,QHNH=0,QHNHP=0,SBITP=0,SBITDM=0
 ;
 N HZM S HZM="" F  S HZM=$O(@$$^W4REF@(DT,HZM)) Q:HZM=""  D 
 .S SHIFTHZ=$$SHIFT(HZM) I SHIFTHZ'=SHIFT Q 
 .I $$^W4HZMH(HZM) Q
 .I $$I^W4PIZUL(HZM) Q
 .
 .N HNH S HNH=$$SHNH^W4HZMST(HZM)
 .
 .I $$PAPJ^W4PRM,$D(@$$^W4ORD@(HZM,"CB","HNH1")) D
 ..N N1 S N1="",HNH=0 F  S N1=$O(@$$^W4ORD@(HZM,"CB","HNH1",N1)) Q:N1=""  D
 ...N A S A=$G(^(N1)) I $$NOHNH(HZM,N1,A) Q
 ...;;S ^AA("W4RSTGSN-BITHNH",HZM,N1,"HNH11")=$P(A,"*")
 ...S HNH=HNH+$P(A,"*")
 ...S QHNH=QHNH+$S(HNH>0:1,HNH<0:-1,1:0)
 .
 .I HNH S SHNH=SHNH+HNH I '$$PAPJ^W4PRM S QHNH=QHNH+1
 .N BITHN S BITHN=0
 .N I S I="" F  S I=$O(@$$^W4ORD@(HZM,I)) Q:I=""  I I D 
 ..N A,CD S A=$G(^(I)),CD=$P(A,"\")
 ..N SUM S SUM=$P(A,"\",7)
 ..I $E(CD)="-",CD["%" D  Q
 ...I SUM>0 S SBITP=SBITP-SUM
 ...S SHNHP=SHNHP-SUM,QHNHP=QHNHP+$S(SUM<0:1,SUM>0:-1,1:0)
 ..N QNBIT S QNBIT=$$QN^W4HZMST(HZM,I) 
 ..I QNBIT<0,$$AVAR^W4HZMST(HZM,I) Q 
 ..N SUM S SUM=$$SUM^W4HZMST(HZM,I) D  Q:SUM'<0 
 ...;;W "HZM="_HZM_" I="_I_" SUM="_SUM,!
 ..S SQNBIT=SQNBIT-QNBIT
 ..S SBITP=SBITP+SUM
 .N DM S DM=$$DMSH^W4HZMST(HZM) I DM<0 S SBITDM=SBITDM-DM 
 ;
 ;;S ^AA("W4RSTGSN","SHNH")=SHNH
 ;;S ^AA("W4RSTGSN","SHNHP")=SHNHP
 Q
 ;
SHIFT(HZ) ; 
 N TM S TM=$$DATCB^W4HZMST(HZ) 
 S TM=$P(TM,"  ",2) 
 S TM=TM*50+$P(TM,":",2) 
 N SHIFT2 S SHIFT2=$G(@$$^W4PRM@("SHIFT2")) 
 I SHIFT2,TM>(SHIFT2*60+$P(SHIFT2,":"))!(TM<$$SHAAZ^W4PRM*60) Q 2 
 Q 1 
 ;
 ; 
AVR(DT,NOM,DLM) 
 N (JB,%ARG,%REM,DT,NOM,DLM) 
 I $G(DLM)="" S DLM="\"
 S (MEDAT,ADDAT)=DT N DT 
 ;
 D PREP^W4TIMDLV ; --> @TMP 
 ;
 S DT=MEDAT 
 S TMP=$$^W4MAIN("TMP") 
 S (SMIN,QN)=0 
 ;
 S PRMIN=0
 S N="" F  S N=$O(@TMP@(DT,N)) Q:N=""  D 
 .S SUM=$P($G(^(N)),DLM,NOM) S:SUM[":" SUM=SUM*60+$P(SUM,":",2),PRMIN=1 Q:SUM'>0
 .S SMIN=SMIN+SUM,QN=QN+1 
 ;
 S AVR=0 
 I QN S AVR=SMIN/QN
 I PRMIN S AVR=AVR\60_":"_(AVR#60)
 K @TMP 
 Q $J(AVR,2,2) 
 ;
 ;
EMPSTR(OV,A,STIP,SGOVD) ;
 N (JB,%ARG,OV,A,STIP,COMPTIP,SGOVD,WASEMP,ALLWORK,FIRST,EMPCONT,MTIP)
 S WASEMP=0
 S DATIN=$P(A,"*") 
 S TIMEIN=$P(A,"*",3) I 'DATIN!(TIMEIN="") Q
 S DATOU=$P(A,"*",4)
 S TIMEOU=$P(A,"*",6)
 S DYH=$$GET1^W4LEVPR(OV,"JOMH")
 I DYH S DYH=$$DATRSTG(DYH)
 S TEL=$TR($$GET1^W4LEVPR(OV,"TEL"),"-","")
 S KTV=$$GET1^W4LEVPR(OV,"KTV")
 S EMAIL=$$GET1^W4LEVPR(OV,"EMAIL")
 I EMAIL'[".",EMAIL'["@" S EMAIL="MAIL.MAIL@MAIL.COM"
 I $L(EMAIL)<5 S EMAIL="MAIL.MAIL@MAIL.COM"
 S OV1=$$^W4NAME(OV)
 I OV1="" S OV1="illk"
 S ID=$$GET1^W4LEVPR(OV,"TZ")
 ;
 I $$WASEMP(OV),'$G(ALLWORK) S WASEMP=1 Q
 ;
 I '$G(FIRST) D W1(",")
 I $G(FIRST) S FIRST=0
 D W1("{")
 D W("number",+OV)
 S HR=""
 I $G(SGOVD)=1 S HR="cf"
 I $G(SGOVD)=2 S HR="zery jezig"
 ;
 I OV1=99999 D
 .S TEL=1111111
 .S KTV="zaezk"
 .S DYH="01.01.01"
 .S MAIL="MAIL.MAIL@MAIL.COM"
 ;
 D W("full_name",$$HB(OV1))
 D W("start_date",$$DATRSTG(DATIN))
 D W("end_date",$$DATRSTG(DATOU))
 D W("start_time",$$TIMERSTG(TIMEIN))
 D W("end_time",$$TIMERSTG(TIMEOU))
 I $L(TEL) D W("mobile_number",TEL)
 I $L(KTV) D W("address",$$HB(KTV))
 I $L(EMAIL) D W("eMail",EMAIL)
 I $L(HR) D W("notes",$$HB(HR))
 I DYH D W("date_of_birth",DYH)
 I $G(COMPTIP) D W("tip",$J(STIP,2,2))
 I OV=99999,ID="" S ID=123456782
 D W("identifier",ID,1)
 D W1("}")
 ;
 D SETEMP(OV)
 S EMPCONT=1
 N OVD S OVD=$$DOP^W4NAME(OV)
 K MTIP(OVD)
 Q
 ;
 ; 
SETEMP(OV) ;
 N I
 F I="OV1","DATIN","DATOU","TIMEIN","TIMEOU","TEL","KTV","EMAIL","DYH","STIP","ID" D
 .N A S A=$G(@I) I A="" S A="-"
 .S @$$^W4GL("W4EMP")@($$^W4DZ,OV,I,A)=""
 Q 
 ;
WASEMP(OV) ;
 N I,OK S OK=1
 N ZMANIN,ZMANOU
 S ZMANIN=DATIN_"-"_TIMEIN
 S ZMANOU=DATOU_"-"_TIMEOU
 ;
 F I="OV1","ZMANIN","ZMANOU","TEL","KTV","EMAIL","DYH","STIP","ID" D  Q:'OK
 .N A S A=$G(@I) S:A="" A="-"
 .I '$D(@$$^W4GL("W4EMP")@($$^W4DZ,OV,I,A)) D
 ..S OK=0_"\"_I_"\"_$G(@I)_"\"_$G(@$$^W4GL("W4EMP")@($$^W4DZ,OV,I))_"\"_$H
 ..S @$$^W4GL("W4EMP")@($$^W4DZ,OV)=OK
 ..S @$$^W4GL("W4EMP")@($$^W4DZ,OV,I,A)=""
 ..;;S ^AAA($$^W4DZ,OV,$H)=OK
 Q OK
 ;
 ; 
NOHNH(HZM,N1,A) ; 
 N HN,HN1 S HN=$P(A,"*")
 I $P(A,"*",5)="INTERNET" Q 1
 N A1
 N OK S OK=0
 I HN<0 D
 .N N2 S N2="" F  S N2=$O(@$$^W4ORD@(HZM,"CB","HNH1",N2)) Q:N2=""  Q:N2'<N1  D  Q:OK
 ..S A1=$G(^(N2)) S HN1=$P(A1,"*") I HN1<0 Q
 ..I +HN1=-HN,$P(A1,"*",5)="INTERNET" S OK=1
 Q OK
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
