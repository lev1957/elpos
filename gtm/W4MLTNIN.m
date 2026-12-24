W4MLTNIN ; DOCH HACHNASOT MLAY [ 23.03.16 09:03 ] [ 22.03.16 19:02 ] [ 21.03.16 13:12 ] 
 N (JB,%ARG,%REM)
 S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ERWB^%L1X"
 Q:'$G(JB)
 D ^W4IN K %L1PC S SHL=""
 ;
 K %L1PC
 S %REPN="MLTNIN"
 S %REPN("DAT","NM")=$$TV^%W1DICT($$^%W1LNG,"DATE")
 S %REPN("PRTN")=$$^%W1JB
 ;
 K @$$^%W1GLPRM
 M @$$^%W1GLPRM@("REPN")=%REPN
 S @$$^%W1GLREP@("MIUN","PROG")="GET^W4MLTNIN"
 Q
 ;
 ;
GET ;
 N VD,SPK,LKH,DT,N,GLML,GLMLY,GLSP,GLINP,HZM,DAT,SP
 D DEFGLM^W4SETMLY
 N GLINP S GLINP=$$^W4GL("W4INP")
 K @GLML,@GLSP
 ;
 N VRM S VRM=$$^W4MAIN("VRM") K @VRM
 S PRTN=$$^%W1JB
 ;
 S MEDT=$$^%L1DC(MEDAT,3)
 S ADDT=$$^%L1DC(ADDAT,3)
 ;
 I '$G(ADKVZ) S ADKVZ=9999999
 I '$G(ADDEP) S ADDEP=9999999
 ;
 I $G(SPK) D FRMVRM(SPK) Q
 S SP=""  F  S SP=$O(@GLINP@(SP)) Q:SP=""  D FRMVRM(SP)
 Q
 ;
SHEM(PAR)
 I $G(PAR)="" Q ""
 N SHEM
 S SHEM=$$MLNAME^W4MLPRT(PAR)
 Q SHEM
 ;
 ;
CHKPRM(STAM) ;
 D PUT^%W3DEB("W4MLTNQ-CHKPRM","MEDEP=MEDEP & ADDEP=ADDEP & MEDAT=MEDAT & ADDAT=ADDAT")
 I '$$DATVLD(MEDAT) Q "0;DATENOTVALID;;MEDATID"_$$DATVLD(MEDAT)
 I '$$DATVLD(ADDAT) Q "0;DATENOTVALID;;ADDATID"_$$DATVLD(ADDAT)
 I $$^%L1DC(ADDAT,3)<$$^%L1DC(MEDAT,3) Q "0;RANGENOTVALID;;MEDATIDdd"
 I MEDEP>ADDEP Q "0;RANGENOTVALID;;MEDEP"
 I MEKVZ>ADKVZ Q "0;RANGENOTVALID;;MEKVZ"
 Q 1
 ;
DATVLD(DAT) ;
 Q $$DATVLD^W4REPSCR(DAT)
 ;
SCRN(STAM) Q "W4MLTNIN"
 ;
