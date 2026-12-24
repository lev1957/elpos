%W1FREPB(COD) ; [ 08.10.20 11:22 ] [ 06.09.20 09:32 ] [ 08.02.18 05:53 ] 
 N MAX,MRKV,%PGNMB
 S %PGNMB=0
 S CODS=COD_"s",MAX=$$SWG(COD),BG="",MAXG0=57
 S MAXHD=79
 N GLHD,I,BEGG,MC,PRG,GI
 S GLHD=$$BG^W4SHP_"CODS)"
 ;
 K MRKV S PRG=0,BEGG=0,ENDG=0,MC=""
 ;
 D DIVEXC^%W1PC1(COD,"%W1FRBEX")
 ;
 D STRG(COD)
 ;
 N N S N="" F  S N=$O(MRKV("G",N)) Q:N=""  D
 .N L S L=$L($G(MRKV("G",N)))
 .S MRKV("G")=$G(MRKV("G"))_L_","
 ;
 F I=1:1 Q:'$D(@GLHD@(I))  D
 .N A S A=$G(^(I))
 .;
 .D STR(I)
 .N N S N="" F  S N=$O(MRKV(I,N)) Q:N=""  D
 ..N L S L=$L($G(MRKV(I,N)))
 ..I $G(MRKV(I,N,"FLD")) S L=L+2
 ..I $G(MRKV(I,N,"BIG")) S L=L*2
 ..S MRKV(I)=$G(MRKV(I))_L_","
 .;;ZWR MRKV
 .I $D(@$$^W4MAIN("TMPREP")@("M",I))#2 S MRKV(I)=^(I)
 ;
 S BEGG=I
 S MAXG=MAXG0-(BEGG*2)-2
 S ENDG=BEGG+MAXG
 ;
