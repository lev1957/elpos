W4HZTFR ; [ 02.01.27 12:16 ] [ 15.06.26 14:32 ] [ 10.06.26 13:31 ] 
 N (JB,%ARG,NMB,CODE,%REM)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ; -------------------------- IF MOVING FROM OTHER TAME - MVFROM (ONLOAD)
 I $G(TXT)'="BACK" K TXT
 D KILL^%W3DEB("W4HZTFR")
 K @$$^W4MAIN("TMPCLICK")
 N HZM S HZM=$$GETP^%W1PRM("HZM")
 ;;I HZM'<1,$$STAGE^W4HZMST(HZM)=1 Q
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
 D TMPS^W4MENU
 ;
 I $G(@TMPS@("UR"))>1 S @TMPS@(1,"LAST")=""
 S @TMPS@("UR")=1
 D PUT^%W1PRM("URMENU",1)
 ;
 S PG=$$PG^W4MENUBT(1) S:PG<1 PG=1
 S N=$G(@TMPS@(1,"BEG",PG))
 I 'N S N=""
 K @TMPS@(2,"LAST")
 S @TMPS@(2,"PG")=1
 ;
 I $D(@$$^W3TMPORD@(JB,1)) D  ; -- 31/08/21
 .W "<script>",!
 .W " var term=PBot().document.getElementById(""termid"")",!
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
 S SH=1,TF=1,(CWND,CWNDOLD,CWNDOLD(TF))=1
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
 S COLX=5,COLY=7
 I $$COLXGR^W4PRM S COLX=$$COLXGR^W4PRM
 I $$COLYGR^W4PRM S COLY=$$COLYGR^W4PRM
 ;
 I $$^W4SMALL S COLX=$$COLXGRMSF^W4PRM,COLY=$$COLYGRMSF^W4PRM Q
 ;
 I $$^W4TABLET=1 D  S COLY=5 Q  ;;S COLX=5,COLY=5 Q
 .I COLX>7 S COLX=7
 ;
 I $$^W4TABLET=2 D  Q  ;;S COLX=4,COLY=6 Q
 .I COLX>4 S COLX=4
 .I '$$GRITVW^W4PRM S COLY=8
 .S COLY=6
 ;
 D TMPTFR
 ;
 I $$AUTOGR^W4PRM,'$$GRITVW^W4PRM D  Q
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
 S:'COLX COLX=5 S:'COLY COLY=7
 I $$GRITVW^W4PRM,COLX<5 S COLX=5
 I $$GRITVW^W4PRM,COLY>4 S COLY=4
 ;
 N NMB S NMB=$$GETP^%W1PRM("NMB")
 I $$^W4MSL(NMB),$$GRITVW2^W4PRM,'$$GRITMSL^W4PRM S COLX=6,COLY=6 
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
 .N A,CDKV S A=$G(^(N)),CDKV=$G(^(N,"KV")) Q:CDKV=""  ;; $TR($E(A,$L(A)-LCOD+1,$L(A))," ","")
 .I $$FASTGR^W4HD,'$$FULLHD^W4HD,$D(@$$^W4GL("W4FASTGR")@(CDKV)) Q
 .N CURDEP S CURDEP=$$GETP^%W1PRM("CURDEP")
 .I CURDEP,$$DEPG^W4P(CDKV)'=CURDEP Q
 .I $E(CDKV,1,2)="<>" I $G(@TMPTFR@(1,N-1,"KV"))'["<>",L>0 S L=COLX
 .S L=L+1 I L>COLX S L=1,K=K+1 Q:K>COLY
 .S NMKV=$E(A,1,$L(A)-LCOD) ;; +1
 .I NMKV["+",NMKV'[" + " S NMKV=$$RPL^%L1FRM(NMKV,"+"," + ")
 .I $E(CDKV,1,2)="<>" D
 ..N IND
 ..I $$^%W1DIR="RTL" S IND=$P(A," ",$L(A," ")) Q:IND=""
 ..I $$^%W1DIR="LTR" S IND=$P(A," ") Q:IND=""
 ..S CDKV="<>"_IND
 .
 .N TX S TX="<table width=""100%""><tr>"
 .I $$CDKV^W3PRM S TX=TX_"<td>"_CDKV_"</td>"
 .
 .N PIC
 .S PIC=$$GETP^%W1PRM("MSD")_"/grp/w4grp"_CDKV_".jpg"
 .I '$$^W4SMALL,$$GRPIC^W4PRM,$$EXIST^%L1ZOS($$WEBL^W3MAIN_PIC) S MTXT(K,L,"PIC")=PIC
 .S TX=TX_"<td "
 .
 .S TX=TX_" class=""cellhd"" style=""" D
 ..I '$$GETP^%W1PRM("SHOWRCPT") D
 ...I $L($$FGCOLOR(CDKV)) S TX=TX_"color:"_$$FGCOLOR(CDKV)_";"
 ...N BGC S BGC=$$BGCOLOR(CDKV)
 ...I BGC="" S BGC="rgba(255,255,255,0.5)"
 ...S TX=TX_"background-color:"_BGC
 ..I CDKV=$$CURGR S TX=TX_";text-decoration:underline"
 ..I $$^W4TABLET=2 S TX=TX_";font-weight:bold"
 ..D SZ
 .S TX=TX_""">"_$$H2U^%L1FRM(NMKV)_"</td>"
 .
 .S TX=TX_"</tr></table>"
 .
 .S MTXT(K,L)=TX
 .
 .S MTXT(K,L,"TO")="TfrClick('"_NMB_"','"_CDKV_"')"
 .S MTXT(K,L,"I")=CDKV
 .I $L($$BGCOLOR(CDKV)) S MTXT(K,L,"BG")=$$BGCOLOR(CDKV)
 .I '$L($$BGCOLOR(CDKV)) S MTXT(K,L,"BG")="white"
 .I CDKV=$$CURGR S MTXT(K,L,"BORDER")="2px brown solid"
 ;
 D TMPS^W4MENU
 S @TMPS@(1,"LAST")=$S(N="":"END",1:N0)
 Q
 ;
 ;
VIEW ;
 I $$HZGDEP^W4PRM D GROUP
 N KOT S KOT=$$^%W1DICT("MENU")
 N HG S HG=92
 I $$GRITVW^W4PRM S KOT="",HG=100
 I $$^W4SMALL!(COLY>7) S KOT="",HG=100
 S %ARG("GRAD")="#EFEFEF<>#FFFFFF"
 D ^W4SHEET(KOT,"","","",HG,"","")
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
 S LCOD=6 I $$SCANER^W4PRM!($$SUPER^W3PRM&'$$NOCD8^W3PRM) S LCOD=8
 I $G(@$$^W4PRM@("LCOD")) S LCOD=^("LCOD")
 ;
 S KVZ=$$^W4PARCAT K MTXT
 Q
 ;
 ;
CRSUG N NCRSUG N N,SUG,VWSUG
 I '$D(NMB) S NMB=$$GET^%W1PRM("NMB")
 N SUGS S SUGS="" I $G(NMB) S SUGS=$$SUGS^W4L(NMB)
 N MSUG
 ;
 I $G(@$$^W4PARCAT),$D(@$$^W4PARCAT)=11 Q
 ;
 K @$$^W4PARCAT
 N MENUDAY S MENUDAY=0
 N N
 S N="" F  S N=$O(@$$^W4GL("W3PAR")@(N)) Q:N=""  D
 .K ^(N,"DAYS"),^("SHAA")
 ;
 N P1DZ,DTY I '$D(P1DZ) S P1DZ=$$^W4DZ
 S DTY=$$^%L1DC(P1DZ,8)
 ;
 I $G(@$$^W4GL("W3PRTHRD")@(+DTY)) D  ; ---------  TAFRIT YOMI
 .N A S A=$G(^(+DTY)) Q:'A
 .N N1 S N1="" F  S N1=$O(@$$^W4GL("W3PARM")@(A,N1)) Q:N1=""  D
 ..I $G(@$$^W4GL("W3PARM")@(A,N1,"DAYS"))'="" S @$$^W4GL("W3PAR")@(N1,"DAYS")=$G(@$$^W4GL("W3PARM")@(A,N1,"DAYS"))
 ..I $G(@$$^W4GL("W3PARM")@(A,N1,"SHAA"))'="" S @$$^W4GL("W3PAR")@(N1,"SHAA")=$G(@$$^W4GL("W3PARM")@(A,N1,"SHAA"))
 ;
 S SUG="" F  S SUG=$O(@$$^W4GL("PARSUG")@(SUG)) Q:SUG=""  D
 .I $$NOSUG^W3HZTFR(SUG,P1DZ) Q
 .S MSUG=$P($G(@$$^W4GL("PARSUG")@(SUG,1)),"\",9)
 .I MSUG'?.P,("^"_MSUG_"^")[("^"_SUGS_"^") Q
 .I SUGS,$G(@$$^W4GL("W4NOSUGS")@(SUG,SUGS)) Q
 .I $$^W4MM,$P(SUG,"-")'=$$GETP^%W1PRM("MSD") Q
 .S VWSUG=$G(@$$^W4GL("W3SUG")@(SUG))
 .I $$^W4MSL(NMB),VWSUG=2 Q
 .I $$^W4MSD(NMB),VWSUG=3 Q
 .S @$$^W4PARCAT@(SUG)=""
 ;
 I '$$GRITVW^W4PRM,'$$^W4TABLET!$$FASTITTB D
 .N IT S IT="" F  S IT=$O(@$$^W4GL("W4ITFAST")@(IT)) Q:IT=""  D
 ..N IND S IND=$G(^(IT))
 ..S @$$^W4PARCAT@("<>"_(IND+10000))=IT
 ;
 ;
 D
 .;;I $$SUPER^W3PRM J ^W4CRCAT(JB) Q  ; ???
 .D ^W4CRCAT(JB)
 Q
 ;
 ;
CRSUG0 N NCRSUG N N,SUG,VWSUG
 I '$D(NMB) S NMB=$$GET^%W1PRM("NMB")
 I $G(@$$^W4PARCAT),$D(@$$^W4PARCAT)=11 Q
 K @$$^W4PARCAT
 N SUGS S SUGS="" I $G(NMB) S SUGS=$$SUGS^W4L(NMB)
 N MSUG
 I '$D(P1DZ) S P1DZ=$$^W4DZ
 S N="" F  S N=$O(@$$^W4GL("PAR")@(N)) Q:N=""  D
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
 ;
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
 F I=1:1:70 S $P(HD,"~",I)="#"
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
 S ^AA("W4HZTFR-HEAD","HD")=HD
 S ^AA("W4HZTFR-HEAD","TMPORD")=$G(@$$^W3TMPORD)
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
 ;
 I KVZ[$$^W4PARCAT D
 .N P1HZTF S P1HZTF=""
 .I $$CATOLD D CRSUG0 Q
 .D CRSUG
 ;
 I $$TFRM D
 .S KVZ=$$^W4GL("W3TFRM")_"(JB)" ;-- MISSADOT
 ;
 I $$TFRM!$$CATOLD,'$G(@$$^W4PRM@("CRPARCAT")) D
 .N N S N="" F  S N=$O(@KVZ@(N)) Q:N=""  I $D(@KVZ@(N))<10 D KKVZ(N)
 ;
 ;--------------- SIDUR KVUZOT
 D SIDKVZ K SH0L
 ;
 I $D(@$$^W4GL("W4ITFAST"))>9,$$GRITVW^W4PRM!($$^W4TABLET&'$$FASTITTB) D
 .I $$SF^W4PRM,$$^W4MYDVN'=15,$$^W4MYDVN'=51 Q  ; -- 12/12/19 LEV
 .N TMPTFR D TMPTFR
 .S @TMPTFR@(1,.1)=$$TV^%W1DICT($$^%W1LNG,"MOSTINUSE")_$J(.1,7)
 .S @TMPTFR@(1,.1,"KV")=.1
 .
 .D PUT^%W1PRM("CDKV",.1)
 Q
 ;
 ;
CATOLD(STAM) ;
 Q $$CATOLD^W4PRM
 ;
TFRM(STAM) ;
 I $D(@$$^W4GL("W3TFRM")@(JB))=11,@$$^W4GL("W3TFRM")@(JB) Q 1
 Q 0
 ;
MVFROM(STAM) ;
 Q $$MVFROM^W4ORDVFN(1)
 ;
START ;
 D KILL^%W1PRM("SRCH"),KILL^%W1PRM("ABC")
 D KILL^%W1PRM("CDKV")
 D KILL^%W1PRM("NEWPRT")
 D INITUR^W4MENU(1)
 Q
 ;
BGCOLOR(CDKV) ;
 I CDKV=".1" Q "#FF6A00<>#FFF960"
 N CV S CV=$P($G(@$$^W4GL("PARSUG")@(CDKV,1)),"\",2)
 I CV'["<>" Q $$^W1CV(CV)
 Q $$^W1CV($P(CV,"<>"))_"<>"_$$^W1CV($P(CV,"<>",2))
 ;
FGCOLOR(CDKV) ;
 N FG
 S FG=$P($G(@$$^W4GL("PARSUG")@(CDKV,1)),"\",3)
 I FG="" S FG=$$BGCOLOR^W4CSS
 S FG=$$^W1CV(FG)
 Q FG
 ;
DEFSD(STAM) ;
 I $$SCANER Q 1
 N MYDVN S MYDVN=$$^W4MYDVN
 I $$KUPA^W4PLUK(MYDVN) Q 1
 I $$^W6 Q 1
 N NMB S NMB=$$GET^%W1PRM("NMB") I 'NMB Q ""
 N SUGS S SUGS=$$SUGS^W4L(NMB) I 'SUGS Q ""
 N SD S SD=$G(@$$^W4PRM@("DIAPSD",SUGS))
 I SD?." " S SD=$P($G(@$$^W4GL("SUGS")@(SUGS,1)),"\",4)
 I SD?." " Q ""
 I SD["-" Q ""
 I SD?1N.N Q SD
 ;
 I SD?1N.N Q 1_";"_SD
 Q ""
 ;
STADD(PRM) ;
 N (JB,%ARG,%REM,PRM)
 D PUT^%W3DEB("W4HZTFR-STADD","PRM=PRM")
 S NMB=$$GETP^%W1PRM("NMB")
 S CD=$P(PRM,";")
 S QN=$P(PRM,";",2)
 I $$SUPER^W3PRM S CD=$$^W4CDSUPR(CD)
 I $$GETP^%W1PRM("NMB") S PRMHNMB=$$GETP^%W1PRM("NMB")
 S TXT="0~"_CD_"~"_$$SHEM^W4P(CD)_"~"_$$MH^W4P(CD)_"~"_QN
 S RES=$$^W4STADD(TXT)
 I 'RES Q RES
 Q $$^W4CLWTXT(TXT)
 ;
 ;
SCANER(STAM) ;
 Q +$$GETP^%W1PRM("SCANER")
 ;
SZ ;
 N SZ S SZ=$S(COLX<6:14,COLX<8:12,COLX<9:11,1:10)
 I $$1024^W4WDSCR S SZ=SZ-1
 I $G(@$$^W4PRM@("FSZGR"))>8 S SZ=^("FSZGR")
 ;;I $$^W4TABLET=1 S SZ=SZ+1
 I $$^W4TABLET=2 S SZ=SZ+2
 S TX=TX_";font-size:"_$$^W3FSZ(SZ)_";"
 Q
 ;
 ;
GROUP ;
 S MGROUP=1
 ;
 N I0 S I0=0
 ;
 I '$G(@$$^W4PRM@("NOALLDEP")) D
 .S I0=I0+1
 .S MGROUP(I0,"I")="ALL"
 .S MGROUP(I0)=$$^%W1DICT("ALLDEPS")
 .S MGROUP(I0,"TO")="ClickDep('ALL')"
 .I '$$GET^%W1PRM("CURDEP") D
 ..S MGROUP(I0,"BG")="YELLOW"
 ..S MGROUP(I0,"FG")="BROWN"
 ;
 N COLOR,DEP,I S COLOR=0 S I0=I0+1
 D
 .S DEP="" F I=I0:1 S DEP=$O(@$$^W4GL("DEP")@(DEP)) Q:DEP=""  D
 ..N DEP1 S DEP1=$G(@$$^W4GL("DEP")@(DEP))
 ..S DEP1=$$^W4NM(DEP1)
 ..S MGROUP(I)=$S($$TMPENG^%W1LNG:DEP1,1:$$H2U^%L1FRM(DEP1))
 ..S MGROUP(I,"I")=DEP
 ..S MGROUP(I,"TO")="ClickDep('"_DEP_"')"
 ..I DEP=$$GETP^%W1PRM("CURDEP") D
 ...S MGROUP(I,"BG")="YELLOW"
 ...S MGROUP(I,"FG")="BROWN"
 Q
 ;
SETDEP(DEP) ; 
 D PUT^%W1PRM("CURDEP",$G(DEP))
 Q 
 ;
FASTITTB() ; 
 I '$$^W4TABLET Q 0
 Q $G(@$$^W4PRM@("FASTITTB"))
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 



