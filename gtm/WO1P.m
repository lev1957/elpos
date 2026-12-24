WO1P ; [ 14.06.18 07:10 ] [ 09.09.15 16:39 ] [ 22.03.15 16:40 ] 
ADDNP S @$$^WOG@("NP")=$G(@$$^WOG@("NP"))+1
 I '(@$$^WOG@("NP")#5000) H .2
 Q
 ;
HP(STAM) ;
 N HP
 I $$^W4IFMLY S HP=$P(^[$$^WO1MLG]YZRN(^[$$^WO1MLG]STAT("MLY","EM","MRKZ"),10),"*",12) G EHP
 S HP=$$SPA^%L1FRM(@$$^W4PL@("ESEK",4))
EHP Q $TR($J(HP,9)," ",0)
 ;
RN(STAM) Q $TR($J($J,15)," ",0)
 ;
NP(STAM) Q $$NMB($G(@$$^WOG@("NP")),9)
 ;
VER(STAM) Q "&OF1.31&"
 ;
NOMDOC(VD,NOM) ;
 Q $$NMB(NOM,20)
 Q $$NMB("",20)
 ;
DATHFK(VD,VL) ;
 ;I VD="HZ" Q $$DAT($P($$ZMANK^W4HZMST(VL)," "))
 I VD="HZ"!(VD="HBK") Q $$DAT($$DATK^W4HZMST(VL))
 I VD="MHZ" N HD S HD=VL Q $$DAT($P(HD,"*",4))
 I VD="MTM" N HD S HD=VL Q $$DAT($P(HD,"*",1))
 I VD="MTM2" N HD S HD=VL Q $$DAT($P(HD,"*",6))
 I VD="MHB2" N HD S HD=VL Q $$DAT($P(HD,"*",15))
 ;I VD="HBK" Q $$DAT($$DATHFK1(VL))
 I VD="HMK"!(VD="HBW") Q $$DAT(VL)
 ;
 I VD="CB" N DATCB D  Q "20"_DATCB
 .N LKH,CB
 .S LKH=$P(VL,";")
 .S CB=$P(VL,";",2)
 .S DATCB=$P(@$$^W4GL("KLF")@(LKH,"CB",CB),"\",4)
 ;
 Q $$DAT($H)
 ;
 ;
DATHFK1(VL) N DT S DT=$P($G(@$$^W4ORD@(VL,"CB")),"\",7)
 I 'DT Q $$DATK^W4HZMST(HZ)
 Q $$^%L1DC(DT,1)
 ;
SHAHFK(VD,VL) ;
 I VD="HZ" Q $$SHA($P($$ZMANK^W4HZMST(VL),"  ",2))
 I VD="HBK" Q $$SHA($$SHAFK1(VL))
 I VD="HMK" Q $$SHA(VL)
 I VD="CB" Q "0000"
 Q "0000"
 ;
SHAFK1(VL) N TM S TM=$P($P($G(@$$^W4ORD@(VL,"CB")),"\",7),2)
 Q $$T^%L1TIME(TM)
 ;
SHEMLAK(VD,VL) ;
 N SZ S SZ=50
 N CLALI S CLALI="illk"
 I VD="HZ" D  Q VL
 .N LK S LK=$$LKHN^W4HZMST(VL)
 .I LK="" S VL=$$CHR(CLALI,SZ) Q
 .S VL=$$LKH^W4L(LK) I VL="" D NEWLKH(LK) S VL=CLALI
 .S VL=$$CHR(VL,SZ)
 ;
 I VD="CB"!(VD="MTM2") D  Q VL
 .N LK S LK=$P(VL,";")
 .I LK="" S VL=$$CHR(CLALI,SZ) Q
 .S VL=$$LKH^W4L(LK)
 .I VL="" S VL=CLALI D NEWLKH(LK)
 .S VL=$$CHR(VL,SZ)
 ;
 I VD="MHZ" D  Q VL
 .N LK S LK=$P(VL,"*")
 .I LK="" S VL=$$CHR(CLALI,SZ) Q
 .S VL=$G(^YZRN(LK))
 .I VL="" S VL=CLALI
 .S VL=$$CHR(VL,SZ)
 ;
 I VD="MTM2" D  Q VL
 .N LK S LK=$G(VL)
 .I LK="" S VL=$$CHR(CLALI,SZ) Q
 .S VL=$$LKH^W4L(LK)
 .I VL="" S VL=CLALI D NEWLKH(LK)
 .S VL=$$CHR(VL,SZ)
 ;
 I VD="HMK"!(VD="HBW")!(VD="IHB") D  Q VL
 .I VL="" S VL=CLALI
 .S VL=$$CHR(VL,SZ)
 ;
 Q $$CHR(CLALI,SZ)
 ;
 ;
STREET(VD,VL) ;
 N SZ S SZ=50
 I VD="HZ" D  Q VL
 .N LK S LK=$$LKHN^W4HZMST(VL)
 .I LK="" S VL=$$CHR("",SZ) Q
 .S VL=$$KTV^W4L(LK)
 .S VL=$$CHR(VL,SZ)
 ;
 I VD="CB"!(VD="HB")!(VD="MTM2")!(VD="HMK")!(VD="HBW") D  Q VL
 .N LK S LK=$P(VL,";")
 .I LK="" S VL=$$CHR("",SZ) Q
 .S VL=$$KTV^W4L(LK)
 .S VL=$$CHR(VL,SZ)
 ;
 I VD="MHZ" D  Q VL
 .N LK S LK=$P(VL,"*")
 .I LK="" S VL=$$CHR("",SZ) Q
 .S VL=$$KTV^L2YZCH(LK)
 .S VL=$$CHR(VL,SZ)
 ;
 I VD="IHB" D  Q VL
 .N SPK S SPK=VL
 .I SPK="" S VL=$$CHR("",SZ) Q
 .S VL=$$KTV^W4SPK(SPK)
 .S VL=$$CHR(VL,SZ)
 ;
 Q $$CHR("",SZ)
 ;
 ;
BAIT(VD,VL) ;
 N SZ S SZ=10
 I VD="HZ" D  Q VL
 .N LK S LK=$$LKHN^W4HZMST(VL)
 .I LK="" S VL=$$CHR("",SZ) Q
 .S VL=$$BAIT^W4L(LK)
 .S VL=$$CHR(VL,SZ)
 ;
 I VD="CB"!(VD="HB")!(VD="MTM2")!(VD="HMK")!(VD="HBW") D  Q VL
 .N LK S LK=$P(VL,";")
 .I LK="" S VL=$$CHR("",SZ) Q
 .S VL=$$BAIT^W4L(LK)
 .S VL=$$CHR(VL,SZ)
 ;
 I VD="IHB" D  Q VL
 .N LK S SPK=VL
 .I SPK="" S VL=$$CHR("",SZ) Q
 .S VL=$$BAIT^W4SPK(SPK)
 .S VL=$$CHR(VL,SZ)
 ;
 Q $$CHR("",SZ)
 ;
 ;
IR(VD,VL) ;
 N SZ S SZ=30
 I VD="HZ" D  Q VL
 .N LK S LK=$$LKHN^W4HZMST(VL)
 .I LK="" S VL=$$CHR("",SZ) Q
 .S VL=$$IR^W4L(LK)
 .S VL=$$CHR(VL,SZ)
 ;
 I VD="CB"!(VD="HB")!(VD="MTM2")!(VD="HMK")!(VD="HBW") D  Q VL
 .N LK S LK=$P(VL,";")
 .I LK="" S VL=$$CHR("",SZ) Q
 .S VL=$$IR^W4L(LK)
 .S VL=$$CHR(VL,SZ)
 ;
 I VD="CB"!(VD="HB")!(VD="MTM2")!(VD="HMK")!(VD="HBW") D  Q VL
 .N LK S LK=$P(VL,";")
 .I LK="" S VL=$$CHR("",SZ) Q
 .S VL=$$IR^W4L(LK)
 .S VL=$$CHR(VL,SZ)
 ;
 I VD="IHB" D  Q VL
 .N SPK S SPK=$P(VL,";")
 .I SPK="" S VL=$$CHR("",SZ) Q
 .S VL=$$IR^W4SPK(SPK)
 .S VL=$$CHR(VL,SZ)
 ;
 Q $$CHR("",SZ)
 ;
MIKUD(VD,VL) ;
 N SZ S SZ=8
 I VD="HZ" D  Q VL
 .N LK S LK=$$LKHN^W4HZMST(VL)
 .I LK="" S VL=$$CHR("",SZ) Q
 .S VL=$$MIKUD^W4L(LK)
 .S VL=$$CHR(VL,SZ)
 ;
 I VD="CB"!(VD="HB")!(VD="MTM2")!(VD="HMK")!(VD="HBW") D  Q VL
 .N LK S LK=$P(VL,";")
 .I LK="" S VL=$$CHR("",SZ) Q
 .S VL=$$MIKUD^W4L(LK)
 .S VL=$$CHR(VL,SZ)
 ;
 I VD="MHZ" D  Q VL
 .N LK S LK=$P(VL,"*")
 .I LK="" S VL=$$CHR("",SZ) Q
 .S VL=$P($G(^YZRN(LK,10)),"*",6)
 .S VL=$$CHR(VL,SZ)
 ;
 I VD="IHB" D  Q VL
 .N SPK S SPK=VL
 .I SPK="" S VL=$$CHR("",SZ) Q
 .S VL=$$MIKUD^W4SPK(SPK)
 .S VL=$$CHR(VL,SZ)
 ;
 Q $$CHR("",SZ)
 ;
COUNTRYNM(VD,VL) ;
 Q $$CHR("",30)
 ;
COUNTRYCD(VD,VL) ;
 Q $$CHR("",2)
 ;
TEL(VD,VL) ;
 N SZ S SZ=15
 I VD="HZ" D  Q VL
 .N LK S LK=$$LKHN^W4HZMST(VL)
 .I LK="" S VL=$$CHR("",SZ) Q
 .S VL=$$TELA^W4L(LK)
 .S VL=$$CHR(VL,SZ)
 ;
 I VD="CB"!(VD="HB")!(VD="MTM2")!(VD="HMK")!(VD="HBW") D  Q VL
 .N LK S LK=$P(VL,";")
 .I LK="" S VL=$$CHR("",SZ) Q
 .S VL=$$TELA^W4L(LK)
 .S VL=$$CHR(VL,SZ)
 ;
 I VD="MHZ" D  Q VL
 .N LK S LK=$P(VL,"*")
 .I LK="" S VL=$$CHR("",SZ) Q
 .S VL=$$TEL^L2YZCH(LK)
 .S VL=$$CHR(VL,SZ)
 ;
 I VD="IHB" D  Q VL
 .N SPK S SPK=VL
 .I SPK="" S VL=$$CHR("",SZ) Q
 .S VL=$$TELA^W4SPK(SPK)
 .S VL=$$CHR(VL,SZ)
 ;
 Q $$CHR("",SZ)
 ;
 ;
HPLAK(VD,VL) ;
 N SZ S SZ=9
 Q $$NMB("",SZ)
 ;
TRHER(VD,VL) ;
 N SZ S SZ=8
 Q $$NMB("",SZ)
 ;
SHUMMB(VD,VL) ;
 N SZ S SZ=15
 Q $$TOT(0,SZ,2)
 ;
CODMB(VD,VL) ;
 N SZ S SZ=3
 Q $$CHR(0,SZ)
 ;
SUMLFHN(VD,VL) ;
 N SZ,SUM S SZ=15
 ;
 I VD="HZ" D  Q $$TOT(SUM,SZ,2)
 .S SUM=$$TSHL^W4HZMST(VL)+$$HNHZ(VL)-$$MAM^W4HZMST(VL)
 ;
 I VD="HBK" D  Q $$TOT(SUM,SZ,2)
 .N KF
 .S KF=$$KFHBK(VL)
 .S SUM=$$SUMHBK(VL)+($$HNHZ(VL)*KF)-$$MAMHBK(VL)
 ;
 I VD="CB" D  Q $$TOT(SUM,SZ,2)
 .N LKH,CB
 .S LKH=$P(VL,";")
 .S CB=$P(VL,";",2)
 .S SUM=$P(@$$^W4GL("KLF")@(LKH,"CB",CB),"\",1)-$P(@$$^W4GL("KLF")@(LKH,"CB",CB),"\",9)
 ;
 I VD="HMK"!(VD="HBW")!(VD="IHB") Q $$TOT(VL,SZ,2)
 Q $$TOT(0,SZ,2)
 ;
KFHBK(VL) ;
 N SSHUL S SSHUL=$$SHUL^W4HZMST(VL)+$$SHULA^W4HZMST(VL)
 I 'SSHUL Q 1
 Q $$SHUL^W4HZMST(VL)/SSHUL
 ;
KFMAM(VL) ;
 Q $$MAMAH(VL)/(100+$$MAMAH(VL))
 ;
HN(VD,VL)
 N SZ,SUM S SZ=15
 I VD="HZ" Q $$TOT(-$$HNHZ(VL),SZ,2)
 I VD="HBK" Q $$TOT(-$$HNHZ(VL)*$$KFHBK(VL),SZ,2)
 I VD="CB" Q $$TOT(0,SZ,2)
 I VD="HMK"!(VD="HBW") Q $$TOT(VL,SZ,2)
 Q $$TOT(0,SZ,2)
 ;
HNHZ(VL) ;
 N MAMAH,SUM
 S SUM=$$HNH^W4HZMST(VL)-$$DMSH^W4HZMST(VL)
 S MAMAH=$$MAMAH(VL)
 S SUM=SUM*100/(100+MAMAH)
 Q SUM
 ;
MAMAH(VL) Q $$MAMD^W4L($$^%L1DC($$DATK^W4HZMST(VL),3))
 ;
SUMAHHN(VD,VL)
 N SZ,SUM S SZ=15
 I VD="HZ" S SUM=+$$TSHL^W4HZMST(VL)-$$MAM^W4HZMST(VL) Q $$TOT(SUM,SZ,2)
 I VD="HBK" S SUM=$$SUMHBK(VL)-$$MAMHBK(VL) Q $$TOT(SUM,SZ,2)
 I VD="HMK"!(VD="HBW")!(VD="IHB") Q $$TOT(VL,SZ,2)
 ;
 I VD="CB" D  Q $$TOT(SUM,SZ,2)
 .N LKH,CB
 .S LKH=$P(VL,";")
 .S CB=$P(VL,";",2)
 .S SUM=$P(@$$^W4GL("KLF")@(LKH,"CB",CB),"\",1)-$P(@$$^W4GL("KLF")@(LKH,"CB",CB),"\",9)
 ;
 Q $$TOT(0,SZ,2)
 ;
MAM(VD,VL)
 N SZ,SUM S SZ=15
 I VD="HZ" S SUM=+$$MAM^W4HZMST(VL) Q $$TOT(SUM,SZ,2)
 I VD="HBK" S SUM=$$MAMHBK(VL) Q $$TOT(SUM,SZ,2)
 I VD'="CB" Q $$TOT(VL,SZ,2)
 Q $$TOT(0,SZ,2)
 ;
MAMHBK(VL) Q $$SUMHBK(VL)*$$KFMAM(VL)
 ;
SUMHBK(HZ) ;
 N SUM S SUM=+$$SHUL^W4HZMST(HZ)
 I $$NOTIP(HZ) D
 .N TIP S TIP=$$TIP^W4HZMST(HZ)
 .;;S SUM=$J(SUM-(TIP*$$KFHBK(HZ)),2,2)
 .S SUM=$J(SUM-TIP,2,2)
 Q SUM
 ;
SUMMAM(VD,VL)
 N SZ,SUM S SZ=15
 I VD="HZ" S SUM=+$$TSHL^W4HZMST(VL) Q $$TOT(SUM,SZ,2)
 I VD="HBK" S SUM=$$SUMHBK(VL) Q $$TOT(SUM,SZ,2)
 I VD="HMK"!(VD="HBW")!(VD="IHB") Q $$TOT(VL,SZ,2)
 ;
 I VD="CB" D  Q $$TOT(SUM,SZ,2)
 .N LKH,CB
 .S LKH=$P(VL,";")
 .S CB=$P(VL,";",2)
 .S SUM=$P(@$$^W4GL("KLF")@(LKH,"CB",CB),"\",1)-$P(@$$^W4GL("KLF")@(LKH,"CB",CB),"\",9)
 ;
 Q $$TOT(0,SZ,2)
 ;
SUMNIKUY(VD,VL)
 N SZ,SUM S SZ=12
 I VD="HZ" S SUM=+$$TSHL^W4HZMST(VL) Q $$TOT(SUM,SZ,2)
 ;
 I VD="CB" D  Q $$TOT(SUM,SZ,2)
 .N LKH,CB
 .S LKH=$P(VL,";")
 .S CB=$P(VL,";",2)
 .S SUM=$P(@$$^W4GL("KLF")@(LKH,"CB",CB),"\",9)
 ;
 Q $$TOT(0,SZ,2)
 ;
LAKSAP(VD,VL) ;
 N SZ,SUM S SZ=15
 N LAKSAP S LAKSAP=""
 I VD="HZ" S LAKSAP=$$LKHN^W4HZMST(VL)
 I VD="CB" S LAKSAP=$P(VL,";")
 I VD="HMK" S LAKSAP=$G(W4HSB("LKH"))
 I LAKSAP?.P S LAKSAP=99999999999
 I '$D(@$$^W4GL("LKH")@(LAKSAP)) S @$$^W4GL("WO1LKH")@(LAKSAP)="illk"
 Q $$CHR(LAKSAP,SZ)
 ;
NEWLKH(LAK) ;
 I $L($G(LAK)),'$D(@$$^W4GL("LKH")@(LAK)) D
 .S @$$^W4GL("WO1LKH")@(LAK)="illk"
 Q
HATAMA(VD,VL) ;
 N SZ,SUM S SZ=10
 Q $$CHR("",SZ)
 ;
BIT(VD,VL) ;
 N BIT
 I VD="HZ",$D(@$$^W4GL("P1DEL")@(VL)) Q 1
 I VD="HZ",'$D(@$$^W4GL("P1DEL")@(VL)) Q 0
 I $G(VL)="" Q 0
 S BIT=0
 I VD="HMK" D
 .N LK0 S LK0=$G(@$$^W4GL("KLIN")@("HMK",VL)) I LK0="" Q
 .N DOC S DOC=$P(LK0,"W",2) I DOC="" Q
 .S BIT=$D(@$$^W4GL("W4DOC")@(DOC,"HMK","DELETED"))
 Q BIT
 ;
TRH(VD,VL) ;
 N SZ,TRH S SZ=8
 I VD="HZ"!(VD="HBK") D  Q $$DAT(TRH)
 .S TRH="" ;S TRH=$$TRH^W4HZMST(VL)
 .I TRH="" S TRH=$P($$DATK^W4HZMST(VL)," ")
 .;;I TRH="" S TRH=$P($$ZMANK^W4HZMST(VL)," ")
 ;;I VD="HBK" D  Q $$DAT(TRH)
 .S TRH=$$^%L1DC($P($G(@$$^W4ORD@(VL,"CB")),"\",6),1)
 I VD="CB" D  Q $$DATHFK(VD,VL)
 I VD="MHZ" N HD S HD=VL Q $$DAT($P(HD,"*",4))
 I VD="MTM" N HD S HD=VL Q $$DAT($P(HD,"*",1))
 I VD="MTM2" N HD S HD=VL Q $$DAT($P(HD,"*",6))
 I VD="MHB2" N HD S HD=VL Q $$DAT($P(HD,"*",15))
 ;
 I $G(VL) Q $$DAT(VL)
 Q $$DAT($H)
 ;
SNIF(VD,VL)  ;
 N SZ S SZ=7
 Q $$CHR($G(@$$^W4PL("SNIF")),7)
 ;
MEVACEA(VD,VL)  ;
 N SZ,MEVACEA S SZ=9
 I VD="HZ" D
 .N MKBL S MKBL=$$MKBL^W4HZMST(VL)
 .S MEVACEA="*** "_MKBL
 .I MKBL S MEVACEA=$$SHORT^W4NAME(MKBL)
 Q $$CHR(MEVACEA,SZ)
 ;
DOPC(VD,ND) ;
 I VD="HZ" D  Q
 .S STOUT=STOUT_$$MEVACEA("HZ",ND)
 .S STOUT=STOUT_$$NMB^WO1P(ND,7)
 .S STOUT=STOUT_$TR($J("",13)," ","!")
 ;
 D  Q
 .I ND[";" S ND=$P(ND,";")
 .I ND["-" S ND=$P(ND,"-")
 .S STOUT=STOUT_$$CHR("",9)
 .S STOUT=STOUT_$$NMB^WO1P(ND,7)
 .S STOUT=STOUT_$TR($J("",13)," ","!")
 ;
 S STOUT=STOUT_$TR($J("",29)," ","!")
 Q
 ;
DOPD(VD,ND) ;
 S STOUT=STOUT_$$DOPD1(VD,ND)
 Q
DOPD1(VD,ND) ;
 N ST
 I VD="HZ" D  Q ST
 .S ST=$$DAT($$DATK^W4HZMST(ND))
 .S ST=ST_$$NMB(ND,7)
 .S ST=ST_$$CHR($G(@$$^W4PL@("SNIF")),7)
 .S ST=ST_$$CHR("",21)
 ;
 D
 .N DAT S DAT=$P(ND,";",2)
 .S ND=$P(ND,";")
 .S ST=DAT
 .S ST=ST_$$NMB^WO1P(ND,7)
 .S ST=ST_$$CHR^WO1P($G(@$$^W4PL@("SNIF")),7)
 .S ST=ST_$$CHR^WO1P("",21)
 Q ST
 ;
 ;--------------------------------------------------------------
NMB(VL,LEN)
 Q $TR($J($E(+VL,1,LEN),LEN)," ",0)
 ;
NMBMAM(VL)
 S VL=$J(VL,2,2)*100
 Q $TR($J($E(VL,1,4),4)," ",0)
 ;
CHR(VL,LEN)
 I '$D(TS0)!'$D(TSS)!'$D(TS1) D ^%L1TS
 S VL=$$INVH^%L1FRM(VL)
 I $L(VL)<LEN Q $TR($J("",LEN-$L(VL))," ","!")_$TR(VL,TS0,TS1) ;-- WAS TSS
 Q $TR($E(VL,1,LEN),TS0,TS1) ; WAS TSS
 ;
DAT(VL)
 I 'VL Q "00000000"
 N DAT S DAT=$$^%L1DC($TR($P(VL,","),"./",""),2)
 Q "20"_DAT
 ;
SHA(VL) ;
 S VL=$$SPA^%L1FRM(VL)
 I 'VL Q "0000"
 I VL["PM" D  Q VL
 .S VL=$TR($J($P(VL,":")+12,2)," ",0)_$TR($J(+$P(VL,":",2),2)," ",0)
 S VL=$TR($J($P(VL,":"),2)," ",0)_$TR($J(+$P(VL,":",2),2)," ",0)
 Q VL
 ;
TOT(SUM,LEN,DROB)
 S:'$G(LEN) LEN=15
 I '$G(DROB) S DROB=2
 S SUM=$J(SUM,DROB,DROB)
 I SUM<0 Q "-"_$$NMB($J(-SUM*(10**DROB),0),LEN-1)
 Q "+"_$$NMB($J(SUM*(10**DROB),0),LEN-1)
 ;
GETDT ;
 S DT1=$G(@$$^WOG@("DT1"))
 S DT2=$G(@$$^WOG@("DT2"))
 Q
 ;
BC(N) N BC I $$^W4IFMLY S BC=$P($G(^[$$^WO1MLG]PARIT(N,1)),"*",2)
 I '$$^W4IFMLY S BC=N  ;$TR($J(N,13)," ",0)
 Q $$CHR(BC,20)
 ;
SPK(N) I $$^W4IFMLY Q $P($G(^[$$^WO1MLG]PARIT(N,1)),"*",8)
 Q ""
 ;
CODHLF(N) ;
 N SPK S SPK=$$SPK(N) I SPK="" Q $$CHR("",20)
 I '$$^W4IFMLY Q $$CHR("",20)
 N CH S CH=$G(^[$$^WO1MLG]CODHLF(N,SPK))
 Q $$CHR(CH,20)
 ;
SHEMP(N) N SHEM I $$^W4IFMLY S SHEM=$G(^[$$^WO1MLG]PARIT(N))
 I '$$^W4IFMLY S SHEM=$$SHEM^W4P(N)
 I SHEM="" S SHEM="illk hixt"
 Q $$CHR(SHEM,50)
 ;
SUGP(N) N SUGP I $$^W4IFMLY S SUGP=$P($G(^[$$^WO1MLG]PARIT(N,1)),"*",14)
 I '$$^W4IFMLY S SUGP=$$SUG^W4P(N)
 Q SUGP
 ;
SUGP1(N) N SUG,SUG1 S SUG=$$SUGP(N)
 I SUG="" S SUG1="" G ESUGP1
 I $$^W4IFMLY S SUG1=$G(^[$$^WO1MLG]SUG(SUG)) G ESUGP1
 S SUG1=$$SUG1^W4P(N)
ESUGP1 Q $$CHR(SUG1,30)
 ;
EMM(N) I $G(N)="" Q ""
 N EMM I $$^W4IFMLY S EMM=$P($G(^[$$^WO1MLG]PARIT(N,1)),"*",3)
 I '$$^W4IFMLY S EMM="1"
 Q EMM
 ;
EMM1(N) N EMM1 S EMM1=""
 I $$^W4IFMLY I $L($$EMM(N)) S EMM1=$G(^[$$^WO1MLG]MIDA($$EMM(N)))
 I '$$^W4IFMLY S EMM1="dcigi"
 Q $$CHR(EMM1,20)
 ;
MHAL(N) Q $$NMB(0,10)
 ;
CODP(CODP,MH) ;
 I $G(CODP)="" S CODP=0
 I '$D(@$$^W4GL("PAR")@(CODP)) D
 .S @$$^W4GL("WO1PAR")@(CODP)="illk hixt**"_$J($G(MH),2,2)
 Q $$CHR(CODP,20)
 ;
NAMEP(TXT) ;
 S:$G(TXT)="" TXT="illk hixt"
 Q $$CHR(TXT,30)
 ;
NOTIP(HZ) ;
 N DTK S DTK=$$^%L1DC($$DATK^W4HZMST(HZ),3)
 Q $$NOTIP^W4TIPPD(DTK)
 
 
