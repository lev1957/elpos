W4HZTFR ; [ 07.08.12 05:43 ] [ 05.07.12 13:08 ] [ 19.06.12 19:13 ]
 N (JB,%ARG,NMB,CODE,%REM)
 ; -------------------------- IF MOVING FROM OTHER TAME - MVFROM (ONLOAD)
 I $G(TXT)'="BACK" K TXT
 D KILL^%W3DEB("W4HZTFR")
 I $$SCANER D ^W4SCANER Q
 ;
 S MSD=$$GET^%W1PRM("MSD")
 S NMB=$$GET^%W1PRM("NMB")
 ;
 D PUT^%W3DEB("W4HZTFR","JB=JB & MLZR=MLZR & NMB=NMB & ARG=[%ARG")
 Q:'$G(JB)
 S COLX=5,COLY=7
 I $$^W4SMALL S COLX=4,COLY=5
 D PUT^%W1PRM("PGSZKV",COLX*COLY)
 D TMPTFR
 ;
 D TMPS^W4MENUBT
 ;
 I $G(@TMPS@("UR"))>1 S @TMPS@(1,"LAST")=""
 S @TMPS@("UR")=1
 D PUT^%W1PRM("URMENU",1)
 ;
 ;;S N=$G(@TMPS@(1,"LAST",$G(@TMPS@(1,"PG"))-1))
 S N=$G(@TMPS@(1,"LAST"))-1
 I 'N S N=""
 K @TMPS@(2,"LAST")
 S @TMPS@(2,"PG")=1
 ;
 I $D(@$$^W3TMPORD@(JB,1)) D
 .W "<script>",!
 .W " var term=parent.bot.document.getElementById(""termid"")",!
 .W " if (term !==null && term !==undefined) {term.style.visibility='visible'}",!
 .W "</script>",!
 ;
 D ^W4IN
 ;
BG ;
 S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ERWB^%L1X"
 D TMPTFR
 D HEAD
 ;
BGI D CRTMPTF
 D
 .N N,I
 .S N="" F I=1:1 S N=$O(@TMPTFR@(1,N))  Q:N=""
 .I I>35,'$$^W4SMALL S COLX=7
 ;
M S SH=1,TF=1,(CWND,CWNDOLD,CWNDOLD(TF))=1
 S CURTF=TF,FL10=1,(PG,PGOLD(TF))=1
 ;
 D BODY
 ;
H D VIEW
 Q
 ;
 ;
TMPTFR ;
 S TMPTFR="^[$$^W3MAIN]TMPTF($$^%W1JB)"
 Q
 ;
 ;
