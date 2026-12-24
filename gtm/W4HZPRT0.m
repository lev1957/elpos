W4HZPRTN(CDKV) ; [ 02.07.18 11:33 ] [ 28.06.18 14:12 ] [ 31.05.18 11:22 ] 
 ; IN: N - COD KVUZA
 ;     ITEMSHOW - SHOW ITEM PICTURE
 ; ---------------------------------------------------------
 N (JB,%REM,NMB,CDKV,HZM,MLZR,LKHN,SRCH,%ARG,ITEMSHOW,SCRY,MENU)
 ;;S GLRY=1
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 I '$G(JB),$D(%ARG("JB")) S JB=%ARG("JB")
 Q:'$G(JB)
 Q:$G(%ARG("SHOW"))=0
 ;
 D KILL^%W3DEB("W4HZPRTN")
 K @$$^W4MAIN("TMPCLICK")
 S MSD=$$GET^%W1PRM("MSD")
 D GETNMB
 S SRCH=$TR($G(SRCH),"\","/")
 I SRCH["<UNDEF" S SRCH=""
 D PUT^%W3DEB("W4HZPRTN","NMB=NMB & MSD=MSD & SRCH=SRCH &CDKV=CDKV & ARG=[%ARG")
 D SVKV
 D UR2
 D PUT^%W1PRM("SRCH",SRCH)
 D PUT^%W1PRM("NEWPRT",1)
 S PR800=$$GET^%W1PRM("PR800")
 ;;W !,"CDKV="_CDKV,! ; ***
 I '$G(CDKV),'$L($G(SRCH)) Q
 ;
 K @$$^W4MAIN("TMPTF")@(2),@$$^W4MAIN("TMPTF")@(3)
 D PUT^%W1PRM("SHID","")
 ;
P ;
 D INIT^W3HZTFR
 ;
 S LASTCD="",CURCD=""
 N LASTST S LASTST=$$LASTST^W4SMALHD
 I LASTST'="NOK" S LASTCD=$P($P(LASTST,";",3),"~",2)
 ;
 I '$$CATOLD^W4PRM,KVZ["PARCAT",'$G(@$$^W4PARCAT) D
 .N JJ F JJ=1:1:20 Q:$G(@$$^W4PARCAT)  H .1
 ;
 I $G(CDKV)=.1 D CRFASTGR
 ;
 D SHOWGR($G(CDKV))
 ;
 D ^W4PCACNT
 ;
 I $$^W4SMALL,$G(CURCD) D
 .W "<script>",!
 .W " parent.hd.location.replace(""w4smallhd.jsp?JB="_JB_""")",!
 .W "</script>",!
 Q
 ;
CTF2 ;
 S ZMANK=$$ZMANK
 N MH,NMB
 D GETNMB
 I '$$P1HZTF^W4PARUS(N2) Q
 I $$NOPAR^W4PRTVW(N2) Q
 I $G(CDKV),$D(@$$^W4GL("W4TATSUG")@(CDKV))>9,$$GETP^%W1PRM("SUBGR")'="",$$TATSUG^W4P(N2)'=$$GETP^%W1PRM("SUBGR") Q
 S I1=I1+1
 S MH=$$MH($G(NMB),N2)
 N SHEM S SHEM=$$HBR^%L1FRM($$SPA^%L1FRM($$SHEM^W4P(N2)),24)
 I $D(@$$^W4GL("PRTBH")@(N2)) S SHEM=SHEM_"*"
 S @$$^W4MAIN("TMPTF")@(2,I1)=N2_"~"_SHEM_"~"_$S(MH["%":MH,1:$J(MH,2,2))
 Q
 ;
INV(KVZ,GL,KV) ;
 D INV^W3SIDKVZ(KVZ,GL,KV)
 Q
 ;
MH(NMB,COD) ;
 N PRMHNMB,ZMANK,MH
 S ZMANK=$$ZMANK I ZMANK="" K ZMANK
 N LKHN S LKHN=$$LKHN^W3HZMST(JB)
 S PRMHNMB=NMB S MH=$$MH^W4P(COD)
 I $$^W4AIN!(MH'["%") S MH=$J(MH,2,2)
 ;
 I $$^W4AIN D
 .I $$UR^W4MENU>4 S:$G(@$$^W4PRM@("AINOTSF"))!$G(@$$^W4PRM@("AINOTSFMH")) MH=0 Q
 .N CD0 S CD0=$$CD^W3HZMST($$^W4RSTPAR) Q:CD0=""
 .S MH=$J($$MHT^W4HZTSF(CD0,COD),2,2)
 ;
 Q MH
 ;
 ;
ZMANK(STAM) ;
 N ZMANK
 S ZMANK=$$DATCB^W3HZMST(JB)
 I 'ZMANK Q $ZD($H,"DD.MM.YY  24:60")
 Q ZMANK
 ;
TSF(PAR) ;
 I $$UR^W4MENU>2,$$^W4EZAT(PAR) Q 0
 I $$NOTSFMSD^W4PRM,$$^W4MSD($$GETP^%W1PRM("NMB")) Q 0
 Q $$^W4TSF(PAR)
 ;
TBWAS ;
 N I,ST K MMOD
 S I="" F  S I=$O(^[$$^W3MAIN]TMPORD(JB,I))  Q:I=""  I I D
 .S ST=$G(^(I)) Q:$P(ST,"~")'=0
 .N CD S CD=$P(ST,"~",2)
 .Q:'CD  Q:$$NOMOD^W4HZORD(I)
 .S MMOD(CD)=$G(MMOD(CD))+$P(ST,"~",5)
 Q
 ;
SHOWGR(CDKV) ;
 D UR2
 D COLXY
 ;
 I $L($G(SRCH)),'$$SRCODE(SRCH) D  S KOT=$$^%W1DICT("SEARCHITEMBYNAME")_" &nbsp;<span style=""color:green"">"""_$$H2U^%L1FRM($$INVH^%L1FRM(SRCH))_"""</span>" G SHOWIN
 .D INITUR^W4MENU(2)
 .I $E(SRCH,1,2)="&#" D
 ..S SRCH=$$U2H^%L1FRM(SRCH)
 .I $$^%W1DIR="LTR" S SRCH=$$FUNC^%LCASE(SRCH)
 ;
 I $$SRCODE($G(SRCH)) D
 .S SRCH=$P(SRCH,"*")
 .D FNDKV(SRCH) D UR2 Q:$G(CDKV)=""
 .;S SRCH=""
 .D SVKV
 ;
 I $G(CDKV)="" D  Q
 .W "<script>",!
 .W " MsgI(""NODATA!"")",!
 .W " Sleep(2)",!
 .W " var to=""w4hztfr.jsp?JB="_JB_"&FIRST=1"" ",!
 .W " self.location.replace(to)",!
 .W " GetId(""itemcode"",parent.bot).value="""" ",!
 .W " GetId(""itemcode"",parent.bot).focus() ",!
 .W "</script>",!
 ;
 S KOT=$$H2U^%L1FRM($G(@$$^W4GL("PARSUG")@(CDKV)))
 ;
 I '$$GRITVW^W4PRM,$$PG^W4MENUBT(2) D
 .S KOT=KOT_"&nbsp;&nbsp;&nbsp;&nbsp;<span style="""_$$FONTFM^W3CSS_";color:black;font-size:"_$$^W3FSZ(11)_""">"
 .S KOT=KOT_$$^%W1DICT("PAGE",$$PG^W4MENUBT(2))_"</span>"
 ;
 S KOT=KOT_"<ALGN=center"
 ;
SHOWIN N NP,NM,MH,IHTML,I,N
 S N=CDKV
 S I=0
 S TF=2
 ;
 ;;W "SRCH="_$G(SRCH)_" L="_$L($G(SRCH)),!
 I $L($G(SRCH)) D  S TF=2,SRCH="" N CDKV G TVW
 .I $$SRCODE(SRCH),$D(@$$^W4GL("PAR")@($P(SRCH,"*"))) D  Q
 ..N I1 S I1=0 S N2=SRCH D CTF2
 .N KV,PAR,I1,N2 S I1=0
 .S KV="" F  S KV=$O(@$$^W4PARCAT@(KV)) Q:KV=""  D
 ..S PAR="" F  S PAR=$O(@$$^W4PARCAT@(KV,PAR)) Q:PAR=""  D
 ...I '$$SRCH(SRCH,$$SHEM^W4P(PAR)) Q
 ...S N2=PAR D CTF2
 ;
 ;
 I $G(CDKV),$D(@$$^W4GL("W4TATSUG")@(CDKV))>9 D
 .I $$GETP^%W1PRM("SUBGR")="" D
 ..N FIRST S FIRST=$O(@$$^W4GL("W4TATSUG")@(CDKV,""))
 ..Q:'FIRST
 ..D PUT^%W1PRM("SUBGR",FIRST)
 .D SUBGR(CDKV)
 ;
 I $D(@$$^W4GL("P1PARSID"))>9 D  G TVW
 .N NP,PRT,MMM,I1,N2
 .S NP=""
 .S I1=0 F  S NP=$O(@$$^W4GL("P1PARSID")@(CDKV,NP)) Q:NP=""  D
 ..S N2=$G(^(NP)) Q:N2=""
 ..I '$D(@$$^W4PARCAT@(CDKV,N2)) Q
 ..D CTF2
 ..S MMM(N2)=""
 .S N2="" F  S N2=$O(@$$^W4PARCAT@(CDKV,N2)) Q:N2=""  I '$D(MMM(N2)) D CTF2
 ;
 I $G(@$$^W4PRM@("HFNUM"))=2 D  G TVW ; --- SIDUR NUMERY
 .N N1,N2,I1 S N1="",I1=0 F  S N1=$O(@KVZ@(CDKV,N1)) Q:N1=""  D
 ..S N2=N1 I KVZ["P1TFR" S N2=$P($G(^(N1)),"\")
 ..D CTF2
 ;
 D INV(KVZ,$$^W4GL("PAR"),CDKV) ; ---->  ^TMPTF1($$^%W1JB) ; ----- SIDUR A-B
 ;
 N NN,N2,I1 S NN="",I1=0
 F  S NN=$O(@$$^W4MAIN("TMPTF1")@(NN)) Q:NN=""  S N1=^(NN) D
 .S N2=N1
 .D CTF2
 ;
TVW ;
 ;;W "T" ; ***
 ;
 D T(2,COLX,COLY,KOT) ; ??? 2 ???
 Q
 ;
 ;
T(UR,COLX,COLY,KOT) ;
 I $$^W4SMALL D ^W4TMP2QN
 ;
 D PUT^%W3DEB("W4HZPRT","TMPTF=^[$$^W3MAIN]TMPTF($$^%W1JB)")
 N (JB,%ARG,%REM,UR,COLX,COLY,KOT,MGROUP)
 D TMPS,GETNMB
 K @$$^W4MAIN("TMPTF1")
 I $D(MGROUP)=11 N COLX1 S COLX1=COLX N COLX S COLX=COLX1-1
 ;
 S K=1,L=0 D TBWAS
 ;
 I $$SRCODE($G(%ARG("SRCH"))),$G(SRCH)="" D
 .N PGSZPR S PGSZPR=COLX*COLY
 .D CRTMPS(UR,%ARG("SRCH"),PGSZPR)
 ;
 S I0=$G(@TMPS@(UR,"LAST"))
 I $$GRITVW^W4PRM,'$$^W4AIN S I0=1
 I I0<1 S I0=1
 ;
 N WJB S WJB=$$^%W1JB
 N I S I=I0-1 F  S I=$O(@$$^W3TMPTF@(WJB,UR,I)) Q:I=""  I I D  Q:K>COLY
 .N TXT S TXT=$G(^(I)),CD=$P(TXT,"~")
 .S L=L+1 I L>COLX S L=1,K=K+1 Q:K>COLY
 .D VIEWGRP(CD,I)
 ;
 S I0=$S(I="":"END",1:I)
 S @TMPS@(UR,"LAST")=I0
 ;
 S %ARG("GRAD")="#EFEFEF<>#FFFFFF"
 D ^W4SHEET(KOT,"","","","","",$$SHEETBG)
 Q
 ;
 ;
COLXY ;
 S COLX=5,COLY=7
 ;
 I $$COLXPRT^W4PRM S COLX=$$COLXPRT^W4PRM
 I $$COLYPRT^W4PRM S COLY=$$COLYPRT^W4PRM
 ;
 I $$^W4SMALL S COLX=$$COLXPRTMSF^W4PRM,COLY=$$COLYPRTMSF^W4PRM Q
 I $$^W4TABLET=1 D  S COLY=5 Q  ;S COLX=6,COLY=5 Q
 .I COLX>6 S COLX=6
 I $$^W4TABLET=2 D  S COLY=6 Q  ;S COLX=5,COLY=6 Q
 .I COLX>5 S COLX=5
 ;
 I $$AUTOIT^W4PRM,'$$GRITVW^W4PRM D  Q
 .N N,I,TMPTF S TMPTF=$$^W3TMPTF
 .S N="",I=0 F  S N=$O(@TMPTF@(2,N))  Q:N=""  I N S I=I+1
 .I I>35 S COLX=7,COLY=7
 .I $$AUTOIT^W4PRM D
 ..I I>90,I<101 S COLX=10,COLY=10 Q
 ..I I>80,I<91 S COLX=9,COLY=10 Q
 ..I I>72,I<81 S COLX=9,COLY=9 Q
 ..I I>64,I<73 S COLX=8,COLY=9 Q
 ..I I>56,I<65 S COLX=8,COLY=8 Q
 ..I I>49,I<57 S COLX=7,COLY=8 Q
 ..I I>42,I<50 S COLX=7,COLY=7 Q
 ..I I>36,I<43 S COLX=6,COLY=7 Q
 ..S COLX=5,COLY=7
 ;
 S:'COLX COLX=5 S:'COLY COLY=7
 ;
 I $$GRITVW^W4PRM,COLX<6 S COLX=6
 ;
 I $$GRITVW1^W4PRM,$$GETP^%W1PRM("FULLFAST") D
 .S COLY=COLY*2 S:COLY>8 COLY=8
 ;
 N NMB S NMB=$$GETP^%W1PRM("NMB")
 I $$^W4MSL(NMB),$$GRITVW2^W4PRM S COLX=6,COLY=6 
 Q
 ;
 ;
VIEWGRP(NP,I) ;
 Q:$G(NP)=""
 I $G(NMB)="" S NMB=$$^W4NMB($$GETP^%W1PRM("NMB"))
 N NM,MH,IHTML,QNER,TXT S QNER=""
 I $G(CDKV),$$SUG^W4P(NP)'=CDKV,'$L($G(SRCH)) Q
 ;;I '$$P1HZTF^W4PARUS(NP) Q
 ;;I $$NOPAR^W4PRTVW(NP) Q
 ;
 S TOSHOW=$$TOSHOW(NP) ; --> NM
 ;
 S @$$^W4MAIN("TMPCLICK")@(+$G(NMB),NP)=TOSHOW
 ;
 ; --------- NAME
MTXT K MTXT(K,L,"BG")
 N ITRA S ITRA=$$^W4ITEND(NP)
 ;
 N BG,FG S BG=$$BGIT^W4P(NP),FG=$$FGIT^W4P(NP)
 I BG'="" S MTXT(K,L,"BG")=BG
 I BG="" S MTXT(K,L,"BG")="white"
 N WAS S WAS=0
 ;
 I $G(MMOD(NP))>0 S MTXT(K,L,"BORDER")="3px ridge"
 ;
 I ITRA'="NO",'ITRA D
 .S MTXT(K,L,"BG")="pink"
 .S MTXT(K,L,"BORDER")="3px red solid"
 ;
 N COLOR S COLOR=$S($L(FG)&'WAS:FG,1:"black")
 ;
 N UND S UND=0
 I $$SRCODE($G(%ARG("SRCH"))),NP=$P(%ARG("SRCH"),"*") S UND=1
 E  I $G(LASTCD),NP=LASTCD S UND=1 S CURCD=NP
 ;
 S MTXT(K,L)=""
 ;
 I $$INPCODE^W4PRM,$$UR^W4MENU=2 D
 .S MTXT(K,L)=MTXT(K,L)_"<span style=""color:darkblue;font-size:"_$$^W3FSZ(8)_"""> "_NP_" </span>"
 ;
 S MTXT(K,L)=MTXT(K,L)_"<span id=""nmit"_NP_""" style=""color:"_COLOR_";font-weight:bold"
 I UND S MTXT(K,L)=MTXT(K,L)_";text-decoration:underline"
 D SZ
 S MTXT(K,L)=MTXT(K,L)_""">"_$$H2U^%L1FRM(NM)_"</span>"
 ;
 I '$$^W4ASKPRC,'$$^W4SMALL,'$$NOHZGPRC^W4PRM D
 .N MH1 S MH1=MH
 .I $G(HNST) S MH1=MH1_"<span style=""font-size:"_$$^W3FSZ(9)_";color:red"">-"_+HNST_"%"_"</span>"
 .N DECOR S DECOR="" I MH,$$UR^W4MENU>2 S DECOR=";text-decoration:underline"
 .S MTXT(K,L)=MTXT(K,L)_" <span style=""color:"_$S(FG=""!(BG="rgb(255, 255, 255)")!WAS:"green",1:FG)_DECOR_""" >"_MH1_"</span>"
 .I ITRA'="NO" S MTXT(K,L)=MTXT(K,L)_"<br><span id=""itend"_NP_""" style=""color:red;font-size:"_$$^W3FSZ(9)_""">["_ITRA_"]</span>"
 .S MTXT(K,L)=MTXT(K,L)_"</span>"
 .I $$^W4MSL(NMB),$L(NM) D
 ..S MTXT(K,L,"ASK")=""
 ..S MTXT(K,L,"PAR")=""
 ;
 I $$^W4SMALL D
 .S MTXT(K,L)=MTXT(K,L)_" <span dir=""LTR"" id=""qnp"_NP_""" "
 .S MTXT(K,L)=MTXT(K,L)_" style=""color:"_$S(FG=""!WAS:"brown",1:FG)_""">"
 .N QNV S QNV="&nbsp;"_$$QNHIST(NP)
 .
 S MTXT(K,L,"I")=NP
 S MTXT(K,L,"ID")="it"_NP
 S MTXT(K,L,"TO")=TOSHOW
 Q
 ;
 ;
TOSHOW(NP)
 N (JB,%ARG,NP,NM,MH,HNST,CMST)
 S NMB=$$GETP^%W1PRM("NMB")
 S B=$G(@$$^W4GL("PAR")@(NP))
 S NM=$P(B,"**"),MH=$$MH($G(NMB),NP)
 I $D(@$$^W4GL("PRTBH")@(NP)) S NM=NM_"*"
 S HNST=""
 S CMST=""
 ;
 I MH["-",MH["%" D
 .S HNST=$P(MH,"-",2),MH=+MH
 .S CMST="[[!rvan]]"
 ;
 S MH=$J(MH,2,2)
 ;
 S TXT="0~"_NP_"~"_$$CLWEB^%L1FRM(NM)_"~"_MH
 I HNST S $P(TXT,"~",6)=+HNST
 I $L(CMST) S $P(TXT,"~",7)=CMST
 S TO=JB_",'"_NMB_"','"_TXT_"'"
 N MSK S MSK=$$MSK(NP)
 S TOSHOW="OrdShow("_TO_",this"
 I MSK S TOSHOW=TOSHOW_",'1'"
 S TOSHOW=TOSHOW_")"
 ;
 N UR S UR=$$UR^W4MENU
 ;
 I $$TSF(NP)'<1!($$^W4EZAT(NP)&(UR<3)) D
 .I $$^W4MSD(NMB),$$TSF(NP)&$$NOTSFMSD^W4PRM Q  ;
 .I $$^W4MSD(NMB),$$^W4EZAT(NP)&(UR<3),$$NOTSFMSD^W4PRM=1 Q  ;
 .N OK S OK=1
 .I UR=2 D
 ..D CRTMP^W4HZTSF(NP,$$^W3TMPTF,3)
 ..I $D(@$$^W3TMPTF@($$^%W1JB,3))<10 K @$$^W3TMPTF@($$^%W1JB,3) S OK=0 Q
 ..K @$$^W3TMPTF@($$^%W1JB,3) S OK=1
 .Q:'OK
 .S TOSHOW="ShowAdd("_TO_")"
 ;
 I $$PROTECT(NP) D
 .S TOSHOW="Protect('"_$$CLWEB^%L1FRM(TOSHOW)_"')"
 ;
 Q TOSHOW
 ;
 ;
PROTECT(CD) ;
 I $D(@$$^W4GL("PRTMB")@(CD)) Q 1
 Q 0
 ;
SRCH(SRCH,NM)
 I $$^%W1DIR="RTL" S NM=$$INV^%L1FRM(NM)
 I $$^%W1DIR="LTR" S NM=$$FUNC^%LCASE(NM)
 I $E(NM,1,$L(SRCH))=SRCH Q 1
 I (" "_NM_" ")[(" "_SRCH_" ") Q 1
 N J,OK,MF S OK=1 F J=1:1:$L(SRCH," ") D  Q:'OK
 .N SRCW S SRCW=$P(SRCH," ",J)
 .I SRCW["qpceeiu" S SRCW="qpc"
 .I SRCW["qpceiu" S SRCW="qpc"
 .N FND,FND1 S FND=$F(" "_NM," "_SRCW) I FND<1 S OK=0 Q
 .S FND1=FND-$L(SRCW)
 .I $D(MF(FND1)) S FND=$F(" "_NM," "_SRCW,MF(FND1)) I FND<1 S OK=0 Q
 .S MF(FND1)=FND
 Q OK
 ;
 ;
UR2 ;
 D PUT^%W1PRM("URMENU",2)
 D TMPS
 S @TMPS@("UR")=2
 Q
 ;
FNDKV(SRCH) ; --> CDKV
 N KV S CDKV=""
 N TMPS D TMPS K @TMPS
 S KV="" F  S KV=$O(@$$^W4PARCAT@(KV)) Q:KV=""  Q:$D(^(KV,SRCH))
 S CDKV=KV Q:'CDKV
 N PGSZKV S PGSZKV=$$GET^%W1PRM("PGSZKV")
 I 'PGSZKV Q
 D CRTMPS(1,CDKV,PGSZKV)
 Q
 ;
CRTMPS(UR,CD,PGSZ) ;
 N TMPS D TMPS
 S @TMPS@("UR")=UR
 S @TMPS@(UR,"PG")=1
 N OK S OK=0
 N N,I S N="" F I=1:1 S N=$O(@$$^W4MAIN("TMPTF")@(UR,N)) Q:N=""  D  Q:OK
 .N A S A=$G(^(N))
 .I $$COD(A,UR)=$P(CD,"*") S OK=1 D  Q
 ..D PUT^%W1PRM("FNDCODE",CD)
 .I '(I-1#PGSZ),I>1 D
 ..N PG S PG=I\PGSZ
 ..S @TMPS@(UR,"PG")=PG+1
 ..S @TMPS@(UR,"LAST",PG)=I
 ..S @TMPS@(UR,"LAST")=I
 Q
 ;
COD(NM,UR) ;
 N CD
 I UR=2 S CD=$P(NM,"~") Q CD
 S NM=$$SPA^%L1FRM(NM)
 S CD=$P(NM," ",$L(NM," "))
 Q CD
 ;
PUTZERO(MDP) ;
 N SH
 I $$GET^%W1PRM("ZERONAME")["<UNDEF"!($$GET^%W1PRM("ZEROPRICE")["<UNDEF") Q
 I $$GETP^%W1PRM("ZERONAME")="",'$$GETP^%W1PRM("ZEROPRICE") Q
 S SH=$O(@$$^W4TMPORD@(99999),-1)+1
 S @$$^W4TMPORD@(SH)="0~0~"_$$GET^%W1PRM("ZERONAME")_"~"_$J($$GET^%W1PRM("ZEROPRICE"),2,2)_"~1"
 S $P(@$$^W4TMPORD@(SH),"~",14)=MDP
 D KILL^%W1PRM("ZERONAME")
 D KILL^%W1PRM("ZEROPRICE")
 Q
 ;
 ;
PUTPRICE(MH) ;
 N CR,CD,TXT
 I MH[";" S CR=$P(MH,";",2),MH=$P(MH,";",1)
 N SH
 S SH=$O(@$$^W4TMPORD@(99999),-1)+1
 N STPAR S STPAR=$$GETP^%W1PRM("STPAR") I STPAR="" Q "0:NODATA!"
 S CD=$P(STPAR,"~",2)
 S TXT="0~"_$P(STPAR,"~",2,3)_"~"_$J(MH,2,2)_"~1"
 ;
 N RES S RES=$$STADD^W4STADD(TXT) I 'RES Q RES
 I '$$^W4AIN D SETTMPQN^W4STADD(TXT)
 ;
 I CR,CD?1N.N.".".N S $P(@$$^W4GL("PAR")@(CD),"**",2)=$J(MH,2,2)
 ;
 Q RES
 ;
 ;
PUTMYCHCODE(MYCHCODE) ;
 N CD,NM,TXT,MYCHNAME
 N SH
 S SH=$O(@$$^W4TMPORD@(99999),-1)+1
 S CD=$$MYCHECK^W4PRM
 I 'CD Q "0:NOMYCHCODE"
 S NM=$$SHEM^W4P(CD)
 S TXT="0~"_CD_"~"_NM_"~~1~"
 S $P(TXT,"~",12)="@@@!"
 N RES S RES=$$STADD^W4STADD(TXT)
 ;
 S TXT="1~"_CD_"-C~"_MYCHCODE
 S MYCHNAME=$G(@$$^W4TMPORD@("MYCH","CLIENT",2))
 S MYCHNAME=$P(MYCHNAME,":")
 S TXT=TXT_" [ "_MYCHNAME_" ]~~~"
 S RES=$$STADD^W4STADD(TXT)
 Q RES
 ;
 ;
QNP(NP) ;
 N I,QNP,ST S QNP=0
 S I="" F  S I=$O(@$$^W4TMPORD@(I)) Q:I=""  I I D
 .S ST=$G(^(I)) I $P(ST,"~",2)'=NP Q
 .S QNP=QNP+$P(ST,"~",5)
 I 'QNP S QNP=""
 Q QNP
 ;
 ;
QNHIST(CD) ;
 N HIST,N S HIST=""
 S N="" F  S N=$O(@$$^W4MAIN("TMPQN")@(CD,N)) Q:N=""  D
 .S HIST=HIST_$S($L(HIST):"+",1:"")_$G(^(N))
 Q HIST
 ;
STADD(TXT) ;
 Q $$^W4STADD($G(TXT))
 ;
INIT ;
 D KILL^%W1PRM("SMALLHD")
 D KILLTMPCI^W4MENU(2)
 D INITUR^W4MENU(2)
 K @$$^W4MAIN("TMPQN")
 Q
 ;
SRCODE(SRCH) ;
 S SRCH=$G(SRCH)
 I SRCH?1N.N.".".N."*".N Q 1
 Q 0
 ;
SVKV ;
 D PUT^%W1PRM("CDKV",$G(CDKV))
 D PUT^%W1PRM("CURKV",$G(CDKV))
 Q
 ;
TMPS D TMPS^W4MENU
 Q
 ;
GETNMB ;
 S NMB=$$GET^%W1PRM("NMB")
 Q
 ;
MSK(CD) ;
 I $$MSK^W4P(CD)&$$MSK^W4POSPRM Q 1
 Q 0
 ;
SZ ;
 N SZ S SZ=$S(COLX<7:11,COLX<9:10,COLX<11:9,1:8)
 S MTXT(K,L)=MTXT(K,L)_";font-size:"_$$^W3FSZ(SZ)
 Q
 ;
SHEETBG(STAM) ; 
 I '$$SHEETBG^W4PRM Q ""
 N CDKV S CDKV=$G(%ARG("CDKV"))
 I 'CDKV Q ""
 N BG
 S BG=$P($G(@$$^W4GL("PARSUG")@(CDKV,1)),"\",2)
 I BG="" Q "" 
 I BG="FFFFFF" Q ""
 Q BG
 ;
CRFASTGR ; 
 N TMPTFR S TMPTFR="^[$$^W3MAIN]TMPTF($$^%W1JB)"
 K @TMPTFR@(2)
 N PRMHNMB
 I $$GETP^%W1PRM("NMB") S PRMHNMB=$$GETP^%W1PRM("NMB"),NMB=PRMHNMB
 N I S I=0
 N N S N="" F  S N=$O(@$$^W4GL("W4ITFAST")@(N)) Q:N=""  D
 .I '$$P1HZTF^W4PARUS(N,$G(NMB)) Q
 .I $$NOPAR^W4PRTVW(N) Q
 .S I=I+1
 .S @TMPTFR@(2,I)=N_"~"_$$SHEM^W4P(N)_"~"_$$MH^W4P(N)
 Q
 ;
SUBGR(GR) 
 S MGROUP=1
 N M
 ;
 N TATSUG
 N PAR S PAR="" F  S PAR=$O(@$$^W4PARCAT@(GR,PAR)) Q:PAR=""  D
 .S TATSUG=$$TATSUG^W4P(PAR)
 .S M(+TATSUG)=""
 ;
 N COLOR,SUBGR,I S COLOR=0,I=0
 D
 .S SUBGR="" F  S SUBGR=$O(@$$^W4GL("W4TATSUG")@(GR,SUBGR)) Q:SUBGR=""  D
 ..Q:'$D(M(SUBGR))
 ..S I=I+1
 ..S MGROUP(I)=$$H2U^%L1FRM($G(@$$^W4GL("W4TATSUG")@(GR,SUBGR)))
 ..S MGROUP(I,"I")=SUBGR
 ..S MGROUP(I,"TO")="ClickSubGr('"_SUBGR_"')"
 ..I SUBGR=$$GETP^%W1PRM("SUBGR") D
 ...S MGROUP(I,"BG")="YELLOW"
 ...S MGROUP(I,"FG")="BROWN"
 ;
 I $D(M(0)) D
 .S I=I+1
 .S MGROUP(I)=$$^%W1DICT("RESTITEMS")
 .S MGROUP(I,"I")=0
 .S MGROUP(I,"TO")="ClickSubGr('0')"
 .I $O(M(0))="" D PUT^%W1PRM("SUBGR",0)
 .I $$GETP^%W1PRM("SUBGR")=0 D
 ..S MGROUP(I,"BG")="YELLOW"
 ..S MGROUP(I,"FG")="BROWN"
 Q
 ;
SETSUBGR(PRM) ;
 N UR
 S UR=$$UR^W4MENU
 N TMPS D TMPS K @TMPS
 S @TMPS@("UR")=UR
 S @TMPS@(UR,"PG")=1
 D PUT^%W1PRM("SUBGR",PRM)
 Q
 
 
 
 
 
 
 
 
 
