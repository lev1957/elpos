%L1PCP ; [ 02.07.07 11:12 ] [ 01.07.07 11:29 ] [ 07.02.06 09:46 ]
 ;
 ; IN : MIUN(IND)       (%L1PCIN) + SHEILTA ; IND LEFI %L1PC("FLD")
 ;      SIK (IND)       (---""--) + SHEILTA
 ;      CT  (IND)       (---""--) + SHEILTA
 ;
 ;      MAXMIUN      ;  (%L1PCIN)
 ;      ME... - AD...;  (%L1PCIN) + SHEILTA
 ;
 ;      %REPN
 ;      SIKUM
 ;
 ;      FLMODIF         (---""--)
 ;      %L1PC("FLD") ;  (%L1PCIN)
 ;      GLOB1        ;  (%L1PCIN)
 ;      GLOB2        ;  (%L1PCIN)
 ;      COLG         ;  (%L1PCIN)
 ;
 ; MIUN - SAVE PRIZN MIUN ; SIK0 - SAVE PRIZN SUMM ; CT - SAVE PRIZN KOT
 ;
 N USERPORT,PORTN,USERGLOB,USERMOD,%SCKPORT,%L2NALAN
 I '$D(%GLOU) S %GLOU="^TREPK($P)"
 K @%GLOU Q:'$G(MAXMIUN)
M1 K MIUN1 S J=0 F I=1:1:MAXMIUN D
  .S J=J+1 S MIUN1(+MIUN(I))=$G(MIUN(I))
