W3HZPRT(N) ; [ 11.07.23 12:05 ] [ 25.02.12 15:09 ] [ 08.05.09 18:18 ] 
 ; IN: N - COD KVUZA
 ; ---------------------------------------------------------
 N (JB,%REM,NMB,N,MLZ,HZM,MLZR,MLZR1,SOAD,LKHN,SRCH,%ARG)
 ;
 Q:'$G(JB)
 D KILL^%W3DEB("W3HZPRT")
 S MSD=$$GET^%W1PRM("MSD")
 S GLRY=$$GET^%W1PRM("GLRY")
 I '$$PICTURE^W3PRM S GLRY=0
 ;;I $G(MSD) S $ZGBLDIR=$$^W3UCI(MSD)
 I $$^W4MSD($G(NMB)),'$$^W3MENU S NMB=$$NMB^W3HZMST(JB)
 D PUT^%W3DEB("W3HZPRT","NMB=NMB & CDKV=N & MSD=MSD & SRCH=SRCH & ARG=[%ARG")
 D PUT^%W1PRM("NMB",$G(NMB))
 D PUT^%W1PRM("CDKV",$G(N))
 D PUT^%W1PRM("SRCH",$G(SRCH))
 ;;I '$G(NMB)!'$G(N) Q
 I '$G(N),'$L($G(SRCH)) Q
 ;
 K @$$^W3TMPTF@($$^%W1JB,2),@$$^W3TMPTF@($$^%W1JB,3)
 D PUT^%W1PRM("SHOWORD",0)
 D INIT^W3HZTFR
 ;
 I $L($G(SRCH)) D  S TF=2,SRCH="" K N G T
 .I SRCH?1N.N,$D(^[$$^%W1UCI(JB)]PAR(SRCH)),$$CODE^W3PRM D  Q
 ..N I1 S I1=0 S N2=SRCH D CTF2
 .I $E(SRCH,1,2)="&#" D
 ..S SRCH=$$U2H^%L1FRM(SRCH)
 .I $$^%W1DIR="LTR" S SRCH=$$FUNC^%LCASE(SRCH)
 .D CRSUG^W3HZTFR
 .N KV,PAR,I1,N2 S I1=0
 .S KV="" F  S KV=$O(@$$^W4PARCAT@(KV)) Q:KV=""  D
 ..S PAR="" F  S PAR=$O(@$$^W4PARCAT@(KV,PAR)) Q:PAR=""  D
 ...N NM
 ...I $$^%W1DIR="RTL" S NM=$$INV^%L1FRM($$SHEM^W4P(PAR))
 ...I $$^%W1DIR="LTR" S NM=$$FUNC^%LCASE($$SHEM^W4P(PAR))
 ...I $E(NM,1,$L(SRCH))=SRCH D  Q
 ....S N2=PAR D CTF2
 ...I (" "_NM_" ")[(" "_SRCH_" ") D  Q
 ....S N2=PAR D CTF2
 ...N J,OK,MF S OK=1 F J=1:1:$L(SRCH," ") D  Q:'OK
 ....N FND,FND1 S FND=$F(" "_NM," "_$P(SRCH," ",J)) I FND<1 S OK=0 Q
 ....S FND1=FND-$L($P(SRCH," ",J))
 ....I $D(MF(FND1)) S FND=$F(" "_NM," "_$P(SRCH," ",J),MF(FND1)) I FND<1 S OK=0 Q
 ....S MF(FND1)=FND
 ...Q:'OK
 ...S N2=PAR D CTF2
 ;
 S TF=2
 ;
 I $D(^[$$^%W1UCI(JB)]P1PARSID)>9 D  G T
 .N NP,PRT,MMM,I1,N2
 .S NP="",I1=0 F  S NP=$O(^[$$^%W1UCI(JB)]P1PARSID(N,NP)) Q:NP=""  D
 ..S N2=$G(^(NP)) Q:N2=""
 ..I '$D(@$$^W4PARCAT@(N,N2)) Q
 ..D CTF2
 ..S MMM(N2)=""
 .S N2="" F  S N2=$O(@$$^W4PARCAT@(N,N2)) Q:N2=""  I '$D(MMM(N2)) D CTF2
 ;
 I $G(^[$$^%W1UCI(JB)]P1PRM("HFNUM"))=2 D  G T ; --- SIDUR NUMERY
 .N N1,N2,I1 S N1="",I1=0 F  S N1=$O(@KVZ@(N1)) Q:N1=""  D
 ..S N2=N1 I KVZ["P1TFR" S N2=$P($G(^(N1)),"\")
 ..D CTF2
 ;
 D INV(KVZ,"^[$$^%W1UCI(JB)]PAR") ; ---->  ^TMPTF1($$^%W1JB) ; --------- SIDUR A-B
 ;
 N NN,N2,I1 S NN="",I1=0
 F  S NN=$O(^[$$^W3MAIN]TMPTF1($$^%W1JB,NN)) Q:NN=""  S N1=^(NN) D
 .S N2=N1
 .D CTF2
 ;
T D PUT^%W3DEB("W3HZPRT","TMPTF=^[$$^W3MAIN]TMPTF($$^%W1JB)")
 K ^[$$^W3MAIN]TMPTF1($$^%W1JB)
VW ;
 D VIEW
 Q
 ;
CTF2 S I1=I1+1
 S ZMANK=$$ZMANK
 N MH
 S MH=$$MH($G(NMB),N2)
 S @$$^W3TMPTF@($$^%W1JB,2,I1)=N2_"~"_$$HBR^%L1FRM($$SPA^%L1FRM($$SHEM^W4P(N2)),24)_"~"_$J(MH,2,2)
 Q
 ;
INV(KVZ,GL) ;
 D INV^W3SIDKVZ(KVZ,GL)
 Q
 ;
MH(NMB,COD) ;
 N PRMHNMB,ZMANK
 I $L($G(HZM)) S ZMANK=$$ZMANK I ZMANK="" K ZMANK
 S PRMHNMB=NMB S MH=$J($$MH^W4P(COD),2,2)
 Q MH
 ;
ZMANK(STAM) ;
 Q $ZD($H,"24:60")
 ;
VIEW ;
 I $D(N) D
 .W "<script>",!
 .W "  parent.hd.ShowSrc('1')",!
 .W "</script>",!
 W "<script>",!
 W "  parent.tsf.location.replace('w3hztsf.jsp?JB="_JB_"&NMB="_$G(NMB)_"')",!
 W "</script>",!
 W "<div align=""center"" >",!
 W "<table width="""_$S($$CODE^W3PRM:"100%",1:"90%")_""" border=0 dir="""_$$^%W1DIR_""" id=""TblPrt"" >",!
 ;
 I $D(N) D
 .W "<tr>"
 .I $$CODE^W3PRM=1 W "<th>&nbsp;</th>"
 .W "<th colspan=3 class=""hdit"">"_$$H2U^%L1FRM($G(^[$$^%W1UCI(JB)]PARSUG(N)))_"</th>"
 .W "<th>&nbsp;</th>"
 .W "<th>&nbsp;</th>"
 .W "<th>&nbsp;</th>"
 .W "</tr>",!
 ;
 N I F I=1:1 Q:'$D(@$$^W3TMPTF@($$^%W1JB,2,I))  D
 .N VALUE,TXT S TXT=$G(^(I))
 .S VALUE="&nbsp;"
 .W "<tr>",!
 .I $$CODE^W3PRM=1 W "<td>"_$P(TXT,"~")_"</td>",!
 .N TXT1 S TXT1="0~"_$$CLWEB^%L1FRM(TXT)
 .
 .W "<td>"
 .I '$$^W3MENU!$$TSF($P(TXT,"~")) D
 ..W "<span id=""atp"_I_""" style=""cursor:pointer"""
 ..W " onClick=""OrdShow('"_TXT1_"','"_I_"')"""
 ..W " onMouseOver=""PrtOver('"_I_"')"""
 ..W " onMouseOut=""PrtOut('"_I_"')"""
 ..W ">"
 .I $$TSF($P(TXT,"~")),$$PLUS^W3PRM W "+"
 .W $$H2U^%L1FRM($P(TXT,"~",2))
 .I $G(GLRY) W "<br><img src='"_$$PIC(I)_"' width='150px' height='100px' />",!
 .I '$$^W3MENU!$$TSF($P(TXT,"~")) W "</a>"
 .W "</td>",!
 .
 .W "<td><span>"_$P(TXT,"~",3)_"</span></td>",! ; -- MAHIR
 .
 .W "<td",! ;-------- DESCRIPTION
 .W " onMouseOver=""openDesc('"_I_"')"" "
 .I '$$^W3MENU!$$TSF($P(TXT,"~")) D
 ..W " onClick=""OrdShow('"_TXT1_"','"_I_"')"""
 .W " onMouseOut=""closeDesc('"_I_"')"" ><img src=""w3shef1.gif"">"
 .W "</td>",!
 .
 .I $$PICTURE^W3PRM,'$G(GLRY) D
 ..W "<td name=""pic"_$P(TXT,"~")_"""  id=pic"_$P(TXT,"~")_"""",!
 ..W " onMouseOver=""openPic('"_I_"')"" "
 ..I '$$^W3MENU!$$TSF($P(TXT,"~")) D
 ...W " onClick=""OrdShow('"_TXT1_"','"_I_"')"""
 ..W " onMouseOut=""closePic('"_I_"')"" >"
 ..W "<img src=""w3eye2.gif"">"
 ..;;W "<img src="""_$$PIC("min"_$P(TXT,"~"))_""" >",!
 ..W "</td>",!
 .
 .W "</tr>"
 ;
 ;;N J F J=1:1:6 W "<tr><td>&nbsp;</td></tr>",!
 W "</table>",!
 W "<br/>",!
 W "</div>",!
 Q
 ;
TSF(PAR) ;
 I $D(^[$$^%W1UCI(JB)]P1EZI(PAR))!$D(^[$$^%W1UCI(JB)]P1EZKI(+$$SUG^W4P(PAR)))!$D(^[$$^%W1UCI(JB)]P1EZA(PAR))!$D(^[$$^%W1UCI(JB)]P1EZT(PAR))!$D(^[$$^%W1UCI(JB)]P1EZR(PAR)) Q 1
 Q 0
 ;
DESC(SH) ;
 N NODESC S NODESC=$$^%W1DICT("NODESCRIPTION")
 N CD S CD=$P($G(@$$^W3TMPTF@($$^%W1JB,2,SH)),"~") I CD="" Q NODESC
 Q $$DESC1(CD)
 ;
DESC1(CD) ;
 N DESC S DESC=""
 N NODESC S NODESC=$$^%W1DICT("NODESCRIPTION")
 I '$D(^[$$^%W1UCI(JB)]L1TIP("MTK",CD,1)) Q NODESC
 ;
 N I F I=1:1 Q:'$D(^[$$^%W1UCI(JB)]L1TIP("MTK",CD,I))  D
 .S DESC=DESC_$$H2U^%L1FRM(^(I))_"<br>"
 ;
 Q DESC
 ;
PIC(SH) ;
 N PATH,PATHL ;;S PATH="./"_$$GET^%W1PRM("MSD")_"/itp/"
 S PATH=$$WEB^W3MAIN
 S PATH=PATH_$$GET^%W1PRM("MSD")_"/itp/"
 S PATHL=$$WEBL^W3MAIN
 S PATHL=PATHL_$$GET^%W1PRM("MSD")_"/itp/"
 N TYPE S TYPE="jpg"
 N PRE S PRE="pic"
 I $E(SH,1,3)="min" S PRE="min"
 N NOPIC S NOPIC=PRE_"logo."_TYPE
 ;
 D PUT^%W3DEB("W3HZPRT-PIC","SH=SH")
 N PIC S PIC=""
 N CD I SH'["log",SH'["min" S CD=$P($G(@$$^W3TMPTF@($$^%W1JB,2,SH)),"~") I CD="" Q PATH_NOPIC
 I SH["log" S CD=SH
 I SH["min" S CD=$P(SH,"min",2)
 N PICNAME S PICNAME=PRE_CD_"."_TYPE
 N FLPIC S FLPIC=PATH_PICNAME
 N FLPICL S FLPICL=PATHL_PICNAME
 D PUT^%W3DEB("W3HZPRT-PIC","FLPICL=FLPICL & FLPIC=FLPIC")
 I $$^%L1ZOS(10,FLPICL)<0 Q PATH_NOPIC
 ;
 Q FLPIC
 ;
 ;
TBWAS(STAM) ;
 N I,ST,TBW
 S TBW="~"
 F I=1:1 Q:'$D(^[$$^W3MAIN]TMPORD(JB,I))  D
 .S ST=$G(^(I)) Q:$P(ST,"~")'=0  Q:'$P(ST,"~",2)
 .S TBW=TBW_$P(ST,"~",2)_"~"
 Q TBW
 
