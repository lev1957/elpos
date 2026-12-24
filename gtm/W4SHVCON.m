W4SHVCON(FUNC) ; [ 06.02.19 13:41 ] [ 27.12.18 21:31 ] [ 03.05.18 14:28 ] 
 N (JB,%ARG,%REM,FUNC)
 S PARAMS=$G(PARAMS)
 D INIT^W4SHV(FUNC) ; --> HEADER,HEADER1,URL
 S POST="@"_$$PRM^W4STRINW("PATHINTIN")_"intin"_$$^W4MYDVN ; JB
 D ^%L1TS
 ;
 S CMD="curl -s "_$$^W4IHTPPS_" -H "_HEADER_" -H "_HEADER1_" -d "_POST_" "_URL
 S CMD=CMD_" -m 40|xmllint --format --encode cp862 - "
 S ^CMD=CMD
 ;
 S CON="SHVA"
 O CON:(COMMAND=CMD:READONLY)::"PIPE"
 U CON S I=0
 S (SOUT,TRAN)=""
 S STA=999
 D
 .S GL="^[$$^W3MAIN]TMPSHV(JB)"
 .N NOM S NOM=$O(@GL@(999999),-1)+1
 .
 .F  U CON R A Q:$ZEOF  D
 ..S I=I+1,@GL@(NOM,I)=$TR(A,TSS,TS0)
 ..I A["<AuthCreditCardFullResult" D
 ...S STA=$$GETVL(A,"AuthCreditCardFullResult")
 ..I A["<ResultRecord" D
 ...S SOUT=$$GETVL(A,"ResultRecord")
 ..I A["<TransactionRecord" D
 ...S TRAN=$$GETVL(A,"TransactionRecord")
 ..I A["<GetParam" D
 ...S STA=$$GETVL(A,"GetParamResult") ;
 ...I STA=0 S SOUT="OK"
 ..I A["<GetTerminalDataResult" D
 ...S STA=$$GETVL(A,"GetTerminalDataResult") ;
 ..I A["<TermData>",FUNC="GetTerminalData" S SOUT=A
 ;
 S ER="OK"
 I 'STA,'$L(SOUT) S STA=260
 C CON
 Q ER_"~"_$TR($J(STA,3)," ",0)_"~~"_SOUT_"~"_TRAN
 ;
GETVL(A,EL) ;
 S ZN=$P(A,"<"_EL_">",2)
 S ZN=$P(ZN,"</"_EL_">")
 Q $$SPA^%L1FRM(ZN)
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
