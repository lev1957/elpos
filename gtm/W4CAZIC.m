W4CAZIC(DAT) ; [ 31.12.16 19:27 ] [ 12.03.15 08:50 ] [ 21.10.14 09:12 ] 
 N (DAT) D ^%L1C D ^P1IN
 S JB=$$^%W1SsID("ZIC")
 S DT=$$^%L1DC(DAT,3)
 I $$WEBSRV S II=$O(^W4TRAN(901,99999),-1)
 S II=0
 S HZ="" F  S HZ=$O(^P1H(DT,HZ)) Q:HZ=""  D
 .Q:'$D(^P1HZ(HZ,"CB","V"))
 .S IND="" F  S IND=$O(^P1HZ(HZ,"CB","V",IND)) Q:IND=""  S ST=$$ZIC(HZ,IND)
 Q
 ;
ZIC(HZ,IND) ;
 S II=+$O(^W4TRAN(901,9999),-1)+1
 S STRIN=$G(^P1HZ(HZ,"CB","V",IND,"STRIN"))
 I '$D(TVM) U 0 W !,HZ
 S STRBIT=$$STRINBIT(STRIN)
 ;;W "STRBIT="_STRBIT,!
 ;
 S ST=$$^W4STRINW(STRBIT)
 S STA=$P(ST,"~",2)
 S ^P1CAZIC(HZ,IND)=STA
 I '$D(TVM) D
 .W " -- "_STA," ",$G(^KOD(+STA)),!
 .;;W "  ST="_ST,!
 I $L($P(ST,"~",5)) D
 .I '$D(TVM) D
 ..W " -- OK",!
 ..W "II="_II,!
 .I $$WEBSRV D  Q
 ..S S21=$$^W4TRAN($P(ST,"~",4),$P(ST,"~",5))
 ..;;S ^W4TRAN(901,II)=$P(ST,"~",5) Q
 .;
 .S ^TRAN1(901,II)=901_$TR($J(II,3)," ",0)_$E($P(ST,"~",5),7,500)
 Q ST
 ;
STRIN(VIZ,YYMM,ASHTZ,ASHCVV2,ASHSUM) ;
 N (HZM,ER,STRIN,VIZ,YYMM,ASHTZ,ASHCVV2,ASHSUM)
 I ASHSUM<0 S ASHSUM=-ASHSUM
 S STRIN=""
 S KUP=901
 S PAY=$J($J(ASHSUM,2,2)*100,0,0)
 S SUGIS=1
 S SUGIS1=SUGIS
 S SUGAS=1
 S SUGMTB=1
 S SUGMRB=1
 S AUTHNO="0000000"
 S (P1,PC,PN)=0
 S (PF,PG,PH)=0
 S SUGBC=51
 ;
 D ^W4STRIN
 Q STRIN
 ;
 ;
STRINBIT(STRIN) ;
 N ER
 I STRIN="" S ER="NOSTRIN" Q ER
 S STRIN=$$PUTCA(STRIN,"F",0)
 S STRIN=$$PUTCA(STRIN,"G",0)
 S STRIN=$$PUTCA(STRIN,"H",0)
 S STRIN=$$PUTCA(STRIN,"D",5111,1,4)
 S STRIN=$$PUTCA(STRIN,"E","1111111")
 S STRIN=$$PUTCA(STRIN,"T","1116")
 N SUM S SUM=$P($$GETCA(STRIN,"C"),"*")
 I $G(SUMCA) S SUM=SUMCA*100 I SUM<0 S SUM=-SUM
 S STRIN=$$PUTCA(STRIN,"C",SUM)
 Q STRIN
 ;
GETCA(ST,LET)
 N A,A1,J S A=$P(ST,LET,2)
 S A1=""
 F J=1:1:$L(A) Q:$E(A,J)?1U  S A1=A1_$E(A,J)
 Q A1
 ;
PUTCA(ST,LET,VL,FROM,TO)
 N A,A1,PREF,POST,VLN S A=$P(ST,LET,2)
 S PREF=$P(ST,LET,1)
 S VLN="" F J=1:1:$L(A) Q:$E(A,J)?1U  S VLN=VLN_$E(A,J)
 S POST=$E(A,J,255)
 I $G(FROM),$G(TO) S $E(VLN,FROM,TO)=VL
 E  S VLN=VL
 S A1=PREF_LET_VLN_POST
 Q A1
 ;
