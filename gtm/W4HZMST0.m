W4HZMST(HZM) ; [ 10.01.17 18:43 ] [ 07.01.17 14:43 ] [ 05.01.17 12:51 ] 
 ;
NAME(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL),DLM,2)
 ;
COMP(HZM) I $G(HZM)="" Q ""
 I $L($$MAZMIN(HZM)) Q $$NAME(HZM)
 Q ""
 ;
LKHNM(HZM) I $G(HZM)="" Q ""
 I $L($$MAZMIN(HZM)) Q $$MAZMIN(HZM)
 Q $$NAME(HZM)
 ;
KTV(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL),DLM,3)
 ;
CMNT(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL),DLM,7)
 ;
BAIT(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL),DLM,15)
 ;
DIRA(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL),DLM,14)
 ;
IR(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL@("HR2")),"\\",4)
 ;
TAKEAWAY(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $TR($$IR(HZM)," ","")="TAKEAWAY"
 ;
HRAED(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL@("HR2")),"\\",6)
 ;
KOMA(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL),DLM,13)
 ;
CNISA(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL),DLM,16)
 ;
KTVM(HZM) ;
 N KTV
 I '$G(HZM) Q ""
 D GL
 N STREET,BAIT,DIRA,IR,KOMA
 S STREET=$$KTV(HZM)
 S BAIT=$$BAIT(HZM)
 S DIRA=$$DIRA(HZM)
 S KOMA=$$KOMA(HZM)
 S IR=$$IR(HZM)
 N HMFL S HMFL=BAIT I DIRA S HMFL=BAIT_"/"_DIRA
 I $L(KOMA),KOMA'="ihxt" S HMFL=KOMA_" 'w "_HMFL
 I $$CODTS^W4HZMST(HZM)=8 D
 .S NMFL=NMFL_" "_$$HRAED^W4HZMST(HZM)
 I IR="TAKEAWAY",STREET?1N.N S KTV=$$SNIFA^W3SNIF(STREET)
 I IR="TAKEAWAY",STREET'?1N.N S KTV=$$TV^%W1DICT($$^%W1LNG,"TAKEAWAY!")
 I IR'="TAKEAWAY" S KTV=$$SPA^%L1FRM(IR)_" "_$$SPA^%L1FRM(HMFL)_" "_$$SPA^%L1FRM(STREET)
 Q KTV
 ;
PELE(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL@("HR2")),"\\",7)
 ;
TSHL(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 ;
 Q $P($G(@GL),DLM,11)
 ;
CURTSHL(HZM) I $G(HZM)="" Q ""
 I '$G(JB) Q $$TSHL(HZM)
 I $$D^W3TMPORD(JB)<11 Q $$TSHL(HZM)
 Q $$TSHL^W3HZMST(JB)-$$SHNHO(HZM)
 ;
SHUL(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL),DLM,12)
 ;
SHULA(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL),DLM,17)
 ;
ITRA(HZM) ;
 N ITRA S ITRA=$$ITRARL(HZM)-$$HNH2(HZM)
 I ITRA<.05&(ITRA>-.05) S ITRA=0
 I ITRA>0.04&($$TSHL(HZM)'<0)!(ITRA<-0.04&($$TSHL(HZM)<0)) Q $J(ITRA,2,2)
 Q 0
 ;
ITRARL(HZM) ;
 N ITRA S ITRA=$$TOTORD(HZM)-$$SSHUL(HZM)-$$SHULA(HZM)+$$SODEF(HZM)+$$STIP(HZM)+$$HNH2(HZM)
 Q ITRA
 ;
NMB(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL),DLM)
 ;
MSL(HZM) ;
 N A S A=$$NMB(HZM)
 I A="" Q ""
 I $L(A)>3 Q 1
 Q 0
 ;
MSD(HZM) ;
 N A S A=$$NMB(HZM)
 I A="" Q ""
 I $L(A)<4 Q 1
 Q 0
 ;
ZMANK(HZM) ;
 Q $$DATCB(HZM)
 ;
DATCB(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL),DLM,4)
 ;
TRH(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL),DLM,5)
 ;
SHAA(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL),DLM,6)
 ;
SHAAT(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL),DLM,25)
 ;
DISCIT(HZM) I $G(HZM)="" Q ""
 N GL,SUM D GL S SUM=0
 N N S N="" F  S N=$O(@GL@(N)) Q:N=""  I N D
 .N PAR S PAR=$$PAR(HZM,N,GL)
 .I $E(PAR)="-",PAR["%" D
 ..S SUM=SUM+$$SUM(HZM,N,GL)
 Q -SUM
 ;
HNH(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 N A S A=$P($G(@GL),DLM,8)
 I A'["%" Q A
 Q $$HNHA(HZM)
 ;
HNH2(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL),DLM,19)
 ;
HNHALL(HZM)
 I $G(HZM)="" Q ""
 Q $$HNH(HZM)+$$HNH2(HZM)
 ;
DMSH(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL),DLM,9)
 ;
