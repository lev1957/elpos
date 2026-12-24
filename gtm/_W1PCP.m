%W1PCP(JB,CURSORT) ; [ 23.12.26 10:15 ] [ 04.10.26 13:05 ] [ 17.09.26 11:16 ] 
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
 N (JB,%ARG,CURSORT,%REM,%REPN)
 K @$$^W4MAIN("TMPPROT")
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 N A,I,II,J,JJ,N,N1,SEDM,SEDSM,MCT,MCT2,COL0,COL01,OK,IN
 ;
 D PUT^%W1PRM("PCPEND",0)
 ;
 D GET^%W1PCIN(JB)
 ;
 I $G(%ARG("SIK")) S SIKUM=99
 I $G(%ARG("SIK"))=0 K SIKUM
 ;
 I '$D(%GLOU) S %GLOU=$$BG^%W1GLPRM_"""GLOUT"")"
 I '$D(%GLWORK) S %GLWORK=$$BG^%W1GLPRM_"""GLWORK"""
 ;
 ;;W "%GLOU="_%GLOU_"  %GLWORK="_%GLWORK
 ;
 K @%GLOU,@(%GLWORK_")") Q:'$G(MAXMIUN)
 ;
M1 N MIUN1 S J=0 F I=1:1:MAXMIUN D
  .S J=J+1 S MIUN1(+MIUN(I))=$G(MIUN(I))
M2 .I $P($G(@$$^%W1GLREP@("FLD0")),"*",J)="-" S J=J+1 G M2
 ;
 I $G(SIKUM)=99 S ONLYSIK=1
 F I=1:1:MAXMIUN D
 .S A=$P(%L1PC("FLD"),"*",I)
 .N MEA S MEA=$G(@("ME"_A))
 .S:MEA?.P @("ME"_A_"=0")
 .I MEA?1"S"1N.N D
 ..N SET S SET=$E(MEA,2,200) Q:SET=""
 ..Q:$D(@$$^W4GL("P1SET")@(SET))<9
 ..M @("ME"_A)@("SET")=@$$^W4GL("P1SET")@(SET)
 .S:$G(@("AD"_A))?.P @("AD"_A_"=$TR($J("""",$P($G(@$$^%W1GLREP@(0,A)),"";"",2)),"" "",9)")
 ;
 I $L($G(%FLDMIN)) F I=1:1:$L(%FLDMIN,"*") D
 .S A=$P(%FLDMIN,"*",I)
 .S:$G(@("ME"_A))?.P @("ME"_A_"=0")
 .S:$G(@("AD"_A))?.P @("AD"_A_"=$TR($J("""",$P($G(@$$^%W1GLREP@(0,A)),"";"",2)),"" "",9)")
 ;
11 ;
 ; --------------- CHECK FOR DFLT ( MIUN - POSLEDN )
 S N="" F  S N=$O(SIK(N)) Q:N=""  I $G(SIK(N)),$G(MIUN(N)) S SIK(N)=MIUN(N)
 ;
 ; ------------------------- SEDM -  PERESORT SPISOK PR. REKV.
 ; ------------------------- SEDSM - PERESORT SPISOK PRIZ. SIK.
 S SEDM=%L1PC("FLD"),SEDSM=""
 ;
 F JJ=1:1:MAXMIUN D
 .S A=$P(%L1PC("FLD"),"*",JJ)
 .S $P(SEDM,"*",MIUN(JJ))=A
 .S $P(SEDSM,"*",MIUN(JJ))=$S(+$G(SIK(JJ))=0:0,1:1)
 ;
 S N="" F  S N=$O(CT(N)) Q:N=""  D
 .I $G(CT(N))=1 D  Q
 ..S N1="" F  S N1=$O(CT(N1)) Q:N1=""  I $G(MIUN(N1)),MIUN(N1)<MIUN(N) S CT(N1)=1
 .I $G(CT(N))=2 D  Q
 ..S N1="" F  S N1=$O(CT(N1)) Q:N1=""  I $G(MIUN(N1)),MIUN(N1)<MIUN(N),CT(N1)'=1 S CT(N1)=2
 ;
 S MCT=0,MCT2=0 F I=1:1:MAXMIUN D
 .S:$G(CT(I))=1 MCT=MCT+1
 .S:$G(CT(I))=1!($G(CT(I))=2) MCT2=MCT2+1
 ;
 S J=0 F JJ=1:1:MCT S A=$P(SEDM,"*",JJ) Q:A=""  D
 .S J=J+1 I $D(@$$^%W1GLREP@(0,A,"OUT")) S J=J+1
 ;
 S COL0=J ;---------- COL REKV V.SHAP
 S @$$^%W1GLPRM@("COL0")=COL0
 ;
 S J=0 F JJ=1:1:MCT2 S A=$P(SEDM,"*",JJ) Q:A=""  D
 .S J=J+1 I $D(@$$^%W1GLREP@(0,A,"OUT")) S J=J+1
 S COL01=J ;---------- COL. REKV V+NIJ SHAP
 S @$$^%W1GLPRM@("COL01")=COL01
 ;
