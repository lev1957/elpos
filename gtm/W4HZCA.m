W4HZCA ; [ 25.11.26 14:55 ] [ 18.11.26 10:49 ] [ 14.05.26 12:26 ] 
 ;-- DOCH CA LEFI HAZMANOT
 N (JB,%ARG,%REM)
 Q:$G(%ARG("SHOW"))=0
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 D ^W4IN
 D ^%W1ARG
 I '$G(MESUM),'$G(ADSUM) S MESUM=-99999,ADSUM=99999
 S MEHZM="",ADHZM=999999999
 ;
 ;;S DAT1=MEDAT
 ;;S DAT2=ADDAT
 ;
 D GET
 ;
 S %SCRN=$$SCRN
 S SUGM1=""
 D PCPRM^W4DMANY(%SCRN)
 ;
 K @$$^W4MAIN("VRM")
 K @$$^W4MAIN("TMPREPB")
 D KILL^%W1PRM("CURSORT")
 Q
 ;
 ;
GET ;
 N (JB,%ARG,%REM,SCA,SCAH,SCAP,SISR,SISRH,SVIZA,SVIZAH,SDIN,SDINH,SAE,SAEH,SALP,SALPH,SKK,SKKH,SFI,SFIH,SHUM,SHUMH,DAT1,DAT2,MEHZM,ADHZM,MESUM,ADSUM,SUGM,SUGCA,NCA,SUGASR,PRSUMDAT)
 ;
 K @$$^W4MAIN("VRM")
 ;
 M V=@$$^W4GL("W4SLK") 
 ;
 S V1(0)="il`xyi"
 S V1(1)="xiih"
 S V1(2)="wlc"
 S V1(3)="iciin"
 S V1(4)="orhp"
 ;
 S (SISR,SVIZA,SDIN,SAE,SALP,SKK,SFI)=0
 K SHUM,SHUMH
 ;
 S DT1=$$^%L1DC(DAT1,3),DT2=$$^%L1DC(DAT2,3)
 ;
 N TMPREP S TMPREP=$$^W4MAIN("TMPREP")
 K @$$^W4MAIN("TMPREPB")
 D KILL^%W1PRM("CURSORT")
 K @TMPREP
 ;
 I '$G(SUGM)!($G(SUGM)=1) D FRMHZ(DT1,DT2),FRMHMK(DT1,DT2)
 I '$G(SUGM)!($G(SUGM)=2) D FRMCB(DT1,DT2)
 ;
 ;
 S I=0
 F DT=DT1:1:DT2 D
 .S SUMD=0,PR=0
 .N VD F VD="HZ","CB","HMK" D
 ..S N="" F  S N=$O(@$$^W4MAIN("VRM")@(DT,VD,N)) Q:N=""  D
 ...S A=$G(^(N))
 ...S I=I+1,PR=1
 ...S @$$^W4MAIN("TMPREP")@("G",I)=A
 ...S SUMD=SUMD+$P(A,"\",8)
 .Q:'PR  Q:'$G(PRSUMDAT)
 .N J S A="" F J=1:1:7 S A=A_$TR($J("",10)," ","-")_"\"
 .S A=A_"<B>"_$J(SUMD,2)
 .S I=I+1,@$$^W4MAIN("TMPREP")@("G",I)=A
 .S I=I+1,@$$^W4MAIN("TMPREP")@("G",I)=""
 ;
 S J=0,SCA=0
 F I="SISR","SVIZA","SDIN","SAE","SALP","SKK","SFI" D
 .;;I I="SKK",$$PAPJ^W4PRM Q
 .S J=$$IND(I)
 .S @I=$J($G(SHUM(J)),2,2),SCA=SCA+$G(SHUM(J))
 ;
 S J=0,SCAH=0,SCAP=0
 F I="SISRH","SVIZAH","SDINH","SAEH","SALPH","SKKH","SFIH" D
 .;;I I="SKKH",$$PAPJ^W4PRM Q
 .S J=$$INDH(I)
 .S @I=$J($G(SHUMH(J)),2,2),SCAH=SCAH+$G(SHUMH(J))
 ;
 S SCAP=$J(SCA-SCAH,2,2)
 ;;K @$$^W4MAIN("VRM")
 Q
 ;
 ;
CHKPRM(STAM) ;
 D PUT^%W3DEB("W4HZCA-CHKPRM","ADHZM=ADHZM & DAT1=DAT1 & DAT2=DAT2")
 I '$$DATVLD(DAT1) Q "0;DATENOTVALID;;DAT1ID"_$$DATVLD(DAT1)
 I '$$DATVLD(DAT2) Q "0;DATENOTVALID;;DAT2ID"_$$DATVLD(DAT2)
 I $$^%L1DC(DAT2,3)<$$^%L1DC(DAT1,3) Q "0;RANGENOTVALID;;DAT1IDdd"
 ;;I MESUM>ADSUM Q "0;RANGENOTVALID;;MESUM"
 I $G(MEHZM),MEHZM>ADHZM Q "0;RANGENOTVALID;;MEHZM"
 Q 1
 ;
DATVLD(DAT) ;
 Q $$DATVLD^W4REPSCR(DAT)
 ;
SCRN(STAM) ;
 Q "W4HZCA"
 ;
 ;
TR ;
 N A S A=$G(@$$^W4MAIN("TMPREP")@("G",BG))
 N HZ S HZ=$P(A,"\",3) Q:'HZ
 W " style=""cursor:pointer;color:black"
 I A["--\--" W ";font-weight:bold;font-size:"_$$^W3FSZ(11)
 I A'["--\--" W ";font-size:"_$$^W3FSZ(11)
 W """"
 N SUGM S SUGM=$P(A,"\",2)
 I SUGM="dpnfd" W " onClick=""ShowOrder('"_HZ_"','ifr')"""
 I SUGM="dlaw" W " onClick=""ShowReceipt('"_HZ_"','','ifr')"""
 I SUGM="dlaw/qn zipeayg" W " onClick=""ShowArmInvoice('"_HZ_"HMK','','ifr')"""
 Q
 ;
 ;
GTRGTD(DOCH) ;
 I $D(@$$^W4MAIN("TMPREP")@("GTR"))#2 D
 .S @$$^W4MAIN("TMPREP")@("GTR")=$G(@$$^W4REPSCR@("W4HZCA","GTR"))
 M @$$^W4MAIN("TMPREP")@("GTD")=@$$^W4REPSCR@("W4HZCA","GTD")
 Q
 ;
FRMHZ(DT1,DT2) ;
 N HZ,DAT,N1,TRH,SHAA,ISKA,CA,SUM,SUG,I
 S I=0
 S HZ="" F DT=DT1:1:DT2 I $D(@$$^W4GL("P1H")@(DT)) D
 .S HZ=MEHZM-1 F  S HZ=$O(@$$^W4GL("P1H")@(DT,HZ)) Q:HZ=""  Q:ADHZM&(HZ>ADHZM)  D
 ..I $D(@$$^W4ORD@(HZ,"CB","V")) D
 ...S DAT=$P($G(@$$^W4ORD@(HZ,"CB")),"\",7)
 ...I DAT'?5N1"."1N.N D
 ....N DATCB S DATCB=$$DATCB^W4HZMST(HZ)
 ....S DAT=$$^%L1DC($P(DATCB,"  "),3)_","_($P(DATCB,"  ",2)*3600+($P($P(DATCB,"  ",2),":",2)*60))
 ...
 ...S N1="" F  S N1=$O(@$$^W4ORD@(HZ,"CB","V",N1)) Q:N1=""  D
 ....S A=$G(^(N1))
 ....I $$GIFT^W4VT(A) Q
 ....;;I $$PAPJ^W4PRM,$P(A,"*")=("$V"_$$GFC^W4VT) Q
 ....S TRH=$$^%L1DC(DAT,1),SHAA=$$T^%L1TIME($P(DAT,",",2))
 ....S ISKA=$P(A,"*",3)
 ....S CA=$$SPA^%L1FRM($P(A,"*",2)),SUM=$P(A,"*",7)
 ....I $G(SUGASR)=1,CA'?1N.N!($L(CA)<5) Q 
 ....I $G(SUGASR)=2,CA?1N.N,$L(CA)>5 Q 
 ....I '$$SUGCA($G(SUGCA),A) Q
 ....I $G(NCA),'$$^W4SRCCA(HZ,NCA) Q 
 ....Q:'SUM  Q:SUM<MESUM  Q:ADSUM&(SUM>ADSUM)
 ....S SUG=$$SUGC(A)
 ....I $G(%ARG("SOLEK")),SUG'=%ARG("SOLEK") Q
 ....I $L(SUG) D
 .....S SHUM(SUG)=$G(SHUM(SUG))+SUM
 .....I 'CA S SHUMH(SUG)=$G(SHUMH(SUG))+SUM
 ....S SUG1=$$SUG1(A)
 ....S ASM=$$ASM(A)
 ....S I=I+1
 ....S @$$^W4MAIN("VRM")@(DT,"HZ",I)=TRH_"\dpnfd\"_HZ_"\"_ISKA_"\"_$$LAST4(CA)_"\"_ASM_"\"_SUG1_"\"_SUM
 Q
 ;
 ;
FRMCB(DT1,DT2)
 N CB,GLCB,CUST,DAT,DT,ISKA,CA,SUM,SUG,SUG1,STRING,I
 S GLCB=$$^W4GL("KLIN")_"(""CB"")"
 N CUST S I=0
 ;
 S CB="" F  S CB=$O(@GLCB@(CB)) Q:CB=""  D
 .S CUST=$G(^(CB)) Q:CUST=""
 .S STRING=CUST
 .N GLCBV S GLCBV=$$GLCBV^W4LCBCR(CB)
 .I '$D(@GLCBV) Q
 .S DAT=$$DAT^W4LCBCR(CB)
 .S DT=$$^%L1DC(DAT,4)
 .I DT<DT1!(DT>DT2) Q
 .
 .I $D(@GLCBV)=1 D 
 ..S ISKA=$$NOMISKA^W4LCBCR(CB)
 ..S CA=$$CANMB^W4LCBCR(CB)
 ..S SUM=$$CA^W4LCBCR(CB)
 ..I SUM<MESUM!(SUM>ADSUM) Q
 ..N A S A=$G(@$$GLCBV^W4LCBCR(CB))
 ..I '$$SUGCA(SUGCA,A) Q
 ..S SUG=$$SUGC(A)
 ..I $G(%ARG("SOLEK")),SUG'=%ARG("SOLEK") Q
 ..S SUG1=$$SUG1(A)
 ..I $L(SUG) S SHUM(SUG)=$G(SHUM(SUG))+SUM
 ..S ASM=$$ASM(A)
 ..S I=I+1
 ..S @$$^W4MAIN("VRM")@(DT,"CB",I)=$$^%L1DC(DAT,1)_"\dlaw\"_CB_"\"_ISKA_"\"_$$LAST4(CA)_"\"_SUG1_"\"_SUM
 .
 .I $D(@GLCBV)>9 D 
 ..N K F K=1:1 Q:'$D(@GLCBV@(K))  D
 ...S ISKA=$$NOMISKA^W4LCBCR(CB,K)
 ...S CA=$$CANMB^W4LCBCR(CB,K)
 ...I $G(NCA),$E(CA,$L(CA)-$L(NCA)+1,$L(CA))'=NCA Q
 ...S SUM=$$CA^W4LCBCR(CB,K)
 ...I SUM<MESUM!(SUM>ADSUM) Q
 ...N A S A=$G(@GLCBV@(K))
 ...I '$$SUGCA(SUGCA,A) Q
 ...S SUG=$$SUGC(A)
 ...I $G(%ARG("SOLEK")),SUG'=%ARG("SOLEK") Q
 ...S SUG1=$$SUG1(A)
 ...I $L(SUG) S SHUM(SUG)=$G(SHUM(SUG))+SUM
 ...S ASM=$$ASM(A)
 ...S I=I+1
 ...S @$$^W4MAIN("VRM")@(DT,"CB",I)=$$^%L1DC(DAT,1)_"\dlaw\"_CB_"\"_ISKA_"\"_$$LAST4(CA)_"\"_ASM_"\"_SUG1_"\"_SUM
 Q
 ;
 ;
FRMHMK(DT1,DT2) ;
 N HMK,GLHMK,CUST,DAT,DT,ISKA,NOMDOC,CA,SUM,SUG,SUG1,STRING,I,%ARG
 S GLHMK=$$^W4GL("KLIN")_"(""HMK"")"
 N CUST S I=0
 ;
 S HMK="" F  S HMK=$O(@GLHMK@(HMK)) Q:HMK=""  D
 .S CUST=$G(^(HMK)) Q:CUST=""
 .I CUST["W" D
 ..S STRING=$P(CUST,"W")
 ..S %ARG("VD")="HMKI"
 ..S NOMDOC=$P(CUST,"W",2)
 ..S DAT=$$DAT^W4DOC(NOMDOC)
 ..S DT=$$^%L1DC(DAT,3)
 .I CUST'["W" D
 ..S STRING=CUST
 ..S %ARG("VD")="HMK"
 ..S DAT=$$DAT^W4LCBCR(HMK)
 ..S DT=$$^%L1DC(DAT,4)
 .I DT<DT1!(DT>DT2) Q
 .N A S A=$G(@$$GLCBV^W4LCBCR(HMK)) Q:A?.P
 .S SUG=$$SUGC(A)
 .S ISKA=$$NOMISKA^W4LCBCR(HMK)
 .;;I $L(ISKA,"-")>2 S ISKA=$P(ISKA,"-",2,3)
 .S CA=$$CANMB^W4LCBCR(HMK)
 .I $G(NCA),$E(CA,$L(CA)-$L(NCA)+1,$L(CA))'=NCA Q
 .I '$$SUGCA(SUGCA,A) Q
 .S SUM=$$CA^W4LCBCR(HMK)
 .I SUM<MESUM!(SUM>ADSUM) Q
 .I $L(SUG) D
 ..S SHUM(SUG)=$G(SHUM(SUG))+SUM
 .S SUG1=$$SUG1(A)
 .S ASM=$$ASM(A)
 .S I=I+1
 .S @$$^W4MAIN("VRM")@(DT,"HMK",I)=$$^%L1DC(DAT,1)_"\dlaw/qn zipeayg\"_HMK_"\"_ISKA_"\"_$$LAST4(CA)_"\"_ASM_"\"_SUG1_"\"_SUM
 Q
 ;
SUGCA(SUGCA,A) ;
 S SUGCA=$G(SUGCA)
 S A=$G(A)
 I SUGCA=""!(A="") Q 1
 I SUGCA=9 Q 1
 I SUGCA=$E(A,119) Q 1
 Q 0
 ;
SUG1(A) 
 N SUG1 S SUG1=""
 I $$SUGC(A),$D(V($$SUGC(A))) S SUG1=V($$SUGC(A))
 N KIND S KIND=$E(A,119)
 I KIND?1N,$D(V1(KIND)) S SUG1=V1(KIND)_" "_SUG1
 Q SUG1
 ;
SUGC(A) ;
 Q $E(A,3)
 ;
ASM(A) ; 
 N ASM S ASM=$P(A,"*",12) 
 I 'ASM S ASM=" "
 Q ASM 
 ;
IND(I) ; 
 I I="SISR" Q 1
 I I="SVIZA" Q 2
 I I="SDIN" Q 3
 I I="SAE" Q 4
 I I="SALP" Q 6
 I I="SKK" Q 7
 I I="SFI" Q 9
 Q 0
 ;
INDH(I) ; 
 I I="SISRH" Q 1
 I I="SVIZAH" Q 2
 I I="SDINH" Q 3
 I I="SAEH" Q 4
 I I="SALPH" Q 6
 I I="SKKH" Q 7
 I I="SFIH" Q 9
 Q 0
 ;
LAST4(CA) ; 
 I CA?1N.N,$L(CA)>3 Q "..."_$E(CA,$L(CA)-3,$L(CA))
 Q CA 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
