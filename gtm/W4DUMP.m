W4DUMP(PRM) ; [ 06.08.25 07:42 ] [ 11.06.25 01:43 ] [ 15.05.25 06:24 ] 
 N (JB,%ARG,%REM,PRM)
 D PUT^%W3DEB("W4DUMP","PRM=PRM")
 S ASM=$P(PRM,";",1)
 S DAT=$P(PRM,";",2)
 I DAT?5N S DAT=$ZD(DAT,"DD.MM.YY")
 S MYDVN=$$^W4MYDVN,UR=1
 S ER=0,ER1=""
 S DATE=20_$$^%L1DC(DAT,2)
 S INDMP=0,OKPC=0
 ;
 I ASM D  I OKPC G END1
 .D ^W4MDPPC I '$G(PRINT) G END1
 .D ^%L1TS
 .S INDMP=$P($G(@$$^W4GL("TRANL")@("ASM",ASM)),"^")
 .
 .;;I $$NOSND^W4SNDEMV S INDMP=ASM; -- 06/08/2025
 .I $$EMV4^W4SNDEMV,'$$OLDSND4^W4SNDEMV S INDMP=ASM
 .Q:'INDMP
 .I INDMP,$D(@$$^W4GL("DUMP")@(INDMP,"PC"))>9 D
 ..S N="" F  S N=$O(@$$^W4GL("DUMP")@(INDMP,"PC",N)) Q:N=""  D
 ...S STPC=$TR($G(^(N)),TS0,TSS)
 ...S STPC=$J(STPC,40)
 ...S @$$^W4PC@(PRINT,$ZP(@$$^W4PC@(PRINT,99999))+1)=STPC
 ..D ^W4CUT(PRINT,$G(%MDP("CUT")))
 ..S OKPC=1
 ;
 I $$EMV^W4PRM G END1
 ;
 D GL,GL1
 D PUT^%W3DEB("W4DUMP","DATE=DATE&ASM=ASM")
 ;
 D GETDUMP(DATE,ASM)
 ;
 I $G(ER) D
 .N DAT1 S DAT1=$ZD($$^%L1DC(DAT,3)+1,"YYYYMMDD")
 .D GETDUMP(DAT1,ASM)
 .I $G(ER) D
 ..S DAT1=$ZD($$^%L1DC(DAT,3)-1,"YYYYMMDD")
 ..D GETDUMP(DAT1,ASM)
 ;
 I $G(ER) G END1
 ;
 S DPSINFO="DepositInfo"
 S TRANSMIT="Transmit"
 S TOTALS="Totals"
 ;
 S I=0,RES=""
