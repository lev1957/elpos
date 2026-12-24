%L1TRSNS ;                                                                                                             [ 07.02.06 09:08 ] [ 19.01.06 07:06 ] [ 13.02.03 11:22 AM ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC) D ^%L1C
 L ^L1TRSNS:1 E  S %SAY=" WORKING WITH A JOB FROM OTHER TERMINAL ! " X %XMSGV(1) Q
0 K  D ^%L1C
 S J=0 K MM F I=1:1 S T=$T(MENU+I) Q:T=""  Q:T["Q  ;"  I @$P(T,";",2) S J=J+1 S MM(J)=$P(T,";",3),MM1(J)=$P(T,";",4)
 S MM(0)=" SMS- jxc zegewll zerced xeciy "
 S MAC="MM" D ^%L2MENU I %I=1 Q
 D @MM1(%I) G 0
MENU ;
 ;1; d ` i vi ;
 ;1; zerced xeciy;SEND;
 ;1; mixeciy lewehext;PROT;
 Q  ;
SEND ;
 I '$G(^PL("MDPSNS")) S %SAY=" ! SMS xiyknl uexr xcbed `l " X %XMSGV(1) Q
 S UCI=$$^%L1UCI
 ;----- HEMSHEH SHIDUR KODEM
 I $D(^TMPL($P)),$D(^TMPR($P)) D  G:%S=0!$G(EM) END G:%S=1 Z2
 .S %S=1
SND1 .D HZGMSG($G(^TMPR($P))) Q:$G(EM)
 .S %SCRN="L1TRSNSL" K %SC D ^%L1SC
 .S %GETIN=1 F  S %GET=" 0 - z`vl, 3 - ycgn ligzdle lkd wegnl , 2 - drced owzl, 1 - xeciya jiyndl " D N^%L1GET S:%TO="END" %S="" Q:"0123"[%S&$L(%S)  W *7
 .I %S=2 G SND1
 ;
 ; ------------ SHIDUR HADASH
 K ^L1TRSNS,^TMPL($P),^TMPR($P)
HM D HZGMSG($G(^TMPR($P))) I $G(EM) G END
LAK ;
 S %SCRN="L1TRSNSV" S %SCNC="" D A^%L1SC
 D CA^%L1SC
LAKV S %FNAME="",FRST=1 D GETF^%L1SC
 D IS2^%L1GET I 'YES G LAKV
 S UCL="MER" I $$^%L1UCI["MEZ" S UCL="MEZ"
 I $$^%L1UCI["MLY" S UCL=^UCI("KL")
 S SHLK=0
 I VLKH=2 D
 .S %SCRN="L1TRSNSC" D ^%L1SC
 .S N=999 F  S N=$O(^LKH(N)) Q:N=""  S PEL=$P($G(^LKH(N,2)),"*",19) S:'PEL PEL=$P($G(^LKH(N,1)),"*",15) D BDL D:PEL VIB
 I VLKH=1 D
 .S N=999 F  S N=$O(^LKH(N)) Q:N=""  S PEL=$P($G(^LKH(N,2)),"*",19) S:'PEL PEL=$P($G(^LKH(N,1)),"*",15) D BDL D:PEL TMPL(N,$G(^LKH(N)),PEL)
 I VLAK D
 .S N="" F  S N=$O(^LAK(N)) Q:N=""  S PEL=$P($G(^LAK(N,1)),"\",2) D BDL D:PEL TMPL("L"_N,$G(^LAK(N)),PEL)
 I VSEF D
 .S N="" F  S N=$O(^TEL(N)) Q:N=""  S PEL=$P($G(^TEL(N,1)),"\",2) D BDL D:PEL TMPL("T"_N,$G(^TEL(N)),PEL)
 I VSAP!VMRK D
 .;;S N="" F  S N=$O(^["MLY"]YZRN(N)) Q:N=""  D
 ..S A=$G(^[^UCI("MLG")]YZRN(N,10))
 ..S PN=$P(A,"*",2) Q:PN="k"&'VMRK  Q:PN="l"&VMRK&'VSAP
 ..N TEL S TEL(1)=$P(A,"*",5)
 ..S TEL(2)=$P(A,"*",10)
 ..S TEL(3)=$P(A,"*",19)
 ..S TEL(4)=$P(A,"*",20)
 ..N I F I=1:1:4 I $$PEL(TEL(I)) S PEL=$$PEL(TEL(I)) D TMPL("M"_N,$G(^[^UCI("MLG")]YZRN(N)),PEL) Q
 ;
ZL K %SCNC S %SCRN="L1TRSNSL" D ^%L1SC ;--- BHIRAT LAKOHOT
 ;
Z1 S $ZT="ZG "_$ZL_":ERR"
 S %GET=" 0 - z`vl , 3 - xcyl , 2 - zegewl zniyx owzl, 1 - drcedl xefgl" D N^%L1GET
 I %S=0 G END
 I %S=1 G HM
 I %S=2 G ZL
 I %S=3 G Z2
 W *7 G Z1
 ;
Z2 ;
 I '$D(^TMPL($P)) G END
 F I=$O(^TMPL($P,99999),-1):-1:1 Q:$P(^(I),"\",4)["OK"
 S:I<1 I=1
 X %chista S INTR=0
 F L1TRSNSL=I:1 Q:'$D(^TMPL($P,L1TRSNSL))  D  G:INTR END
 .S A=$G(^(L1TRSNSL))
 .D G^%L1SCV("L1TRSNSL",A) Q:SIMAN="OK"
 .D MODEM I INTR K %Q S %Q("Z")="CONTINUE",%Q("X")=10,%Q("Y")=24 D ^%S1ASK I YES S INTR=0
END0 G:'$L($G(MSG)) END S IND=$P($H,",",1)_$TR($J($P($H,",",2),5)," ",0)
 S ^L1PRSNS(IND,"M")=MSG
 S MAC1="^TMPL($P)",MAC2="^L1PRSNS(IND,""L"")" D ^%S1GC1
END K ^L1TRSNS,^TMPR($P),^TMPL($P),^UTILITY($J)
 L  Q
 ;
LKH ;
 I %OLDTO="F7"!(%OLDTO="F6") D  S %SC("ST")=1 Q
 .N SHM,%S,MAC,%L2VIEW S SHM="",GLB="^TMPL($P)"
 .I %OLDTO="F6" S %GET="my zligz++23,60,HH#++10,H,I" D ^%L1GET Q:%S=""!(%TO="ESC")  S SHM=%S
 .K ^TMPH($P,"EZ")
 .N N,I S N="" F  S N=$O(^L1TRSNS(N)) Q:N=""  D
 ..N OK S OK=1
 ..N I F I=1:1 Q:'$D(@GLB@(I))  I N=$P(^(I),"\") S OK=0 Q
 ..Q:'OK
 ..I $L(SHM),$$HBR^%L1FRM($G(^L1TRSNS(N)),$L(SHM))'=SHM Q
 ..I '$G(^L1TRSNS(N,1)) Q
 ..S ^TMPH($P,"EZ",N)=$J($G(^L1TRSNS(N,1)),10)_" | "_$$HBR^%L1FRM($TR($G(^L1TRSNS(N)),"|","/"),22)_"|"_$J(N,10)_" "
 .S MAC="^TMPH($P,""EZ"")"
 .S %L2VIEW("T1")=": miyexc zegewl , 'geex' ywn zxfra ,oiivl `p"
 .S %L2VIEW("Y1")=6
 .S %L2VIEW("H")=14
 .S %L2VIEW("FIND")=2
 .S %L2VIEW("SORT")=2
 .S %L2VIEW("SORT",2)="H"
 .S %L2VIEW("SORT","MASTER")=1
 .S %L2VIEW("SORT","HEAD")="    mcen    |            my          |    xtqn   "
 .D ^%L2VIEW I $L($G(%L2VIN)),'$D(^L2VMM($J,%L2VIN)),$G(%I) S ^L2VMM($J,%L2VIN)=%L2VNM
 .I '$D(^L2VMM($J)) D A^%L1SC S %SC("ST")=1 Q
 .S N="",I=0 F  S N=$O(^L2VMM($J,N)) Q:N=""  D
 ..N LKH,MODEM,SHEM
 ..S LKH=$$SPA^%L1FRM($P(^L2VMM($J,N),"|",3))
 ..S SHEM=$$SPA^%L1FRM($P(^L2VMM($J,N),"|",2))
 ..S PEL=$$SPA^%L1FRM($P(^L2VMM($J,N),"|",1))
 ..D ADD^%L1GSEQ(GLB,SH+I,LKH_"\"_SHEM_"\"_PEL)
 ..S I=I+1
 .K ^L2VMM($J),^TMPH($P,"EZ")
 .D GET^%L3MBG
 .D A^%L1SC
 ;
 I %OLDTO="F9",$$^%L1UCI["ME" D ^%L1CALL("KLLKHS",%SCRN,"LKH") S %SC("ST")=1 Q
 Q:$G(LKH)=""  N LKH0 S LKH0=LKH ;I $E(LKH)?1A S LKH0=$E(LKH,2,25)
 S LKH1=$G(^L1TRSNS(LKH0))
 I LKH'=%MOLD S MDPHONE=$G(^L1TRSNS(LKH0,1))
 I LKH1="" S $P(%MBG("OU"),"\",2)=""
 S %SC("TO")="PL"
 Q
MODEM ;
 S US="O PORTN U PORTN:(0::::#001001:#800040:8::$C(13))"
 S PORTN=$G(^PL("MDPSNS"))
 S MSG=$$FRMMSG(MSG)
 D ^%L3MD(PORTN,MDPHONE,US,LKH1,MSG,0)
 Q
FRMMSG(MSG) ;
 Q MSG
 S MSG1=""
BFM N A S A=$E(MSG,$L(MSG)-12,$L(MSG)) I '$L(A) G EFM
 I $E(A)'=" " S A=$J(" "_A,13)
 S MSG1=A_MSG1
 S MSG=$E(MSG,1,$L(MSG)-13)
 G BFM
EFM Q MSG1
 ;
ERR L  S %NOASKEXIT="" G ER^%L1X
 ;
PROT ;
 S MAC="^L1PRSNS"
 S %L1("BE")=5,%L1("T1")=" mixeciy lewehext "
 S %L1("TXT1")="$$^%L1DC($E(%NXN,1,5),1)_""  ""_$$T^%L1TIME($E(%NXN,6,10))"
 S %L1("DO")="D PROTV^%L1TRSNS"
 S %L1("REV")=""
 x %chista
 D ^%L1NU
 Q
PROTV ;
 S UCI=$$^%L1UCI
 K ^TMPR($P),^TMPL($P)
 D HZGMSG($G(^L1PRSNS(INDEX,"M"))) Q:$G(EM)
 S MAC1="^L1PRSNS(INDEX,""L"")",MAC2="^TMPL($P)" D ^%S1GC1
 S TRH=$$^%L1DC($E(INDEX,1,5),1)
 S %SCRN="L1TRSNSL",%SC("VIEW")=1 D ^%L1SC K %SC
PROTVZ S %GETIN=3,%GET="<ESC> - z`vl , 3 - xeciya jiyndl , 2 - zegewl zniyx owzl ,1 - drced owzl " D N^%L1GET Q:%S=""!(%TO="END")
 I %S=2 D  Q:$G(EM)  G PROTVZ
 .K %SC S EM=0
 .S %SCRN="L1TRSNSL" D ^%L1SC
 I %S=1 S EM=0 D  Q:$G(EM)  G PROTVZ
 .K ^TMP0($P)
 .F I=1:1 Q:'$D(^TMPL($P,I))  S $P(^(I),"\",4)=""
 .K %SC D HZGMSG($G(^L1PRSNS(INDEX,"M"))) Q:$G(EM)
 .S %SCRN="L1TRSNSL" D ^%L1SC
 I %S=3 G Z2
 Q
HZGMSG(%S) ;
 N %X1,%X2,%Y1,%Y2,%L1WH
 X %chista S %SAY=" xeciyl drced cilwdl `p " X %XMSGV
HM1 S %X1=34,%X2=47,EM=0
 S %Y1=3,%Y2=14
 S %L1WH("RB")=""
 S %L1WH("WORD")=""
 S %L1WH("=")=""
 S %L1WH("ESC")="" D ^%L1WH
 D  G:EM=2 HM1 Q:EM
 .N %S,%TO S %GETIN=2 F %GET="0 - z`vl , 2 - rval , 1 - owzl " D N^%L1GET S:%TO="END" %S="" Q:"012"[%S&($L(%S)=1)  W *7
 .I %S=0 S EM=1
 .I %S=1 S EM=2
 I %S?.P S EM=1 Q
 K ^TMPR($P)
 S MSG=%S,^TMPR($P)=%S
 Q
BDL I '$$PEL(PEL),$$PEL(N) S PEL=N
 Q
PEL(N) ;
 I $E(N,1,2)="05"!($E(N,1,2)="06") Q 1
 Q 0
TMPL(LKH,LKH1,PEL) ;
 S ^L1TRSNS(LKH)=LKH1
 S ^L1TRSNS(LKH,1)=PEL
 S SHLK=SHLK+1,^TMPL($P,SHLK)=LKH_"\"_LKH1_"\"_PEL_"\"
 Q
VIB ;
 I $$MAZAV(N)="q" Q
 I MESUGL!ADSUGL,$$SUGL(N)<MESUGL!($$SUGL(N)>ADSUGL) Q
 I MELKH!ADLKH,$TR(N,"-","")<MELKH!($TR(N,"-","")>ADLKH) Q
 I MESUGL="-",ADSUGL="-",$$SUGL(N)'="" Q
 N JOMH S JOMH=$$MMDD($$JOMH(N))
 I JOMH<$$MMDD(METRH)!(JOMH>$$MMDD(ADTRH)) Q
 I METRHML,$$^%L1DC($$TRHMDL(N),3)<$$^%L1DC(METRHML,3) Q
 I ADTRHML,$$^%L1DC($$TRHMDL(N),3)>$$^%L1DC(ADTRHML,3) Q
 I $$^%L1DC($$DATPTH(N),3)<$$^%L1DC(MEDATPTH,3)!($$^%L1DC($$DATPTH(N),3)>$$^%L1DC(ADDATPTH,3)) Q
 I $G(ISAH)'?.P,$$ISCR(N)'=(ISAH="k") Q
 I $L($TR(IR," ","")),$TR(IR," ","")'=$TR($$IR(N)," ","") Q
 I MEITRA,$$ITRA(N)<MEITRA Q
 I ADITRA,$$ITRA(N)>ADITRA Q
 Q:N?1A  D TMPL(N,$G(^LKH(N)),PEL)
 Q
ITRA(LKH) ;
 I $G(LKH)="" Q "***"
 I '($D(^LKH(LKH,2))#2) Q "?????"
 Q $P(^LKH(LKH,2),"*",4)
MAZAV(LKH) ;
 Q $P($G(^LKH(LKH,2)),"*",18)'="q"
DATPTH(LKH) ;
 I $G(LKH)="" Q ""
 I '($D(^LKH(LKH,2))#2) Q "?????"
 Q $P(^LKH(LKH,2),"*",13)
IR(LKH) Q:$G(LKH)="" ""  N IR S IR=$P($G(^LKH(LKH,1)),"*",13) S:IR="" IR=$G(^P1PRM("IR")) Q IR
JOMH(LKH) Q:$G(LKH)="" ""  Q $P($G(^LKH(LKH,1)),"*",17)
SUGL(LKH) Q:$G(LKH)="" ""  Q $P($G(^LKH(LKH,2)),"*",5)
TRHMDL(LKH) Q:$G(LKH)="" ""  Q $P($G(^LKH(LKH,2)),"*",16)
 Q ""
MMDD(DAT) ;
 S DAT=$TR(DAT,"./","")
 S DAT=$E(DAT,3,4)_$E(DAT,1,2)
 Q DAT
