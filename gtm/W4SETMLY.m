W4SETMLY(DT,VDOC,ORG,NOM,DEL) ; [ 11.04.24 05:26 ] [ 04.02.24 15:42 ] [ 08.08.23 17:48 ] 
 N (JB,%ARG,%REM,DT,VDOC,ORG,NOM,DEL)
 I $G(VDOC)="IHZ" Q
 S DEL=$G(DEL)
 S ZN=1 I DEL S ZN=-1
 S NOM=+$G(NOM)
 I VDOC="ITK",'ORG S ORG=0
 D DEFGL(VDOC,ORG)
 N VRM S VRM=$$^W4MAIN("VRM") K @VRM
 ;;D PUT^%W3DEB("W4SETMLY","DT=DT & VDOC=VDOC &ORG=ORG & NOM=NOM &DEL=DEL &GL=GL")
 F I="DT","VDOC","NOM" D
 .S ^AA("W4SETMLY",I)=@I
 ;
 I VDOC="IHB"!(VDOC="IHBZ"),$D(@GL@(NOM,"ITM"))!$D(@GL@(NOM,"ITZ")) Q
 ;
 S GLP=$$^W4GL($$GLP^W4PRT)
 ;
 S N="" F  S N=$O(@GL@(NOM,N)) Q:N=""  I N D
 .S A=$G(^(N)) S PAR=$P(A,"\") Q:PAR=""  Q:$E(PAR)="~"
 .I GLP="PAR",'$$INP(VDOC),'$$ONEGLPAR^W3PRM,$$GETP^%W1PRM("PRKUP") S PAR=$$^W4PK(PAR,1) Q:PAR=""
 .S QNI=$P(A,"\",4)
 .S QNM=QNI
 .S SUG="O"
 .;
 .I $$INP(VDOC) D
 ..S ^AA("W4SETMLY",PAR,"A")=A
 ..S EM=$P(A,"\",7) S:'EM EM=1
 ..I VDOC="ITK" S QNI=$P(A,"\",5)-$P(A,"\",4)
 ..S KF=$$KF(PAR,EM) S:'KF KF=1
 ..D PUT^%W3DEB("W4SETMLY","PAR=PAR&EM=EM&KF=KF&A=A")
 ..S QNM=QNI*KF
 ..S ^AA("W4SETMLY",PAR,"QNM")=QNM
 ..S SUG="I"
 .
 .S QNM=QNM*ZN
 .S NR=$$NR(VDOC)
 .;
 .I $$INP(VDOC),QNM>0,NR=1!(NR=4) D
 ..I NR=4 S KF=1
 ..Q:'DT
 ..S MH=$P(A,"\",3)
 ..S DISC=$P(A,"\",5) I NR=4 S DISC=""
 ..S MH=$J(MH/KF,3,3)
 ..N DO S DO=$O(@GLSP@(ORG,"MH",PAR,DT+.1),-1)
 ..N MHO,DISCO S MHO="",DISCO="" I DO D
 ...S MHO=$$MH^W4MLLAST(ORG,PAR,DO)
 ...S DISCO=$$DISC^W4MLLAST(ORG,PAR,DO)
 ..I $J(MH,2,2)'=$J(MHO,2,2)!($J(DISC,2,2)'=$J(DISCO,2,2)) D
 ...S @GLSP@(ORG,"MH",PAR,DT)=MH_"\"_VDOC_"\"_NOM_"\"_DISC
 ...D SETSPKMH^W4SPKMH(ORG,PAR,DT,$J(MH,2,2)_"\\"_$J(DISC,2,2),VDOC,NOM)
 ..D
 ...N MHER S MHER=$$MLMHER^W4MLPRT(PAR)
 ...N ITRA S ITRA=$$MLITRA^W4MLPRT(PAR)
 ...I ITRA+QNM S MHER=(MHER*ITRA+(QNM*MH*(100-DISC)*.01))/(ITRA+QNM)
 ...S $P(@$$^W4GL("MLPAR")@(PAR,1),"\",7)=MHER ; -- W4SETMLY
 ...I '$$NEXT(PAR,DT) D
 ....S $P(@$$^W4GL("MLPAR")@(PAR,1),"\",10)=MH
 .
 .D SETMLY(NR,DT,PAR,SUG,ORG,VDOC,NOM,QNM)
 .
 .I $G(DT) S @VRM@(PAR,DT)=""
 .
 .D SETPAR(PAR,A)
 .
 ;
 ;
 N DT1
 S PAR="" F  S PAR=$O(@$$^W4MAIN("VRM")@(PAR)) Q:PAR=""  D
 .Q:$E(PAR)="~"
 .D ^%S3GLSV(GLML_"("""_PAR_""")",$$^W4FGIB)
 .S DT1="" F  S DT1=$O(@$$^W4MAIN("VRM")@(PAR,DT1)) Q:DT1=""  D
 ..D ^%S3GLSV(GLMLY_"("""_DT1_""","""_PAR_""")",$$^W4FGIB)
 ;
 K @VRM
 Q
 ;
 ;
KF(CODE,EM2)
 I $G(CODE)="" Q 1
 I $G(EM2)="" Q 1
 N EM1 S EM1=$$P^W4MLPRT("EMSFR")
 I 'EM1 S EM1=1
 Q $$NEWKF^W4PRT(EM2,EM1)
 ;
INP(VDOC) ;
 I $E(VDOC)="I" Q 1
 Q 0
 ;
GL(VDOC,ORG) ;
 I VDOC="ITK" Q $$GL^W4TKDOC1
 I $$INP(VDOC) Q $$^W4GL("W4INP")_"("""_ORG_""","""_VDOC_""")"
 Q $$^W4GL("W4DOC")
 ;
 ;
SETMLY(NR,DT,PAR,SUG,ORG,VD,NOM,QNM) ;
 N GL,GLMLY,GLML,GLSP,QNEZM
 I PAR["-T" S PAR=$P(PAR,"-T")
 I $G(DT)=""!($G(PAR)="")!($G(SUG)="")!($G(ORG)="")!($G(NOM)="") Q
 ;
 D DEFGL(VD,ORG)
 ;
 S @GLMLY@(DT,PAR,SUG,ORG,VD,NOM)=$G(@GLMLY@(DT,PAR,SUG,ORG,VD,NOM))+QNM
 S $P(@GLMLY@(DT,PAR),"*",NR)=$P($G(@GLMLY@(DT,PAR)),"*",NR)+QNM
 ;
 D SETML(NR,DT,PAR,SUG,ORG,VD,NOM,QNM)
 ;
 I $D(@GLEZM@(PAR)) D
 .N PRTML,KUP,NOMTD
 .N MANA S MANA=+$G(@GLEZM@(PAR)) I 'MANA S MANA=1
 .S PRTML="" F  S PRTML=$O(@GLEZM@(PAR,PRTML)) Q:PRTML=""  D
 ..N A S A=$G(^(PRTML))
 ..S KUP=99999,NOMTD=$ZD(DT,"YYMMDD")
 ..S QNEZM=$$QNONE^W4EZM(PAR,PRTML)
 ..D SETMLY(NR,DT,PRTML,SUG,KUP,"OUT",NOMTD,QNM*QNEZM) ;
 ;
 Q
 ;
 ;
SETML(NR,DT,PAR,SUG,ORG,VD,NOM,QNM) ;
 I $G(DT)=""!($G(PAR)="")!($G(SUG)="")!($G(ORG)="")!($G(NOM)="") Q
 N GL,GLMLY,GLML,GLSP D DEFGL(VD,ORG)
 ;
 S IND=$O(^AA("W4SETMLY-SETML","QNM",PAR,9999),-1)+1
 ;;S ^AA("W4SETMLY-SETML",PAR,"QNM",IND)=QNM
 S $P(@GLML@(PAR),"*",NR)=$P($G(@GLML@(PAR)),"*",NR)+QNM
 ;
 S @GLML@(PAR,DT,SUG,ORG,VD,NOM)=""
 S @GLMLS@(PAR,SUG,DT,ORG,VD,NOM)=""
 ;
 I $G(SUG)="I" D
 .S $P(@GLSP@(ORG,"D",DT,PAR),"*",NR)=$P($G(@GLSP@(ORG,"D",DT,PAR)),"*",NR)+QNM
 .S @GLSP@(ORG,"D",DT,PAR,VD,NOM)=""
 .S @GLSP@(ORG,"P",PAR,DT,VD,NOM)=""
 Q
 ;
 ;
GETMLY(DT,PAR,NR,SUG,ORG,VD,NOM) ;-- FOR DAY
 I $G(PAR)="" Q ""
 N MLY,GLMLY,GLSP
 D DEFGLM
 S NR=$G(NR)
 ;
 I $G(DT)="" Q ""
 ;
 I $G(ORG)=""!($G(SUG)=""),$D(@GLMLY@(DT,PAR))#2 D  Q MLY
 .I 'NR S MLY=$G(@GLMLY@(DT,PAR)) Q
 .E  S MLY=$P($G(@GLMLY@(DT,PAR)),"*",NR)
 ;
 I $G(ORG)'="",$G(SUG)="I",$G(VD)=""!($G(NOM)="") D  Q MLY
 .I 'NR S MLY=$G(@GLSP@(ORG,"D",DT,PAR)) Q
 .S MLY=$P($G(@GLSP@(ORG,"D",DT,PAR)),"*",NR)
 ;
 I $G(SUG)=""!($G(ORG)="")!($G(VD)="")!($G(NOM)="") Q ""
 ;
 S MLY=+$G(@GLMLY@(DT,PAR,SUG,ORG,VD,NOM))
 Q MLY
 ;
 ;
ITRA(DT,PAR) ;
 N A,ITRA
 S A=$$^W4GETMLY(PAR,DT)
 S ITRA=$P(A,"*",1)+$P(A,"*",4)-$P(A,"*",2)-$P(A,"*",3)
 Q ITRA
 ;
 ;
DEFGL(VD,ORG) ;
 S GL=$$GL(VD,ORG)
 D DEFGLM
 Q
 ;
GLMLY(STAM) Q $$^W4GL("W4MLY")
 ;
GLML(STAM) Q $$^W4GL("W4ML")
 ;
GLMLS(STAM) Q $$^W4GL("W4MLS")
 ;
GLSP(STAM) Q $$^W4GL("W4MLSP")
 ;
GLEZM(STAM) Q $$^W4GL("MLEZM")
 ;
DEFGLM ;
 S GLMLY=$$GLMLY
 S GLML=$$GLML
 S GLMLS=$$GLMLS
 S GLSP=$$GLSP
 S GLEZM=$$GLEZM
 Q
 ;
 ;
DELDOC(VD,ORG,NOM) ;
 D ^W4HSBGET(NOM,VD,ORG)
 S DT=$G(W4HSB("DT")) Q:'DT
 S SUG=$S(VD="I":"I",1:"O")
 D DEFGL(VD,ORG)
 I VD="IHB"!(VD="IHBZ"),$D(@GL@(NOM,"ITM")) Q
 ;
 D W4SETMLY(DT,VD,ORG,NOM,1)
 ;
 S SH="" F  S SH=$O(@GL@(NOM,SH)) Q:SH=""  I SH D
 .S A=$G(^(SH)),PAR=$P(A,"\") Q:PAR=""
 .K @GLMLY@(DT,PAR,SUG,ORG,VD,NOM)
 .K @GLML@(PAR,DT,SUG,ORG,VD,NOM)
 .K @GLMLS@(PAR,SUG,DT,ORG,VD,NOM)
 .K @GLSP@(ORG,"D",DT,PAR,VD,NOM)
 .K @GLSP@(ORG,"P",PAR,DT,VD,NOM)
 .S A=$G(@GLSP@(ORG,"MH",PAR,DT))
 .I $P(A,"\",2)=VD,$P(A,"\",3)=NOM D
 ..K @GLSP@(ORG,"MH",PAR,DT)
 Q
 ;
 ;
NR(VD) ;
 I $G(VD)="" Q ""
 I VD="ITM"!(VD="IHB") Q 1
 I VD="OUT" Q 2  ; -- MHIRA
 I VD="ORD" Q 2
 I VD="ITZ"!(VD="IHBZ") Q 3  ; -- ZIKUY
 I VD="ITK" Q 4  ; -- IDKUN MLAY
 Q ""
 ;
 ;
FULLREST ;-- ALL
 D MLY^W4MLREST
 Q
 ;
FULLREST1 ; -- ALL WITHOUT ^W4MLY
 N W4RESTML
 S W4RESTML=""
 D MLY^W4MLREST
 Q
 ;
MLREST ;--- W4MLY --> W4ML,W4MLS,W4MLSP
 D ML^W4MLREST
 Q
 ;
SETPAR(PAR,A)
 N EMHZ,EMSFR,GLP
 S EMHZ=$P(A,"\",7)
 S GLP=$$^W4GL("MLPAR")
 ;
 I $G(@GLP@(PAR))="" D
 .N NAME S NAME=$P(A,"\",2) Q:NAME?.P  S @GLP@(PAR)=NAME
 .I $$ONEGLPAR^W3PRM D PUT^W4P(PAR,"NAME",NAME)
 ;
 I $P($G(@GLP@(PAR,1)),"\",2)="",$G(@GLP@(PAR))'="" D  ; -- EMHZM
 .I EMHZ="" S EMHZ=1
 .S $P(@GLP@(PAR,1),"\",2)=EMHZ
 ;
 I $P($G(@GLP@(PAR,1)),"\",3)="",$G(@GLP@(PAR))'="",$L(EMHZ) D  ; -- EMHZM
 .S EMSFR=$$EM(EMHZ)
 .S $P(@GLP@(PAR,1),"\",3)=EMSFR
 ;
 Q
 ;
EM(EMHZ) ;
 I $G(EMHZ)="" Q 1
 N NMD S NMD=$G(@$$^W4GL("MLMIDA")@(EMHZ))
 I NMD="" Q 1
 N N,GLMD,MD S GLMD=$$^W4GL("MLMIDA")
 S MD=""
 I NMD["xhil" D
 .S N="" F  S N=$O(@GLMD@(N)) Q:N=""  I $G(^(N))="xhil" S MD=N Q
 I NMD["eliw"!(NMD["b""w") D
 .S N="" F  S N=$O(@GLMD@(N)) Q:N=""  I $G(^(N))="eliw"!($G(^(N))="b""w") S MD=N Q
 I MD="" Q 1
 Q MD
 ;
NEXT(PAR,DT) ; 
 Q $O(@GLMLS@(PAR,"I",DT))
 ;
 N OK S OK=0
 N N S N=DT F  S N=$O(@GLML@(PAR,N)) Q:N=""  D  Q:OK
 .I $D(@GLML@(PAR,N,"I")) S OK=1 
 Q OK
 
 
 
 
 
 
 
 
 
 
 
 
 
 
