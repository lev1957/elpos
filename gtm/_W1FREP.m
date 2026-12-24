%W1FREP(COD) ; [ 24.02.26 04:25 ] [ 02.11.25 12:53 ] [ 31.08.25 14:04 ] 
 ; -------------------- PARAMETERS FROM GLOBAL ^W4REPSCR
 N (JB,%ARG,%REM,COD)
 N MAX,MRKV,%PGNMB
 S PRINT=+$$GETP^%W1PRM("PRINTREPBACK")
 S %PGNMB=0
 D TMPREP
 ;
 I $$GETP^%W1PRM("CURSORT")="" D
 .D TMPREPB
 .K @TMPREPB
 .M @TMPREPB=@TMPREP
 ;
 D INIT
 ;
 N TYPREP
 S TYPREP=$$TYPREP(COD)
 ;
 D GLHD(COD)
 D GETMRKV(COD) ; --> MRKV,GI,BEGG,ENDG
 ;
 I '$G(%ARG("NOEXCEL")) D
 .I $E(COD,1,5)="W4TOT" S %ARG("REPS")=1
 .D DIVEXC^%W1PC1(COD,"%W1FREPX")
 ;
 I $D(@TMPREP@("KOT")) D
 .W ^("KOT") ;;_"<br>" ;; *** LEV 14/01/17
 ;
 S MAXG1=MAXG0-BEGG ; -- MAX KOL CTROK V GR TBL
PC W "<div align=""center"">",!
 D FSZ
 S %PGNMB=%PGNMB+1
 S MAXG=$S(%PGNMB=1:MAXG1-7,1:MAXG1)
 S @TMPREP@("P",98)=%PGNMB
 W "<table id=""TblRep"" dir="""_$$^%W1DIR_""" border=""0"" width=""98%"" "
  W " style="""
  I $G(%ARG("PADDING")) W " cellpadding:"_%ARG("PADDING")_";"
  W "color:black;font-size:"_$$^W3FSZ(FSZ)_""""
 W ">",!
 W "<tr><td>" D TBL1
 ;
 N PRKAV,ST,PRM,PRVHD
 S PRKAV=0,PRVHD=1 K MWD
 S ST="" F  S ST=$O(MRKV(ST)) Q:ST=""  Q:BEGG&(ST'<BEGG)  D SHAP(ST)
 ;
 I GI D
 .S RZD="\"
 .;;ZWR MWD
 .;;ZWR MRKV("G")
 .
 .S K=0 F  S BG=$O(@TMPREP@("G",BG)) Q:BG=""  S K=K+1 Q:K>GI  Q:K>MAXG  D
 ..N A S A=$G(^(BG))
 ..W "<tr "
 ..I '(K#2) W " bgcolor='#F2F2F2' "
 ..I $D(@TMPREP@("GTR")) X ^("GTR")
 ..W ">"
 ..N J,F S J=0,F=0
 ..N PRM S PRM=MRKV("G")
 ..S N="" F  S N=$O(MRKV("G",N)) Q:N=""  D
 ...S J=J+1
 ...N MCF S MCF=$$SPA^%L1FRM($G(MRKV("G",N)))
 ...N FLD S FLD=0
 ...I $G(MRKV("G",N,"FLD")) S FLD=1
 ...I FLD S F=F+1
 ...N WD S WD=$J($P(PRM,",",J)/MAX*100,0,0)_"%"
 ...I $D(MWD(J)) S WD=MWD(J)_"%"
 ...W "<td width="""_WD_""""
 ...I $L(MCF),MCF["9"!(MCF["E") W " dir=""LTR"" align=""right"""
 ...I F,$D(@TMPREP@("GTD",F)) X ^(F)
 ... W " onMouseDown=""CurrentBorder(this)"" "
 ...W ">"
 ...W "&nbsp;"
 ...I FLD D
 ....N ZN S ZN=$$H2U^%L1FRM($P(A,RZD,F))
 ....D SHOWZN(ZN,$G(MCF))
 ...W "</td>"
 ..W "<td width="""_$G(MWD($O(MWD(999),-1)))_"%"">&nbsp;</td>"
 ..W "</tr>",!
 .W "</table>",!,"</td>",!,"</tr>",!
 .
 .I $D(MRKV(ENDG+1)) D
 ..W "<tr><td>"
 ..I BG="" D
 ...D TBL1
 ...S ST=ENDG F  S ST=$O(MRKV(ST)) Q:ST=""  D SHAP(ST)
 ;
 W "</table></div>",!
 ;;I $G(PRINT) W "<hr>",!
 ;
 I BG'="",GI D  S BG=BG-1 G PC
 .N BG1 S BG1=$O(MRKV(9999),-1)
 .I ENDG S BG1=ENDG
 .I '$G(%ARG("NONEXTPG")) D
 ..W $$^%W1DICT("CONTINUENEXTPAGE"),!
 .D PAGEBREAK
 .;;F I=BG1+3:1:44 W "<br />"
 Q
 ;
 ;
