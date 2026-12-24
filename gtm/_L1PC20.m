%L1PC2 ; --- PRINTER [ 18.05.04 08:15 ] [ 17.05.04 19:05 ] [ 10.06.03 23:12 ]
 ;--- %L1PC("SHP","KOD") - CODE OF HEADER
 N FRST S FRST="" K %L1PC("SHP","PAGE") D ^%L1TS
 ;;O USTR::2 E  U 0 S %SAY=" dqetz zqtcn " X %XMSGV(1) Q
 N USTR0 S USTR0=USTR N USTR S USTR=USTR0
 S %DEV="USTR" D ^%L1LPT
 U USTR
11 ;  -------------------- DAF
 N XX,RR,RR1,PRKT S PRKT=0,RR1=0 K RKV1O
 F RR=1:1:SOF S XX=$G(@("^"_%L1PC("FILE")_"("""_PRTN_""","_RR_")")) D:RR=1!PRKT!(RR1'<LNT) KOT D:COL01>COL0  D PRT S RR1=RR1+1 I XX?1"#"."#" S PRKT=1
 .N %STR,%OKR,JJ S %OKR=0 S %STR="" F JJ=COL01:-1:COL0+1 D VF S %STR=%STR_RKV1_" :"_$P(KOT(1),"*",JJ)_"   " I RKV'?.P,RKV'?."0"1"."."0",RKV'=$G(RKV1O(JJ)) S %OKR=1,RKV1O(JJ)=RKV
 .S %STR=$TR(%STR,TS0,TSS)
 .;;I %OKR W !!?(75-$L(%STR)),%STR,*13,?(75-$L(%STR)),%STR,! S RR1=RR1+3
 .I %OKR W !!?(75-$L(%STR)),%STR,! S RR1=RR1+3
 D CLOSE^%L1LPT ;; W # C USTR
 Q
 ;-------------------- LINE
PRT ;
 W !?TB F JJ=LASTFL:-1:FRSTFL D VSV
 ;;I $D(PRITOG) W *13,?TB F JJ=LASTFL:-1:FRSTFL D VSV
 W $J($E(RR,$L(RR)-3,10),4) K PRITOG I LASTFL=FLDNUM G PRTE
 W !?TB2
 F JJ=FLDNUM:-1:LASTFL+1 D VSV
 ;;W *13,?TB2 F JJ=FLDNUM:-1:LASTFL+1 D VSV
PRTE ;
 I $D(PRIT0) S PRITOG="" K PRIT0
 Q
VSV N RKV1
 D VF
 I RKV["===" S PRIT0=""
 W $TR(RKV1,TS0,TSS) W " "
 Q
KOT ;
 N LNG,LPT80 K RKV1O
 ;S LPT80=1
 ;I $P($$^%L1ZU(0),",")="MLY",$G(^LPT($I,"N"))[$C(18) S LPT80=0
 ;;I $G(^rep(%REPN,"LPT"))="S"!LPT80 W $C(13,13,15)  S LNG=$S(LPT80:122,1:155) G KOT1
 I $G(DLD)'>75 S LNG=75 W %L1OUT("MDP","NOCOND")
 ;;I $G(^rep(%REPN,"LPT"))="S"!($G(DLD)>75) D
 I $G(DLD)>75 D
 .W $C(13,13)_%L1OUT("MDP","COND") S LNG=122
 .;;I %MDPSUG=7 S %GET=" ""CONDENSED"" zixep wlciy cr ""FONT"" ywn lr ugl " D N^%L1GET
 ;B  I $G(^rep(%REPN,"LPT"))="B" W $C(18)
 ;;S LNG=$$^%L1PCGW(%REPN)
KOT1 N XX0 S XX0=XX N XX ;;I '$D(FRST),$I'=3,$I<51 H $S(LASTFL=FLDNUM:14,1:20)
 ;;I $I=3 H 3
 W:'$D(FRST) # S %TIM=$ZD($H,"24:60") W $$^%L1DC($H,1),"   ",%TIM," "_$TR($$^%L1DC($H,9)_" mei : dwtd onf",TS0,TSS),!
 ;;I $D(^r($J)),$D(^PL("ESEK",1)) N ST S ST=$$CENTRB^%L1FRM($TR(^(1),"#_",""),LNG) W !,%L1OUT("MDP","B"),$TR(ST,TS0,TSS),%L1OUT("MDP","N"),!
 N %AT,ST S %AT=$$^%L1HEAD("")
 I $L(%AT) S ST=%L1OUT("MDP","B")_$TR($$CENTRB^%L1FRM($TR(%AT,"#_",""),%L1OUT("MDP","GWPC")),TS0,TSS)_%L1OUT("MDP","N") W ST
 W !,$TR($J("",LNG)," ","-")
 N KT S KT=$S($L($G(QUERY)):$G(QUERY)_" ",1:"")_$G(^rep(%REPN))
 I $L(KT)*2'>LNG W !?(LNG-($L(KT)*2)\2),%L1OUT("MDP","B"),$TR(KT,TS0,TSS),%L1OUT("MDP","N")
 I $L(KT)*2>LNG W !?(LNG-$L(KT)\2),$TR(KT,TS0,TSS)
 N RR S RR2=0
 I $L($G(%L1PC("SHP","KOD"))) D
 .S %L1PC("SHP","SC")=1
 .S MAS(98)=$G(%L1PC("SHP","SL"),1),PRPC=1 D ^%L3SHAP K %L1PC("SHP","SC")
 I '$L($G(%L1PC("SHP","KOD"))) D
 .N I,A,ST,L,NM,R0,%ME,%AD,IND
 .F I=1:1:$L(^rep(%REPN,"FLD"),"*") S A=$P(^rep(%REPN,"FLD"),"*",I) I $L(A) D
 ..Q:'$D(@("ME"_A))  Q:'$D(@("AD"_A))
 ..S %ME=$G(@("ME"_A)),%AD=$G(@("AD"_A))
 ..Q:%ME?1"-9"."9"&(%AD?1"9"."9")
 ..Q:%ME=""&(%AD="")
 ..Q:+%ME=0&(%AD?1"9"."9")
 ..S R0=$G(^rep(%REPN,0,A)),NM=$P(R0,";"),L=$P(R0,";",2)
 ..I L["D" D
 ...I %ME?6N S %ME=$$^%L1DC(%ME,1),%AD=$$^%L1DC(%AD,1) Q
 ...I %ME?5N S %ME=$ZD(%ME,"DD/MM/YY"),%AD=$ZD(%AD,"DD/MM/YY") Q
 ..S %ME=%ME_" "_NM_"n",%AD=%AD_" "_NM_" cr"
 ..S ST=%AD_"  "_%ME W !?(LNG-$L(ST)\2),$TR(ST,TS0,TSS) S RR2=RR2+1
 .W ! S RR2=RR2+1
 I $G(COL0) D
 .W !?TB0 S XX=KOT(1) F JJ=COL0:-1:1 D VSV
 .F JJ=1:1:COL0 S $P(XX,"*",JJ)="================="
 .W !?TB0 F JJ=COL0:-1:1 D VSV
 .S XX=XX0
 .W !?TB0 F JJ=COL0:-1:1 D VSV
 .;;W *13,?TB0 F JJ=COL0:-1:1 D VSV
 .W !
 S RR=$TR("qn",TS0,TSS) S XX=KOT(1) D PRT K XX
 S RR="--" F JJ=1:1:LASTFL S $P(XX,"*",JJ)="-----------------"
 D PRT K FRST S RR1=RR2,PRKT=0
 Q
 ;;VF S RKV=$P(XX,"*",JJ)
 ;;I $P(TAB,"*",JJ)'[","!(RKV'?."-+".N.".".N) S RKV1=$J($E(RKV,$L(RKV)-$P(TAB,"*",JJ)+1,255),$P(TAB,"*",JJ)) Q
 ;;S RKV1=$J(RKV,$P(TAB,"*",JJ),+$P($P(TAB,"*",JJ),",",2)) S:'$TR(RKV1," ","") RKV1=$J("",$P(TAB,"*",JJ))
 Q
VF S RKV=$P(XX,"*",JJ)
 S RKV1=RKV
 N DL,DR,TB,SIGN
 S TB=$P(TAB,"*",JJ)
 S DL=+TB,DR=+$P(TB,",",2)
 S SIGN=TB["S"!(TB["+")
 ;
 I DR?1N.N,RKV?."+"."-"1N.N.".".N D  Q
 .I 'SIGN S RKV1=$J(RKV,DL,DR)
 .I SIGN S RKV1=$J($FN(RKV,"+",DR),DL)
 .I $TR(RKV1," ","")="" S RKV1=$J($J("",DL\2)_"-",DL)
 ;
 S RKV1=$J($E(RKV,$L(RKV)-$P(TAB,"*",JJ)+1,255),$P(TAB,"*",JJ))
 Q