PC ;;D NOSELECT^%W1JS
 N CURSORT S CURSORT=$$GETP^%W1PRM("CURSORT")
 I CURSORT D SORT(CURSORT)
 ;
 W "<div align=""center"" onMouseDown=""MsgIfrClose(self,'ifr')"">"
 ;;W " style=""page-break-before:always;filter: progid:DXImageTransform.Microsoft.BasicImage(Rotation=1);"">",!
 S %PGNMB=%PGNMB+1
 S @$$^W4MAIN("TMPREP")@("P",98)=%PGNMB
 W "<table dir="""_$$^%W1DIR_""" cellpadding=""1"" border=0 width=""100%""",!
 ;;W "<table dir="""_$$^%W1DIR_""" border=""0"" width=""100%"""
 N KF S KF=MAX/79
 S FSZ=12
 I KF'<1.7,KF<1.9 S FSZ=7
 I KF'<1.5,KF<1.7 S FSZ=8
 I KF<1.5&(KF'<1.3) S FSZ=9
 I KF<1.3&(KF'<1.1) S FSZ=10
 I KF<1.1&(KF'<1) S FSZ=11
 I KF<1 S FSZ=12
 S FSZHD=FSZ+$S(FSZ<9:3,FSZ<11:2,FSZ=11:1,1:0)
 W " style=""font-size:"_$$^W3FSZ(FSZ)_""""
 W ">",!
 W "<tr><td>" D TBL1(0,FSZHD)
 ;
 N PRKAV,ST,PRM,PRVHD
 S PRKAV=0,PRVHD=1
 S ST="" F  S ST=$O(MRKV(ST)) Q:ST=""  D SHAP(ST)
 W "</table></td></tr>"
 ;
 W "<tr><td>" D PCHD(COD) W "</td></tr>",!
 ;
 W "<tr><td>" D TBL1(0,FSZ)
 S RZD="\"
 ;
 S K=0 F  S BG=$O(@$$^W4MAIN("S4B")@(BG)) Q:BG=""  Q:BG>90000  S K=K+1 Q:K>MAXG  D
 .N A S A=$G(^(BG))
 .I $D(@$$^W4MAIN("S4B")@(BG,"B")) D PCRKVG(A,2) Q
 .D PCRKVG(A,0)
 ;
 W "</table></td></tr>",!
 ;
 I BG=""!(BG=99999) D
 .W "<tr><td>"
 .D TBL1(0,FSZ)
 .D PCRKVG($G(@$$^W4MAIN("S4B")@(99999)),1)
 .W "</table></td></tr>",!
 ;
 W "</table></div>",!
 ;
 I BG'="",BG<99999 D  S BG=BG-1 G PC
 .W $$^%W1DICT("CONTINUENEXTPAGE"),!
 Q
 ;
 ;
PCRKVG(A,PRTOT)
 W "<tr style=""color:black"
  D
  .I PRTOT=2 W ";background-color:lightyellow" Q
  .I PRTOT=1 W ";background-color:yellow;font-size:"_$$^W3FSZ(12) Q
  .I '(K#2) W ";background-color:#eae0d3"
  W """ "
 W ">"
 N J,F S J=0,F=0
 N PRM S PRM=$G(MRKV("G")) ;;Q:PRM=""
 ;
 N N S N="" F  S N=$O(MRKV("G",N)) Q:N=""  D
 .S J=J+1
 .N MCF S MCF=$$SPA^%L1FRM($G(MRKV("G",N)))
 .N FLD S FLD=0
 .I $G(MRKV("G",N,"FLD")) S FLD=1
 .I FLD S F=F+1
 .W "<td width="""_$J($P(PRM,",",J)/MAX*100,0,0)_"%"""
 .I $L(MCF),MCF["9" W " dir=""LTR"" align=""right"""
 .I $L(MCF),MCF["DD." W " align=""center"""
 .I $D(MRKV("G",N,"PROC")) W " onClick='"_MRKV("G",N,"PROC")_"'"
 .W " style="""
 .I $D(MRKV("G",N,"PROC")) W "cursor:pointer;"
 .I $G(PRTOT) W "font-weight:bold;"
 .W """"
 .W ">"
 .W "&nbsp;"
 .I FLD D
 ..N ZN S ZN=$$H2U^%L1FRM($P(A,RZD,F))
 ..I ZN="" Q
 ..I $L(MCF),MCF["9",MCF["." D
 ...I ZN["[" Q
 ...S DR=$L($P(MCF,".",2))
 ...S ZN=$J(ZN,DR,DR)
 ...S ZN=$$ZPT^%L1FRM(ZN)
 ..I $$CLRZN(ZN)?1"0"."."."0" W "<span style=""color:grey"">"
 ..I $$CLRZN(ZN)<0 W "<span style=""color:red"">"
 ..W ZN
 ..I $$CLRZN(ZN)<0 W "</span>"
 .W "</td>"
 W "</tr>",!
 Q
 ;
SHAP(ST) ;
 Q:'ST
 S PRM=MRKV(ST)
 ;;I $$KAV(ST) S PRKAV=1-PRKAV,PRVHD=0 Q
 W "<tr"
 W ">" D  W "</tr>",!
 .S J=0
 .S RKV="" F  S RKV=$O(MRKV(ST,RKV)) Q:RKV=""  D
 ..S J=J+1
 ..N BIG S BIG=0 I $G(MRKV(ST,RKV,"BIG")) S BIG=1
 ..N FLD S FLD=0 I $G(MRKV(ST,RKV,"FLD")) S FLD=MRKV(ST,RKV,"FLD")
 ..W "<td width="""_$J($P(PRM,",",J)/MAXHD*100,0,0)_"%"""
 ..I 'FLD W " align=""center"" dir="""_$$^%W1DIR_""""
 ..I FLD D
 ...W " align=""right"""
 ...S ZN=$$SPA^%L1FRM(MRKV(ST,RKV))
 ...S TYP=$G(@$$^W4MAIN("TMPREP")@("P",+ZN,"TYP"))
 ...I TYP="N" W " dir=""LTR"""
 ..W " >"
 ..D
 ...N ZN,TYP S TYP="" S ZN=$G(MRKV(ST,RKV))
 ...I BIG!FLD S ZN=$$SPA^%L1FRM(ZN)
 ...I FLD D
 ....S TYP=$G(@$$^W4MAIN("TMPREP")@("P",+ZN,"TYP"))
 ....S ZN=$G(@$$^W4MAIN("TMPREP")@("P",+ZN))
 ....S ZN=$$HBR^%L1FRM(ZN,FLD)
 ...W "<span style="""
 ...I 'PRKAV W "color:"_$S(FLD&(TYP="N")&(ZN["-"):"red",1:"black")
 ...I PRKAV W "color:white"
 ...I BIG W ";font-size:"_$$^W3FSZ(14)
 ...I FLD,PRVHD!(ENDG&(ST>ENDG)) W ";font-weight:bold"
 ...W """>"
 ...W $$H2U^%L1FRM(ZN)
 ..W "</span>"
 ..W "</td>"
 ;
 I MRKV(ST)'=$G(MRKV(ST+1)) D
 .W "</table></td></tr>",!
 .I $D(@GLHD@(ST+1)) W "<tr><td>" D TBL1(0,FSZHD)
 ;
 Q
 ;
STR(I) ;
 N A,J,NRKV,FLD,BTW
 S A=$G(@GLHD@(I))
 S NRKV=1,J=MAXHD+1,FLD=0,PRSP=1,BIG=0
CYC S J=J-1 Q:J<1
 I $E(A,J)=">" S NRKV=NRKV+1 S FLD=$$FLDLEN(A,J),PRSP=0 G CYC
 I $E(A,J)="&" S NRKV=NRKV+1,FLD=0 S PRSP=1 G CYC
 I $E(A,J)="#" S NRKV=NRKV+1,BIG=1-BIG S PRSP=0,PRKAV=0 G CYC
 I $E(A,J)'=" ",PRSP S NRKV=NRKV+1,PRSP=0
 ;
 S MRKV(I,NRKV)=$E(A,J)_$G(MRKV(I,NRKV))
 ;
 I '$G(MRKV(I,NRKV,"FLD")) S MRKV(I,NRKV,"FLD")=FLD
 I '$G(MRKV(I,NRKV,"BIG")) S MRKV(I,NRKV,"BIG")=BIG
 ;
 G CYC
 ;
 ;
FLDLEN(A,J)
 N J1,K S K=0 F J1=J:-1:1 S K=K+1 Q:$E(A,J1)="&"
 I $E(A,J1,J1+1)'?1"&"1N S K=0
 Q K
 ;
TBL1(BORDER,FSZ) ;
 ;;S BORDER=1
 W " <table border="""_BORDER_""" dir="""_$$^%W1DIR_""" cellspacing=""1"" style=""width:100%;table-layout:fixed;"_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(FSZ)_""">",!
 Q
 ;
 ;
HDSTYLE ;
 S BCL=$$BGHD^W3CSS("DRW")
 W " style=""background-color:"_BCL_";color:white;font-weight:bold;text-align:center"""
 Q
 ;
 ;
BETWEEN(A,J,RZD) ;
 N PR S PR=0
 N K F K=J-1:-1:1 I $E(A,K)=RZD S PR=1 Q
 N K1 F K1=J+1:1:$L(A) I $E(A,K1)=RZD S PR=PR+1 Q
 I PR=2 Q 1
 Q 0
 ;
STRG(COD) ;
 N GREP S GREP="^[$$^W3MAIN]W4REP"
 D LNG
 F J=1:1 Q:'$D(@GREP@(COD,"REP",LNG,J))  D
 .N A S A=$G(^(J))
 .N TYP S TYP=$P(A,";",3)
 .N L S L=$P(A,";",4)
 .N DR S DR=$P(L,",",2)
 .I TYP="D" S MRKV("G",J)="DD.DD.DD"
 .I TYP="E"!(TYP="H") S MRKV("G",J)=$TR($J("",L)," ","T")
 .I TYP="N" D
 ..S MRKV("G",J)=$TR($J("",L-DR-1)," ","9")
 ..I DR D
 ...S MRKV("G",J)=MRKV("G",J)_"."_$TR($J("",DR)," ","9")
 ...S MRKV("G",J)=$$ZPT^%L1FRM(MRKV("G",J))
 .S MRKV("G",J,"FLD")=1
 .I $D(@GREP@(COD,"REP",LNG,J,"PROC")) S MRKV("G",J,"PROC")=$G(^("PROC"))
 Q
 ;
PCHD(COD) ;
 N PRM S PRM=$G(MRKV("G")) Q:PRM=""
 S SWG=$$SWG(COD)
 D TBL1(0,FSZ)
  W "<tr>"
  N GREP S GREP="^[$$^W3MAIN]W4REP"
  S LNG=$$^%W1LNG S:LNG="" LNG="H"
  F J=1:1 Q:'$D(@GREP@(COD,"REP",LNG,J))  D
  .N A S A=$G(^(J))
  .W "<td "
  .W " width="""_$J($P(PRM,",",J)/SWG*100,0,0)_"%"""
  .D HDSTYLE
  .W ">"_$$H2U^%L1FRM($P(A,";",2))_"</td>"
  W "</tr></table>",!
 Q
 ;
SWG(COD) ;
 N GREP S GREP="^[$$^W3MAIN]W4REP"
 S LNG=$$^%W1LNG S:LNG="" LNG="H"
 N L S L=0
 F J=1:1 Q:'$D(@GREP@(COD,"REP",LNG,J))  D
 .N A S A=$G(^(J))
 .S L=L+$P(A,";",4)+1
 Q L
 ;
CLRZN(VL) ;
 Q $TR(ZN,"[] ","")
 ;
SORT(CURSORT) ; 
 N (JB,%ARG,CURSORT,COD,GREP,LNG)
 ;;S ^AA("W1FREPB-SORT")=CURSORT
 S INDTOT=99999
 S SORT=+CURSORT 
 S:$G(LNG)="" LNG="H"
 S ASDS=$S($P(CURSORT,"~",2):-1,1:1)
 S GREP="^[$$^W3MAIN]W4REP"
 S TYP=$G(@GREP@(COD,"REP",LNG,SORT))
 S S4B=$$^W4MAIN("S4B")
 S VRM=$$^W4MAIN("vrm") K @VRM
 S I=0
 ;
 S DL=20
 S N="" F  S N=$O(@S4B@(N)) Q:N=""  I N,N<INDTOT D
 .S I=I+1
 .S A=$G(^(N))
 .S RKV=$P(A,"\",SORT)
 .I RKV?1N.N1".".N S RKV=$P(RKV,".")
 .S RKV=$J(RKV,DL)
 .I TYP="H",$$^%W1LNG="H" D
 ..S RKV=$$INVH^%L1FRM(RKV)
 .S RKV=$$ENG^%L1FRM(RKV,DL)_$J(I,5)
 .S @VRM@(RKV)=A
 ;
 S @VRM@("TOT")=$G(@S4B@(INDTOT))
 ;
 K @S4B S I=0
 S N="" F  S N=$O(@VRM@(N),ASDS) Q:N=""  I N'="TOT" D
 .S A=$G(^(N))
 .S I=I+1
 .S @S4B@(I)=A
 ;
 S @S4B@(INDTOT)=@VRM@("TOT")
 K @VRM
 Q
 ;
LNG ;
 S LNG=$$^%W1LNG S:LNG="" LNG="H"
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