TR ;
 N A S A=$G(@$$^W4MAIN("TMPREP")@("G",BG))
 N PAR S PAR=$P(A,"\",1)
 W " style=""cursor:pointer;color:black;font-size:"_$$^W3FSZ(11)
 W """"
 W " onClick=""ShowItemReport('"_PAR_"','"_$G(%ARG("MEDAT"))_"','"_$G(%ARG("ADDAT"))_"','ifr')"""
 Q
 ;
TD ;
 Q
 ;
SPK(PAR,SPK) ;
 I '$D(@$$^W4GL("W4MLSP")@(SPK)) Q 1
 I $D(@$$^W4GL("W4MLSP")@(SPK,"P",PAR)) Q 1
 Q 0
 ;
DEP(PAR) ;
 Q $$MLDEP^W4MLPRT(PAR)
 ;
KVZ(PAR) ;
 Q $$MLSUGP^W4MLPRT(PAR)
 ;
EM(PAR) ;
 N EM S EM=$$MLEMSFR^W4MLPRT(PAR)
 I EM="" S EM=1
 Q EM
 ;
EM1(PAR) ;
 N EM S EM=$$EM(PAR)
 N EM1 S EM1=$G(@$$^W4GL("MLMIDA")@(EM))
 I EM1="" S EM1="dcigi"
 Q EM1
 ;
VIB(PAR,SPK) ;
 N KVZ,DEP
 I $G(MEPAR),PAR<MEPAR Q 0
 I $G(ADPAR),PAR>ADPAR Q 0
 I $G(SPK),'$$SPK(PAR,SPK) Q 0
 S DEP=$$DEP(PAR)
 I $G(MEDEP),DEP<MEDEP Q 0
 I $G(ADDEP),DEP>ADDEP Q 0
 S KVZ=$$KVZ(PAR)
 I $G(MEKVZ),KVZ<MEKVZ Q 0
 I $G(ADKVZ),KVZ>ADKVZ Q 0
 Q 1
 ;
 ;
FRMVRM(SP) ;
 N VD,N,A,VD,DT,NP,PRT,ST,STVRM
 ;
 S VD="" F  S VD=$O(@GLINP@(SP,VD)) Q:VD=""  I VD'="IHZ",VD'="IHBI" D
 .S N="" F  S N=$O(@GLINP@(SP,VD,N)) Q:N=""  D
 ..S A=$G(^(N))
 ..I VD="IHB",$D(^(N,"ITM")) Q
 ..S DT=$$^%L1DC($P(A,"\",4),3)
 ..;
 ..I DT<MEDT!(DT>ADDT) Q
 ..S NP="" F  S NP=$O(@GLINP@(SP,VD,N,NP)) Q:NP=""  D
 ...S ST=$G(^(NP))
 ...S PRT=$P(ST,"\") Q:PRT=""
 ...I '$$VIB(PRT,SP) Q
 ...;
 ...S STVRM=$G(@VRM@(SP,DT,PRT))
 ...I VD'="ITZ" D
 ....S $P(STVRM,"*")=$P(STVRM,"*")+$$QNST(ST)
 ....S $P(STVRM,"*",2)=$P(STVRM,"*",2)+$$SUMST(ST)
 ...I VD="ITZ" D
 ....S $P(STVRM,"*",3)=$P(STVRM,"*",3)+$$QNST(ST)
 ....S $P(STVRM,"*",4)=$P(STVRM,"*",4)+$$SUMST(ST)
 ...S @VRM@(SP,DT,PRT)=STVRM
 ;
 S %L1PC("CONTINUE")=""
 Q
 ;
QNST(ST) ;
 Q $P(ST,"\",4)*$$KF^W4SETMLY($P(ST,"\"),$P(ST,"\",7))
 ;
SUMST(ST) ;
 Q $J($P(ST,"\",3)*$P(ST,"\",4)*(100-$P(ST,"\",5)*.01),2,2)
 ;
SP ;
 S SP1="" Q:$G(SP)=""
 S SP1=$G(@$$^W4GL("W4SPK")@(SP))
 Q
 ;
DT ;
 S DAT=$ZD(DT,"DD.MM.YY")
 Q
 ;
PRT ;
 S PRT1="" Q:$G(PRT)=""
 S PRT1=$$MLNAME^W4MLPRT(PRT)
 S KVZ=$$KVZ(PRT),KVZ1=""
 I $L(KVZ) S KVZ1=$G(@$$^W4GL("MLSUGP")@(KVZ))
 S DEP=$$DEP(PRT),DEP1=""
 I $L(DEP) S DEP1=$G(@$$^W4GL("MLDEP")@(DEP))
 S x1=$$EM1(PRT)
 N ST S ST=$G(@GLOB)
 N J F J=2:1:5 S @("x"_J)=$P(ST,"*",J-1)
 S x6=x2-x4
 S x7=x3-x5
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