MAM(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 N MAM ;S MAM=$P($G(@GL),"\",10)
 N DTK S DTK=$$^%L1DC($$DATK(HZM),3)
 N AHMAM S AHMAM=$$MAMD^W4L(DTK)
 Q $J($$TSHL(HZM)*AHMAM/(100+AHMAM),2,2)
 ;
MKBL(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $TR($J(+$P($G(@GL),DLM,18),5)," ",0)
 ;
LASTMLZ(HZM) I $G(HZM)="" Q ""
 I $G(@$$^W4GL("P1MLZ")@(HZM)) Q ^(HZM)
 Q $$MKBL(HZM)
 ;
CODTS(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL),DLM,21)
 ;
RCODTS(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 N RCODTS S RCODTS=""
 I $$MZM(HZM) S RCODTS=RCODTS_"1:"_$J($$MZM(HZM),2,2)
 I $$CHK(HZM) S RCODTS=RCODTS_$S($L(RCODTS):",",1:"")_"2:"_$J($$CHK(HZM),2,2)
 I $$CA(HZM) S RCODTS=RCODTS_$S($L(RCODTS):",",1:"")_"3:"_$J($$CA(HZM),2,2)
 I $$ASR(HZM) S RCODTS=RCODTS_$S($L(RCODTS):",",1:"")_"4:"_$J($$ASR(HZM),2,2)
 I $$TL(HZM) S RCODTS=RCODTS_$S($L(RCODTS):",",1:"")_"5:"_$J($$TL(HZM),2,2)
 Q RCODTS
 ;
HNHAH(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL),DLM,22)
 N GL D GL
 ;
HNHA(HZM) I $G(HZM)="" Q ""
 Q $J($$TOTHN(HZM)*$$HNHAH(HZM)*.01,2,2)
 ;
HNH1(HZM) I $G(HZM)="" Q ""
 Q $$SHNH1^W4PAYVW(HZM)
 ;
LKHNH(HZM) I $G(HZM)="" Q ""
 Q $$SLKHNH^W4PAYVW(HZM)
 ;
SHNH(HZM) I $G(HZM)="" Q ""
 Q $$HNHA(HZM)+$$SHNHO(HZM)
 ;
SHNHO(HZM) I $G(HZM)="" Q ""
 Q $$HNH1(HZM)+$$LKHNH(HZM) ;;+$$IGUL(HZM)
 ;
SHNHP(HZM) I $G(HZM)="" Q ""
 N SHNHP,GL S SHNHP=0 D GL
 N N S N="" F  S N=$O(@GL@(N)) Q:N=""  I N D
 .I $$ISHNHP($$PAR(HZM,N,GL)) S SHNHP=SHNHP+$$SUM(HZM,N,GL)
 Q SHNHP
 ;
SBIT(HZM) I $G(HZM)="" Q ""
 S SBIT=0 N GL D GL
 N N S N="" F  S N=$O(@GL@("BIT",N)) Q:N=""  D
 .I $$AVAR(HZM,N) Q
 .S SBIT=SBIT+$$SUM(HZM,N,GL)+$$SUMHNHP(HZM,N)
 Q SBIT
 ;
IGUL(HZM) ;
 Q $$HNH2($G(HZM))
 ;
DMSAH(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL),DLM,23)
 ;
SOAD(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL),DLM,24)
 ;
LASTU(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL),DLM,26)
 ;
DATK(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL),DLM,29)
 ;
HZMLAK(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL),DLM,30)
 ;
