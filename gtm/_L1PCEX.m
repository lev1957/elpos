%L1PCEX ;                                           [ 12.02.06 22:36 ] [ 04.01.04 12:02 ] [ 04.11.03 09:31 ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,KOT,OUTLOOK,PRM,%REPN,%L1PC) D ^%L1C
 S YY1=8,YY2=14
 S YR1=YY1,YR2=YY2
 S:$D(OUTLOOK) YR1=15,YR2=22,YY1=16,YY2=18,YY3=20
ZD S %L1RBCL="" D TV^%L1RBUA(YR1,15,YR2,70)
 S %GET="2 - POWERTERM jxc xiardl ,1 - hwqicl uaew xenyl++"_YY1_",67,HH#++1,E,I++12" D ^%L1GET I %S=""!(%TO="END") Q
 S DRV=$S(%S=1:"/mnt/floppy/",1:"PT/")
 S:'$D(SIK) SIK=1
ZD01 S %GET=" ? ( `l - 0 , ok - 1 ) minekiq mb xiardl++"_(YY1+2)_",67,HH#"_$G(SIK)_"++1,E,I++10" D ^%L1GET I %S=""!(%TO="END") G ZD
 S SIK=%S
ZD1 S %GET=": dxinyl uaew my++"_(YY1+4)_",67,HH#++15,E,I++++ (jxc `ll) cala my cilwdl `p" D ^%L1GET I %S=""!(%TO="END") G ZD
 S %SAY=$J($$FUNC^%UCASE(%S),15)_"++"_YY2_",49,HH" X %XMSG
 D FNAME
 D:$D(OUTLOOK)  I %TO="END"!(%TO="UP") G ZD1
 .S %GET=": dxrd++"_(YY1+6)_",67,HH#++43,H,I+" D ^%L1GET I %TO="UP"!(%TO="END") Q
 .S REM(1)=%S_" ;;;"
 ;
