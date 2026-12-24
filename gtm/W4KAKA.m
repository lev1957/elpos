W4HZTFR ; [ 05.03.17 03:01 ] [ 04.03.17 22:56 ] [ 03.03.17 11:38 ] 
 N (JB,%ARG,NMB,CODE,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ; -------------------------- IF MOVING FROM OTHER TAME - MVFROM (ONLOAD)
 I $G(TXT)'="BACK" K TXT
 D KILL^%W3DEB("W4HZTFR")
 K @$$^W4MAIN("TMPCLICK")
 I $$SCANER D ^W4SCANER Q
 ;
 I $G(%ARG("FIRST")),$$GETP^%W1PRM("CURDEP")="",$G(@$$^W4PRM@("DEPDFLT")) D
 .D PUT^%W1PRM("CURDEP",@$$^W4PRM@("DEPDFLT"))
 ;
 S MSD=$$GET^%W1PRM("MSD")
 S NMB=$$GET^%W1PRM("NMB")
 ;
 D PUT^%W3DEB("W4HZTFR","JB=JB & MLZR=MLZR & NMB=NMB & ARG=[%ARG")
 Q:'$G(JB)
 D COLXY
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
 ;
 ;;S N=$G(@TMPS@(1,"LAST"))-1
 S PG=$$PG^W4MENUBT(1) S:PG<1 PG=1
 S N=$G(@TMPS@(1,"BEG",PG))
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
 D COLXY
M S SH=1,TF=1,(CWND,CWNDOLD,CWNDOLD(TF))=1
 S CURTF=TF,FL10=1,(PG,PGOLD(TF))=1
 ;
 D BODY
 ;
H D VIEW
 D ^W4PCACNT
 Q
 ;
 ;
COLXY ;
 I $$^W4SMALL S COLX=$$COLXGRMSF^W4PRM,COLY=$$COLYGRMSF^W4PRM Q
 ;
 S COLX=5,COLY=7
 D TMPTFR
 I $$AUTOGR^W4PRM D  Q
 .N N,I
 .S N="",I=0 F  S N=$O(@TMPTFR@(1,N))  Q:N=""  I N S I=I+1
 .I I>36 S COLX=7,COLY=7
 .I $$AUTOGR^W4PRM D
 ..I I>90,I<101 S COLX=10,COLY=10
 ..I I>80,I<91 S COLX=9,COLY=10
 ..I I>72,I<81 S COLX=9,COLY=9
 ..I I>64,I<73 S COLX=8,COLY=9
 ..I I>56,I<65 S COLX=8,COLY=8
 ..I I>49,I<57 S COLX=7,COLY=8
 ..I I>42,I<50 S COLX=7,COLY=7
 ..I I>36,I<43 S COLX=6,COLY=7
 ;
 I $$COLXGR^W4PRM S COLX=$$COLXGR^W4PRM
 I $$COLYGR^W4PRM S COLY=$$COLYGR^W4PRM
 S:'COLX COLX=5 S:'COLY COLY=7
 ;
 Q
 ;
TMPTFR ;
 S TMPTFR="^[$$^W3MAIN]TMPTF($$^%W1JB)"
 Q
 ;
 ;
BODY ;
 N I,K,L,N0 S K=1,L=0 K MTXT
 S N0=""
 ;
 S @TMPS@(1,"BEG")=N
 ;
 F  S N=$O(@TMPTFR@(1,N))  Q:N=""  D  Q:K>COLY  S N0=N
 .N A,CDKV S A=$G(^(N)),CDKV=$G(^(N,"KV")) ;; $TR($E(A,$L(A)-LCOD+1,$L(A))," ","")
 .N CURDEP S CURDEP=$$GETP^%W1PRM("CURDEP")
 .I CURDEP,$$DEPG^W4P(CDKV)'=CURDEP Q
 .S L=L+1 I L>COLX S L=1,K=K+1 Q:K>COLY
 .S NMKV=$E(A,1,$L(A)-LCOD+1)
 .N TX S TX="<table>"
 .S TX=TX_"  <tr>"
 .
 .I $$CDKV^W3PRM S TX=TX_"<td>"_CDKV_"</td>"
 .S TX=TX_"<td "
 .S TX=TX_" class=""cellhd"" style=""" D
 ..I $L($$FGCOLOR(CDKV)) S TX=TX_"color:"_$$FGCOLOR(CDKV)_";"
 ..I CDKV=$$CURGR S TX=TX_"text-decoration:underline;"
 ..D SZ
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
 I $$HZGDEP^W4PRM D GROUP
 N KOT S KOT=$$^%W1DICT("MENU")
 N HG S HG=92
 I $$^W4SMALL!(COLY>7) S KOT="",HG=100
 D ^W4KAKA1(KOT,"","","",HG)
 Q
 ;
SIDKVZ ;
 D ^W3SIDKVZ
 Q
 ;
KKVZ(N) K @KVZ@(N)
 Q
 ;
INV(KVZ,GL) ;
 D INV^W3SIDKVZ(KVZ,GL)
 Q
 ;
 ;
INIT ;
 S LCOD=6 I $$SCANER^W4PRM S LCOD=8
 I $G(@$$^W4PRM@("LCOD")) S LCOD=^("LCOD")
 ;
 S KVZ="^[$$^W3MAIN]PARCAT($$^%W1JB)" K MTXT
 I $D(@$$^W4GL("P1TFR"))=11,$G(@$$^W4GL("P1TFR")) D
 .S KVZ="^[$$^%W1UCI(JB)]P1TFR" ;--- TAFRIT JOMI
 Q
 ;
 ;
CRSUG N NCRSUG N N,SUG,VWSUG
 I '$D(NMB) S NMB=$$GET^%W1PRM("NMB")
 N SUGS S SUGS="" I $G(NMB) S SUGS=$$SUGS^W4L(NMB)
 N MSUG
 I $G(@$$^W4PARCAT),$D(@$$^W4PARCAT)=11 Q
 K @$$^W4PARCAT
 I '$D(P1DZ) S P1DZ=$$^W4DZ
 ;
 S SUG="" F  S SUG=$O(@$$^W4GL("PARSUG")@(SUG)) Q:SUG=""  D
 .Q:$$NOSUG^W3HZTFR(SUG,P1DZ)
 .S MSUG=$P($G(@$$^W4GL("PARSUG")@(SUG,1)),"\",9)
 .I MSUG'?.P,("^"_MSUG_"^")[("^"_SUGS_"^") Q
 .I $$^W4MM,$P(SUG,"-")'=$$GETP^%W1PRM("MSD") Q
 .S VWSUG=$G(@$$^W4GL("W3SUG")@(SUG))
 .I $$^W4MSL(NMB),VWSUG=2 Q
 .I $$^W4MSD(NMB),VWSUG=3 Q
 .;;I $G(@$$^W4PRM@("ONLY")),$D(@$$^W4GL("P1PARTAW"))>9,$G(NMB),$L(NMB)<4,$$^W4DLPK(NMB),'$D(@$$^W4GL("P1PARTAW")@(SUG)) Q
 .;;I $D(@$$^W4GL("P1PARTAW"))>9,$G(NMB),SUG,'$$^W4DLPK(NMB),$D(@$$^W4GL("P1PARTAW")@(SUG)) Q
 .;;I $G(@$$^W4PRM@("ONLY")),$D(@$$^W4GL("P1PARMSL"))>9,$G(NMB),$L(NMB)>3,'$D(@$$^W4GL("P1PARMSL")@(SUG)) Q
 .I $D(@$$^W4GL("P1PARMSL"))>9,$G(NMB),$L(NMB)<4,$D(@$$^W4GL("P1PARMSL")@(SUG)) Q
 .S @$$^W4PARCAT@(SUG)=""
 J ^W4CRCAT(JB)
 Q
 ;
CRSUG0 N NCRSUG N N,SUG,VWSUG
 I '$D(NMB) S NMB=$$GET^%W1PRM("NMB")
 I $G(@$$^W4PARCAT),$D(@$$^W4PARCAT)=11 Q
 K @$$^W4PARCAT
 N SUGS S SUGS="" I $G(NMB) S SUGS=$$SUGS^W4L(NMB)
 N MSUG
 I '$D(P1DZ) S P1DZ=$$^W4DZ
 S N="" F  S N=$O(@$$^W4GL("PAR")@(N)) Q:N=""  D
 .;;I $L(N)>6,$D(P1HZTF) Q
 .I $$NOPAR^W4PRTVW(N) Q
 .
 .I $$P1HZTF^W4PARUS(N,$G(NMB)) D
 ..S SUG=+$$SUG^W4P(N) Q:SUG=""
 ..Q:$$NOSUG^W3HZTFR(SUG,P1DZ)
 ..I SUG S MSUG=$P($G(@$$^W4GL("PARSUG")@(SUG,1)),"\",9) I ("^"_MSUG_"^")[("^"_SUGS_"^") Q
 ..S VWSUG=$G(@$$^W4GL("W3SUG")@(SUG))
 ..I $$^W4MSL(NMB),VWSUG=2 Q
 ..I $$^W4MSD(NMB),VWSUG=3 Q
 ..S @$$^W4PARCAT@(SUG,N)=""
 S @$$^W4PARCAT=1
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
 .I FLD[":" S FLD=$P(FLD,":")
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
 Q $$FLD^W3HZTFR(F,$G(RG))
 ;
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
 .I $$CATOLD D CRSUG0 Q
 .D CRSUG
 ;
 I $$TFRM D
 .S KVZ="^[$$^%W1UCI(JB)]W3TFRM(JB)" ;-- MISSADOT
 ;
 I $$TFRM!$$CATOLD D
 .N N S N="" F  S N=$O(@KVZ@(N)) Q:N=""  I $D(@KVZ@(N))<10 D KKVZ(N)
 ;
 ;--------------- SIDUR KVUZOT
 D SIDKVZ K SH0L
 Q
 ;
 ;
CATOLD(STAM) ;
 Q $$CATOLD^W4PRM
 ;
TFRM(STAM) ;
 I $D(^[$$^%W1UCI(JB)]W3TFRM(JB))=11,^[$$^%W1UCI(JB)]W3TFRM(JB) Q 1
 Q 0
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
 I $$KUPA^W4PLUK($$^W4MYDVN) Q 1
 N NMB S NMB=$$GET^%W1PRM("NMB") I 'NMB Q ""
 N SUGS S SUGS=$$SUGS^W4L(NMB) I 'SUGS Q ""
 N SD S SD=$G(@$$^W4PRM@("DIAPSD",SUGS))
 I SD="" S SD=$P($G(@$$^W4GL("SUGS")@(SUGS,1)),"\",4)
 I SD="" Q ""
 I SD["-" Q ""
 I SD?1N.N Q SD
 ;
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
 S RES=$$^W4STADD(TXT)
 I 'RES Q RES
 Q $$CLWEB^%L1FRM(TXT)
 ;
 ;
SCANER(STAM) ;
 Q +$$GETP^%W1PRM("SCANER")
 ;
SZ ;
 N SZ S SZ=$S(COLX<7:11,COLX<9:10,COLX<11:9,1:8)
 S TX=TX_";font-size:"_$$^W3FSZ(SZ)
 Q
 ;
GROUP ;
 S MGROUP=1
 ;
 S MGROUP(1,"I")="ALL"
 S MGROUP(1)=$$^%W1DICT("ALLKINDS")
 S MGROUP(1,"TO")="ClickGroup('ALL')"
 I '$$GET^%W1PRM("CURDEP") D
 .S MGROUP(1,"BG")="YELLOW"
 .S MGROUP(1,"FG")="BROWN"
 ;
 N COLOR,DEP S COLOR=0
 S DEP="" F I=2:1 S DEP=$O(@$$^W4GL("DEP")@(DEP)) Q:DEP=""  D
 D
 .S DEP="" F I=2:1 S DEP=$O(@$$^W4GL("DEP")@(DEP)) Q:DEP=""  D
 ..S MGROUP(I)=$$H2U^%L1FRM($G(@$$^W4GL("DEP")@(DEP)))
 ..S MGROUP(I,"I")=DEP
 ..S MGROUP(I,"TO")="ClickGroup('"_DEP_"')"
 ..I DEP=$$GETP^%W1PRM("CURDEP") D
 ...S MGROUP(I,"BG")="YELLOW"
 ...S MGROUP(I,"FG")="BROWN"
 Q
 ;
SETDEP(DEP) ; 
 D PUT^%W1PRM("CURDEP",$G(DEP))
 Q 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