GETMRKV(COD)
 D INIT
 D TMPREP
 N GLHD,I,MC,PRG,A
 ;
 D GLHD(COD)
 ;
 K MRKV S PRG=0,BEGG=0,ENDG=0,MC="",GI=0
 ;
 F I=1:1 Q:'$D(@GLHD@(I))  D
 .S A=$G(^(I))
 .I A["$" S PRG=1-PRG D
 ..I PRG S BEGG=I,MC=A D STRG(A) D  Q
 ...N N S N="" F  S N=$O(MRKV("G",N)) Q:N=""  D
 ....N L S L=$L($G(MRKV("G",N)))
 ....S MRKV("G")=$G(MRKV("G"))_L_","
 ...D GETMRKVGN(COD,I)
 ...
 ..I 'PRG S GI=I-BEGG+1,ENDG=I+1
 .
 .I PRG Q
 .;
 .D STR(I)
 .
 .N N S N="" F  S N=$O(MRKV(I,N)) Q:N=""  D
 ..N L S L=$L($G(MRKV(I,N)))
 ..I $G(MRKV(I,N,"FLD")) S L=L+2
 ..I $G(MRKV(I,N,"BIG")) S L=L*2
 ..S MRKV(I)=$G(MRKV(I))_L_","
 .I $D(@TMPREP@("M",I))#2 S MRKV(I)=^(I)
 Q
 ;
 ;
GETMRKVGN(COD,I)
 K MRKVGN
 N ST,NM D GLHD(COD)
 N I2 S I2=0
 N I1 F I1=I-2:-1:1 Q:'$D(@GLHD@(I1))  Q:$$SPA^%L1FRM($G(@GLHD@(I1)))?1"-"."-"
 I $$SPA^%L1FRM($G(@GLHD@(I1)))?1"-"."-" D
 .F I3=I1+1:1 Q:'$D(@GLHD@(I3))  Q:$$SPA^%L1FRM($G(@GLHD@(I3)))?1"-"."-"  D
 ..S ST=$G(@GLHD@(I3))
 ..N K S K=0
 ..N J S I2=I2+1
 ..I $$TYPREP(COD)'="H" F J=2:1:$L(ST,"|")-1 S K=K+1 D GETNM(ST,J,K,I2)
 ..I $$TYPREP(COD)="H" F J=$L(ST,"|")-1:-1:2 S K=K+1 D GETNM(ST,J,K,I2)
 ;
 I $$TYPREP(COD)="H" D
 .S K="" F  S K=$O(NM(K)) Q:K=""  D
 ..S I2="" F  S I2=$O(NM(K,I2)) Q:I2=""  D
 ...S NM(K)=NM(K,I2)_" "_$G(NM(K))
 ..S NM(K)=$$SPA^%L1FRM($$SP1^%L1FRM($G(NM(K))))
 ..S MRKVGN(K)=NM(K)
 ;
 I $$TYPREP(COD)'="H" D
 .S K="" F  S K=$O(NM(K)) Q:K=""  D
 ..S I2="" F  S I2=$O(NM(K,I2)) Q:I2=""  D
 ...S NM(K)=$G(NM(K))_" "_$G(NM(K,I2))
 ..S NM(K)=$$SPA^%L1FRM($$SP1^%L1FRM($G(NM(K))))
 ..S MRKVGN(K)=NM(K)
 ;
 Q
 ;
GETNM(ST,J,K,I2) ;
 S NM(K,I2)=$$SPA^%L1FRM($P(ST,"|",J))
 Q
 ;
SHAP(ST) ;
 Q:'ST
 D TMPREP
 S PRM=MRKV(ST)
 ;;W "PRM="_PRM
 I $$KAV(ST) S PRKAV=1-PRKAV,PRVHD=0 Q
 ;;I $G(PRINT) W "<hr>",!
 W "<tr"
 W ">" D  W "</tr>",! ;;I $G(PRINT) W "<hr>",!
 .S J=0
 .S RKV="" F  S RKV=$O(MRKV(ST,RKV)) Q:RKV=""  D
 ..S J=J+1
 ..N BIG S BIG=0 I $G(MRKV(ST,RKV,"BIG")) S BIG=1
 ..N FLD S FLD=0
 ..I $G(MRKV(ST,RKV,"FLD")) S FLD=MRKV(ST,RKV,"FLD") ; RKV LENGTH
 ..N WD
 ..S WD=$J($P(PRM,",",J)/MAX*100,0,0)
 ..I $G(@GLHD@(ST))["|" S MWD(J)=WD
 ..I $G(@GLHD@(ST))'["|",WD>50 S WD=WD\4
 ..W "<td width="""_WD_"%"""
 ..I PRKAV,$G(MRKV(ST,RKV,"PRVERT")) D HDSTYLE
 ..I BIG,'FLD W " align=""center"""
 ..E  W " align=""right"""
 ..I FLD D
 ...S ZN=$$SPA^%L1FRM(MRKV(ST,RKV))
 ...S TYP=$G(@TMPREP@("P",+ZN,"TYP"))
 ...I TYP="N" W " dir=""LTR"" align=""right"""
 ..W " >"
 ..D
 ...N ZN,TYP S TYP="" S ZN=$G(MRKV(ST,RKV))
 ...I BIG!FLD S ZN=$$SPA^%L1FRM(ZN)
 ...I FLD D
 ....S TYP=$G(@TMPREP@("P",+ZN,"TYP"))
 ....S ZN=$G(@TMPREP@("P",+ZN))
 ....;;S ZN=$$HBR^%L1FRM(ZN,FLD) ; -- FLD - RKV LENGTH
 ...W "<span style="""
 ...I 'PRKAV D
 ....W "color:"_$S('$$SPA^%L1FRM(ZN)&(TYP="N"):"grey",FLD&(TYP="N")&(ZN["-"):"red",1:"black")
 ...I PRKAV W "color:white"
 ...I BIG W ";font-size:"_$$^W3FSZ(12)
 ...I FLD,PRVHD!(ENDG&(ST>ENDG)) W ";font-weight:bold"
 ...W """>"
 ...I TYP="N",ZN["." S ZN=$$ZPT^%L1FRM(ZN)
 ...W $$H2U^%L1FRM(ZN)
 ..W "</span>"
 ..W "</td>"
 ;
 I MRKV(ST)'=$G(MRKV(ST+1)) D
 .W "</table></td></tr>",!
 .I $D(@GLHD@(ST+1)) W "<tr><td>" D TBL1
 ;
 Q
 ;
STR(I) ;
 N A,J,NRKV,FLD,BTW
 S A=$G(@GLHD@(I))
 S NRKV=1,J=MAX+1,FLD=0,PRSP=1,BIG=0,PRKAV=0,PRVERT=0
CYC S J=J-1 Q:J<1
 S BTW=$$BETWEEN(A,J,"|")
 I $E(A,J)=">" S:'BTW NRKV=NRKV+1 S FLD=$$FLDLEN(A,J),PRSP=0,PRKAV=0 G CYC
 I $E(A,J)="&" S:'BTW NRKV=NRKV+1,FLD=0 S PRSP=$S(PRVERT:0,1:1),PRKAV=0 G CYC
 I $E(A,J)="|" S NRKV=NRKV+1,FLD=0,PRSP=0,PRKAV=0 G CYC
 I $E(A,J)="#" S NRKV=NRKV+1,BIG=1-BIG S PRSP=0,PRKAV=0 G CYC
 I $E(A,J)="-",$TR(A,"- ","")="",PRSP S NRKV=NRKV+1,PRSP=0,PRKAV=1
 I $E(A,J)'=" ",PRSP S NRKV=NRKV+1,PRSP=0 I $E(A,J)'="-" S PRKAV=0
 I $E(A,J)=" ",PRKAV S NRKV=NRKV+1,PRKAV=0
 ;
 ;;I PRVERT,$E(A,J)'?1N S PRVERT=0
 ;
 S MRKV(I,NRKV)=$E(A,J)_$G(MRKV(I,NRKV))
 ;
 I '$G(MRKV(I,NRKV,"FLD")) S MRKV(I,NRKV,"FLD")=FLD
 I '$G(MRKV(I,NRKV,"BIG")) S MRKV(I,NRKV,"BIG")=BIG
 I '$G(MRKV(I,NRKV,"PRKAV")) S MRKV(I,NRKV,"PRKAV")=PRKAV
 ;
 I '$G(MRKV(I,NRKV,"PRVERT")) S MRKV(I,NRKV,"PRVERT")=BTW
 ;
 G CYC
 ;
 ;
FLDLEN(A,J)
 N J1,K S K=0 F J1=J:-1:1 S K=K+1 Q:$E(A,J1)="&"
 I $E(A,J1,J1+1)'?1"&"1N S K=0
 Q K
 ;
TBL1 ;
 W " <table border=""0"" cellspacing=""1"" "
 W "style=""width:100%;table-layout:fixed;"_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(FSZ)_""">"
 Q
 ;
KAV(ST) ;
 N N S N=""
 N PRKAV S PRKAV=0
 F  S N=$O(MRKV(ST,N)) Q:N=""  D
 .I $TR(MRKV(ST,N)," ","")?1"-"."-",'PRKAV S PRKAV=1 Q
 .I $TR(MRKV(ST,N)," ","")'?1"-"."-",$TR(MRKV(ST,N)," ","")'="" S PRKAV=-1
 I PRKAV<1 S PRKAV=0
 Q PRKAV
 ;
NOSPACE(ST,RKV) ;
 I $TR($G(MRKV(ST,RKV))," ","")'="" Q 1
 N NRKV S NRKV=$O(MRKV(ST,RKV))
 N PRKV S PRKV=$O(MRKV(ST,RKV),-1)
 I NRKV,$TR($G(MRKV(ST,NRKV))," ","")'="",PRKV,$TR($G(MRKV(ST,PRKV))," ","")'="" Q 1
 Q 0
 ;
HDSTYLE ;
 S BCL=$$BGHD^W3CSS("DRW")
 W " style=""background-color:"_BCL_";text-align:center;color:white;font-weight:bold;font-size:"_$$^W3FSZ(FSZ)_""""
 Q
 ;
STRG(A) ;
 N J,NRKV S J=MAX+1
 S NRKV=0
STRGC S J=J-1 Q:J<1
 I $E(A,J)=":" S NRKV=NRKV+1 G STRGC
 I $E(A,J)="$" G STRGC
 S MRKV("G",NRKV)=$E(A,J)_$G(MRKV("G",NRKV))
 I $$BETWEEN(A,J,":") S MRKV("G",NRKV,"FLD")=1
 I $$BETWEEN1(A,J,"$",":") S MRKV("G",NRKV,"FLD")=1
 G STRGC
 ;
BETWEEN(A,J,RZD) ;
 N PR S PR=0
 N K F K=J-1:-1:1 I $E(A,K)=RZD S PR=1 Q
 N K1 F K1=J+1:1:$L(A) I $E(A,K1)=RZD S PR=PR+1 Q
 I PR=2 Q 1
 Q 0
 ;
BETWEEN1(A,J,RZD1,RZD2) ;
 N PR S PR=0
 N K F K=J-1:-1:1 I $E(A,K)=RZD1 S PR=1 Q
 N K1 F K1=J+1:1:$L(A) I $E(A,K1)=RZD2 S PR=PR+1 Q
 I PR=2 Q 1
 Q 0
 ;
SELSORT ;
 N (JB,%ARG,%REM)
 N COD S COD=$$GET^%W1PRM("REPN") Q:COD=""  Q:COD["UNDEF"
 N SCR S SCR=COD
 I $D(@$$^W4REPSCR@(COD)) S SCR=$$SCR^W4REPSCR(COD)
 D TMPREP
 N CURSORT S CURSORT=+$$GET^%W1PRM("CURSORT")
 ;
 I $D(^[$$^W3MAIN]W4REP(COD))=11 D  G SELSORT1
 .N LNG S LNG=$$^%W1LNG I LNG="" S LNG="H"
 .N N S N="" F  S N=$O(^[$$^W3MAIN]W4REP(COD,"REP",LNG,N)) Q:N=""  D
 ..N A S A=$G(^(N))
 ..S MRKVGN(N)=$P(A,";",2)
 ;
 D GETMRKV(SCR)
 ;
 I $D(MRKVGN)<10 Q
 ;
SELSORT1 ;
 W "<select id=""sort"" onChange=""SwitchSort()"" >",!
 W "<option value=""0"">"_$$^%W1DICT("BASICSORT")_"</option>",!
 N N S N="" F  S N=$O(MRKVGN(N)) Q:N=""  D
 .W "<option value="""_N_""""_$S(N=CURSORT:" selected=""selected"" ",1:"")_" >"_$$H2U^%L1FRM(MRKVGN(N))_"</option>",!
 W "</select>",!
 Q
 ;
ASCDESC ;
 N CURAD S CURAD=$P($$GET^%W1PRM("CURSORT"),"~",2)
 W "<select id=""ascdesc"" onChange=""ChangeSort()"">",!
 W " <option value=""0"" "_$S('CURAD:" selected=""selected"" ",1:"")_" >"_$$^%W1DICT("ASCENDING")_"</option>",!
 W " <option value=""1"" "_$S(CURAD:" selected=""selected"" ",1:"")_" >"_$$^%W1DICT("DESCENDING")_"</option>",!
 W "</select>",!
 Q
 ;
SORT(COD,NOM) ;
 N K,N,A,SH,SORTVL,MG,BEGG,END
 D TMPREP,TMPREPB,VRM
 K @VRM
 N AD S AD=$P(NOM,"~",2)
 S NOM=+NOM
 I 'NOM D  Q
 .I '$D(@TMPREPB) Q
 .K @TMPREP
 .M @TMPREP=@TMPREPB
 ;
 S RZD=$$RZD
 ;
 D GETMRKV(COD)
 ;
 N SCR S SCR=$$SCR^W4REPSCR(COD)
 S F=0
 S N="" F  S N=$O(MRKV("G",N)) Q:N=""  D
 .I $G(MRKV("G",N,"FLD")) D
 ..S F=F+1
 ..S MG(F)=$$SPA^%L1FRM(MRKV("G",N))
 ;
 ;;M ^AA("W1FREP","MG0")=MG
 I '$D(MG(NOM)) Q
 ;
 I MG(NOM)?1"T"."T" D
 .S MG(NOM,"L")=$L(MG(NOM))
 .S MG(NOM,"T")="TX"
 .I $G(@$$^W4SCR@(COD,"G",NOM,"TYP"))'="" D
 ..S MG(NOM,"T")=^("TYP")
 ..S MG(NOM,"L")=$G(@$$^W4SCR@(COD,"G",NOM,"LMAX"))
 ;
 I MG(NOM)?1"9"."9" D
 .S MG(NOM,"L")=$L(MG(NOM))
 .S MG(NOM,"T")="9"
 .S MG(NOM,"DR")="0"
 ;
 I MG(NOM)?1"9"."9"1".9"."9" D
 .S MG(NOM,"L")=$L(MG(NOM))
 .S MG(NOM,"T")="9"
 .S MG(NOM,"DR")=$L($P(MG(NOM),".",2))
 ;
 N TYP S TYP=$G(@$$^W4SCR@(COD,"G",NOM,"TYP"))
 I TYP="D" S MG(NOM,"T")="D",MG(NOM,"L")=8 K MG(NOM,"DR")
 ;
 S MG(NOM,"L")=$G(@$$^W4SCR@(COD,"G",NOM,"LMAX"))
 ;
 S K=0,SH="" F  S SH=$O(@TMPREP@("G",SH)) Q:SH=""  S K=K+1  D
 .;;W "SH="_SH,!
 .N A S A=$G(^(SH))
 .S SORTVL=$P(A,RZD,NOM)
 .I SORTVL="" S SORTVL="-"
 .I MG(NOM,"T")="TX" D
 ..S SORTVL=$$ENG^%L1FRM($S($$^%W1DIR="RTL":$$INV^%L1FRM(SORTVL),1:SORTVL),MG(NOM,"L"))
 ..D SORTVLI
 .I MG(NOM,"T")="E"!(MG(NOM,"T")="T") D
 ..S SORTVL=$TR(SORTVL,"-:","")
 ..S SORTVL=$$ENG^%L1FRM(SORTVL,MG(NOM,"L"))
 ..D SORTVLI
 .I MG(NOM,"T")="H" D
 ..S SORTVL=$$ENG^%L1FRM($$INV^%L1FRM(SORTVL),MG(NOM,"L"))
 ..D SORTVLI
 .I MG(NOM,"T")="D" D
 ..S SORTVL=$$^%L1DC(SORTVL,3)
 ..D SORTVLI
 .I MG(NOM,"T")="9",MG(NOM,"DR")=0 D
 ..;S SORTVL=$$HBR^%L1FRM(SORTVL,MG(NOM,"L"))
 ..S SORTVL=+SORTVL
 ..D SORTVLIN
 .I MG(NOM,"T")="9",MG(NOM,"DR") D
 ..S SORTVL=$J(SORTVL,MG(NOM,"DR"),MG(NOM,"DR"))
 ..I SORTVL=0 S SORTVL=""
 ..D SORTVLIN
 .S @VRM@(SORTVL)=A
 ;
 K @TMPREP@("G")
 S SH=0
 S AD=$S(AD:-1,1:1)
 ;
 S N="" F  S N=$O(@VRM@(N),AD) Q:N=""  D
 .S A=$G(^(N))
 .S SH=SH+1
 .S @TMPREP@("G",SH)=A
 K @VRM
 ;
 ;;M ^AA("W1FREP","MG")=MG
 Q
 ;
SORTVLI ;
 ;;W "  SORTVLI",!
 N J
 F J=1:1 Q:'$D(@VRM@(" "_$TR(SORTVL,"-","")_$TR($J(J,4)," ",0)))
 S SORTVL=" "_$TR(SORTVL,"-","")_$TR($J(J,4)," ",0)
 ;;W "  ENDSORTVLI",!
 Q
 ;
SORTVLIN ;
 ;;W "  SORTVLIN",!
 N J
 N BG S BG=15*(10**16)
 ;
 S BG=BG+$TR($J(SORTVL,2,2),".","")
 ;;F J=BG:1 Q:'$D(@VRM@(BG+J*.0001))
 ;;S SORTVL=BG+(J*.0001)
 S SORTVL="0"_BG_$TR($J(SH,5)," ",0)
 ;;W "  ENDSORTVLIN",!
 Q
 ;
INIT ;
 S MAX=79,MAXG0=45,BG=""
 D FSZ
 Q
 ;
FSZ S FSZ=10 Q
 ;
RZD(STAM) Q "\"
 ;
GLHD(COD) ;
 S GLHD=$$BG^W4SHP_""""_COD_"s"")"
 Q
 ;
TMPREP ;
 S TMPREP=$$^W4MAIN("TMPREP")
 Q
 ;
TMPREPB ;
 S TMPREPB=$$^W4MAIN("TMPREPB")
 Q
 ;
VRM ;
 S VRM=$$^W4MAIN("VRM")
 Q
 ;
TYPREP(COD) ;
 Q $G(@$$^W4SCR@(COD))
 ;
PAGEBREAK ;
 W "<p style=""page-break-before:always"">",!
 Q
 ;
 ;
SHOWZN(ZN,MCF) ;
 N PRBOLD S PRBOLD=0
 I $L(MCF),MCF["9",MCF["." D
 .I $E(ZN,1,3)="<B>" S ZN=$P(ZN,"<B>",2) S PRBOLD=1
 .I ZN["[" Q
 .S DR=$L($P(MCF,".",2))
 .S ZN=$J(ZN,DR,DR)
 .S ZN=$$ZPT^%L1FRM(ZN) ; --- LEV 08/02/18
 .I 'ZN S ZN="&nbsp;"
 ;
 D
 .I $TR(ZN,"[] ","")<0 W "<span style=""color:red"_$S(PRBOLD:";font-weight:bold",1:"")_""">&nbsp;"_ZN_"&nbsp;</span>" Q
 .I PRBOLD W "<span style=""font-weight:bold;font-size:"_$$^W3FSZ(11)_""">&nbsp;"_ZN_"&nbsp;</span>" Q
 .W "&nbsp;"_ZN_"&nbsp;"
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