LKHN(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 N LKHN S LKHN=$P($G(@GL),DLM,27)
 I '$$^W4ISCDLK(LKHN),$$HZM^W4MSL(HZM) S LKHN=$$NMB(HZM)
 I $L(LKHN)<4 S LKHN=""
 Q LKHN
 ;
LKHN1(HZM) ;
 N LKHN S LKHN=$$LKHN(HZM)
 I LKHN="" Q ""
 Q $$LKH^W4L(LKHN)
 ;
LKHNOM(HZM) I $G(HZM)="" Q ""
 I $$LKHN(HZM) Q $$LKHN(HZM)
 I $$^W4MSL($$NMB(HZM)) Q $$NMB(HZM)
 Q ""
 ;
LKHNAME(HZM) ;
 N LKHNAME S LKHNAME=""
 I $$LKHNOM(HZM) S LKHNAME=$$LKH^W4L($$LKHNOM(HZM))
 Q LKHNAME
 ;
LL(HZM) I $G(HZM)="" Q ""
 Q $G(@$$^W4ORD@(HZM,"LL"))
 ;
MZMNM(HZM) I $G(HZM)="" Q ""
 Q $G(@$$^W4ORD@(HZM,"MZMNM"))
 ;
EMAIL(HZM) I $G(HZM)="" Q ""
 Q $G(@$$^W4ORD@(HZM,"EMAIL"))
 ;
MIKUD(HZM) I $G(HZM)="" Q ""
 Q $G(@$$^W4ORD@(HZM,"MIKUD"))
 ;
FAX(HZM) I $G(HZM)="" Q ""
 Q $G(@$$^W4ORD@(HZM,"FAX"))
 ;
TELB(HZM) I $G(HZM)="" Q ""
 Q $G(@$$^W4ORD@(HZM,"TELB"))
 ;
MZM(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL@("CB")),"\",2)
 ;
CHK(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL@("CB")),"\",3)
 ;
CA(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL@("CB")),"\",4)
 ;
ASR(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $$SAS(HZM) ;;$P($G(@GL@("CB")),"\",5)
 ;
MKRTIME(HZM) ;
 I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL@("CB")),"\",7)
 ;
 ;
ODEF(HZM) I $G(HZM)="" Q ""
 I $G(HZM)="" Q ""
 Q $$SODEF(HZM)  ; -- 15/06/15 *** LEV
 ;
 N GL,DLM D GL
 Q $P($G(@GL@("CB")),"\",8)
 ;
SODEF(HZM) I $G(HZM)="" Q ""
 N SODEF,GLORD S SODEF=$$SODEFMZ(HZM)-$$STIPVT(HZM,"MZ")
 Q SODEF  ;; --- 15.06.15 *** LEV
 ;;
 I SODEF Q SODEF
 ;
 N TSHL S TSHL=$$TSHL(HZM)
 ;
 N OD S OD=$$SSHUL(HZM)+$$SAS(HZM)-TSHL-$$TIP(HZM)-$$ODEFTL(HZM)
 I OD<0&(TSHL>0) S OD=0
 I OD>0&(TSHL<0) S OD=0
 Q OD
 ;
SODEFMZ(HZM)
 N SODEF,GLORD S SODEF=0 D GLORD
 N N S N="" F  S N=$O(@GLORD@("CB","MZ",N)) Q:N=""  D
 .N A S A=$G(^(N))
 .S SODEF=SODEF+$P(A,"*",5)
 Q SODEF
 ;
STIPVT(HZM,PRMVP)
 S OKSTIPVT=0
 N STIP,GLORD S STIP=0 D GLORD
 N VP S VP="" F  S VP=$O(@GLORD@("CB",VP)) Q:VP=""  D
 .I $G(PRMVP)'="",VP'=PRMVP Q
 .N N S N="" F  S N=$O(@GLORD@("CB",VP,N)) Q:N=""  D
 ..N A S A=$G(^(N))
 ..I VP="MZ" S STIP=STIP+$P(A,"*",6) I $P(A,"*",6) S OKSTIPVT=1
 ..I VP="CH" S STIP=STIP+$P(A,"*",12) I $P(A,"*",12) S OKSTIPVT=1
 ..I VP="V" S STIP=STIP+$P(A,"*",27) I $P(A,"*",27) S OKSTIPVT=1
 ..I VP="ASR" S STIP=STIP+$P(A,"*",20) I $P(A,"*",20) S OKSTIPVT=1
 Q STIP
 ;
STIP(HZM) I $G(HZM)="" Q ""
 N STIP,GLORD S STIP=$$STIPVT(HZM)
 I 'OKSTIPVT S STIP=$$TIP(HZM)
 I STIP<0&($$TSHL(HZM)'<0) Q 0
 I STIP>0&($$TSHL(HZM)'>0) Q 0
 Q STIP
 ;
SSHUL(HZM) I $G(HZM)="" Q ""
 Q $$SMZ(HZM)+$$SCH(HZM)+$$SCA(HZM)+$$STL(HZM)
 ;
TL(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL@("CB")),"\",9)
 ;
TIP(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL@("CB")),"\",10)
 ;
ODEFTL(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL@("CB")),"\",11)
 ;
POS(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL@("CB")),"\",14)
 ;
POSVT(HZM,VT,IND) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL@("CB",VT,IND)),"*",26)
 ;
BSPAYCARD(HZM,NPAY) ;
 N GL,DLM D GL
 Q $G(@GL@("BSL","PAY",NPAY,"CARD"))
 ;
BSPAYNAME(HZM,NPAY) ;
 N GL,DLM D GL
 Q $G(@GL@("BSL","PAY",NPAY,"NAME"))
 ;
BSPAYCLUB(HZM,NPAY) ;
 N GL,DLM D GL
 Q $G(@GL@("BSL","PAY",NPAY,"CLUB"))
 ;
BSPAYCLUB1(HZM,NPAY) ;
 N GL,DLM D GL
 Q $G(@GL@("BSL","PAY",NPAY,"CLUB1"))
 ;
BSPAYSUM(HZM,NPAY) ;
 N GL,DLM D GL
 Q $G(@GL@("BSL","PAY",NPAY,"PAID"))
 ;
BSPAYASM(HZM,NPAY) ;
 N GL,DLM D GL
 Q $G(@GL@("BSL","PAY",NPAY,"ASM"))
 ;
HESH(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL),DLM,20)
 ;
HSBP(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $G(@GL@("HSB"))
 ;
NCAB(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL@("CB")),"\")
 ;
HSB2(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $G(@GL@("ETHB2"))
 ;
HRA2(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL@("HR2")),"\\",1)
 ;
HODAA(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL@("HR2")),"\\",2)
 ;
FIRE(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $G(@GL@("FIRE"))
 ;
MAZMIN(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL@("HR2")),"\\",5)
 ;
PSL(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL@("TM")),"\")
 ;
ZMANS(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL@("TM")),"\",2)
 ;
TM(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL@("TM")),"\",5)
 ;
MYCHCLIENT(HZM) ;
 I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $G(@GL@("MYCH","CLIENT"))
 ;
MKRDLV(HZM) ;
 I $G(HZM)="" Q ""
 N MKRDLV S MKRDLV=$G(@$$^W4ORD@(+HZM,"MKRDLV"))
 I MKRDLV Q MKRDLV
 N ORD S ORD=+$G(@$$^W4GL("HZLINKW")@(HZM))
 Q $P($G(@$$^W4GL("W3ORDA")@(ORD)),"~",51)
 ;
CLOSE(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $G(@GL@("S"))
 ;
SETCLOSE(HZM,PR) I $G(HZM)="" Q
 N GL,DLM D GL
 N ITRA S ITRA=$$ITRA(HZM)
 I ITRA<-.1!(ITRA>.1) Q
 I $$CLOSE(HZM)<2 D
 .D PUT^%W1PRM("SAVEORD",HZM)
 .I $$SHUL(HZM)!'$$TSHL(HZM) S @GL@("S")=$G(@GL@("S"))+2 D
 ..I '($D(@$$^W4ORD@(HZM,"ETHB"))#2) D ^W4SGHB(HZM)
 .I $$SHULA(HZM) S @GL@("S")=$G(@GL@("S"))+4
 .J ^W4SNDCLS(HZM,JB) ; D ^
 .D ^W4HZSHAA
 .D ^W4GIBHZ(HZM)
 Q
 ;
CLOSECRED(HZM) I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $G(@GL@("S"))>3
 ;
CRCARDS(HZM) I $G(HZM)="" Q ""
 N N,CRCARDS S CRCARDS=""
 S N="" F  S N=$O(@$$^W4ORD@(HZM,"CB","V",N)) Q:N=""  I N D
 .S CRCARDS=CRCARDS_$P($G(^(N)),"*",2)_","
 Q CRCARDS
 ;
CRHZMLK(HZM) I $G(HZM)="" Q ""
 N N,CRHZMLK S CRHZMLK=$$HZMLAK(HZM)_","
 S N="" F  S N=$O(@$$^W4ORD@(HZM,"CB","ASR",N)) Q:N=""  I N D
 .S CRHZMLK=CRHZMLK_$P($G(^(N)),"*",7)_","
 S N="" F  S N=$O(@$$^W4ORD@(HZM,"CB","V",N)) Q:N=""  D
 .S CRHZMLK=CRHZMLK_$P($G(^(N)),"*",12)_","
 Q CRHZMLK
 ;
SUGTS(HZM) I $G(HZM)="" Q ""
 N N,SUGTS S SUGTS=""
 N A S A=$G(@$$^W4ORD@(HZM,"CB"))
 N I F I=2:1:5 I $P(A,"\",I) S SUGTS=SUGTS_(I-1)_","
 I $P(A,"\",9) S SUGTS=SUGTS_"5,"
 Q $E(SUGTS,1,$L(SUGTS)-1)
 ;
SMZ(HZM,PART) I $G(HZM)="" Q ""
 N N,N1,SMZ S SMZ=0
 N GLORD D GLORD
 N MZ S MZ=$$MZM(HZM)+$$ODEF(HZM)
 I '$D(@GLORD@("CB","MZ")),'$G(PART) Q MZ
 I '$D(@GLORD@("CB","MZ")),$G(PART) Q $S($$POS(HZM)=PART:MZ,1:0)
 ;
 S N="" F  S N=$O(@GLORD@("CB","MZ",N)) Q:N=""  D
 .N A S A=$G(^(N))
 .;;Q:$D(^(N,"DEL"))
 .I $G(PART),$P(A,"*",4)'=PART Q
 .S SMZ=SMZ+$P(A,"*")
 .S N1=N
 ;
 I $G(PART),PART=$$POS(HZM) S SMZ=SMZ-$$ODEF(HZM)
 ;
 Q SMZ
 ;
 ;
SCH(HZM,PART) I $G(HZM)="" Q ""
 N N,SCH S SCH=0
 N GLORD D GLORD
 S N="" F  S N=$O(@GLORD@("CB","CH",N)) Q:N=""  D
 .N A S A=$G(^(N))
 .;;Q:$D(^(N,"DEL"))
 .I $G(PART),$P(A,"*",26)'=PART Q
 .S SCH=SCH+$P(A,"*")
 Q SCH
 ;
SCA(HZM,PART) I $G(HZM)="" Q ""
 N N,SCA S SCA=0
 N GLORD D GLORD
 S N="" F  S N=$O(@GLORD@("CB","V",N)) Q:N=""  D
 .N A S A=$G(^(N))
 .;;Q:$D(^(N,"DEL"))
 .I $G(PART),$P(A,"*",26)'=PART Q
 .S SCA=SCA+$P(A,"*",7)
 Q SCA
 ;
SAS(HZM,PART) I $G(HZM)="" Q ""
 N N,SAS S SAS=0
 N GLORD D GLORD
 S N="" F  S N=$O(@GLORD@("CB","ASR",N)) Q:N=""  D
 .N A S A=$G(^(N))
 .;;Q:$D(^(N,"DEL"))
 .I $G(PART),$P(A,"*",26)'=PART Q
 .S SAS=SAS+$P(A,"*",4)
 Q SAS
 ;
STL(HZM,PART) I $G(HZM)="" Q ""
 N N,STL S STL=0
 N GLORD D GLORD
 I '$D(@GLORD@("CB","TL")) Q $P($G(@GLORD@("CB")),"\",9)
 S N="" F  S N=$O(@GLORD@("CB","TL",N)) Q:N=""  D
 .N A S A=$G(^(N))
 .;;Q:$D(^(N,"DEL"))
 .I $G(PART),$P(A,"*",26)'=PART Q
 .S STL=STL+$P(A,"*")
 Q STL
 ;
NEWIND(HZM,VT) I $G(HZM)="" Q ""
 Q $$LASTIND(HZM,VT)+1
 ;
LASTIND(HZM,VT) I $G(HZM)="" Q ""
 Q $O(@$$^W4ORD@(HZM,"CB",VT,99999),-1)
 ;
NEXTIND(HZM,VT,IND) I $G(HZM)="" Q ""
 Q $O(@$$^W4ORD@(HZM,"CB",VT,IND))
 ;
 ;
SETIND(HZM,VT,IND,VL,NRZ) I $G(HZM)="" Q
 I $G(VT)=""!($G(IND)="") Q
 I $G(NRZ) S $P(@$$^W4ORD@(HZM,"CB",VT,IND),"*",NRZ)=VL Q
 ;
 I $G(NRZ)?1U.E D  Q
 .N MC S MC=$$GETST^W4GTVCH(VT)
 .N II F II=1:1:$L(MC,"*") I $P(MC,"*",II)=NRZ S @$P(MC,"*",II)=VL Q
 ;
 S @$$^W4ORD@(HZM,"CB",VT,IND)=VL
 Q
 ;
DEFIND(HZM,VT,IND) I $G(HZM)="" Q ""
 I '$G(IND) Q $D(@$$^W4ORD@(HZM,"CB",VT))
 Q $D(@$$^W4ORD@(HZM,"CB",VT,IND))
 ;
SUMIND(HZM,VT,IND)
 N NRZ
 I VT="V" S NRZ=6
 I VT="MZ"!(VT="CH") S NRZ=1
 I VT="ASR" S NRZ=4
 I '$G(NRZ) Q ""
 N SUM S SUM=$P($G(@$$^W4ORD@(HZM,"CB",VT,IND)),"*",NRZ)
 I VT="MZ" S SUM=SUM-$P($G(@$$^W4ORD@(HZM,"CB",VT,IND)),"*",5)
 Q SUM
 ;
TIPIND(HZM,VT,IND)
 N NRZ
 I VT="V" S NRZ=27
 I VT="MZ" S NRZ=6
 I VT="CH" S NRZ=12
 I VT="ASR" S NRZ=20
 I '$G(NRZ)!'$G(IND) Q ""
 N TIP S TIP=$P($G(@$$^W4ORD@(HZM,"CB",VT,IND)),"*",NRZ)
 Q TIP
 ;
SETPOS(HZM,VT,IND) I $G(HZM)="" Q ""
 S $P(@$$^W4ORD@(HZM,"CB",VT,IND),"*",26)=$$^W4MYDVN
 S $P(@$$^W4ORD@(HZM,"CB",VT,IND),"*",28)=$$LASTMLZ^W4HZMST(HZM)
 S $P(@$$^W4ORD@(HZM,"CB",VT,IND),"*",29)=$H
 Q
 ;
TOCUSNAME(HZM,VT,NOM) I $G(HZM)="" Q ""
 I $G(VT)="",'$G(NOM) Q $P($G(@$$^W4ORD@(HZM,"TOCUSNAME")),"\")
 Q $P($G(@$$^W4ORD@(HZM,"TOCUSNAME",VT,NOM)),"\")
 ;
SETTOCUSNAME(HZM,VT,NOM,VL) I $G(HZM)="" Q
 I '$G(VT),'$G(NOM) S @$$^W4ORD@(HZM,"TOCUSNAME")=VL_"\"_$H
 Q:$G(VT)=""  Q:$G(NOM)=""
 I '$D(@$$^W4ORD@(HZM,"CB",VT,NOM)) Q
 S @$$^W4ORD@(HZM,"TOCUSNAME",VT,NOM)=VL_"\"_$H
 S @$$^W4ORD@(HZM,"TOCUSNAME",VT,NOM,"MKR")=$H
 Q
 ;
HZMDEL1(HZM,VT,IND) ;
 N A S A=$G(@$$^W4ORD@(HZM,"CB",VT,IND,"DEL"))
 Q $P(A,"\",4)
 ;
HZMDEL2(HZM,VT,IND) ;
 N A S A=$G(@$$^W4ORD@(HZM,"CB",VT,IND,"DEL"))
 Q $P(A,"\",5)
 ;
BSCARD(HZM)
 I $G(HZM)="" Q ""
 Q $G(@$$^W4ORD@(HZM,"BSL","CARD"))
 ;
BSCLUB(HZM)
 I $G(HZM)="" Q ""
 Q $G(@$$^W4ORD@(HZM,"BSL","CLUB"))
 ;
BSCLUB1(HZM) ;
 I $G(HZM)="" Q ""
 Q $G(@$$^W4ORD@(HZM,"BSL","CLUB1"))
 ;
BSNAME(HZM) ;
 I $G(HZM)="" Q ""
 Q $G(@$$^W4ORD@(HZM,"BSL","NAME"))
 ;
BSASM(HZM) ;
 I $G(HZM)="" Q ""
 Q $G(@$$^W4ORD@(HZM,"BSL","ASM"))
 ;
BSHNH(HZM) ;
 I $G(HZM)="" Q ""
 Q $G(@$$^W4ORD@(HZM,"BSL","HNH"))
 ;
BSNKD(HZM) ;
 I $G(HZM)="" Q ""
 Q $G(@$$^W4ORD@(HZM,"BSL","NKD"))
 ;
BSPAY(HZM) ;
 I $G(HZM)="" Q ""
 Q $G(@$$^W4ORD@(HZM,"BSL","PAY"))
 ;
BSNKDPAY(HZM) ;
 I $G(HZM)="" Q ""
 Q $G(@$$^W4ORD@(HZM,"BSL","NKDPAY"))
 ;
BSDEL(HZM) ;
 I $G(HZM)="" Q ""
 Q $G(@$$^W4ORD@(HZM,"BSL","DEL"))
 ;
PAR(HZM,I,GL) ;
 I $G(HZM)="" Q ""
 N DLM I $G(GL)="" D GL
 Q $P($G(@GL@(I)),"\")
 ;
PAR1(HZM,I) ;
 I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $$CNWEB^%L1FRM($P($G(@GL@(I)),"\",3))
 ;
MH(HZM,I) ;
 I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL@(I)),"\",4)
 ;
QN(HZM,I,GL) ;
 N QN
 I $G(HZM)="" Q ""
 N DLM I $G(GL)="" D GL
 I I'["-" Q $P($G(@GL@(I)),"\",5)
 ;
 I $L(I,"-")=2 D
 .N CD,CDT S CD=$P(I,"-")
 .S CDT=$P(I,"-",2)
 .I CD=""!(CDT="") Q ""
 .S QN=$P($G(@GL@(CD,CDT)),"\",3)
 ;
 I $L(I,"-")>2 D
 .N CD,CDT,I3 S CD=$P(I,"-")
 .S CDT=$P(I,"-",2)
 .S I3=$P(I,"-",3)
 .I CD=""!(CDT="")!(I3="") Q ""
 .N ST S ST=$G(@GL@(CD,CDT,I3))
 .N PRTT,TSFT
 .S PRTT=$P(ST,"\"),TSFT=$P(ST,"\",4)
 .I PRTT S QN=$P(ST,"\",3)
 .E  S QN=$P(ST,"\",5)
 Q QN
 ;
 ;
MRG(HZM,I,GL) ;
 I $G(HZM)="" Q ""
 N DLM I $G(GL)="" D GL
 Q $G(@GL@("MRG",I))
 ;
ITRAST(HZM,I) ;
 I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $$QN(HZM,I,GL)-$$MRG(HZM,I,GL)
 ;
TSF(HZM,I,GL) ;
 I $G(HZM)="" Q ""
 N DLM I $G(GL)="" D GL
 Q $P($G(@GL@(I)),"\",6)
 ;
SUM(HZM,I,GL) ;
 I $G(HZM)="" Q ""
 N DLM I $G(GL)="" D GL
 Q $P($G(@GL@(I)),"\",7)
 ;
HRP(HZM,I) ;
 I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL@(I)),"\",8)
 ;
AVAR(HZM,I) ;
 I $G(HZM)="" Q ""
 N AVAR S AVAR="ogleyl xa"
 N GL,DLM D GL
 Q $P($G(@GL@("BIT",I)),"*",4)[AVAR
 ;
GLIST(HZM,I) ;
 I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL@(I)),"\",9)
 ;
EX2KITCH(HZM,IND) ;
 I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL@("BIT",IND)),"*",6)
 ;
DELPOS(HZM,IND) ;
 I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL@("BIT",IND)),"*",7)
 ;
WHODEL(HZM,IND) ;
 I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL@("BIT",IND)),"*",2)
 ;
WHODEL1(HZM,IND) ;
 I $G(HZM)="" Q ""
 N GL,DLM D GL
 N WHO S WHO=$$WHODEL(HZM,IND)
 I WHO="" Q ""
 Q $$SHORT^W4NAME(WHO)
 ;
SIBA(HZM,IND) ;
 N GL,DLM D GL
 Q $P($G(@GL@("BIT",IND)),"*",3)
 ;
SIBA1(HZM,IND) ;
 I $G(HZM)="" Q ""
 N GL,DLM D GL
 Q $P($G(@GL@("BIT",IND)),"*",4)
 ;
TIMEDEL(HZM,IND) ;
 I $G(HZM)="" Q ""
 N GL,DLM D GL
 N TM S TM=$P($G(@GL@("BIT",IND)),"*",5)
 Q $$T^%L1TIME(TM)
 ;
WHOHNH(HZM,IND) ;
 N GL,DLM D GL
 Q $P($G(@GL@("HNH",IND)),"*",2)
 ;
SIBHNH(HZM,IND) ;
 N GL,DLM D GL
 S IND=$$INDHNH(HZM,IND)
 Q $P($G(@GL@("HNH",IND)),"*",3)
 ;
SIBHNH1(HZM,IND) ;
 I $G(HZM)="" Q ""
 N GL,DLM D GL
 S IND=$$INDHNH(HZM,IND)
 Q $P($G(@GL@("HNH",IND)),"*",4)
 ;
MNLH(HZM,IND) ;
 I $G(HZM)="" Q ""
 N GL,DLM D GL
 S IND=$$INDHNH(HZM,IND)
 Q $P($G(@GL@("HNH",IND)),"*",6)
 ;
SSUMHNHP(HZM) ;
 Q -$$SHNHP(HZM)
 ;
 N SHNHP S SHNHP=0
 N N S N="" F  S N=$O(@$$^W4ORD@(HZM,N)) Q:N=""  I N D
 .N A S A=$G(^(N))
 .N CD S CD=$P(A,"\")
 .I $E(CD)'="-",CD'["%" S SHNHP=SHNHP-$$SUMHNHP(HZM,N)
 Q SHNHP
 ;
SUMHNHP(HZM,IND,GL) ;
 N DLM I $G(GL)="" D GL
 N ST S ST=$G(@GL@(IND+1))
 I $$ISHNHP($P(ST,"\")) Q $P(ST,"\",7)
 S ST=$G(@GL@(IND))
 N SUM S SUM=$P(ST,"\",7)
 N AH S AH=$$AHNHP(HZM,IND,GL)
 Q $J(AH*SUM*.01,2,2)
 ;
AHNHP(HZM,IND,GL) ;
 N DLM I $G(GL)="" D GL
 S IND=$$INDHNH(HZM,IND)
 N AH S AH=+$G(@GL@("HNH",IND))
 Q AH
 ;
NOMOD(HZM,I,CDT)
 I $G(HZM)="" Q ""
 Q $$CLOSEST(HZM,I,CDT)
 ;
CLOSEST(HZM,I,CDT)
 I $G(HZM)="" Q ""
 N GL,DLM D GL
 N OK S OK=0
 I '$G(I) Q " "
 I $L($G(CDT)) D  Q OK
 .I $G(@GL@(I,CDT))["\@@" S OK=1
 I $G(@GL@(I))["\@@" S OK=1
 Q OK
 ;
GL S GL=$$^W4GL("P1HZ")_"(HZM)",DLM="\"
 I $G(HZM),HZM>0,HZM["-" D
 .N NTS,HZMAIN S HZMAIN=+HZM,NTS=$P(HZM,"-",2)
 .S GL=$$^W4GL("P1HZ")_"("_HZMAIN_",""PART"","_NTS_")"
 .S DLM="~"
 Q
GLORD N GL,DLM D GL
 S GLORD=GL
 Q
 ;
PUT(HZM,NM,VL) ;
 I $G(HZM)="" Q
 N GL,DLM D GL
 L +@GL:1
 I NM="NMB" S $P(@GL,"\",1)=VL
 I NM="NAME" S $P(@GL,"\",2)=VL
 I NM="KTV" S $P(@GL,"\",3)=VL
 I NM="ZMANK" S $P(@GL,"\",4)=VL
 I NM="TRH" S $P(@GL,"\",5)=VL
 I NM="SHAA" S $P(@GL,"\",6)=VL
 I NM="HNH" S $P(@GL,"\",8)=VL
 I NM="DMSH" S $P(@GL,"\",9)=VL
 I NM="MAM" S $P(@GL,"\",10)=VL
 I NM="TSHL" S $P(@GL,"\",11)=VL
 I NM="SHUL" S $P(@GL,"\",12)=VL
 I NM="KOMA" S $P(@GL,"\",13)=VL
 I NM="DIRA" S $P(@GL,"\",14)=VL
 I NM="BAIT" S $P(@GL,"\",15)=VL
 I NM="CNISA" S $P(@GL,"\",16)=VL
 I NM="SHULA" S $P(@GL,"\",17)=VL
 I NM="MKBL" S $P(@GL,"\",18)=VL
 I NM="HNH2" S $P(@GL,"\",19)=VL
 I NM="HESH" S $P(@GL,"\",20)=VL
 I NM="CODTS" S $P(@GL,"\",21)=VL
 I NM="HNHAH" S $P(@GL,"\",22)=VL
 I NM="DMSAH" S $P(@GL,"\",23)=VL
 I NM="SOAD" S $P(@GL,"\",24)=VL
 I NM="LASTU" S $P(@GL,"\",26)=VL
 I NM="LKHN" S $P(@GL,"\",27)=VL
 I NM="DATK" S $P(@GL,"\",29)=VL
 I NM="HZMLAK" S $P(@GL,"\",30)=VL
 ;
 I NM="PSL" S $P(@GL@("TM"),"\",1)=VL
 I NM="ZMANS" S $P(@GL@("TM"),"\",2)=VL
 I NM="TM" S $P(@GL@("TM"),"\",5)=VL
 ;
 I NM="HRA2" S $P(@GL@("HR2"),"\\",1)=VL
 I NM="HODAA" S $P(@GL@("HR2"),"\\",2)=VL
 ;
 I NM="IR" S $P(@GL@("HR2"),"\\",4)=VL
 I NM="MAZMIN" S $P(@GL@("HR2"),"\\",5)=VL
 I NM="HRAED" S $P(@GL@("HR2"),"\\",6)=VL
 I NM="PELE" S $P(@GL@("HR2"),"\\",7)=VL
 I NM="FIRE" S @GL@("FIRE")=VL
 ;
 I NM="NCAB" S $P(@GL@("CB"),"\",1)=VL
 I NM="MZM" S $P(@GL@("CB"),"\",2)=VL
 I NM="CH" S $P(@GL@("CB"),"\",3)=VL
 I NM="CA" S $P(@GL@("CB"),"\",4)=VL
 I NM="ASR" S $P(@GL@("CB"),"\",5)=VL
 I NM="ODEF" S $P(@GL@("CB"),"\",8)=VL
 I NM="TL" S $P(@GL@("CB"),"\",9)=VL
 I NM="TIP" S $P(@GL@("CB"),"\",10)=VL
 I NM="POS" S $P(@GL@("CB"),"\",14)=VL
 ;
 I NM["," D
 .N II F II=1:1:$L(NM,",") D
 ..N NMFLD S NMFLD=$P(NM,",",II) D PUT(HZM,NMFLD,VL)
 L -@GL
 Q
 ;
TOT(HZM) ;
 I $G(HZM)="" Q 0
 N A,I,T,SUM
 S T=0
 N GL D GL
 S I="" 
 F  S I=$O(@GL@(I)) Q:I=""  I I D
 .S A=$G(^(I))
 .S SUM=$$SUM(HZM,I,GL)
 .S T=T+SUM
 Q T
 ;
TOTQN(HZM,PR) ;
 I $G(HZM)="" Q ""
 N I,T,QN,GL D GL
 S T=0
 F I=1:1 Q:'$D(@GL@(I))  D
 .N A S A=$G(^(I))
 .S QN=$S($G(PR)=0:$P(A,"\",5),1:$$QN(HZM,I,GL))
 .I $$MSK^W4P($P(A,"\")) S QN=$S(QN>0:1,+QN=0:0,1:-1)
 .S T=T+QN
 Q T
 ;
 ;
TOTHN(HZM) ;
 N I,T,PR,PRAH S PR=0,PRAH=0
 N PARBHNH
 ;
 N GL D GL
 S T=0
 F I=1:1 Q:'$D(@GL@(I))  D
 .N A S A=$G(^(I))
 .N SUM S SUM=$$SUM(HZM,I,GL)
 .N PAR S PAR=$$PAR(HZM,I,GL)
 .I $$ISPAR(PAR) S PRAH=0
 .I '$D(PARBHNH(PAR)) S PARBHNH(PAR)=$$PARBHNH(PAR)
 .I $$ISPAR(PAR),$G(PARBHNH(PAR)) D  Q
 ..S SUM=0,PRAH=1 I '$$TSFBHNH^W4PRM S SUM=$$TSF(HZM,I,GL),PRAH=0
 ..S T=T+SUM
 .I PAR'="",'PRAH S T=T+SUM
 Q T
 ;
TOTDMS(HZM) ;
 N TOT S TOT=$$TOT(HZM)
 N DMSH S DMSH=$$DMSH(HZM)
 ;;I $$DMSAH(HZM) S DMSH=TOT*$$DMSAH(HZM)*.01
 Q DMSH
 ;
TOTORD(HZM) ;
 N TOT S TOT=$$TOT(HZM)
 N IGUL S IGUL=$$IGUL(HZM)
 S TOT=TOT-$$SHNH(HZM)+$$TOTDMS(HZM)
 ;
 I '$$CLOSE(HZM) D
 .N TSHL,HNH2 S TSHL=TOT D ^W4IGUL
 .S IGUL=HNH2
 .D PUT(HZM,"HNH2",HNH2)
 .D PUT(HZM,"TSHL",TSHL)
 ;
 S TOT=TOT-IGUL
 Q TOT
 ;
TSTMRG(HZM) ; - SDEL = SAH QN DEL
 I $D(@$$^W4ORD@(HZM,"MRG"))>9 Q 1
 Q 0
 ;
INDHNH(HZM,IND) ;
 N ST,GL D GL
 S ST=$G(@GL@(IND))
 N CD S CD=$P(ST,"\")
 I $$ISHNHP(CD) Q IND-1
 Q IND
 ;
ISHNHP(CD) ;
 I CD?1"-"1N.N.".".N.N1"%" Q 1
 Q 0
 ;
ISPAR(CD) ;
 I CD?1N.N.".".N Q 1
 Q 0
 ;
PARBHNH(PAR) ;
 I $L($$SMB^W4BLNMVC(PAR)) Q 1
 Q 0
 ;
COLSH0(HZM,GLORD) ;
 N I S I=0
 I $G(GLORD)="" S GLORD=$$^W4ORD
 N N S N="" F  S N=$O(@GLORD@(HZM,N)) Q:N=""  I N D
 .N PAR S PAR=$$PAR(HZM,N,GLORD_"("_HZM_")")
 .I PAR'?1N.N.".".N Q
 .I $$^W4CDSRV(PAR) Q
 .S I=I+1
 Q I
 ;
GCOUPIT(HZM) ;
 I $G(HZM)="" Q ""
 N GL D GL
 I $D(@GL@("GCOUP"))>9 Q 1
 Q 0
 ;
GCOUPPAYER(HZM) ;
 I $G(HZM)="" Q ""
 N GL D GL
 Q $G(@GL@("GCOUP","PAYERNAME"))
 ;
GCOUPTEL(HZM) ;
 I $G(HZM)="" Q ""
 N GL D GL
 Q $G(@GL@("GCOUP","PAYERTEL"))
 ;
GCOUPRCP(HZM) ;
 I $G(HZM)="" Q ""
 N GL D GL
 Q $G(@GL@("GCOUP","RECIPIENTNAME"))
 ;
GCOUPSUM(HZM)
 I $G(HZM)="" Q ""
 N GL D GL
 Q $G(@GL@("GCOUP","SUM"))
 ;
GCOUPTLM(HZM)
 I $G(HZM)="" Q ""
 N GL D GL
 Q $G(@GL@("GCOUP","TLM"))
 ;
WASVCBON(HZM)
 N OK S OK=0
 N N S N=999 F  S N=$O(@$$^W4ORD@(HZM,"VC",N),-1) Q:N=""  D  Q:OK
 .I $$ISDISC^WV(HZM,N) S OK=1 Q
 Q OK
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