VVV D INIT Q:$D(%L1PCSND)
 D MIUN G:$G(OK)=9 END
VVV1 D FORM
 K @$$^%W1GLPRM@("GLBASE")
 M @$$^%W1GLPRM@("GLBASE")=@$$^%W1GLPRM@("GLOUT")
 D PUT^%W1PRM("PCPEND",1) D KILL^%W1PRM("PCPDAT")
END Q
 ;
 ;
MIUN N A,A1,IN,%IND,K,K1,K2,I,JJ1,GLO,GLOB,OK,ST,%NMB ;
   ;---- INPUT: GLOB1 - START, GLOB2 - FINISH
   ;           @$$^%W1GLREP@("US" - PROGR. FOR FIELDS DEFINING
   ;
   ;------------------------------------------
   ;
   S GLOB1=$$RPL^%L1FRM(GLOB1,"|M|","|$$^W3MAIN|")
   S GLOB2=$$RPL^%L1FRM(GLOB2,"|M|","|$$^W3MAIN|")
 ;
   N A,A1,A2,%NMB,%IND,%INDOLD,K1,K2,GLOB,GLOBL,GLOBN,I,JJ,JJ1,IN
   N %MEIN,%ADIN,%MEINV,%ADINV,%PRTIME
   ; 
   I $D(@$$^%W1GLREP@("MIUN","PROG"))#2,$G(^("PROG"))'?.P D @^("PROG") Q:$G(%L1PC("CONTINUE"))="NO" ;;- 06/08/26 --> COMMENT
   ;
   N SUGMSL S SUGMSL=$$GETP^%W1PRM("SUGMSL")
   ;;S ^AA("W1PC1","SUGMSL")=SUGMSL
   I $E(GLOB1,$L(GLOB1))=")" S GLOB1=$E(GLOB1,1,$L(GLOB1)-1)
   S %IND=$P($P(GLOB2,GLOB1,2),")")
   I $E(%IND)?1P S %IND=$E(%IND,2,255)
   S K1=$L(GLOB1,","),K2=$L(GLOB2,","),GLOB=GLOB1
   I GLOB1["(" S K1=K1+1
   S JJ1=0 F I=K1:1:$L(%IND,",")+K1-1 D
   .S JJ1=JJ1+1 S:$E($P(%IND,",",JJ1))'="""" IN(I)=$P(%IND,",",JJ1)
   S K=K1
LP  S %NMB=0
    I '$D(@("ME"_IN(K))@("SET")),+$G(@("ME"_IN(K)))=$G(@("ME"_IN(K)))!($G(@("ME"_IN(K)))=""),+$G(@("AD"_IN(K)))=$G(@("AD"_IN(K))) S %NMB=1
    ;;W "IN(K)="_IN(K),!
LP0 S @IN(K)=$S(%NMB:$G(@("ME"_IN(K))),1:"")
    I $G(@IN(K)),@IN(K)'=+@IN(K) S %NMB=0
    S IN=IN(K)
    ; 
    I $G(PRTN)="" S PRTN=$$^%W1JB
    S GLOBN=GLOB
    I GLOBN["]" S GLOBN=$P(GLOBN,"]",2)
    I GLOBN["|" S GLOBN=$P(GLOBN,"|",3)
    ;;I $G(@IN)="" S @IN=" - "
    I GLOBN["(" S GLOBL=GLOB_","""")",GLOB=GLOB_","_IN_")"
    E  S GLOBL=GLOB_"("""")",GLOB=GLOB_"("_IN_")"
    I $O(@GLOBL,-1)'="",$O(@GLOBL,-1)'?."-"1N.N.".".N S %NMB=0
    I @IN(K)'="" S @IN(K)=$ZP(@GLOB)
LP1 ;
    ;
    S @IN(K)=$O(@GLOB) S OK=1
    ;
    S %MEIN="ME"_IN(K),%ADIN="AD"_IN(K)
    S %MEINV=$G(@%MEIN),%ADINV=$G(@%ADIN)
    S %PRTIME=0 I $$TIME(%MEINV,%ADINV) S %PRTIME=1
    ;
    I @IN(K)'="" D  G:'OK LP1
    .N A,%INDOLD S A=$G(@IN(K))
    . 
    .I $P($G(@$$^%W1GLREP@(0,IN(K))),";",2)["D" D
    ..I $TR(A,"/.","")'?5N.E Q
    ..I A["/"!(A[".") S A=$$^%L1DC(A,3) Q
    ..S A=$$^%L1DC(A,4)
    . 
    .N REPDAYS S REPDAYS=$$GETP^%W1PRM("REPDAYS")
    .I $P($G(@$$^%W1GLREP@(0,IN(K))),";",2)["D",REPDAYS D  Q:$G(OK)=0
    ..N A1 S A1=$$^%L1DC(A,8)
    ..I $E(REPDAYS,A1)=0 S OK=0
    .
    .D  Q:$G(OK)=0
    ..N DLVREP,W1PCHZM S DLVREP=$$GETP^%W1PRM("DLVREP") Q:'DLVREP  Q:'SUGMSL
    ..I DLVREP,IN(K)="HZM",$G(@IN(K)) D
    ...S W1PCHZM=@IN(K)
    ...D
    ....N NMB S NMB=$$NMB^W4HZMST(W1PCHZM)
    ....I '(SUGMSL\8#2),NMB=$$MPLK^W4MPCHZ()!(NMB=$$COUPLK^W4MPCHZ) S OK=0 Q
    ....I '(SUGMSL\4#2),$$^W4HZMH(W1PCHZM) S OK=0 Q
    ....I '(SUGMSL\2#2),$$HZM^W4MSL(W1PCHZM),'$$TAKEAWAY^W4HZMST(W1PCHZM) S OK=0 Q
    ....I '(SUGMSL#2),$$TAKEAWAY^W4HZMST(W1PCHZM) S OK=0 Q
    ...;;S ^AA("W1PC1",W1PCHZM)=OK
    .
    .I A'=+A S %NMB=0
    .N A1 S A1=A I IN(K)["PAR"!(IN(K)["PRT"),$E(A,1,2)="A-" S A1=$P(A,"-",2)
    .I $L(A1),$D(@%MEIN@("SET"))>9,'$D(@%MEIN@("SET",A1)) S OK=0 Q
    .I $L(A1),$D(@%MEIN@("SET"))>9,$D(@%MEIN@("SET",A1)) G LP2
    .I %MEINV'="",'%PRTIME I A<%MEINV S OK=0 Q
    .I %ADINV'="",'%PRTIME I A>%ADINV S OK=$S(%NMB:2,1:0) Q
    .;;S ^AA("MEIN",K)=%MEIN,^AA("ADIN",K)=%ADIN
    .;;S ^AA("MEINV",K)=%MEINV,^AA("ADINV",K)=%ADINV,^AA("A",K)=A
    .I %PRTIME S OK=$$VIBTIME(%MEINV,%ADINV,A) I 'OK Q
LP2 .I $D(@$$^%W1GLREP@("US",$L(GLOB,","))) D  Q:OK'=1
    ..N JJ F JJ=1:1:20 S @("x"_JJ)=""
    ..X @$$^%W1GLREP@("US",$L(GLOB,",")) ; -------- PROG !!!!!!!!!!!!
    .
    .I $L(GLOB,",")=$L(GLOB2,",") D  Q:OK'=1
    ..N %IND
    ..F II=1:1:MAXMIUN S %IND="@$P(SEDM,""*"","_II_")" I $D(@%IND)#2 S %INDOLD(II)=@%IND
    ..S GLO=%GLWORK_","
    ..
    ..F II=1:1:MAXMIUN S %IND="@$P(SEDM,""*"","_II_")" D
    ...N FLD S FLD=$P(SEDM,"*",II) S:FLD="" FLD=" "
    ...N LL S LL=$P($G(@$$^%W1GLREP@(0,FLD)),";",2)
    ...S:$G(@%IND)="" @%IND=" - " S @%IND=$TR(@%IND,",*""()"," X'[]")
    ...S @%IND=$E(@%IND,1,128)
    ...I $L(FLD),LL["D",@%IND["/"!(@%IND[".") S @%IND=$$^%L1DC(@%IND,3)
    ...F JJ=1:1 Q:'$D(MIUN(JJ))  Q:+MIUN(JJ)=II
    ...I $D(MIUN(JJ)),MIUN(JJ)["!",$L($$FILE(FLD)) D
    ....S A=$$OUFL($$FILE(FLD),$G(@FLD))
    ....S A=$E(A,$L(A)-9,$L(A))
    ....S A1="" F JJ=1:1:10 S A1=$E(A,JJ)_A1
    ....S A1=A1_$J("",10-$L(A1))_$J(@FLD,+LL)
    ....S @%IND=A1 S:@%IND="" @%IND="          "
    ...S:@%IND="" @%IND="          "
    ...S GLO=GLO_""""_$G(@%IND)_"""," ; --- WAS _%IND
    ..S GLO=$E(GLO,1,$L(GLO)-1)_")"
    ..S %SRKM=0 F JJ=1:1:COLGM I $G(@("MEx"_JJ))!$G(@("ADx"_JJ)) S %SRKM=1 Q
    ..S OK=1 I %SRKM D  ;---------- HITUHIM NOSAFIM
    ...F JJ=1:1:COLGM S A1=$G(@("x"_JJ)) D
    ....I '$$DAT(A1),A1["." S A1=$J(A1,2,2)
    ....I $L(A1)>16 Q
    ....I '$$DAT(A1) D
    .....I $G(@("MEx"_JJ))'="",A1<@("MEx"_JJ) S OK=0 Q
    .....I $G(@("ADx"_JJ))'="",A1>@("ADx"_JJ) S OK=0 Q
    ....I $$DAT(A1),$$DAT($G(@("MEx"_JJ))),$$DAT($G(@("ADx"_JJ))) D
    .....I $G(@("MEx"_JJ))'="",$$^%L1DC(A1,3)<$$^%L1DC(@("MEx"_JJ),3) S OK=0 Q
    .....I $G(@("ADx"_JJ))'="",$$^%L1DC(A1,3)>$$^%L1DC(@("ADx"_JJ),3) S OK=0 Q
    ..Q:'OK
    ..S ST="" S:'$D(@GLO) @GLO=""
    ..;
    ..F JJ=1:1:COLG D
    ...S A1=$G(@$P(%L1PC("FLD"),"*",MAXMIUN+JJ)); -- xJJ
    ...N %W1PCPMAM S %W1PCMAM=$$MAM(GLO)
    ...;;I $P($G(%L1PC("MAM")),"*",JJ),%W1PCMAM'<0 S A1=$J(A1*100/(100+%W1PCMAM),2,2) ; *** 04.10.22
    ...S $P(@GLO,"*",JJ)=$S($P(%L1PC("SIK"),"*",JJ):$P($G(@GLO),"*",JJ)+A1,1:A1)
    ..F II=1:1:MAXMIUN S %IND="@$P(SEDM,""*"","_II_")" I $D(%INDOLD(II))#2 S @%IND=%INDOLD(II)
    ..K %INDOLD
    ;
    I @IN(K)=""!(OK=2) S K=$O(IN(K),-1) G:K<K1 EMIUN S GLOB=$P(GLOB,",",1,$L(GLOB,",")-1)_")" G LP1
    ;
    S K=$O(IN(K)) I K="" S K=$O(IN(K),-1) G LP1
    S GLOB=$E(GLOB,1,$L(GLOB)-1) G LP
EMIUN ;
  Q
  ;
  ;
FORM N I,IN,IND,K,K1,K2,LEVELBG,FIRSTS,GLOB,GLOBO,PRITOG,%STRING ;
   ;---- INPUT : @%GLWORK,SEDM - OTSORT. FILE
   ;     OUTPUT: @%GLOU,... - VIX.FORMA S SIKUMIMAMI
   ;     WORK  : IN(I) - MAS.REKV-IND IN GLOB ( GLOB(@IN(1),@IN(2),...)
   ;             K -  LEVEL COUNTER
   ;             K2 - MAX.COL. IND (PROST.STR)
   ;             K1 - MIN.COL. IND
   ;---------------------------------------------------
   F I=1:1:$L(SEDM,"*") S IN(I)=$P(SEDM,"*",I)
   S K=1,K1=1,K2=MAXMIUN+1,GLOB=%GLWORK,FIRSTS=0 K INO S PRITOG=0
   ;;;;;;
   S GLOB=GLOB_","""")"
   ;
   ;
   S GLOB=$Q(@GLOB) Q:GLOB=""  Q:$P(GLOB,",",1,2)'=%GLWORK
   D IND(GLOB)
FRM1 F I=1:1:$L(IND,",") S INO(I)=$P(IND,",",I),@IN(I)=INO(I)
   D:FIRSTS STRSHP
   ;
   D:'ONLYSIK PROST
   S K=$L(IND,",") D SIK S FIRSTS=0
   S GLOB=$Q(@GLOB) G:GLOB="" FORME G:$P(GLOB,",",1,2)'=%GLWORK FORME
   D IND(GLOB)
   F I=1:1:$L(IND,",") I $P(IND,",",I)'=INO(I) D  Q
   .F K=$L(IND,","):-1:I D STRSIK
   .I I'>MCT S FIRSTS=1
   F I=1:1:$L(IND,",") S @IN(I)=$P(IND,",",I)
   G FRM1
FORME F K=$L(IND,","):-1:0 D STRSIK
   Q
   ;
IND(GLOB) S IND=$P($P(GLOB,"(",2),")")
  N IND1,IND2,I S IND1=""
  F I=$L(%GLWORK,",")+1:1:$L(IND,",") D
  .S IND2=$P(IND,",",I) S:$E(IND2)="""" IND2=$P(IND2,"""",2)
  .S IND1=IND1_IND2_","
  S IND=$E(IND1,1,$L(IND1)-1)
  Q
  ;
PROST ;
 Q:ONLYSIK  N %STRING,A,INFL,OUTFL,JJ,JJ1
 I PRITOG D  S PRITOG=0
 .N IND S IND=$O(@%GLOU@(99999),-1)
 .I IND,@%GLOU@(IND)'?1"#"."#" S %STRING="" D SAVST
PROST1 S %STRING="" ;
 F JJ=1:1:MAXMIUN  S INFL=$G(@IN(JJ)),A=IN(JJ) D OUTFL
 ;;W "GLOB="_GLOB_" @GLOB="_$G(@GLOB),!; ***
 S JJ1=0 S %STRING=%STRING_$G(@GLOB)
 D SAVST
 Q
 ;
SAVST S MONE=$O(@%GLOU@(999999),-1)+1
 S @%GLOU@(MONE)=%STRING
 S @%GLOU=MONE
 Q
 ;
SIK ; K - UR, LASTFN - STR. KODOV DLQ PECH, SUMFL - STR. SUM
 N ST,KK,JJ S ST=$G(@GLOB)
 F KK=0:1:K F JJ=1:1:COLG D
 .I $P(%L1PC("SIK"),"*",JJ) S SUM(KK,JJ)=$G(SUM(KK,JJ))+$P(ST,"*",JJ)
 F KK=1:1:K S INO(KK)=@IN(KK)
 Q
 ;
STRSHP ;
 Q:$D(%W1PCP("EXP"))
 N %STRING S %STRING="#############" D SAVST
 Q
 ;
 ;
STRSIK ;
 ;------------------- FORM ITOG STROKI DLQ PECHATI ( FROM "K" UR).
 Q:$D(%W1PCP("EXP"))
 Q:($P(SEDSM,"*",K)'[1)&(K>0)  ;-- NET PR. SIK
 N %STRING,INFL,A,I,J,JJ,JJ1,JJJ,IND,SP
 S %STRING=""
STRSIKA ;
 S JJ1=0 F JJ=K+1:1:$L(SEDSM,"*") I $P(SEDSM,"*",JJ)>0 S JJ1=JJ1+1
 ;-- JJ1=0 -> POSL. ITOG
 I ONLYSIK,'JJ1,PRITOG D  S PRITOG=0 S %STRING="" ;--PUST STR. POSLE ITOGA (ONLYSIK)
 .N IND S IND=$O(@%GLOU@(99999),-1)
 .I IND,@%GLOU@(IND)'?1"#"."#" S %STRING="" D SAVST
 ;
 S %STRING=""
 ;
 I 'ONLYSIK!(ONLYSIK&JJ1) D  S PRITOG=1 ;-- PREDITOG. STR.
 .F SP=1:1:FLDNUM S %STRING=%STRING_"===========*"
 .S %STRING=$E(%STRING,1,$L(%STRING)-1)
 .D SAVST
 ;
 S %STRING="" ;------ ITOG. STR
 F JJ=1:1:K S INFL=INO(JJ),A=IN(JJ) D OUTFL
 F JJ=$L(%STRING,"*"):1:FLDNUM-COLG S OUTFL=$TR($J("",16)," ","-") D SAVFL
 I 'JJ1,ONLYSIK G ESS
 N SEDMK S SEDMK=$P(SEDM,"*",K)
 ;
 I SEDMK'="" D
 .S $P(%STRING,"*",FLDNUM-COLG-2)=$TR($J("",16)," ","-")
 .N A,D S A=$G(@$$^%W1GLREP@(0,SEDMK)),D=$P(A,";",2)
 .S $P(%STRING,"*",FLDNUM-COLG-1)=$P(A,";")
 .N ST S ST=$S(D["D"&($TR(INO(K),"./","")?5N.E):$$^%L1DC(INO(K),1),$G(MIUN1(K))["!":$$INV^%L1FRM(INO(K)),1:INO(K))
 .I $L($$FILE(SEDMK)),$L($G(INO(K))) D
 ..S OU=$$OUFL($$FILE(SEDMK),INO(K))
 ..S ST=OU_" "_ST
 .S $P(%STRING,"*",FLDNUM-COLG)=ST
ESS ;
 I $D(@$$^%W1GLREP@("SIX")) D ;-- PKUDA L SHURA SIKUMIM ( HORIZ )
 .N CMD S CMD=$G(^("SIX")) Q:CMD=""
 .N JJ,JJ1,ER
 .F JJ=1:1:$L(@$$^%W1GLREP@("FLD"),"*") Q:$E($P(^("FLD"),"*",JJ))="x"
 .S ER=0 N MSUM,M,MJ S M=0,MJ=0
 .F JJ1=JJ:1:$L(@$$^%W1GLREP@("FLD"),"*") D
 ..;;I $E($P($G(^("FLD0")),"*",JJ1))="-" S ER=1 Q
 ..S MJ=MJ+1
 ..I $E($P($G(^("FLD0")),"*",JJ1))="-" Q
 ..S M=M+1
 ..S M(MJ)=M
 .S CMD=$$CNVCMD(CMD)
 .;;S ^DEB("CMD")=CMD
 .X CMD
 ;
 S JJ1=0 F JJ=FLDNUM-COLG+1:1:FLDNUM D
 .S JJ1=JJ1+1 S %STRING=%STRING_$J($G(SUM(K,JJ1)),2,2)_"*"
 ;
 D SAVST F J=K:1:MAXMIUN K SUM(J)
 Q
 ;
 ;
OUTFL ;-- INFL --> OUTFL (FORM-E VIX. REKV IZ VX. V ZAVIS. OT @$$^%W1GLREP@(0,A,..))
  ; @$$^%W1GLREP@(0,A,"OUT")=<VRB>, -> INFL*F(INFL) ;; F(INFL)= X @$$^%W1GLREP@(0,A,"M2") -> VRB
  ;-----------------------------------------------------------------------
  I INFL="" G OF1
  ;
  N LL S LL=+$P($G(@$$^%W1GLREP@(0,A)),";",2)
  S INFL=$$SPA^%L1FRM($E(INFL,$L(INFL)-LL+1,255))
  ;
  I $P($G(@$$^%W1GLREP@(0,A)),";",2)["D" D  Q
  .S OUTFL=INFL
  .I $TR(INFL,"/.","")?5N.E D
  ..I INFL'["."&(INFL'["/"),$L(INFL)=6 S OUTFL=$E(INFL,5,6)_"/"_$E(INFL,3,4)_"/"_$E(INFL,1,2)
  ..I INFL'["."&(INFL'["/"),$L(INFL)=8 S OUTFL=$E(INFL,7,8)_"/"_$E(INFL,3,4)_"/"_$E(INFL,1,2)
  ..I INFL'["."&(INFL'["/"),$L(INFL)=5 S OUTFL=$$^%L1DC(INFL,1)
  .D SAVFL
  ;
OF1 N DOT S DOT=$P($P($G(@$$^%W1GLREP@(0,A)),";",2),",",2)
  I DOT S OUTFL=$J(INFL,DOT,DOT)
  S OUTFL=INFL D SAVFL
  ;
  N FLDOU S FLDOU=$G(@$$^%W1GLREP@(0,A,"OUT"))
  I $L(FLDOU),$D(@$$^%W1GLREP@(0,A,"M2")) X ^("M2") S OUTFL=$TR($G(@FLDOU),"*""(),","X'[] ") D SAVFL Q
  ;
  I $L(FLDOU),$L($$FILE(A)),INFL'="" D  Q
  .S OUTFL=$$OUFL($$FILE(A),INFL)
  .D SAVFL
  Q
  ;
SAVFL ;;W "%STRING="_%STRING_"  INFL="_$G(INFL)_"  OUTFL="_OUTFL,! H 1
 S %STRING=%STRING_OUTFL_"*"
 Q
 ;
INIT ;
 S %L1PC("COD")=""
 N JJ F JJ=1:1 S A=$P(SEDM,"*",JJ) Q:A=""  D
 .S %L1PC("COD")=%L1PC("COD")_A_"*"
 .I $D(@$$^%W1GLREP@(0,A,"OUT")) S %L1PC("COD")=%L1PC("COD")_@$$^%W1GLREP@(0,A,"OUT")_"*"
 ;
 S %L1PC("COD")=$E(%L1PC("COD"),1,$L(%L1PC("COD"))-1)
 S SEDFL=%L1PC("COD") ;---- SPISOK REKV DLQ PECH
 S FLDNUM=$L(%L1PC("COD"),"*") K SUM ; --- FLDNUM -- KOL REKV
 S @$$^%W1GLPRM@("COD")=SEDFL
 Q
 ;
FILE2W4(FL) ;
 I FL["^["!(FL["^|") Q FL
 N FL1,FL2
 S FL1=$P(FL,"(")
 S FL2=$P(FL,"(",2,20)
 I FL1["^" S FL1=$E(FL1,2,20)
 I FL2="" Q $$^W4GL(FL1)
 Q $$^W4GL(FL1)_"("_FL2
 ;
OUFL(FL0,FLD)
 N A,FL,FL00 I FL0="" Q ""
 S FL00=FL0
 ;
 I $E(FL00)="^" S FL00=$E(FL00,2,100)
 I $E(FL00)="|" S FL00=$P(FL00,"|",3,20)
 I $E(FL00)="[" S FL00=$P(FL00,"]",2,20)
 ;
 I $G(FLD)="" Q ""
 S FL=$$FILE2W4(FL0) I FL="" Q ""
 I FL00'="NAME" S A=$G(@FL@(FLD))
 I FL00="NAME" S A=$G(@FL@(FLD,1))
 I FL00="PAR" S A=$P(A,"**")
 I FL00="B1CLUB" S A=$P($G(@FL@(FLD,1)),"\",3)
 S A=$TR(A,",*""()"," X'[]")
 Q A
 ;
FILE(FLD) ;
 N FILE S FILE=$G(@$$^%W1GLREP@(0,FLD,"FILE"))
 I FILE["!" Q ""
 Q FILE
 ;
CNVCMD(CMD) ;
 N CMD1,POS,POS0,POS1,IND,IND1
 S CMD1="",POS0=1
CNVCMD1 ;
 S POS=$F(CMD,"(K,",POS0)
 I 'POS Q CMD1_$E(CMD,POS0,255)
 S POS1=$F(CMD,")",POS)
 S CMD1=CMD1_$E(CMD,POS0,POS-1)
 S IND=$E(CMD,POS,POS+4)
 S IND=$P(IND,")")
 S IND1=IND
 I IND,$D(M(IND)) S IND1=M(IND)
 S CMD1=CMD1_IND1_")"
 I 'POS1 Q CMD1
 S POS0=POS1
 G CNVCMD1
 ;
TIME(ME,AD)
 S ME=$$RPL^%L1FRM(ME,"%3A",":")
 S AD=$$RPL^%L1FRM(AD,"%3A",":")
 I $P(ME,":")>24!($P(ME,":",2)>60) Q 0
 I $P(AD,":")>24!($P(AD,":",2)>60) Q 0
 I ME?.N1N1":"2N Q 1
 I AD?.N1N1":"2N Q 1
 Q 0
 ;
VIBTIME(%MEINV,%ADINV,A) ; 
  ;;S ^AA("MEINV","TIME")=%MEINV,^AA("ADINV","TIME")=%ADINV,^AA("A","TIME")=A
  N %MEIN1,%ADIN1
  S %MEIN1=%MEINV*60+$P(%MEINV,":",2)
  S %ADIN1=%ADINV*60+$P(%ADINV,":",2)
  N %AT S %AT=A*60+$P(A,":",2)
  N %SHAAGV S %SHAAGV=$$SHAAZ^W4PRM I %SHAAGV'?1N.E S %SHAAGV=6
  I %MEIN1?1N.E,%MEIN1<%SHAAGV S %MEIN1=%MEIN1+(24*60)
  I %ADIN1?1N.E,%ADIN1<%SHAAGV S %ADIN1=%ADIN1+(24*60)
  I %AT?1N.E,%AT<%SHAAGV S %AT=%AT+(24*60)
  I %AT<%MEIN1!(%AT>%ADIN1) Q 0
  Q 1 
 ;
MAM(GLO) ; 
 ;;S ^AA("W1PCP-MAM","GLO")=GLO
 ;;S ^AA("W1PCP-MAM","MAXMIUN")=MAXMIUN
 ;;S ^AA("W1PCP-MAM","SEDM")=$G(SEDM)
 N A,MAM,IND S MAM=-1
 I '$$GETP^%W1PRM("PCLMAM") Q MAM
 ;
 N JJ F JJ=1:1:MAXMIUN D  Q:MAM'<0
 .S A=$P($G(SEDM),"*",JJ)
 .I A["DAT"!(A["TRH") D
 ..S IND=$$^%L1IND(GLO,JJ+2)
 ..I IND'?5N,IND'?2N1"."2N1"."2N.E,IND'?2N1"/"2N1"/"2N.E,IND'?6N Q
 ..S IND=$$^%L1DC(IND,3)
 ..S MAM=$$MAMD^W4L(IND)
 ;
 I MAM<0,$G(@$$^%W1GLPRM@("VAL","METRH")) D
 .N DD S DD=^("METRH"),MAM=$$MAMD^W4L(DD)
 ;
 I MAM<0,$G(@$$^%W1GLPRM@("VAL","MEDAT")) D
 .N DD S DD=^("MEDAT"),MAM=$$MAMD^W4L(DD)
 Q MAM 
 ;
 ;
DAT(A) ;  
 I $G(A)="" Q 0  
 I A?2N1"."2N1"."2N Q 1  
 I A?2N1"/"2N1"/"2N Q 1  
 I A?2N1"."2N1"."4N Q 1  
 I A?2N1"/"2N1"/"4N Q 1  
 Q 0 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

