W4SHVTRN(STAM) ;  [ 05.12.25 11:32 ] [ 11.03.22 09:11 ] [ 17.10.16 14:34 ] 
 N (JB,%REM); -------------------- NOT EMV ------------------------------
 S PATHTRAN=$G(@$$^W4PRM@("ASH","PATHTRAN")) I PATHTRAN="" Q 999
 S FUNC="DepositTransactionsEx"
 S PARAMS=$G(PARAMS)
 D INIT^W4SHV(FUNC) ; --> HEADER,HEADER1,URL
 ;
 S POST="@"_PATHTRAN_"tran"_$$^W4MYDVN ;JB
 ;
 D ^%L1TS
 S CMD="curl -s "_$$^W4IHTPPS_" -H "_HEADER_" -H "_HEADER1_" -d "_POST_" "_URL
 S CMD=CMD_" | xmllint --format --encode cp862 - "
 S CON="SHVA"
 O CON:(COMMAND=CMD:READONLY)::"PIPE"
 U CON S I=0
 S (REFNUM,CREDIT,DEBET,TOTNUM)=""
 S RES=999
 D
 .S GL="^[$$^W3MAIN]TMPTRN(JB)" K @GL
 .F  R A Q:$ZEOF  D
 ..S I=I+1,@GL@(I)=$TR(A,TSS,TS0)
 ..I A["<DepositTransactionsExResult" D
 ...S RES=$$GETVL(A,"DepositTransactionsExResult")
 ..I A["<ReferenceNumber" D
 ...S REFNUM=$$GETVL(A,"ReferenceNumber")
 ..I A["<TotalDebit" D
 ...S DEBET=$$GETVL(A,"TotalDebit")
 ..I A["<TotalCredit" D
 ...S CREDIT=$$GETVL(A,"TotalCredit")
 ..I A["<TotalNumber" D
 ...S TOTNUM=$$GETVL(A,"TotalNumber")
 ;
 C CON
 ;
 S:RES="" RES=999
 S OU=RES_"~"_REFNUM_"~"_$J(CREDIT*.01,2,2)_"~"_$J(DEBET*.01,2,2)_"~"_TOTNUM
 D PUT^%W3DEB("W4SHVTRN","OU=OU")
 Q OU
 ;
GETVL(A,EL) ;
 S ZN=$P(A,"<"_EL_">",2)
 S ZN=$P(ZN,"</"_EL_">")
 Q $$SPA^%L1FRM(ZN)
 
 
 
 
 
 
 
