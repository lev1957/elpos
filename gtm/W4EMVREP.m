W4EMVREP(PARAM) ; [ 20.12.26 15:55 ] [ 06.08.25 01:48 ] [ 15.05.25 05:59 ] 
 N (JB,%ARG,FUNC,PARAM,MBC)
 ;
 D INIT; - > DT1,DT2 (GetBroadcastsSummaryByDate) or FN (GetTransDataByRicuzNo)
 ;
 D GLPR
 N SH S SH=$O(@GLPR@(DZ,99999),-1)+1
 ;
 S @GLPR@(DZ,SH)="W4EMVREP\---------------- "_$ZD($H,"DD.MM.YY 24:60")_"\"_$G(FUNC)
 ;
 S TMPRSP=$$TMPRSP K @TMPRSP
 ;
 O FILEPRM:(WRITE:NEWVERSION) 
 U FILEPRM
  D PRM(FUNC)
 C FILEPRM
 ;
 O FILEDATA:(WRITE:NEWVERSION) 
 U FILEDATA
  D DATA(FUNC)
 C FILEDATA
 ;
 S TMPRSP=$$TMPRSP K @TMPRSP
 I $$EXIST^%L1ZOS(FILEOU) ZSY "rm "_FILEOU
 S CMD="curl -m 90 -s -K '"_FILEPRM_"' --location '"_$$URL_FUNC_"' -d @'"_FILEDATA_"' -o '"_FILEOU_"'"
 ZSY CMD
 ;
 S ER=$ZSY
 ;
 D PROT(CMD,-ER)
 I ER D  G END
 .S @TMPRSP@(1)="{""StatusCode"": "_-ER_"";""ErrorMessage"": ""$ZSY="_ER_"""}"
 ;
 D READRESP(FUNC,FILEOU)
 I ER G END
 ;
 I FUNC="GetTransDataByRicuzNo" D
 .D GETSTREC(ASM) 
 .D SETDMP(ASM)
 ;
END I $G(ER) D PUT^%W1PRM("EMVREPER",ER)
 Q
 ;
 ;
INIT ;
 D KILL^%W1PRM("EMVREPRER")
 ;
 S FUNC=$P(PARAM,"~")
 S ZPT=","
 ;
 I FUNC="GetBroadcastsSummaryByDate" D
 .S DT1=$P(PARAM,"~",2)
 .S DT2=$P(PARAM,"~",3)
 ;
 I FUNC="GetTransDataByRicuzNo" D
 .S FN=$P(PARAM,"~",2)
 .S ASM=$P(PARAM,"~",3)
 ;
 S DZ=$$^W4DZ
 ;
 S H1=$P($H,",")
 S H2=$P($H,",",2)
 S TERM=$$GETTERM()
 ;
 D FLNM
 ;
 S FILEPRM=FLNM_".prm"
 S FILEOU=FLNM_".out"
 S FILEDATA=FLNM_".data"
 ;
 C FILEPRM:(DELETE) 
 C FILEDATA:(DELETE) 
 C FILEOU:(DELETE) 
 Q
 ;
 ;
