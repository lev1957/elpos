%L1SCSP ;   [ 18.01.06 18:10 ] [ 27.11.01  5:31 PM ] [ 06.06.01  9:25 AM ]
 ;N %MBS,MRKV,COLG,%MBP,FILEOLD S %MBS("PAR",1)=" ;oezp xe`z;8,50;20;H;" D ^%L1MBS1
 N %MBP
 S %MBP("D",1)=3
 S %MBP("Z",1)="oezp cew"
I S %GET="2 - izatl` , 1 - ixnep xcq++23,70,HH#1++1,E,I++12" D N^%L1GET Q:%S=""!($G(%TO)="END")
 S %SCNUM=(%S=1)
 I '%SCNUM D
 .K @("^TEMPAi"_$J) N %L1SCN,%L1SCN1 S %L1SCN="" F  S %L1SCN=$O(@FILE@(%L1SCN)) Q:%L1SCN=""  D
 ..S %S=$G(^(%L1SCN)) I %S[" " D ALL^%S1KA
 ..S %L1SCN1="" F %IJ=1:1:6 Q:%IJ>$L(%S)  S %L1SCN1=%L1SCN1_$E(%S,$L(%S)-%IJ+1)
 ..;S $E(%L1SCN1,7,8)="\/" I %L1SCN1'["""",%L1SCN1'[")",%L1SCN1'["(",%L1SCN1'["," S @("^TEMPAi"_$J_"("""_%L1SCN1_%L1SCN_""")=""""")
 ..S $E(%L1SCN1,7,8)="\/" S @("^TEMPAi"_$J_"(%L1SCN1_%L1SCN)=""""")
 .S FILEOLD=FILE,FILE="^TEMPAi"_$J
 F I=1:1:COLS S %MBP("Z",I+1)=%MBS("Z",I),%MBP("D",I+1)=%MBS("D",I,1) S:$D(%MBS("DR",I)) %MBP("DR",I)=%MBS("DR",I)
 S %MBP("REF")=FILE_"(NOD)",%SKB1="(""",%SKB2=""")"
 S MRKV(1)="S RKV=$S(%SCNUM:NOD,1:$P(NOD,""\/"",2))"
 S MRKV(2)="S RKV=$S(%SCNUM:$G(@(FILE_""(NOD)"")),1:$G(@(FILEOLD_%SKB1_$P(NOD,""\/"",2)_%SKB2)))"
 I %SCNUM S IND=1 F I=1:1:COLS S MRKV(I+2)="S RKV=$P($G(@(FILE_""(NOD,"_IND_")"")),RZD,"_I_")"
 I '%SCNUM S IND=1 F I=1:1:COLS S MRKV(I+2)="S RKV=$P($G("_FILEOLD_"($P(NOD,""\/"",2),"_IND_")),RZD,"_I_")"
 S COLG=COLS+1
 S %MBP("VGR")=2 I %UNIT S %MBP("NGR")=50 D ^%L1TS
 E  S %MBP("NGR")=22
 S %MBP("LG")=0,%MBP("PG")=79 K %SHL
 I '$$^%L1DISP(%UNIT) S %DEV="%UNIT" D OPEN^%L1LPT Q:%EROP
 U %UNIT W !!
 I '$$^%L1DISP(%UNIT) S %MBP("KOT")="W %L1OUT(""MDP"",""B""),?3,%SHL,$TR($$^%L1HB("" sc""),TS0,TSS),?15,$TR($$^%L1HB(NSNAME),TS0,TSS),%L1OUT(""MDP"",""N"")"
 I $$^%L1DISP(%UNIT) S %MBP("KOT")="W %CLI,%SHL X %XCL W "" sc"" S $X=6 W ?15,%CLI,NSNAME X %XCL"
 I $$^%L1DISP(%UNIT) X %chista
 D ^%L1PCL
 K @("^TEMPAi"_$J)
 I '$$^%L1DISP(%UNIT) S %DEV="%UNIT" D CLOSE^%L1LPT
 Q
HB(ST) Q $$^%L1HB(ST)
