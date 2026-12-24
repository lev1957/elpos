%L1WP ; WORD PROCESSOR             [ 07.02.06 08:44 ] [ 13.01.06 11:19 ] [ 04.12.05 15:21 ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY)
 K  D ^%L1C S GL="^SC"
 ; S TS=$C(68) F J=69:1:94 S TS=TS_$C(J)
 S TS0=$C(96) F J=97:1:122 S TS0=TS0_$C(J)
 ; S TS1=$C(160) F J=161:1:186 S TS1=TS1_$C(J)
 S TSS=$C(128) F J=129:1:154 S TSS=TSS_$C(J)
 S MM(1)=" d ` i v i "
 S MM(2)="ycg jnqn"
 S MM(3)="miiw jnqn"
 S MM(4)="jnqn zqtcd / zbvd"
 S MM(5)="DOS-l dwzrd"
 S MM(6)="DOS-n xefgy"
 S MM(7)="miknqn lehia"
 S MAC="MM" D ^%L2MENU Q:%I=1
 D @("M"_%I) G %L1WP Q
 ;
M2 ;
 N HADASH S HADASH="" G M3
 ;
READ K U,R,L,Y1,X1,U1,SAVE S %RMAX=79,%PRHBR=1,RL=79
 ;;S TXT=$S(%TYPCRT["VT":" CTRL+? - dxfr ",1:" CTRL+F1 - dxfr ")
 I '%ENGLISH D ^%S2ERG1
 I %ENGLISH D ^%S2ERG
 K %Q S %Q("Z")="xenyl",%Q("Y")=23,%Q("X")=10 D ^%S2ASK Q:'YES
 I $G(SHEM)="" S SHEM=$P($G(@GL@(KOD)),"\")
 S SAVE="" D ZK K SAVE
 D MAS
 K @GL@(KOD) F I=1:1 Q:'$D(^S000($P,I))  S @GL@(KOD,I)=^S000($P,I),@GL@(KOD,I,"%TOP")=$G(^S000($P,I,"%TOP"))
 N N,I S N="",I=0
 F  S N=$O(MAS(N)) Q:N=""  S I=I+1,@GL@(KOD,"MAS",N)=$G(%MBS("O",I))
 S @GL@(KOD)=SHEM_"\"_$H Q
 ;
MAS K MAS
 N I,N,%MBS
 I $D(MSGVIEW) D  Q
 .K MAS
 .S N="" F  S N=$O(@GL@(KOD,"OTB",N)) Q:N=""  S MAS(N)=$G(^(N))
 ;
 F I=1:1 Q:'$D(@GL@(KOD,I))  D
 .S A=$G(^(I)) F J=1:1:$L(A)  I $E(A,J)="&",$E(A,J+1)?1N D
 ..S MAS(+$TR($E(A,J+1,J+2)," ",""))=""
 K %MBS S N="",I=0 F  S N=$O(MAS(N)) Q:N=""  D
 .S I=I+1
 .I $D(HZG) D
 ..S %MBS("Z",I)=" "_$G(@GL@(KOD,"MAS",N),N_" oezp")_" cilwdl `p"
 ..S %MBS("O",I)=$G(@GL@(KOD,"OTB",N))
 .I '$D(HZG) S %MBS("Z",I)=" "_N_" oezp cilwdl `p",%MBS("O",I)=$G(@GL@(KOD,"MAS",N))
 .S %MBS("RGS",I)="H"
 S %MBS("DZ")=20 D ^%S3BST
 S N="",I=0 F  S N=$O(MAS(N)) Q:N=""  S I=I+1,MAS(N)=$G(%MBS("O",I)) D
 .I $D(HZG) S @GL@(KOD,"OTB",N)=MAS(N)
 Q
 ;
M3 ;
 K HZG D ZK  Q:%S=""!($G(%TO)="END")
 I $D(@GL@(KOD,"VIEW")) S %GET=" <ENTER> . cala dbvdl dfd uaew " D N^%L1GET Q
 D RSC
 G READ
 ;
M4 D KAT Q:FLAG'=""  N HZG
M40 S SHEM=$P($G(@GL@(KOD)),"\")
 ;;K SHEM S %GET="jnqn my++20,40,HH,,R#"_$G(@GL@(KOD))_"++30,H,I" D ^%L1GET Q:$G(%TO)="END"  S (SHEM,@GL@(KOD))=%S
 S HZG="" D MAS I $D(MSGVIEW) S USTR=0,GWUL=20,KAMA=0 G KAMA
M41 S %GETIN="",%GET=" 3 - zqtcn , 0 - jqn " D N^%L1GET Q:$G(%TO)="END"
 S:%S="" %S=0 I '%S X %chista
 S USTR=%S I USTR S %DEV="USTR" D ^%L1LPT Q:%EROP
 I $$^%L1DISP(USTR) S %GET=" : miwzrd dnk " S %GETIN=1 D N^%L1GET K %GETIN G:$G(%TO)="END"!(%S="") M41 S KAMA=%S
 U USTR S GWUL=$S(USTR:57,1:20)
KAMA ;
 S NL=1 D KOT S ENDH=0
 S I1=1
MET4 S J=0 K ^sc($P)
 F I=I1:1 Q:'$D(@GL@(KOD,I))  S J=J+1,^sc($P,KOD,J)=$TR(@GL@(KOD,I),TSS,TS0) Q:'(I+1#GWUL)
 S %L2("GLOB")="^sc($P)"
 S %L2("!")="",%L2("$")=$C(255)
 S %L2("U")=USTR,%L2("COD")=KOD,%L2BEG=1
 I USTR'=0,USTR'=$P,USTR<51 S USTR=3
 S %L1SCPC(1)=""
 D ^%L2SHAP S I1=I+1
 ;;F I=I1:1 Q:'$D(@GL@(KOD,I))  W !,^(I) I '(I+1#GWUL) D PER Q:ENDH  D KOT
 I $D(@GL@(KOD,I)) D PER D:'ENDH KOT G MET4:'ENDH,SOF
 I $G(KAMA)>0 S KAMA=KAMA-1 I KAMA W # G KAMA
SOF I '$$^%L1DISP(USTR) D CLOSE^%L1LPT
 K ^sc($P)
 U 0 S %GET=" <ENTER> . dniizqd dbvd#1" D N^%L1GET
 Q
KOT ;
 I '$D(TS0)!'$D(TSS) D ^%L1TS
 I $$^%L1DISP(USTR) X %chista N TSS S TSS=TS0
 W:$$^%L1DISP(USTR) %CLI W:NL>1 NL
 I '$$^%L1DISP(USTR) W $TR(" sc",TS0,TSS),!
 I $$^%L1DISP(USTR) X %XCL W " sc"
 Q
PER S NL=NL+1 I '$$^%L1DISP(USTR) W # Q
 R !," <.> - dbvd miiql , <ENTER> - jiyndl ",*Y
 I "u.?/"[$C(Y),Y'=13 S ENDH=1 Q
 X %chista
 Q
 ;
M5 X %chista
 D KAT Q:FLAG'=""
 S %GET="99 - bivdl" D N^%L1GET I %S=99 D M41
 S %GET="(dixtiq llek) DOS-a uaew my++20,70,HH,,R#++20,E,I" D ^%L1GET Q:%S=""!($G(%TO)="END")
 S SHEMD=%S
 I %S="?" D O13^%L1OS G M5
 I $$^%L1ZOS(10,SHEMD)>0 K %Q S %Q("Z")="xy`l . miiw uaew",%Q("Y")=10,%Q("X")=10 D ^%S2ASK G:'YES M5
 O SHEMD:(WRITE:NEWVERSION)
 I $ZC'=0 D OE G M5
 I '$D(TS0)!'$D(TSS) D ^%L1TS
 U SHEMD F %I=1:1 Q:'$D(@GL@(KOD,%I))  W $TR(^(%I),TS0,TSS),!
 C SHEMD Q
 ;
M6 ;
 S %GET="(dixtiq llek) DOS-a uaew my++20,70,HH,,R#++20,E,I" D ^%L1GET Q:%S=""!($G(%TO)="END")
 S SHEMD=%S
 I %S="?" D O13^%L1OS G M6
 I $$^%L1ZOS(10,SHEMD)>0 S %SAY=" miiw `l uaew " X %XMSGV(1) G M6
 D ZK Q:$G(KOD)=""!'$D(SHEM)
 O SHEMD:(REWIND:READONLY)
 I $ZC'=0 D OE G M6
 U SHEMD F %I=1:1 R A Q:$ZC'=0  S @GL@(KOD,%I)=$TR(A,TSS,TS0) I AIN S @GL@(KOD,%I)=$$AAA(@GL@(KOD,%I))
 I $ZC>0 D TE G M6
 C SHEMD Q
 ;
M7 X %chista D KAT Q:FLAG'=""
 S %GET="99 - "_KOD_" jnqn lehia xey`l" D N^%L1GET
 G:%S'=99 M7 K @GL@(KOD)
 G M7
 ;
M8 ; -- E-MAIL
  ;;S AIN=1 D M6 K AIN ;; EINSHTEIN
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY) D ^%L1C
 S MRK=+$$^%L1MRK("")
 S MAC="^MSGSEND("_MRK_")"
 X %chista
 S %L1("EU")=2
 S %L1("BE")=6
 S %L1("REV")=""
 S %L1("T1")="  jix`z  |      drced xe`z     | drced cew"
 S %L1("TXT1")="$$^%L1DC($P(%NXS,""\"",2),1)\/$P(%NXS,""\"")\/%NXN"
 S %L1("DO")="S KOD=INDEX,MSGVIEW="""",GL=""^[^UCI(""MGG"")]MSGSEND(MRK)"" D M40^%L1WP"
 S %L1("DO","MRK")=MRK
 D ^%L1NU
 Q
 ;
KAT ;
 K %L1 S MAC=GL
 S %L1("BE")=6,%L1("EU")=1
 S %L1("TXT1")="$$^%L1DC($P(%NXS,""\"",2),1)<>10\/$P(%NXS,""\"",1)<>30\/%NXN<>10"
 S %L1("REV")=""
 D ^%L1NU Q:FLAG'=""
 S KOD=INDEX,SHEM=$G(@MAC)
 Q
RSC K ^S000($P)
 F I=1:1 Q:'$D(@GL@(KOD,I))  D:'+$G(@GL@(KOD,I,"%TOP"))  S ^S000($P,I)=@GL@(KOD,I),^S000($P,I,"%TOP")=$G(@GL@(KOD,I,"%TOP"))
 .S SS=@GL@(KOD,I) F II=1:1:$L(SS) Q:$E(SS,II)'=" "
 .S @GL@(KOD,I,"%TOP")=II-($E(SS,II)'=" ")
 Q
TE W *7,!,"TRANSFER ERROR $ZC=",$ZC Q
OE W *7,"*** OPEN ERROR ! $ZC=",$ZC Q
ZK X %chista S %GET="jnqn cew++20,70,HH,,R#"_$G(KOD)_"++8,E,I" D ^%L1GET
 S KOD=%S I KOD="*"!($G(%TO)="F7") D KAT G ZK
 Q:%S=""!($G(%TO)="END")
 I KOD?.P S %SAY=" d ` i b y " X %XMSGV W *7 H 2 G ZK
 I $D(HADASH),$D(SAVE),$D(@GL@(KOD)) S %SAY=" ! miiw jnqn " X %XMSGV W *7 H 2 G ZK
 S KOD=%S I '$D(SAVE)!($G(SHEM)="") S SHEM=$P($G(@GL@(KOD)),"\")
 S %GET="jnqn my++20,40,HH,,R#"_SHEM_"++30,H,I" D ^%L1GET S SHEM=%S
 Q
AAA(IN) ;
  N ENG,TIP,TIPS,EE,SYM,KOD
  S (OUT,ENG)="",TIP="H" Q:IN="" OUT
  F EE=1:1:$L(IN) S SYM=$E(IN,EE),KOD=$A(SYM) D
  .I KOD<32!(KOD>154) Q  ; SPEC SIMB
  .I KOD<48!(KOD>57&(KOD<65))!(KOD>90&(KOD<96))!(KOD>122&(KOD<128)) S TIPS="P"
  .I KOD>47&(KOD<58)!(KOD>64&(KOD<91)) S TIPS="E"
  .I KOD=32!(KOD>95&(KOD<123))!(KOD>127&(KOD<155)) S TIPS="H"
  .;I KOD<48!(KOD>57&(KOD<65))!(KOD>90&(KOD<123)) S OUT=SYM_ENG_OUT S ENG=""
  .S TIP=$S(TIPS="P":TIP,1:TIPS)
  .I TIP="H" S OUT=SYM_ENG_OUT S ENG=""
  .E  S ENG=ENG_SYM
  S OUT=ENG_OUT
  Q OUT