CYC S I=I+1
 ;
 I '$D(@GL1@(I)) G END
 S A=$G(^(I))
 ;
 I A[("<"_DPSINFO) D
 .S BGDPS=I
 .S SPK=$$GET(I,"Retailer",DPSINFO)
 .S BGOI=BGDPS
CYCORD .S BGOI=$$FIND(BGOI,TRANSMIT,DPSINFO)
 .I 'BGOI S I=$$FINDEND(BGDPS,DPSINFO,"") Q
 .S K=0 K M
 .S ASM=$$GET(BGOI,"ReferenceNumber",TRANSMIT)
 .S DATE=$$GET(BGOI,"TransmitDateTime",TRANSMIT)
 .S SHAA=$P($P(DATE," ",2),":",1,2)
 .S DATE=$P(DATE," ")
 .;;S DATE=$$TR2($P(DATE,"/",2))_"/"_$$TR2($P(DATE,"/",1))_"/"_$P(DATE,"/",3)
 .S NAME=$$GET(BGOI,"TerminalName",TRANSMIT)
 .S NAME=$$INVH^%L1FRM($$FUNC^%LCASE(NAME))
 .S ISRNUM=$$GET(BGOI,"IsrCompanyNum",TRANSMIT)
 .S CALNUM=$$GET(BGOI,"CalCompanyNum",TRANSMIT)
 .S DINNUM=$$GET(BGOI,"DinersCompanyNum",TRANSMIT)
 .S AMEXNUM=$$GET(BGOI,"AmexCompanyNum",TRANSMIT)
 .S LEUMINUM=$$GET(BGOI,"LeumiCardCompanyNum",TRANSMIT)
 .S FILENUM=$$GET(BGOI,"FileNum",TRANSMIT)
 .
 .S BGDI=BGOI
 .;
CYCD .S BGDI=$$FIND(BGDI,TOTALS,TRANSMIT)
 .I 'BGDI S BGOI=$$FINDEND(BGOI,TRANSMIT,DPSINFO) G CYCORD
 .S II=BGDI
 .S SUGC=0
CYCII .S II=II+1 Q:'$D(@GL1@(II))
 .S A=$G(^(II)) Q:A[("<"_TOTALS)
 .;
 .I A["<All>" S SUGC=0
 .I A["<Isracard>" S SUGC=1
 .I A["<Cal>" S SUGC=2
 .I A["<Diners>" S SUGC=3
 .I A["<Amex>" S SUGC=4
 .I A["<LeumiCard>" S SUGC=6
 .I A["<Debit>" S ZH=0
 .I A["<Credit>" S ZH=1
 .I A["<Shekel>" S NIS=1
 .I A["<Dollar>" S NIS=0
 .I A["<Amount>" S M(+$G(SUGC),+$G(ZH),+$G(NIS),"S")=$$GETVL(II,"Amount")
 .I A["<Trans>" S M(+$G(SUGC),+$G(ZH),+$G(NIS),"Q")=$$GETVL(II,"Trans")
 .G CYCII
 ;
 G CYC
END D PC
END1 ;;K @GL,@GL1
 Q ER_";"_ER1
 ;
 ;
GET(I,EL,PARENT)
 N IND
 ;
 S IND=$$FIND(I,EL,PARENT)
 I 'IND Q ""
 Q $$GETVL(+IND,EL)
 ;
FIND(I,EL,PARENT,PR) ;
 N OK,A,J S OK=0
 F J=I+1:1 Q:'$D(@GL1@(J))  S A=$G(^(J)) Q:A[("</"_PARENT_">")  D  Q:OK
 .I '$G(PR)!($G(PR)=2),A[("<"_EL_">") S OK=J
 .I $G(PR),A[("<"_EL_" ") S OK=J
 ;;W "FIND: I="_I_"  EL="_EL_"  PARENT="_PARENT_"  OK="_OK,!
 Q OK
 ;
FINDEND(I,EL,PARENT) ;
 N OK,J S OK=0
 F J=I+1:1 Q:'$D(@GL1@(J))  S A=$G(^(J)) Q:A[("</"_PARENT_">")  I A[("</"_EL_">") S OK=J Q
 ;;W "FINDEND: I="_I_"  EL="_EL_"  PARENT="_PARENT_"  OK="_OK,!
 I 'OK Q 99999
 Q OK
 ;
GETVL(I,EL) ;
 N A,ZN
 S A=$$SPA^%L1FRM($G(@GL1@(I+1)))
 I A="" Q ""
 I $E(A)="<" Q ""
 ;;S ZN=$P(A,"<"_EL_">",2)
 S ZN=$P(A,"</"_EL_">")
 S ZN=$$REG(ZN)
 Q $$SPA^%L1FRM(ZN)
 ;
REG(TXT) ;
 N ENG S ENG=0
 I '$D(TSS) D ^%L1TS
 I $G(TXT)="" Q $G(TXT)
 S TXT=$$RPL^%L1FRM(TXT,"&amp;","&")
 S TXT=$$RPL^%L1FRM(TXT,"&qout;","'")
 S TXT=$$RPL^%L1FRM(TXT,"&nbsp;"," ")
 ;
 S TXT=$$FUNC^%UCASE(TXT)
 S TXT=$TR(TXT,TSS,TS0)
 Q TXT
 ;
PC ;
 S MAS(3)=$G(NAME)
 S MAS(5)=$E($G(@$$^W4PRM@("ASH","MASOF")),1,7)
 ;
 S MAS(8)=$G(DATE)
 S MAS(10)=$G(SHAA)
 S MAS(12)=$G(ISRNUM)
 S MAS(14)=$G(CALNUM)
 S MAS(16)=$G(DINNUM)
 S MAS(18)=$G(AMEXNUM)
 S MAS(20)=$G(LEUMINUM)
 S MAS(22)=$G(ASM)
 S MAS(24)=$G(FILENUM)
 ;
 S MAS(30)=$G(M(0,0,1,"Q"))
 S MAS(33)=$$JS($G(M(0,0,1,"S")))
 S MAS(35)=$G(M(0,1,1,"Q"))
 S MAS(37)=$$JS($G(M(0,1,1,"S")))
 ;
 S MAS(39)=$G(M(1,0,1,"Q"))
 S MAS(40)=$$JS($G(M(1,0,1,"S")))
 S MAS(58)=$G(M(1,1,1,"Q"))
 S MAS(60)=$$JS($G(M(1,1,1,"S")))
 ;
 S MAS(62)=$G(M(2,0,1,"Q"))
 S MAS(63)=$$JS($G(M(2,0,1,"S")))
 S MAS(64)=$G(M(2,1,1,"Q"))
 S MAS(65)=$$JS($G(M(2,1,1,"S")))
 ;
 S MAS(70)=$G(M(3,0,1,"Q"))
 S MAS(71)=$$JS($G(M(3,0,1,"S")))
 S MAS(72)=$G(M(3,1,1,"Q"))
 S MAS(73)=$$JS($G(M(3,1,1,"S")))
 ;
 S MAS(75)=$G(M(4,0,1,"Q"))
 S MAS(76)=$$JS($G(M(4,0,1,"S")))
 S MAS(77)=$G(M(4,1,1,"Q"))
 S MAS(78)=$$JS($G(M(4,1,1,"S")))
 ;
 S MAS(80)=$G(M(6,0,1,"Q"))
 S MAS(81)=$$JS($G(M(6,0,1,"S")))
 S MAS(82)=$G(M(6,1,1,"Q"))
 S MAS(83)=$$JS($G(M(6,1,1,"S")))
 ;
 S LAB="DUMP"
 S MAS("EHAD")=1
 D ^W4CB
 Q
 ;
JS(SUM) ;
 Q $J(SUM*.01,2,2)
GL ;
 S GL=$$^W4MAIN("TMPDMP")
 Q
GL1 ;
 S GL1=$$^W4MAIN("TMPDMP1")
 Q
GETDUMP(DAT,ASM) ;
 D ^W4SHVDMP(DAT,ASM) I ER Q
 D GL,GL1
 S TOTTRANS="TotalTransDeals"
 ;
 N I,J,A S I=0,A=""
GETDUMPC ;
 S I=I+1 Q:'$D(@GL@(I))
 S A=A_$G(^(I))
 I $E(A,$L(A)-2,$L(A))=">>>" D  G GETDUMPC
 .S A=$E(A,1,$L(A)-3)
 ;
 I A[TOTTRANS D FRM(A)
 S A="" G GETDUMPC
 Q
 ;
FRM(A) ;
 K @GL1
 N J,SH S SH=0
 S J=$F(A,TOTTRANS)
 ;
 K ETAG
FRMC I J>$L(A) G FRMEND
 I $$LTE(A,J) D SETETAG S ETAG="",J=J+4 G FRMC
 ;
 I '$$LTB(A,J) S J=J+1 S:$D(ETAG) ETAG=ETAG_$E(A,J) G FRMC
 ;
 I $L($G(ETAG)) D SETETAG
 ;
 S J=J+4
 S TAG=""
 ;
FRMT I J>$L(A) G FRMEND
 I $$GT(A,J) S J=J+3 G FRMD
 S TAG=TAG_$E(A,J)
 S J=J+1
 G FRMT
 ;
FRMD ;
 S SH=SH+1
 S @GL1@(SH)="<"_TAG_">"
 S DATA=""
FRMDJ S J=J+1 I J>$L(A) G FRMEND
 I '$$LT(A,J) S DATA=DATA_$E(A,J) G FRMDJ
 ;
 S ETAG="&lt;/"_TAG
 ;
 I $E(A,J,J+$L(ETAG)-1)=ETAG D
 .S SH=SH+1
 .S @GL1@(SH)=DATA
 .S SH=SH+1
 .S @GL1@(SH)="</"_TAG_">"
 .S TAG=""
 .S J=$F(A,ETAG,J)+4
 K ETAG
 G FRMC
FRMEND Q
 ;
 ;
LT(A,J)
 I $E(A,J)="&",$E(A,J+1)="l",$E(A,J+2)="t",$E(A,J+3)=";" Q 1
 Q 0
 ;
LTB(A,J)
 I $E(A,J)="&",$E(A,J+1)="l",$E(A,J+2)="t",$E(A,J+3)=";",$E(A,J+4)'="/" Q 1
 Q 0
 ;
LTE(A,J)
 I $E(A,J)="&",$E(A,J+1)="l",$E(A,J+2)="t",$E(A,J+3)=";",$E(A,J+4)="/" Q 1
 Q 0
 ;
GT(A,J)
 I $E(A,J)="&",$E(A,J+1)="g",$E(A,J+2)="t",$E(A,J+3)=";" Q 1
 Q 0
 ;
TR2(A) ;
 Q $TR($J(A,2)," ",0)
 ;
SETETAG ;
 I '$L($G(ETAG)) Q
 S ETAG=$P(ETAG,"&")
 S SH=SH+1
 S @GL1@(SH)="</"_ETAG_">"
 K ETAG
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