BODY ;
 N I,K,L,N0 S K=1,L=0 K MTXT
 S N0=""
 F  S N=$O(@TMPTFR@(1,N))  Q:N=""  D  Q:K>COLY
 .S L=L+1 I L>COLX S L=1,K=K+1 Q:K>COLY
 .S N0=N
 .N A,CDKV S A=$G(^(N)),CDKV=$TR($E(A,$L(A)-LCOD+1,$L(A))," ","")
 .S NMKV=$E(A,1,$L(A)-LCOD+1)
 .N TX S TX="<table>"
 .S TX=TX_"  <tr>"
 .
 .I $$CDKV^W3PRM S TX=TX_"<td>"_CDKV_"</td>"
 .S TX=TX_"<td "
 .S TX=TX_" class=""cellhd"" style=""" D
 ..I $L($$FGCOLOR(CDKV)) S TX=TX_"color:"_$$FGCOLOR(CDKV)_";"
 ..I CDKV=$$CURGR S TX=TX_"text-decoration:underline;"
 .S TX=TX_""">"_$$H2U^%L1FRM(NMKV)_"</td>"
 .
 .S TX=TX_"</tr></table>"
 .
 .S MTXT(K,L)=TX
 .S MTXT(K,L,"TO")="TfrClick('"_NMB_"','"_CDKV_"')"
 .I $L($$BGCOLOR(CDKV)) S MTXT(K,L,"BG")=$$BGCOLOR(CDKV)
 ;
 D TMPS^W4MENUBT
 S @TMPS@(1,"LAST")=$S(N="":"END",1:N0)
 Q
 ;
 ;
VIEW ;
 N KOT S KOT=$$^%W1DICT("MENU")
 I $$^W4SMALL S KOT=""
 D ^W4SHEET(KOT,"","")
 Q
 ;
SIDKVZ ;
 D ^W3SIDKVZ
 Q
 ;
KKVZ K @KVZ
 Q
 ;
INV(KVZ,GL) ;
 D INV^W3SIDKVZ(KVZ,GL)
 Q
 ;
 ;
INIT ;
 S LCOD=5 I $$SCANER^W4PRM S LCOD=8
 ;
 S KVZ="@$$^W4PARCAT@(N)" K MTXT
 I $D(@$$^W4GL("P1TFR"))=11,$G(@$$^W4GL("P1TFR")) D
 .S KVZ="^[$$^%W1UCI(JB)]P1TFR(N)" ;--- TAFRIT JOMI
 Q
 ;
 ;
CRSUG N NCRSUG N N,SUG,VWSUG
 I '$D(NMB) S NMB=$$GET^%W1PRM("NMB")
 K @$$^W4PARCAT
 I '$D(P1DZ) S P1DZ=$$^W4DZ
 S N="" F  S N=$O(@$$^W4GL("PAR")@(N)) Q:N=""  D
 .;;I $L(N)>6,$D(P1HZTF) Q
 .I $G(@$$^W4GL("W3PAR")@(N))=0 Q
 .I $$P1HZTF^W4PARUS(N,$G(NMB)) D
 ..S SUG=+$$SUG^W4P(N) Q:SUG=""
 ..Q:$$NOSUG^W3HZTFR(SUG,P1DZ)
 ..S VWSUG=$G(@$$^W4GL("W3SUG")@(SUG))
 ..I $$^W4MSL(NMB),VWSUG=2 Q
 ..I $$^W4MSD(NMB),VWSUG=3 Q
 ..S @$$^W4PARCAT@(SUG,N)=""
 Q
 ;
 ;
HEAD ;
 I '$D(JB),$D(%ARG("JB")) S JB=%ARG("JB")
 Q:$$^W3MENU  Q:$$CLOSEORD(JB)
 N I,T,R,HD,FLD,REG
 S T=$$T^W3HZHD
 S R=$$R^W3HZHD
 S HD=""
 ;
 I $$AHUZ^W3HZMST(JB)="" D PUT^W3HZMST(JB,"AHUZ",$$AHUZ)
 I $$^W4MSD(+$$GET^%W1PRM("NMB")) Q
 ;
 F I=1:1:50 S $P(HD,"~",I)="#"
 F I=1:1:$L(T,";") D
 .S FLD=$P(T,";",I) I FLD?.P Q
 .S REG=$$SPA^%L1FRM($P(R,";",I))
 .I $D(@FLD) S $P(HD,"~",I)=$$FLD(FLD,REG)
 ;
 I '$G(CODE) S CODE=$TR($$GET^%W1PRM("NMB"),"!-","")
 S CODE=$P(CODE,"~")
 I $G(CODE),$L(CODE)>3 S $P(HD,"~",27)=CODE
 ;
 I $P(HD,"~",6)'?2N1":"2N D
 .S $P(HD,"~",6)=$P(HD,"~",42)_":"_$P(HD,"~",43)
 ;
 F I=1:1:$L(HD,"~") D
 .I $P(HD,"~",I)?.P,$P(HD,"~",I)'="`" Q
 .S $P(@$$^W3TMPORD@(JB),"~",I)=$P(HD,"~",I)
 ;
 D PUT^%W3DEB("W4HZTFR-HEAD","HD=HD")
 ;
 Q
 ;
 ;
FLD(F,RG) ;
 N ST,ST1,IND S ST=$TR($G(@F),$C(160),"")
 I $E(ST)="?" S ST=$E(ST,2,255)
 N FL S FL=0,ST1=ST,IND=""
 I RG="H",$$^%W1LNG="H" D
 .S ST1=""
 .N J F J=1:1:$L(ST) D
 ..I $E(ST,J)="&",$E(ST,J+1)="#" S FL=1,J=J+1 Q
 ..I FL,$E(ST,J)=";" D  Q
 ...S FL=0 S:IND>1392&(IND<(1392+123)) ST1=ST1_$C(IND-1392) S IND=""
 ..I FL S IND=IND_$E(ST,J) Q
 ..S ST1=ST1_$E(ST,J)
 .S ST1=$$INVH^%L1FRM(ST1)
 Q ST1
 ;
AHUZ(STAM) ;
 Q $$AHUZ^W4MENUBT
 ;
CLOSEORD(JB) Q $$CLOSE^W3HZMST(JB)
 ;
CURGR(STAM) ;
 S KV=$$GET^%W1PRM("CURKV")
 Q KV
 ;
 ;
CRTMPTF ;
 D INIT
 I KVZ["^[$$^W3MAIN]PARCAT" D
 .N P1HZTF S P1HZTF=""
 .D CRSUG
 ;
 I $D(^[$$^%W1UCI(JB)]W3TFRM(JB))=11,^[$$^%W1UCI(JB)]W3TFRM(JB) D
 .S KVZ="^[$$^%W1UCI(JB)]W3TFRM(JB,N)" ;-- MISSADOT
 ;
 N N S N="" F  S N=$O(@KVZ) Q:N=""  I $D(@KVZ)<10 D KKVZ
 ;
 ;--------------- SIDUR KVUZOT
 D SIDKVZ K SH0L
 Q
 ;
MVFROM(STAM) ;
 Q $$MVFROM^W4ORDVFN(1)
 ;
START ;
 D KILL^%W1PRM("SRCH"),KILL^%W1PRM("ABC")
 D KILL^%W1PRM("CDKV")
 D INITUR^W4MENUBT(1)
 Q
 ;
BGCOLOR(CDKV) ;
 Q $P($G(@$$^W4GL("PARSUG")@(CDKV,1)),"\",2)
 ;
FGCOLOR(CDKV) ;
 N FG
 S FG=$P($G(@$$^W4GL("PARSUG")@(CDKV,1)),"\",3)
 I FG="" S FG=$$BGCOLOR^W4CSS
 Q FG
 ;
DEFSD(STAM) ;
 I $$SCANER Q 1
 N NMB S NMB=$$GET^%W1PRM("NMB") I 'NMB Q 0
 N SUGS S SUGS=$$SUGS^W4L(NMB) I 'SUGS Q 0
 N SD S SD=$G(@$$^W4PRM@("DIAPSD",SUGS))
 I SD="" Q 0
 I SD["-" Q 0
 I SD?1N.N Q 1_";"_SD
 Q 0
 ;
STADD(PRM) ;
 N (JB,%ARG,%REM,PRM)
 D PUT^%W3DEB("W4HZTFR-STADD","PRM=PRM")
 S NMB=$$GETP^%W1PRM("NMB")
 S CD=$P(PRM,";")
 S QN=$P(PRM,";",2)
 S TXT="0~"_CD_"~"_$$SHEM^W4P(CD)_"~"_$$MH^W4P(CD)_"~"_QN
 S RES=$$STADD^W4HZPRTN(TXT)
 I 'RES Q RES
 Q $$CLWEB^%L1FRM(TXT)
 ;
 ;
SCANER(STAM) ;
 Q +$$GETP^%W1PRM("SCANER")