M ;
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY) D ^%L1C
 S JB=$$^%W1SsID("ZIC")
Z ;
 X %chista
 I '$$WEBSRV S %GET=" qieexq aee `l df " D N^%L1GET Q
 S %SAY=" ( qieexq aee ) i`xy` qihxk iekif " X %XMSGV
 S %GET=" dpnfd 'qn++3,70,HH#++8,E,I" D ^%L1GET I %S=""!(%TO="END") Q
 S HZ=%S
VW ;
 S MAC="^P1HZ("_HZ_",""CB"",""V"")"
 S %L1("T1")="  mekq  |        qihxk 'qn         | drepz 'qn "
 S %L1("TXT1")="$P(%NXS,""*"",6)\/$P(%NXS,""*"",2)\/$P(%NXS,""*"",3)"
 S %L1("BE")=6
 S %L1("EU")=4
 D ^%L1NU
 I FLAG'="" Q
 S ST=^P1HZ(HZ,"CB","V",INDEX)
 S %SAY=" "_$P(ST,"*",6)_" : mekq  "_$P(ST,"*",2)_" : qihxk 'qn "_$P(ST,"*",3)_" : drepz 'qn++16,75,HH" X %XMSG
 D IS1^%L1GET I 'YES G VW
 ;
 N TVM S TVM=""
 S ST=$$ZIC(HZ,INDEX)
 S STA=$P(ST,"~",2)
 I STA S %SAY=" "_$G(^KOD(+STA))_" "_STA_" :`id d`iby cew ! dxar `l dlert" X %XMSGV
 ;
 I 'STA,$L($P(ST,"~",5))  S %SAY=" ! dglvda drvea dlert" X %XMSGV
 S %GET="<ENTER>" D N^%L1GET X %chista
 G Z
 ;
VV ;
 S JB=$$^%W1SsID("ZIC")
 D ^%L1C X %chista
VV0 R !!,"SUM :",ASHSUM Q:'ASHSUM!(ASHSUM="^")
VV1 R !!,"CARD NUMBER :",VIZ I VIZ=""!(VIZ="^") G VV0
 I VIZ'?1N.N!($L(VIZ)<7) D ER G VV1
 S YYMM=1611
 I YYMM'?4N,$E(YYMM,3,4)>12 D ER G VV1
VV3 R !!,"ID ( ^ - BACK ) :",ASHTZ I ASHTZ="^" G VV1
VV4 R !!,"CREDIT - 1, DEBET - 2 :",CRED I CRED="^"!(CRED="") G VV3
 S CVV2=2
 W !!,"WAIT ...",!
 ;
 S ST=$$ZC(VIZ,YYMM,ASHTZ,CVV2,ASHSUM,CRED)
 S STA=$P(ST,"~",2)
 I STA S %GET=" ERROR !" D N^%L1GET
 ;
 I 'STA,$L($P(ST,"~",5))  S %GET="ACTION IS SUCCESSEFULL" D N^%L1GET
 G VV
 ;
ZC(VIZ,YYMM,ASHTZ,ASHCVV2,ASHSUM,CRED)
 N (VIZ,YYMM,ASHTZ,ASHCVV2,ASHSUM,CRED)
 S JB=$$^%W1SsID("ZIC")
 I '$G(CRED) S CRED=2
 S II=+$O(^W4TRAN(901,9999),-1)+1
 S STRIN=$$STRIN(VIZ,YYMM,ASHTZ,ASHCVV2,ASHSUM)
 S STRIN=$$PUTCA(STRIN,"E","1111111")
 S STRBIT=STRIN
 I CRED=2 S STRBIT=$$STRINBIT(STRIN)
 ;
 S ST=$$^W4STRINW(STRBIT)
 S STA=$P(ST,"~",2)
 I '$D(TVM) D
 .W !," -- "_STA," ",$G(^KOD(+STA)),!
 .;;W "  ST="_ST,!
 I $L($P(ST,"~",5)) D
 .I '$D(TVM) D
 ..W !," -- OK",!
 ..W "II="_II,!
 .S S21=$$^W4TRAN($P(ST,"~",4),$P(ST,"~",5))
 Q ST
 ;
ER ;
 W *7,"  -- ERROR !",!
 Q
 ;
WEBSRV(STAM) ;
 Q 1
 ;
 