M2 .I $P($G(^rep(%REPN,"FLD0")),"*",J)="-" S J=J+1 G M2
 ;
 I $G(SIKUM)=99 S ONLYSIK=1
 F I=1:1:MAXMIUN S A=$P(%L1PC("FLD"),"*",I) S:$G(@("ME"_A))?.P @("ME"_A_"=0") S:$G(@("AD"_A))?.P @("AD"_A_"=$TR($J("""",$P($G(^rep(%REPN,0,A)),"";"",2)),"" "",9)")
11 ;
 ; --------------- CHECK FOR DFLT ( MIUN - POSLEDN )
 ;;S N="" F  S N=$O(SIK(N)) Q:N=""  I SIK(N),$G(MIUN(N)) S SIK(N)=MIUN(N)
 ;
 ; ------------------------- SEDM -  PERESORT SPISOK PR. REKV.
 ; ------------------------- SEDSM - PERESORT SPISOK PRIZ. SIK.
 S SEDM=%L1PC("FLD"),SEDSM=""
 F JJ=1:1:MAXMIUN D
 .S A=$P(%L1PC("FLD"),"*",JJ)
 .S $P(SEDM,"*",MIUN(JJ))=A
 .S $P(SEDSM,"*",MIUN(JJ))=+SIK(JJ)
 ;
 S N="" F  S N=$O(CT(N)) Q:N=""  D
 .I CT(N)=1 D  Q
 ..S N1="" F  S N1=$O(CT(N1)) Q:N1=""  I MIUN(N1)<MIUN(N) S CT(N1)=1
 .I CT(N)=2 D  Q
 ..S N1="" F  S N1=$O(CT(N1)) Q:N1=""  I MIUN(N1)<MIUN(N),CT(N1)'=1 S CT(N1)=2
 ;
 S MCT=0,MCT2=0 F I=1:1:MAXMIUN S:CT(I)=1 MCT=MCT+1 S:CT(I)=1!(CT(I)=2) MCT2=MCT2+1
 S J=0 F JJ=1:1:MCT S A=$P(SEDM,"*",JJ) Q:A=""  D
 .S J=J+1 I $D(^rep(%REPN,0,A,"OUT")) S J=J+1
 S COL0=J ;---------- COL REKV V.SHAP
 S J=0 F JJ=1:1:MCT2 S A=$P(SEDM,"*",JJ) Q:A=""  D
 .S J=J+1 I $D(^rep(%REPN,0,A,"OUT")) S J=J+1
 S COL01=J ;---------- COL. REKV V+NIJ SHAP
VVV D INIT Q:$D(%L1PCSND)
 D MIUN G:$G(OK)=9 END
VVV1 D FORM
END Q
 ;
MIUN N A,A1,IN,%IND,K,K1,K2,I,JJ1,GLO,GLOB,OK,ST ;
   ;---- INPUT: GLOB1 - START, GLOB2 - FINISH
   ;           ^rep(%REPN,"US" - PROGR. FOR FIELDS DEFINING
   ;     OUTPUT: ^TREP($J,... - MIUN HADASH
   ;------------------------------------------
   N %NMB
   I $G(%GLOU)'["^L1PCPRM" S %SAY=" ... oeinl oznd `p` " X %XMSGN
   I $D(^rep(%REPN,"MIUN","PROG"))#2 D @^("PROG") Q:'$D(%L1PC("CONTINUE"))
   I $E(GLOB1,$L(GLOB1))=")" S GLOB1=$E(GLOB1,1,$L(GLOB1)-1)
   S %IND=$P($P(GLOB2,GLOB1,2),")")
   I $E(%IND)?1P S %IND=$E(%IND,2,255)
   S K1=$L(GLOB1,","),K2=$L(GLOB2,","),GLOB=GLOB1
   I GLOB1["(" S K1=K1+1
   S JJ1=0 F I=K1:1:$L(%IND,",")+K1-1 S JJ1=JJ1+1 S:$E($P(%IND,",",JJ1))'="""" IN(I)=$P(%IND,",",JJ1)
   S K=K1
LP  S %NMB=0
    I '$D(@("ME"_IN(K))@("SET")),+$G(@("ME"_IN(K)))=$G(@("ME"_IN(K)))!($G(@("ME"_IN(K)))=""),+$G(@("AD"_IN(K)))=$G(@("AD"_IN(K))) S %NMB=1
LP0 S @IN(K)=$S(%NMB:$G(@("ME"_IN(K))),1:"") I $G(@IN(K)),@IN(K)'=+@IN(K) S %NMB=0
    S IN=IN(K)
    I GLOB["(" S GLOBL=GLOB_","""")",GLOB=GLOB_","_IN_")"
    E  S GLOBL=GLOB_"("""")",GLOB=GLOB_"("_IN_")"
    I $O(@GLOBL,-1)'="",$O(@GLOBL,-1)'?."-"1N.N.".".N S %NMB=0
    I @IN(K)'="" S @IN(K)=$ZP(@GLOB)
LP1 ;
    S @IN(K)=$O(@GLOB) S OK=1
    I @IN(K)'="" D  G:'OK LP1
    .N A,%INDOLD S A=$G(@IN(K))
    .I $P($G(^rep(%REPN,0,IN(K))),";",2)["D" D
    ..I $TR(A,"/.","")'?5N.E Q
    ..I A["/"!(A[".") S A=$$^%L1DC(A,3) Q
    ..S A=$$^%L1DC(A,4)
    .I A'=+A S %NMB=0
    .N A1 S A1=A I IN(K)["PAR"!(IN(K)["PRT"),$E(A,1,2)="A-" S A1=$P(A,"-",2)
    .I $L(A1),$D(@("ME"_IN(K))@("SET"))>9,'$D(@("ME"_IN(K))@("SET",A1)) S OK=0 Q
    .I $L(A1),$D(@("ME"_IN(K))@("SET"))>9,$D(@("ME"_IN(K))@("SET",A1)) G LP2
    .I $G(@("ME"_IN(K)))'="" I A<@("ME"_IN(K)) S OK=0 Q  ;02.05.00 *** LEV
    .I $G(@("AD"_IN(K)))'="" I A>@("AD"_IN(K)) S OK=$S(%NMB:2,1:0) Q
LP2 .I $D(^rep(%REPN,"US",$L(GLOB,","))) D  Q:OK'=1
    ..N JJ F JJ=1:1:20 S @("x"_JJ)=""
    ..X ^rep(%REPN,"US",$L(GLOB,","))
    .I $L(GLOB,",")=$L(GLOB2,",") D  Q:OK'=1
    ..N %IND
    ..F II=1:1:MAXMIUN S %IND="@$P(SEDM,""*"","_II_")" I $D(@%IND)#2 S %INDOLD(II)=@%IND
    ..S GLO="^TREP($J,"
    ..;;N LL S LL=$P($G(^rep(%REPN,0,$P(SEDM,"*",II))),";",2)
    ..F II=1:1:MAXMIUN S %IND="@$P(SEDM,""*"","_II_")" D
    ...N LL S LL=$P($G(^rep(%REPN,0,$P(SEDM,"*",II))),";",2)
    ...S:$G(@%IND)="" @%IND=" - " S @%IND=$TR(@%IND,",*""()"," X'[]")
    ...S @%IND=$E(@%IND,1,128)
    ...I $L($P(SEDM,"*",II)),LL["D",@%IND["/"!(@%IND[".") S @%IND=$$^%L1DC(@%IND,3)
    ...F JJ=1:1 Q:'$D(MIUN(JJ))  Q:+MIUN(JJ)=II
    ...I $D(MIUN(JJ)),MIUN(JJ)["!",$D(^rep(%REPN,0,$P(SEDM,"*",II),"FILE")),$E(^("FILE"))'="+" D
    ....N A,A1,A2 S A2=$G(^("FILE")) Q:A2=""
    ....S A=$G(@A2@(@$P(SEDM,"*",II)))
    ....I A2="^PAR" S A=$P(A,"**")
    ....S A=$TR($E(A,$L(A)-9,$L(A)),",*""()"," X'[]")
    ....S A1="" F JJ=1:1:10 S A1=$E(A,JJ)_A1
    ....S A1=A1_$J("",10-$L(A1))_$J(@$P(SEDM,"*",II),+LL)
    ....S @%IND=A1 S:@%IND="" @%IND="          "
    ...S GLO=GLO_%IND_","
    ..S GLO=$E(GLO,1,$L(GLO)-1)_")"
    ..S %SRKM=0 F JJ=1:1:COLGM I $G(@("MEx"_JJ))!$G(@("ADx"_JJ)) S %SRKM=1 Q
    ..S OK=1 I %SRKM D  ;---------- HITUHIM NOSAFIM
    ...F JJ=1:1:COLGM S A1=$G(@("x"_JJ)) I $D(@("MEx"_JJ)),$D(@("ADx"_JJ)),A1<@("MEx"_JJ)!(A1>@("ADx"_JJ)) S OK=0 Q
    ..Q:'OK
    ..S ST="" S:'$D(@GLO) @GLO="" F JJ=1:1:COLG S A1=$G(@$P(%L1PC("FLD"),"*",MAXMIUN+JJ)) S $P(@GLO,"*",JJ)=$S($P(%L1PC("SIK"),"*",JJ):$P($G(@GLO),"*",JJ)+A1,1:A1)
    ..F II=1:1:MAXMIUN S %IND="@$P(SEDM,""*"","_II_")" I $D(%INDOLD(II))#2 S @%IND=%INDOLD(II)
    ..K %INDOLD
    I @IN(K)=""!(OK=2) S K=$O(IN(K),-1) G:K<K1 EMIUN S GLOB=$P(GLOB,",",1,$L(GLOB,",")-1)_")" G LP1
    S K=$O(IN(K)) I K="" S K=$O(IN(K),-1) G LP1
    S GLOB=$E(GLOB,1,$L(GLOB)-1) G LP
EMIUN ;
  Q
FORM N I,IN,IND,K,K1,K2,LEVELBG,FIRSTS,GLOB,GLOBO,PRITOG,%STRING ;
   ;---- INPUT : GLOB (^TREP($J,...),SEDM - OTSORT. FILE
   ;     OUTPUT: ^TREPK($P,... - VIX.FORMA S SIKUMIMAMI
   ;     WORK  : IN(I) - MAS.REKV-IND IN GLOB ( GLOB(@IN(1),@IN(2),...)
   ;             K -  LEVEL COUNTER
   ;             K2 - MAX.COL. IND (PROST.STR)
   ;             K1 - MIN.COL. IND
   ;---------------------------------------------------
   I $G(%GLOU)'["^L1PCPRM" S %SAY=" g""ec zwtdl oznd `p` " X %XMSGN
   F I=1:1:$L(SEDM,"*") S IN(I)=$P(SEDM,"*",I)
   S K=1,K1=1,K2=MAXMIUN+1,GLOB="^TREP($J",FIRSTS=0 K INO S PRITOG=0
   ;;;;;;
   S GLOB=GLOB_","""")"
   S GLOB=$Q(@GLOB) Q:GLOB=""  Q:$P(GLOB,",")'=("^TREP("_$J)
   D IND(GLOB)
FRM1 F I=1:1:$L(IND,",") S INO(I)=$P(IND,",",I),@IN(I)=INO(I)
   D:FIRSTS STRSHP D:'ONLYSIK PROST S K=$L(IND,",") D SIK S FIRSTS=0
   S GLOB=$Q(@GLOB) G:GLOB="" FORME G:$P(GLOB,",")'=("^TREP("_$J) FORME
   D IND(GLOB)
   F I=1:1:$L(IND,",") I $P(IND,",",I)'=INO(I) D  Q
   .F K=$L(IND,","):-1:I D STRSIK
   .I I'>MCT S FIRSTS=1
   F I=1:1:$L(IND,",") S @IN(I)=$P(IND,",",I)
   G FRM1
FORME F K=$L(IND,","):-1:0 D STRSIK
   Q
IND(GLOB) S IND=$P($P(GLOB,"(",2),")")
  N IND1,IND2,I S IND1=""
  F I=2:1:$L(IND,",") S IND2=$P(IND,",",I) S:$E(IND2)="""" IND2=$P(IND2,"""",2) S IND1=IND1_IND2_","
  S IND=$E(IND1,1,$L(IND1)-1)
  Q
PROST ;
 Q:ONLYSIK  N %STRING,A,INFL,JJ,JJ1
 I PRITOG D  S PRITOG=0
 .N IND S IND=$O(@%GLOU@(99999),-1) I IND,@%GLOU@(IND)'?1"#"."#" S %STRING="" D SAVST
PROST1 S %STRING=""
 F JJ=1:1:MAXMIUN S INFL=@IN(JJ),A=IN(JJ) D OUTFL
 S JJ1=0 S %STRING=%STRING_$G(@GLOB)
 D SAVST
 Q
SAVST S MONE=$O(@%GLOU@(999999),-1)+1 S @%GLOU@(MONE)=%STRING
 S ^TREPK($P)=MONE
 Q
SIK ; K - UR, LASTFN - STR. KODOV DLQ PECH, SUMFL - STR. SUM
 N ST,KK S ST=$G(@GLOB)
 F KK=0:1:K F JJ=1:1:COLG D
 .I $P(%L1PC("SIK"),"*",JJ) D
 ..S SUM(KK,JJ)=$G(SUM(KK,JJ))+$P(ST,"*",JJ)
 ..S SUM(KK,JJ,1)=$G(SUM(KK,JJ,1))+1
 F KK=1:1:K S INO(KK)=@IN(KK)
 Q
STRSHP ;
 N %STRING S %STRING="#############" D SAVST
 Q
STRSIK ;
 ;------------------- FORM ITOG STROKI DLQ PECHATI ( FROM "K" UR).
 Q:($P(SEDSM,"*",K)<1)&(K>0)  ;-- NET PR. SIK
 N %STRING,INFL,A,I,J,JJ,JJ1,JJJ,IND
 S %STRING=""
STRSIKA ;
 S JJ1=0 F JJ=K+1:1:$L(SEDSM,"*") I $P(SEDSM,"*",JJ)>0 S JJ1=JJ1+1
 ;-- JJ1=0 -> POSL. ITOG
 I ONLYSIK,'JJ1,PRITOG D  S PRITOG=0 S %STRING="" ;PUST STR. POSLE ITOGA (ONLYSIK)
 .N IND S IND=$O(@%GLOU@(99999),-1) I IND,@%GLOU@(IND)'?1"#"."#" S %STRING="" D SAVST
 S %STRING=""
 I 'ONLYSIK!(ONLYSIK&JJ1) D  S PRITOG=1 ;-- PREDITOG. STR.
 .F SP=1:1:FLDNUM S %STRING=%STRING_"===========*"
 .S %STRING=$E(%STRING,1,$L(%STRING)-1)
 .D SAVST
 ;
 S %STRING="" ;------ ITOG. STR
 F JJ=1:1:K S INFL=INO(JJ),A=IN(JJ) D OUTFL
 F JJ=$L(%STRING,"*"):1:FLDNUM-COLG S OUTFL=$TR($J("",16)," ","-") D SAVFL
 ;;I 'JJ1,ONLYSIK,$L(GLOB) G ESS
 I 'JJ1,ONLYSIK G ESS
 I $P(SEDM,"*",K)'="" D
 .S $P(%STRING,"*",FLDNUM-COLG-2)=$TR($J("",16)," ","-")
 .N A,D S A=$G(^rep(%REPN,0,$P(SEDM,"*",K))),D=$P(A,";",2)
 .S $P(%STRING,"*",FLDNUM-COLG-1)=$P(A,";")
 .S $P(%STRING,"*",FLDNUM-COLG)=$S(D["D"&($TR(INO(K),"./","")?5N.E):$$^%L1DC(INO(K),1),$G(MIUN1(K))["!":$$INV^%L1FRM(INO(K)),1:INO(K))
ESS ;
 I $D(^rep(%REPN,"SIX")) D ;-- PKUDA L SHURA SIKUMIM ( HORIZ )
 .N JJ,JJ1,ER F JJ=1:1:$L(^rep(%REPN,"FLD"),"*") Q:$E($P(^("FLD"),"*",JJ))="x"
 .S ER=0
 .F JJ1=JJ:1:$L(^rep(%REPN,"FLD"),"*") I $E($P($G(^("FLD0")),"*",JJ1))="-" S ER=1 Q
 .I 'ER,$D(^rep(%REPN,"SIX")) X ^("SIX") ;-- PKUDA L SHURA SIKUMIM ( HORIZ )
 ;
 N %STRING0 S %STRING0=%STRING
 S JJ1=0 F JJ=FLDNUM-COLG+1:1:FLDNUM D
 .S JJ1=JJ1+1
 .S %STRING=%STRING_$J($G(SUM(K,JJ1)),2,2)_"*"
 D SAVST
 ;
 I $P(SEDSM,"*",K)=2!($P(SEDSM,"*",K)=3) D  ;--- AVERAGE
 .S %STRING=%STRING0
 .S $P(%STRING,"*",FLDNUM-COLG-1)="rvenn"
 .S JJ1=0 F JJ=FLDNUM-COLG+1:1:FLDNUM D
 ..S JJ1=JJ1+1
 ..N COL S COL=1 I $G(SUM(K,JJ1,1)) S COL=SUM(K,JJ1,1)
 ..S %STRING=%STRING_$J($G(SUM(K,JJ1))/COL,2,2)_"*"
 .D SAVST
 ;
 F J=K:1:MAXMIUN K SUM(J)
 Q
 ;
OUTFL ;-- INFL --> OUTFL (FORM-E VIX. REKV IZ VX. V ZAVIS. OT ^rep(%REPN,0,A,..))
  ; ^rep(%REPN,0,A,"OUT")=<VRB>, -> INFL*F(INFL) ;; F(INFL)= X ^rep(%REPN,0,A,"M2") -> VRB
  ;-----------------------------------------------------------------------
  I INFL="" G OF1
  ;;I $L(INFL)>10,INFL'?1N.N S INFL=$E(INFL,11,20)
  N LL S LL=+$P($G(^rep(%REPN,0,A)),";",2),INFL=$$SPA^%L1FRM($E(INFL,$L(INFL)-LL+1,255))
  I $P($G(^rep(%REPN,0,A)),";",2)["D" D  Q
  .S OUTFL=INFL
  .I $TR(INFL,"/.","")?5N.E D
  ..I INFL'["."&(INFL'["/"),$L(INFL)=6 S OUTFL=$E(INFL,5,6)_"/"_$E(INFL,3,4)_"/"_$E(INFL,1,2)
  ..I INFL'["."&(INFL'["/"),$L(INFL)=8 S OUTFL=$E(INFL,7,8)_"/"_$E(INFL,3,4)_"/"_$E(INFL,1,2)
  ..I INFL'["."&(INFL'["/"),$L(INFL)=5 S OUTFL=$$^%L1DC(INFL,1)
  .D SAVFL
  ;
OF1 N DOT S DOT=$P($P($G(^rep(%REPN,0,A)),";",2),",",2)
  I DOT S OUTFL=$J(INFL,DOT,DOT)
  S OUTFL=INFL D SAVFL
  I $D(^rep(%REPN,0,A,"OUT")),$D(^rep(%REPN,0,A,"M2")) X ^("M2") S OUTFL=$TR($G(@^rep(%REPN,0,A,"OUT")),"*""(),","X'[] ") D SAVFL Q
  I $D(^rep(%REPN,0,A,"OUT")),$D(^rep(%REPN,0,A,"FILE")),$E(^("FILE"))'="+",INFL'="" D  Q
  .N FILE S FILE=^rep(%REPN,0,A,"FILE") S OUTFL=$TR($G(@FILE@(INFL)),"*""(),","X'[] ") D SAVFL
  Q
  ;
SAVFL S %STRING=%STRING_OUTFL_"*"
 Q
 ;
INIT ;
 S %L1PC("COD")=""
 F JJ=1:1 S A=$P(SEDM,"*",JJ) Q:A=""  S %L1PC("COD")=%L1PC("COD")_A_"*" I $D(^rep(%REPN,0,A,"OUT")) S %L1PC("COD")=%L1PC("COD")_^rep(%REPN,0,A,"OUT")_"*"
 S %L1PC("COD")=$E(%L1PC("COD"),1,$L(%L1PC("COD"))-1)
 S SEDFL=%L1PC("COD") ;---- SPISOK REKV DLQ PECH
 S FLDNUM=$L(%L1PC("COD"),"*") K SUM ; --- FLDNUM -- KOL REKV
 Q
 ;