GETTERM() ;
 N TRM S TRM=""
 N N S N="" F  S N=$O(@$$^W4GL("W4POSEMV")@(N)) Q:N=""  D  Q:TRM
 .N ST S ST=$G(@$$^W4GL("W4POSEMV")@(N))
 .S TRM=$P($P(ST,"\",4),"__",2)
 Q TRM
 ;
FLNM ;
 S FLNM="/tmp/emvrep"_H1_"_"_H2_"_"_FUNC
 Q
 ;
PROT(CMD,ER) ;
 N GLPR D GLPR
 N SH S SH=$O(@GLPR@(DZ,99999),-1)+1
 S @GLPR@(DZ,SH)=CMD
 S @GLPR@(DZ,SH,"ZSY")=ER_"\"_$ZD($H,"DD.MM.YY 24:60")
 Q
 ;
 ;
PRM(FUNC) ;
 W "-X POST",!
 W "-H ""Content-Type: application/json"" ",!
 Q
 ;
 ;
DATA(FUNC,PARAM)
 I FUNC="GetBroadcastsSummaryByDate" D GETDATS
 ;;I FUNC="GetTransDataByRicuzNo" D GETSTAT(FN)
 I FUNC="GetTransDataByRicuzNo" D GETSTAT(ASM)
 I FUNC="Broadcast" D SEND
 Q
 ;
 ;-------------------------------- FUNCTIONS ------------------------
 ;
BGDATA ;
 W """terminalNumber"": """_$$GETTERM_""",",!
 W """user"": ""DamkaSysAPI"",",!
 W """password"": ""q4QOkMGi"""_ZPT,!
 Q
 ;
GETDATS ;
 S DAT1=$$DAT(DT1)_" 00:00"
 S DAT2=$$DAT(DT2)_" 23:59"
 W "{",!
  D BGDATA
  W """startDate"": """_DAT1_""",",!
  W """endDate"": """_DAT2_"""",!
 W "}",! 
 Q
 ;
 ;
 ;;GETSTAT(FN) ;
GETSTAT(ASM) ;
 W "{",!
  D BGDATA
  ;;W """FileNumber"": """_FN_""",",!
  ;;W """currency"": ""1"",",!
  W """ricuzNumber"": """_ASM_""",",!
 W "}",!
 Q
 ;
 ;
SEND ;
 N ZPT S ZPT=""
 W "{",!
  D BGDATA
 W "}",!
 Q
 ;
 ;
RKV(NM,VL,STR,NOZPT) ;
 N ST
 S ST=""""_NM_""":"
 I $G(STR) S ST=ST_""""
 S ST=ST_VL
 I $G(STR) S ST=ST_""""
 I '$G(NOZPT) S ST=ST_","
 W ST,!
 ;
 D PROTRKV(ST)
 Q
 ;
 ;
RKV1(VL)
 N ST S ST=VL
 W ST,!
 D PROTRKV(ST)
 Q
 ;
 ;
PROTRKV(ST) ;
 N GLPR D GLPR
 N SH S SH=+$O(@GLPR@(DZ,99999),-1)
 N SH1 S SH1=$O(@GLPR@(DZ,SH,"CONT",99999),-1)+1
 S @GLPR@(DZ,SH,"CONT",SH1)=ST
 Q
 ;
 ;
READRESP(FUNC,FILEOU) ;
 S TMPRSP=$$TMPRSP K @TMPRSP
 ;
 N GLPR D GLPR
 N SH S SH=$O(@GLPR@(DZ,99999),-1)+1
 N SH1
 S SH1=0
 N DV S DV=$$^W4MYDVN
 ;
 I '$$EXIST^%L1ZOS(FILEOU) Q
 N FILEDOS S FILEDOS=FILEOU
 C FILEDOS
 ;
 O FILEDOS:(REWIND:READONLY)
 ;
 N K,K0,A S K0=0
 F  U FILEDOS R A Q:$ZEOF  D
 .S K0=K0+1
 .N K F K=1:1:$L(A,",") D
 ..S SH1=SH1+1
 ..N ST,ST1 S ST=$$SPA^%L1FRM($P(A,",",K))
 ..S ST1=$P(ST,":")_":"_$$U2H^%L1CNV($P(ST,":",2,250))
 ..S @TMPRSP@(SH1)=ST1
 ..S @GLPR@(DZ,SH,"RESP",DV,0,SH1)=ST1
 ;
 C FILEDOS
 ;
 S BCN=0,TERM=""
 ;
 I FUNC="GetBroadcastsSummaryByDate" D
 .F SH1=1:1 Q:'$D(@TMPRSP@(SH1))  D  Q:ER
 ..N A S A=$G(^(SH1))
 ..S A=$$FUNC^%UCASE(A)
 ..I A["STATUSCODE" S STAT=$$GET(A,"STATUSCODE") I STAT S ER=STAT Q
 ..I A["BRODCASTNUM" S BCN=$$GET(A,"BRODCASTNUM")
 ..Q:'BCN
 ..I A["TERMINALNUMBER" D SETMBC(A,BCN,"TERMINALNUMBER","TERM")
 ..I A["FILENUMBER" D SETMBC(A,BCN,"FILENUMBER","FN")
 ..I A["CREATEDDATE" D SETMBC(A,BCN,"CREATEDDATE","CRDAT")
 ..I A["AMOUNT" D SETMBC(A,BCN,"AMOUNT","AMOUNT")
 I FUNC="GetTransDataByRicuzNo" D
 .;
 .F SH1=1:1 Q:'$D(@TMPRSP@(SH1))  D  Q:ER
 ..N A S A=$G(^(SH1))
 ..S A=$$FUNC^%UCASE(A)
 ..I A["STATUSCODE" S STAT=$$GET(A,"STATUSCODE") I STAT S ER=STAT Q
 ..I A["""RESULT""" D
 ...S RES=$$GET(A,"RESULT") Q:RES=""
 ...S @GLPR@(DZ,SH,"RESP",DV,0,SH1)=A
 ...S @GLPR@(DZ,SH,"RESP",DV,0,SH1,"RES")=RES
 ...S MBC(ASM,"RES")=RES
 Q
 ;
 ;
TMPRSP() Q $$^W4MAIN("TMPRSP")
 ;
URL()
 Q "https://gateway20.pelecard.biz/services/"
 ;
GLPR ;
 S GLPR=$$^W4GL("W4EMVREPPR")
 Q
 ;
DAT(DT) ; 
 N DAT S DAT=$$^%L1DC(DT,1) 
 Q $P(DAT,".")_"/"_$P(DAT,".",2)_"/20"_$P(DAT,".",3) 
 ;
SETMBC(A,BCN,PRM1,PRM2) ; 
 S @PRM2=$$GET(A,PRM1)
 S MBC(BCN,PRM2)=@PRM2
 I PRM2="CRDAT" D
 .N DAT,TIME
 .N A S A=MBC(BCN,"CRDAT")
 .S DAT=$P(A," ")
 .S TIME=$P(A," ",2)
 .N DT S DT=$$^%L1DC(DAT,3)
 .S MBC(BCN,"DAT")=$ZD(DT,"DD.MM.YY")
 .S MBC(BCN,"TIME")=$ZD(TIME,":",1,2)
 Q 
 ;
GET(A,PRM) ; 
 N ST
 I $G(A)="" Q ""
 I $G(PRM)="" Q ""
 I A'[PRM Q ""
 S ST=$P(A,""""_PRM_"""",2)
 S ST=$P(ST,",")
 S ST=$P(ST,"]") 
 S ST=$P(ST,"}") 
 I ST[":" S ST=$P(ST,":",2,200) 
 S ST=$$SPA^%L1FRM(ST) 
 I $E(ST)="""" S ST=$E(ST,2,$L(ST)-1)
 Q $$SPA^%L1FRM(ST) 
 ;
 ;
SETDUMP(ASM) ;
 N CRDAT,DT,TM,IND,ND,ST
 ;
 S CRDAT=$G(MBC(ASM,"CRDAT"))
 S ND=$O(@$$^W4GL("DUMP")@(999999),-1)+1
 ;
 S DT=$$^%L1DC($P(CRDAT," "),3)
 S TM=$P(CRDAT," ",2)
 S TM=TM*3600+($P(TM,":",2)*60)
 S IND=DT_$TR($J(TM,5)," ",0)_1
 S @$$^W4GL("DUMP1")@(IND)=ND
 S ST=$J($G(MBC(ASM,"AMOUNT"))*.01,2,2)
 S $P(ST,"|",5)=ASM
 S $P(ST,"|",6)=$$T^%L1TIME(TM)
 S $P(ST,"|",7)=$ZD(DT,"DD.MM.YY")
 S @$$^W4GL("DUMP")@(ND)=ST
 Q
 ;
 ;
GETSTREC(ASM) 
 ;
 S IND="",SOLEK=""
 N N S N=""  F  S N=$O(@TMPRSP@(N))  Q:N=""  D
 .N A S A=$G(^(N))
 .I A["""CreditCardCompanyClearer"":" S SOLEK=$$GETVL(A)
 .I A["""DebitType"":" S IND=$$IND(A,SOLEK)
 .I A["""DebitTotal"":" D
 ..S VL=$$GETVL(A)*.01
 ..I IND'="" S MBC(ASM,"S"_IND)=$G(MBC(ASM,"S"_IND))+VL,MBC(ASM,"Q"_IND)=$G(MBC(ASM,"Q"_IND))+1
 ;
GETSTRECSUM ;
 N SUMH S SUMH=0
 N I F I="SIHB","SVHB","SDHB","SAHB","SJHB","SLHB" S SUMH=SUMH+$G(MBC(ASM,I))
 S MBC(ASM,"SUMH")=SUMH
 ;
 N SUMZ S SUMZ=0
 N I F I="SIZB","SVZB","SDZB","SAZB","SJHZ","SLZB" S SUMZ=SUMZ+$G(MBC(ASM,I))
 S MBC(ASM,"SUMZ")=SUMZ
 ;
 N QNH S QNH=0
 N I F I="QIHB","QVHB","QDHB","QAHB","QJHB","QLHB" S QNH=QNH+$G(MBC(ASM,I))
 S MBC(ASM,"QNH")=QNH
 ;
 N QNZ S QNZ=0
 N I F I="QIZB","QVZB","QDZB","QAZB","QJHZ","QLZB" S QNZ=QNZ+$G(MBC(ASM,I))
 S MBC(ASM,"QNZ")=QNZ
 ;
 Q
 ;
 ;
SETDMP(ASM) ; 
 N ST
 S ST=$G(MBC(ASM,"SUMH"))-$G(MBC(ASM,"SUMZ")) 
 S $P(ST,"|",2)=$G(MBC(ASM,"SUMZ"))
 S $P(ST,"|",3)=$G(MBC(ASM,"SUMH"))
 S $P(ST,"|",5)=ASM
 N TIME S TIME=$P($P($G(MBC(ASM,"CRDAT"))," ",2),":",1,2)
 S $P(ST,"|",6)=TIME
 ;
 N DAT S DAT=$P($G(MBC(ASM,"CRDAT"))," ")
 S DAT=$$^%L1DC(DAT,3)
 S DAT=$ZD(DAT,"DD.MM.YY")
 S $P(ST,"|",7)=DAT
 ;
 S $P(ST,"|",8)=$G(MBC(ASM,"SIHB"))
 S $P(ST,"|",9)=$G(MBC(ASM,"SIZB"))
 S $P(ST,"|",10)=$G(MBC(ASM,"SVHB"))
 S $P(ST,"|",11)=$G(MBC(ASM,"SVZB"))
 S $P(ST,"|",12)=$G(MBC(ASM,"SDHB"))
 S $P(ST,"|",13)=$G(MBC(ASM,"SDZB"))
 S $P(ST,"|",14)=$G(MBC(ASM,"SAHB"))
 S $P(ST,"|",15)=$G(MBC(ASM,"SAZB"))
 S $P(ST,"|",16)=$G(MBC(ASM,"SJHB"))
 S $P(ST,"|",17)=$G(MBC(ASM,"SJZB"))
 S $P(ST,"|",18)=$G(MBC(ASM,"SLHB"))
 S $P(ST,"|",19)=$G(MBC(ASM,"SLZB"))
 ;
 N BG S BG=20
 S $P(ST,"|",BG+1)=$G(MBC(ASM,"QIHB"))
 S $P(ST,"|",BG+2)=$G(MBC(ASM,"QIZB"))
 S $P(ST,"|",BG+3)=$G(MBC(ASM,"QVHB"))
 S $P(ST,"|",BG+4)=$G(MBC(ASM,"QVZB"))
 S $P(ST,"|",BG+5)=$G(MBC(ASM,"QDHB"))
 S $P(ST,"|",BG+6)=$G(MBC(ASM,"QDZB"))
 S $P(ST,"|",BG+7)=$G(MBC(ASM,"QAHB"))
 S $P(ST,"|",BG+8)=$G(MBC(ASM,"QAZB"))
 S $P(ST,"|",BG+9)=$G(MBC(ASM,"QJHB"))
 S $P(ST,"|",BG+10)=$G(MBC(ASM,"QJZB"))
 S $P(ST,"|",BG+11)=$G(MBC(ASM,"QLHB"))
 S $P(ST,"|",BG+12)=$G(MBC(ASM,"QLZB"))
 ;
 N Q,I S Q=0 F I="I","V","D","A","J","L" S Q=Q+$G(MBC(ASM,"Q"_I_"HB"))
 S MBC(ASM,"QNH")=Q
 S Q=0 F I="I","V","D","A","J","L" S Q=Q+$G(MBC(ASM,"Q"_I_"ZB"))
 S MBC(ASM,"QNZ")=Q
 ;
 S $P(ST,"|",BG+13)=$G(MBC(ASM,"QNH"))
 S $P(ST,"|",BG+14)=$G(MBC(ASM,"QNZ"))
 S $P(ST,"|",4)=MBC(ASM,"QNH")+MBC(ASM,"QNZ")
 ;
 K @$$^W4GL("DUMP")@(ASM)
 S @$$^W4GL("DUMP")@(ASM)=ST
 ;
 D SETDMPPC(ASM)
 ;
 N DT,TM
 S DT=$$^%L1DC(DAT,3)
 S TM=TIME*3600+($P(TIME,":",2)*60)
 N IND S IND=DT_$TR($J(TM,5)," ",0)_1
 S @$$^W4GL("DUMP1")@(IND)=ASM
 Q
 ;
 ;
SETDMPPC(ASM) ;
 N BG,IND S BG=0,IND=BG
 S IND=IND+1
 S @$$^W4GL("DUMP")@(ASM,"PC",IND)=$$STPC("xeciy ly jix`z",$G(MBC(ASM,"DAT")))
 S IND=IND+1
 S @$$^W4GL("DUMP")@(ASM,"PC",IND)=$$STPC("xeciy onf",$G(MBC(ASM,"TIME")))
 S IND=IND+1
 S @$$^W4GL("DUMP")@(ASM,"PC",IND)=$$STPC("`zknq`",ASM)
 S IND=IND+1
 S @$$^W4GL("DUMP")@(ASM,"PC",IND)=$$STPC("","")
 S IND=IND+1
 S @$$^W4GL("DUMP")@(ASM,"PC",IND)=$$STPC("daeg zerepz k""dq",$G(MBC(ASM,"QNH")))
 S IND=IND+1
 S @$$^W4GL("DUMP")@(ASM,"PC",IND)=$$STPC("daeg k""dq",$G(MBC(ASM,"SUMH")),1)
 S IND=IND+1
 S @$$^W4GL("DUMP")@(ASM,"PC",IND)=$$STPC("zekf zerepz k""dq",$G(MBC(ASM,"QNZ")))
 S IND=IND+1
 S @$$^W4GL("DUMP")@(ASM,"PC",IND)=$$STPC("zekf k""dq",$G(MBC(ASM,"SUMZ")),1)
 S IND=IND+1
 S @$$^W4GL("DUMP")@(ASM,"PC",IND)=$$STPC("","")
 S IND=IND+1
 S @$$^W4GL("DUMP")@(ASM,"PC",IND)=$$STPC("daeg hxw`xyi zerepz k""dq",$G(MBC(ASM,"QIHB")))
 S IND=IND+1
 S @$$^W4GL("DUMP")@(ASM,"PC",IND)=$$STPC("daeg hxw`xyi k""dq",$G(MBC(ASM,"SIHB")),1)
 S IND=IND+1
 S @$$^W4GL("DUMP")@(ASM,"PC",IND)=$$STPC("zekf hxw`xyi zerepz k""dq",$G(MBC(ASM,"QIZB")))
 S IND=IND+1
 S @$$^W4GL("DUMP")@(ASM,"PC",IND)=$$STPC("zekf hxw`xyi k""dq",$G(MBC(ASM,"SIZB")),1)
 S IND=IND+1
 S @$$^W4GL("DUMP")@(ASM,"PC",IND)=$$STPC("","")
 S IND=IND+1
 S @$$^W4GL("DUMP")@(ASM,"PC",IND)=$$STPC("daeg l`k zerepz k""dq",$G(MBC(ASM,"QVHB")))
 S IND=IND+1
 S @$$^W4GL("DUMP")@(ASM,"PC",IND)=$$STPC("daeg l`k k""dq",$G(MBC(ASM,"SVHB")),1)
 S IND=IND+1
 S @$$^W4GL("DUMP")@(ASM,"PC",IND)=$$STPC("zekf l`k zerepz k""dq",$G(MBC(ASM,"QVZB")))
 S IND=IND+1
 S @$$^W4GL("DUMP")@(ASM,"PC",IND)=$$STPC("zekf l`k k""dq",$G(MBC(ASM,"SVZB")),1)
 S IND=IND+1
 S @$$^W4GL("DUMP")@(ASM,"PC",IND)=$$STPC("","")
 S IND=IND+1
 S @$$^W4GL("DUMP")@(ASM,"PC",IND)=$$STPC("daeg qxpiic zerepz k""dq",$G(MBC(ASM,"QDHB")))
 S IND=IND+1
 S @$$^W4GL("DUMP")@(ASM,"PC",IND)=$$STPC("daeg qxpiic k""dq",$G(MBC(ASM,"SDHB")),1)
 S IND=IND+1
 S @$$^W4GL("DUMP")@(ASM,"PC",IND)=$$STPC("zekf qxpiic zerepz k""dq",$G(MBC(ASM,"QDZB")))
 S IND=IND+1
 S @$$^W4GL("DUMP")@(ASM,"PC",IND)=$$STPC("zekf qxpiic k""dq",$G(MBC(ASM,"SDZB")),1)
 S IND=IND+1
 S @$$^W4GL("DUMP")@(ASM,"PC",IND)=$$STPC("","")
 S IND=IND+1
 S @$$^W4GL("DUMP")@(ASM,"PC",IND)=$$STPC("daeg .qw`.n` zerepz k""dq",$G(MBC(ASM,"QAHB")))
 S IND=IND+1
 S @$$^W4GL("DUMP")@(ASM,"PC",IND)=$$STPC("daeg .qw`.n` k""dq",$G(MBC(ASM,"SAHB")),1)
 S IND=IND+1
 S @$$^W4GL("DUMP")@(ASM,"PC",IND)=$$STPC("zekf .qw`.n` zerepz k""dq",$G(MBC(ASM,"QAZB")))
 S IND=IND+1
 S @$$^W4GL("DUMP")@(ASM,"PC",IND)=$$STPC("zekf .qw`.n` k""dq",$G(MBC(ASM,"SAZB")),1)
 S IND=IND+1
 S @$$^W4GL("DUMP")@(ASM,"PC",IND)=$$STPC("","")
 S IND=IND+1
 S @$$^W4GL("DUMP")@(ASM,"PC",IND)=$$STPC("daeg MAX zerepz k""dq",$G(MBC(ASM,"QLHB")))
 S IND=IND+1
 S @$$^W4GL("DUMP")@(ASM,"PC",IND)=$$STPC("daeg MAX k""dq",$G(MBC(ASM,"SLHB")),1)
 S IND=IND+1
 S @$$^W4GL("DUMP")@(ASM,"PC",IND)=$$STPC("zekf MAX zerepz k""dq",$G(MBC(ASM,"QLZB")))
 S IND=IND+1
 S @$$^W4GL("DUMP")@(ASM,"PC",IND)=$$STPC("zekf MAX k""dq",$G(MBC(ASM,"SLZB")),1)
 S IND=IND+1
 S @$$^W4GL("DUMP")@(ASM,"PC",IND)=$$STPC("","")
 Q
 ;
 ;
GETDMP(ASM) ; 
 N ST K MBC
 Q:$G(ASM)=""
 S ST=$G(@$$^W4GL("DUMP")@(ASM)) Q:ST=""
 S MBC(ASM,"SUMZ")=$P(ST,"|",2)
 S MBC(ASM,"SUMH")=$P(ST,"|",3)
 S MBC(ASM,"QNA")=$P(ST,"|",4)
 S MBC(ASM,"TIME")=$P(ST,"|",6)
 S MBC(ASM,"DAT")=$P(ST,"|",7)
 S MBC(ASM,"SIHB")=$P(ST,"|",8)
 S MBC(ASM,"SIZB")=$P(ST,"|",9)
 S MBC(ASM,"SVHB")=$P(ST,"|",10)
 S MBC(ASM,"SVZB")=$P(ST,"|",11)
 S MBC(ASM,"SDHB")=$P(ST,"|",12)
 S MBC(ASM,"SDZB")=$P(ST,"|",13)
 S MBC(ASM,"SAHB")=$P(ST,"|",14)
 S MBC(ASM,"SAZB")=$P(ST,"|",15)
 S MBC(ASM,"SJHB")=$P(ST,"|",16)
 S MBC(ASM,"SJZB")=$P(ST,"|",17)
 S MBC(ASM,"SLHB")=$P(ST,"|",18)
 S MBC(ASM,"SLZB")=$P(ST,"|",19)
 ;
 N BG S BG=20
 S MBC(ASM,"QIHB")=$P(ST,"|",BG+1)
 S MBC(ASM,"QIZB")=$P(ST,"|",BG+2)
 S MBC(ASM,"QVHB")=$P(ST,"|",BG+3)
 S MBC(ASM,"QVZB")=$P(ST,"|",BG+4)
 S MBC(ASM,"QDHB")=$P(ST,"|",BG+5)
 S MBC(ASM,"QDZB")=$P(ST,"|",BG+6)
 S MBC(ASM,"QAHB")=$P(ST,"|",BG+7)
 S MBC(ASM,"QAZB")=$P(ST,"|",BG+8)
 S MBC(ASM,"QJHB")=$P(ST,"|",BG+9)
 S MBC(ASM,"QIZB")=$P(ST,"|",BG+10)
 S MBC(ASM,"QLHB")=$P(ST,"|",BG+11)
 S MBC(ASM,"QLZB")=$P(ST,"|",BG+12)
 N A S A=0
 N I F I="I","V","D","A","J","L" D
 .S A=A+$G(MBC(ASM,"Q"_I_"HB"))
 S MBC(ASM,"QNH")=A
 S A=0
 N I F I="I","V","D","A","J","L" D
 .S A=A+$G(MBC(ASM,"Q"_I_"ZB"))
 S MBC(ASM,"QNZ")=A
 Q
 ;
 ;
STPC(NM,VL,PR) 
 I $G(NM)="",'$G(VL) Q ""
 I $G(PR) S VL=$J(VL,2,2)
 Q $J(VL,12)_" : "_$$HBR^%L1FRM(NM,25)
 ;
GETVL(A) ;
 N VL S VL=$P(A,":",2) 
 I $E(VL)="""" S VL=$P(VL,"""",2)
 Q VL 
 ;
 ;
IND(A,SOLEK) ; 
 N IND,SI S IND=""
 S SI=$$GETVL(A)
 I SI>0,SI<4 D
 .I SOLEK=1 S IND="IHB"
 .I SOLEK=2 S IND="VHB"
 .I SOLEK=3 S IND="DHB"
 .I SOLEK=4 S IND="AHB"
 .I SOLEK=6 S IND="LHB"
 ;
 I SI>50,SI<54 D
 .I SOLEK=1 S IND="IZB"
 .I SOLEK=2 S IND="VZB"
 .I SOLEK=3 S IND="DZB"
 .I SOLEK=4 S IND="AZB"
 .I SOLEK=6 S IND="LZB"
 ;
 Q IND
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 