ZI I FILE["/mnt/floppy/" S %GET=" <ESC> - dlert lhal , <ENTER> - xy`l . opekl hwqic qipkdl `p " D N^%L1GET G:%TO="END" END I '$$KONANOK(FILE) G ZI
 D WFL(FILE,0) G END:'OK
ARX ;
 I USTR,USTR'=$P S %GET=" <ENTER> "_$P(FILE,"/",1,$L(FILE,"/")-1)_" dvigna mwed "_$P(FILE,"/",$L(FILE,"/"))_" uaew " D N^%L1GET
 I 'USTR S %GET=" <ENTER> . dnlyed dlert " D N^%L1GET
END K ^S222($J) Q
 ;
KONANOK(FILE) ;
  D ^%L1FLOP
  Q '$ZSY
  ;
  N DEV,DER S DEV=$P(FILE,":") I DEV="" Q 0
  S DER=$$^%L1ZOS(9,DEV) I DER<0 D MSGER Q 0
  ;;S %X=DEV_":",%L1OS=345 D O13M^%L1OS
  Q 1
MSGER ;
  D  X %XMSGV(1)
  .I ",15,20,257,"[(","_DER_",") S %SAY=" oekp `l opek my " Q
  .I ",19,256,"[(","_DER_",") S %SAY=" ! hwqicdn dpbd zwacn cixedl jixv " Q
  .S %SAY=" ! oken `l opek "
  Q
WFL(FILE,PARAM) ;
 D ^%L1TS
 S USTR=51,OK=0 I FILE["PT/"!(FILE="PT")!(FILE="PTW") S USTR=0
 I $P=1,'USTR S %GET=" POWER TERM jxc dlert rval `p " D N^%L1GET Q
 I USTR I $$^%L1ZOS(10,FILE)>0 S %GET=" 99 - ycgn daizk xey`l . miiw xak "_FILE_" uaew ++12,70,HH,I,R#++2,E,I" D N^%L1GET G:%S'=99 END
 I USTR O FILE:(NEWVERSION:WRITE):1 E  S %SAY=" ! qetz "_FILE_" uaew" G EFL
 ;--------------------- PT --------
 I 'USTR D  G EFL
 .N N,I,I1 S I=0,N="" F  S N=$O(KOT(N)) Q:N=""  S I=I+1
 .S N="" F  S N=$O(^TREPK($P,N)) Q:N=""  S I=I+1
 .S N="" F  S N=$O(PRM(N)) Q:N=""  S I=I+1
 .S MAX=I
 .S %VG=20,%NG=22,%LG=5,%RG=75
 .S %L1RBCL=%CV("CF")
 .W %LIGHT1 D TV^%L1RBUA(%VG,%LG,%NG+2,%RG+1) X %XCL
 .D SCALE0^%L3GTR(70)
 .N FL S FL=$P(FILE,"/",$L(FILE,"/")),OK=1
 .U 0 S I1=0
 .F I=1:1 Q:'$D(KOT(I))  S I1=I1+1 D  I '$$TV^%L1PTW(FL,"w+","!"_$$D2W(KOT(I)),1) S OK=0 Q
 ..I '(I1#10) D SCALE^%L3GTR(I1,MAX,70)
 .N A,FLSIK S FLSIK=0
 .F I=1:1 Q:'$D(^TREPK($P,I))  S I1=I1+1 D  Q:'OK
 ..S A=$G(^(I))
 ..I '(I1#10) D SCALE^%L3GTR(I1,MAX,70)
 ..I 'SIK,A["===*",A?.P S FLSIK=1 Q
 ..I FLSIK S FLSIK=0 Q
 ..I 'SIK,A?.P Q
 ..I '$$TV^%L1PTW(FL,"a+",$$D2W(A),I+1) S OK=0
 .Q:'OK
 ;---------------------- A: -------------
 S %SAY=" ... oizndl `p " X %XMSGN
 U FILE F I=1:1 Q:'$D(KOT(I))  W "!"_$$D2W(KOT(I)),!
 I $D(REM(1)) W $$D2W(REM(1)),!
 N A,B,FLSIK S FLSIK=0
 F I=1:1 Q:'$D(^TREPK($P,I))  D  Q:$ZC<0
 .N A S A=$G(^(I))
 .I 'SIK,A["===*",A?.P S FLSIK=1 Q
 .I FLSIK S FLSIK=0 Q
 .I 'SIK,A?.P Q
 .U FILE W $$D2W(A),! Q:$ZC<0
 I $ZC<0 D  G EFL
 .W %ENG S %ER=$ZC D ^%OS1
 S OK=1 I USTR C FILE
EFL D PRM Q
 ;
D2W(A) ;
 N B,J,J1,J2,OKH,RKV,RKV2,ID,DL S B=""
 ;I $D(%L1SCEX),$E(RKV)="?" Q
 S A=$TR(A,"""[]{}","'()()")
 F J=1:1:$L(A,"*") S RKV=$$SPA^%L1FRM($P(A,"*",J)) D
 .I RKV["E-MAIL:" S RKV=$$FUNC^%LCASE($P(RKV,"E-MAIL:",2)) G D2W1
 .S OKH=0 F J1=1:1:$L(TS0) I RKV[$E(TS0,J1) S OKH=1 Q
 .I OKH D
 ..;S RKV=$TR($$INV^%L1FRM(RKV),TS0,TS1),RKV=$TR(RKV,"()",")(")
 ..S RKV=$$INVHBW^%L1FRM(RKV),RKV=$TR(RKV,"()",")(")
D2W1 .S B=B_RKV_"*" ;$C(9)
 Q $TR(B,"#","-")
 ;
FNAME S FILE=%S I FILE["/" S FILE=$P(FILE,"/",2)
 I FILE[":" S FILE=$P(FILE,":",2)
 I FILE'["." S FILE=FILE_".TXT"
 S FILE=DRV_FILE
 Q
 ;
PRM ;
 N N S OK=0
 S FILE=$P(FILE,".")_".PRM"
 ;I USTR I $ZOS(10,FILE)>0 S %GET=" 99 - ycgn daizk xey`l . miiw xak "_FILE_" uaew ++12,70,HH,I,R#++2,E,I" D N^%L1GET G:%S'=99 END
 I USTR O FILE:(NEWVERSION:WRITE):1 E  S %SAY=" ! qetz "_FILE_" uaew " G EPR
 I 'USTR D  G EPR
 .N FL S FL=FILE I FILE["/" S FL=$P(FILE,"/",$L(FILE,"/"))
 .S OK=1
 .S N="" F II=1:1 S N=$O(PRM(N)) Q:N=""  D
 ..S I1=$G(I1)+1 I '(I1#10) D SCALE^%L3GTR(I1,MAX,70)
 ..I $D(PRM(N)),'$$TV^%L1PTW(FL,$S(II=1:"w+",1:"a+"),$$D2W(PRM(N)),1) S OK=0 Q
 .Q:'OK
 .D SCALE^%L3GTR(70,70,70)
 .K %Q S %Q("Z")="PRTOT dpkez jxc mipezp bivdl" D N^%S2ASK Q:'YES
 .W $C(27)_"P$sprtot.psl "_$P(FL,".")_".txt"_$C(27)_"\"
 ;
 N A,B
 S N="" F  S N=$O(PRM(N))  Q:N=""  U FILE W $$D2W(PRM(N)),! Q:$ZC<0
 I $ZC<0 D  G EPR
 .W %ENG S %ER=$ZC D ^%OS1
 S OK=1 I USTR'=$P C FILE
 ;D
 .N FL S FL=FILE
 .W $C(27)_"P$sexec prtot "_FL_$c(27)_"\"
EPR Q
