W4LKHM(LKH,LKHN) ; SHINUJ MISPAR LAKUAH: LKH --> LKHN    [ 04.02.24 15:26 ] [ 18.09.17 12:48 ] [ 30.03.14 23:00 ] 
 Q:LKH=""!(LKHN="")  Q:LKH=LKHN
 N N,N2 S MLY=0
 ;;I $G(^[$$^%L1GLD]PLUK)["MLY" D
 .K %Q S %Q("X")=20,%Q("Y")=10
 .S %Q("Z")="i`ln ly d`ved zecerza mb gewl 'qn iepiy rval"
 .D ^%S2ASK S MLY=YES
 ;
 S @$$^W4GL("P1LKHM")@(1,LKH)=LKHN,@$$^W4GL("P1LKHM")@(2,LKHN)=LKH
1 ;-------- LKH IN INDEX
 F GL="KLF","KLPTCH","LKK","P1CHZM","P1EZL","P1EZLI","P1EZLI0","P1LHB" D
 .D CPGLN(GL,LKH,LKHN)
 F GL="P1MVCLK","P1HL","P1HL0","P1HL1","P1HL2","P1HLM1","P1HLM2" D
 .D CPGLN(GL,LKH,LKHN)
 F GL="P1NOMVC","P1MVCHL","P1MVCHLA","P1LIM","P1LKDM","P1LKWK","P1CHB","PARLKH" D
 .D CPGLN(GL,LKH,LKHN)
 ;
 I $D(@$$^W4GL("LKH")@(LKH)) D
 .D CPGLN("LKH",LKH,LKHN)
 .S FILE="^LKH",STRING=LKH,RZD="*" D KF^%L1SCSV
 .D PUT^W4L(LKHN,$$LKH^W4L(LKHN),"LKH")
 .D PUT^W4L(LKHN,$$KTV^W4L(LKHN),"KTV")
 .D PUT^W4L(LKHN,$$BAIT^W4L(LKHN),"BAIT")
 .D PUT^W4L(LKHN,LKHN,"TELB")
 ;
2 ; -------- LKH IN INDEX LEVEL 2
 F GL="KLLKTH","P1MVCL","P1MVCL1","P1EZLI" D CPGLN2(GL,LKH,LKHN)
 ;
23 ; -------- LKH IN INDEX LEVEL 3
 F GL="P1MVCS","P1EZLPR" D CPGLN3(GL,LKH,LKHN)
 ;
3 ;------- LKH IN TOHEN
 S N="" F  S N=$O(@$$^W4GL("KLIN")@(N)) Q:N=""  D
 .S N1="" F  S N1=$O(@$$^W4GL("KLIN")@(N,N1)) Q:N1=""  D
 ..I $G(^(N1))=LKH S ^(N1)=LKHN
 ..I $P($G(^(N1)),"+")=LKH S $P(^(N1),"+")=LKHN
 ..I $P($G(^(N1)),"^")=LKH S $P(^(N1),"^")=LKHN
 ..I N="H",$D(@$$^W4GL("KLIN")@(N,N1,LKH)) D
 ...M @$$^W4GL("KLIN")@(N,N1,LKHN)=@$$^W4GL("KLIN")@(N,N1,LKH)
 ;
 S N="" F  S N=$O(@$$^W4GL("KLLKHTZ")@(N)) Q:N=""  D
 .I $G(^(N))=LKH S ^(N)=LKHN
 ;
 S N="" F  S N=$O(@$$^W4ORD@(N)) Q:N=""  D
 .S NMB=$P($G(^(N)),"\") I $G(NMB),NMB=LKH S $P(@$$^W4ORD@(N),"\")=LKHN
 .I $P($G(@$$^W4ORD@(N)),"\",27)=LKH S $P(@$$^W4ORD@(N),"\",27)=LKHN
 .S N1="" F  S N1=$O(@$$^W4ORD@(N,"CB","ASR",N1)) Q:N1=""  D
 ..I $P(^(N1),"*")=LKH S $P(^(N1),"*")=LKHN
 ..I $P(^(N1),"*",6)=LKH S $P(^(N1),"*",6)=LKHN
 ;
 S N="" F  S N=$O(@$$^W4GL("P1EZL")@(N)) Q:N=""  I $G(^(N))=LKH S ^(N)=LKHN
 S N="" F  S N=$O(@$$^W4GL("P1TZ")@(N)) Q:N=""  D
 .S NMB=$P(^(N),"\") I NMB=LKH S $P(@$$^W4GL("P1TZ")@(N),"\")=LKHN
 ;
 S N="" F  S N=$O(@$$^W4GL("P1LHB")@(N)) Q:N=""  D
 .S N1="" F  S N1=$O(@$$^W4GL("P1LHB")@(N,N1)) Q:N1=""  D
 ..I $D(@$$^W4GL("P1LHB")@(N,N1,LKH)) D
 ...M @$$^W4GL("P1LHB")@(N,N1,LKHN)=@$$^W4GL("P1LHB")@(N,N1,LKH)
 ...K @$$^W4GL("P1LHB")@(N,N1,LKH)
 ...D ^%S3GLSV($$^W4GL("P1LHB")_"("""_N_""","""_N1_""","""_LKH_""")",$$^W4FGIB,"K")
 ...D ^%S3GLSV($$^W4GL("P1LHB")_"("""_N_""","""_N1_""","""_LKHN_""")",$$^W4FGIB)
 ;
 S N="" F  S N=$O(@$$^W4GL("P1HB2")@(N)) Q:N=""  I N>0 S A=$G(^(N)) D
 .I $P(A,"\",4)=LKH S $P(A,"\",4)=LKHN
 .I $P(A,"\",6)=LKH S $P(A,"\",6)=LKHN
 .S @$$^W4GL("P1HB2")@(N)=A
 ;
 ;----------------- SHINUY LKH B-MLY
 ;
 ;;I MLY D MLYLKH(LKH,LKHN)
 ;
4 ;------ CLEAR
 N N1
 F GL="KLF","KLPTCH","LKH","LKK","P1CHZM","P1EZL","P1EZLI" D KILL(GL,LKH)
 F GL="P1LHB","P1MVCLK","P1HL","P1HL1","P1HL2","P1HL3","P1HLM1","P1HLM2" D KILL(GL,LKH)
 F GL="P1NOMVC","P1MVCHL","P1MVCHLA","P1LIM","P1LKDM","P1LKWK" D
 .D KILL(GL,LKH)
 ;
 S @$$^W4GL("P1LKHM")@(1,LKH)=LKHN_"*"_$H,@$$^W4GL("P1LKHM")@(2,LKHN)=LKH_"*"_$H
 D ^%S3GLSV($$^W4GL("P1LKHM")_"(1,"""_LKH_""")",$$^W4FGIB)
 D ^%S3GLSV($$^W4GL("P1LKHM")_"(2,"""_LKH_""")",$$^W4FGIB)
 ;
 F GL="P1CHB","P1EZLI0","P1HL0","PARLKH" D KILL(GL,LKH)
 ;
 S N1="" F  S N1=$O(@$$^W4GL("KLIN")@("H",N1)) Q:N1=""  K @$$^W4GL("KLIN")@("H",N1,LKH) D
 .D ^%S3GLSV($$^W4GL("KLIN")_"(""H"","""_N1_""","""_LKH_""")",$$^W4FGIB,"K")
 Q
 ;
MLYLKH(LKH,LKHN) ;
 N SHANA,STR,TSTR,TZ
 N UCIMLY S UCIMLY=$$^P1MLY
 S SHANA="" F  S SHANA=$O(^[UCIMLY]MLY(SHANA)) Q:SHANA=""  D
 .S STR="" F  S STR=$O(^[UCIMLY]MLY(SHANA,STR)) Q:STR=""  D
 ..S TSTR="" F  S TSTR=$O(^[UCIMLY]MLY(SHANA,STR,TSTR)) Q:TSTR=""  D
 ...S TZ="" F  S TZ=$O(^[UCIMLY]MLY(SHANA,STR,TSTR,2,TZ)) Q:TZ=""  I TZ["-000" D
 ....I $P($G(^(TZ)),"*",2)=LKH S $P(^(TZ),"*",2)=LKHN
 Q
 ;
CPGLN(GL,LKO,LKN) ;
 I $D(@$$^W4GL(GL)@(LKO)) M @$$^W4GL(GL)@(LKN)=@$$^W4GL(GL)@(LKO)
 D ^%S3GLSV($$^W4GL(GL)_"("""_LKN_""")",$$^W4FGIB)
 Q
 ;
CPGLN2(GL,LKO,LKN) ;
 N N
 S N="" F  S N=$O(@$$^W4GL(GL)@(N)) Q:N=""  D
 .I $D(@$$^W4GL(GL)@(N,LKO)) D
 ..M @$$^W4GL(GL)@(N,LKN)=@$$^W4GL(GL)@(N,LKO)
 .K @$$^W4GL(GL)@(N,LKO)
 .D ^%S3GLSV($$^W4GL(GL)_"("""_N_""","""_LKO_""")",$$^W4FGIB,"K")
 .D ^%S3GLSV($$^W4GL(GL)_"("""_N_""","""_LKN_""")",$$^W4FGIB)
 Q
 ;
CPGLN3(GL,LKO,LKN) ;
 N N,N1
 S N="" F  S N=$O(@$$^W4GL(GL)@(N)) Q:N=""  D
 .S N1="" F  S N1=$O(@$$^W4GL(GL)@(N,N1)) Q:N1=""  D
 ..I $D(@$$^W4GL(GL)@(N,N1,LKO)) D
 ...M @$$^W4GL(GL)@(N,N1,LKN)=@$$^W4GL(GL)@(N,N1,LKO)
 ...K @$$^W4GL(GL)@(N,N1,LKO)
 ...D ^%S3GLSV($$^W4GL(GL)_"("""_N_""","""_N1_""","""_LKO_""")",$$^W4FGIB,"K")
 ...D ^%S3GLSV($$^W4GL(GL)_"("""_N_""","""_N1_""","""_LKN_""")",$$^W4FGIB)
 Q
 ;
KILL(GL,LKO) ;
 K @$$^W4GL(GL)@(LKO)
 D ^%S3GLSV($$^W4GL(GL)_"("""_LKO_""")",$$^W4FGIB,"K")
 Q
 
 
