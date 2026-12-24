W3HZTFR ; [ 08.09.26 14:18 ] [ 29.12.25 10:37 ] [ 28.12.25 18:57 ] 
 N (JB,%ARG,MSD,CODE,NMB,PELE,NAME,STREET,CITY,HOME,FLAT,ENTRANCE,FLOOR,COMMENT,DAT,SHAA,TXT)
 I $G(TXT)'="BACK" K TXT
 D KILL^%W3DEB("W3HZTFR")
 S MSD=$$GET^%W1PRM("MSD")
 S:'$D(NMB) NMB=""
 ;
 I $G(CODE) D
 .I $$^W4MSD($G(NMB)) S NMB=$$NMB^W3HZMST(JB)
 .I $$^W4MSD($G(NMB)) S NMB=$$GET^%W1PRM("NMB")
 .I $$^W4MSD($G(NMB)),$G(CODE) S NMB=$TR($P($P(CODE,"!"),"~"),"-","")
 .I $G(NMB),$$^W4MSL(NMB) D PUT^%W1PRM("NMB",NMB)
 ;
 D PUT^%W3DEB("W3HZTFR","JB=JB & MSD=MSD & CODE=CODE & ARG=[%ARG")
 Q:'$G(JB)
 D GLTF
 ;
 S:'$G(DAT) DAT="" S:'$G(SHAA) SHAA=""
 ;
 I $D(@$$^W3TMPORD@(JB,1)),'$$^W6 D
 .W "<script>",!
 .W " var term=parent.parent.bot.document.getElementById(""termid"")",!
 .W " if (term !==null && term !==undefined) {term.style.visibility='visible'}",!
 .W "</script>",!
 ;
 D ^W4IN
 ;
BG ;
 S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ERWB^%L1X"
 D HEAD
 ;
BGI D CRTMPTF
 I '$$CURGR D PUT^%W1PRM("CDKV",$$FIRSTGR)
 ;
M S SH=1,TF=1,(CWND,CWNDOLD,CWNDOLD(TF))=1,CURTF=TF,FL10=1,(PG,PGOLD(TF))=1
 ;
H D VIEW
 Q
 ;
 ;
VIEW ;
 D LCOD
 ;
 W "<div style=""height:100%"" align=""center"" class=""noselect"" >",!
 ;
 N I F I=1:1 Q:'$D(@GLTF@($$^%W1JB,1,I))
 S COLGR=I-1
 ;
 W "<table border=""0"" dir="""_$$^%W1DIR_""" "
 W " width=""100%"" "
 W " id=""TblTfr"" cellpadding="""_$S(COLGR<15:3,COLGR<20:2,1:1)_""" ",!
 W " cellspacing="""_$$CELLSP(COLGR)_""" ",!
 I $$WW6,$$ENG W " style=""font-size:"_$$^W3FSZ(14)_""" "
 W ">"
 ;
 D TRKOT
 ;
 F I=1:1 Q:'$D(@GLTF@($$^%W1JB,1,I))  D
 .N A,CDKV S A=$G(^(I)) S CDKV=$$CDKV(A)
 .I CDKV,'$$^W4VWGR(CDKV) Q
 .D
 ..I $$ENG S NMKV=$$NBSP^%L1FRM(3)_$$PARSUGL1^W4P(CDKV) Q
 ..S NMKV=$$NMKV(A)
 .N HG S HG=$$HGTRGR^W3CSS
 .I 'HG S HG=$S(COLGR<15:30,COLGR<20:25,1:20)
 .I $G(%ARG("W6")) S HG=50
 .I $$^W6,$$GRPIC S HG=125
 .N BGTR S BGTR=$$BGTRGR^W3CSS
 .
 .W "  <tr id=""trgr"_I_""" style=""height:"_HG_"px"
 .W """"
 .W ">"
 .I $$CDKV^W3PRM W "<td>"_CDKV_"</td>",! ;
 .
 .D
 ..I +$$CURGR=+CDKV,'$$GRPIC D
 ...S BGTR=$$BCURGR^W3CSS
 ..
 ..I '$$PODZAG(NMKV) D TDGRNAME ; -- TD ONLY 
 ..
 ..I $$PODZAG(NMKV) W "<td>"
 ..
 ..I BGTR["url(" W "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;"
 ..
 ..W "   <span id=""att"_I_""" " ; ----- GROUP NAME
 ..D
 ...I $$PODZAG(NMKV)  W " class=""tfrsubhead""" Q
 ...I '$$PODZAG(NMKV) D  Q
 ....W " style="""
 ....D
 .....I $$GRPIC D
 ......W "background-color:white;font-size:"_$$^W3FSZ(14)_";border:1px grey solid;"
 ......I $$^W6 W $$RAD^W3CSM($$RADGR)
 .....
 .....I $$WW6 W ";font-size:"_$$^W3FSZ($S($$ENG:14,1:12))_$S($$ENG:";font-weight:bold",1:"")
 .....
 .....I +$$CURGR=+CDKV D  Q
 ......D PUT^%W1PRM("CURSH",I)
 ......I $$WW6 D  Q
 .......W ";color:black;font-weight:bold"
 ......W ";color:"_$$FGCURGR^W3CSS_";font-weight:bold"
 .....
 .....W ";color:"_$$FGGROUP^W3CSS($$COLOR^W3CSS)_";font-weight:bold;cursor:pointer"
 ....W """ "
 ..W ">"
 ..  N SP S SP=$$NBSP^%L1FRM(2)
 ..  ;;I $$GRPIC S SP=$$NBSP^%L1FRM(1)
 ..  W SP_$$H2U^%L1FRM(NMKV)_SP
 ..
 ..W "     </span>"
 ..W "  </td>",!
 .
 .W "  </tr>",!
 ;
 W "</table>",!
 W "</div>",!
 Q
 ;
 ;
TRKOT ;
 W " <tr class=""tdth"" "
 W " >",!
 I $$CDKV^W3PRM W "   <td></td>"
 S CLR=$$FGMENU^W3CSS
 ;
 W "  <td style=""font-size:"_$$^W3FSZ_";"
  I $$DLVWEB^W4DLVCSR W "backgroubd-color:white;"
  W "color:"_CLR_""">" ;-- SHOW OR PRINT MENU
  W $$^%W1DICT("MENU")_"&nbsp;"
  I '$$WW6 D
  .W "  <span style=""font-size:"_$$^W3FSZ(9)_";color:"_$$FGPRINT^W3CSS
  . W " ;cursor:pointer"" "
  . ; 
  . W " onClick=""ShowPrintMenu()"">"
  .   W $$^%W1DICT("SHOWPRINT")
  .W "  </span>"
 W "  </td>",!
 W " </tr>",!
 Q
 ;
 ;
TDGRNAME ;
 W "  <td id=""tdgr"_I_""""
 N TO S TO="w3hzprtn.jsp?JB="_JB_"&NMB="_NMB_"&CDKV="_CDKV
 I $$^W6 S TO="w5hzprt.jsp?JB="_JB_"&CDKV="_CDKV
 W "   onClick=""TfrClick('"_I_"',this,'"_TO_"')"" "
 ;
 I '$$GRPIC D
 .I $$WW6,+$$CURGR=+CDKV D  Q
 ..N ST5 S ST=$$STLCUR W ST
 .
 .W " style="""_BGTR
 . I BGTR["url(" W ";background-repeat:no-repeat;cursor:pointer"
 . I '$$WW6 W ";border-top:1px dotted black"
 .W """"
 ;
 I $$GRPIC D
 . N GRPIC S GRPIC=$$GETP^%W1PRM("MSD")_"/grp/w4grp"_CDKV_".jpg"
 . W " style=""background-image:url('"_GRPIC_"');background-size:cover;border:ridge 3px grey;cursor:pointer"
 . W ";"_$$RAD^W3CSM($$RADGR)
 . W """ "
 W "  >"
 Q
 ;
 ;
GRNAME ;
 I BGTR["url(" W "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;"
 ;
 W "   <span id=""att"_I_""" " ; ----- GROUP NAME
 D
 .I $$PODZAG(NMKV)  W " class=""tfrsubhead""" Q
 .I '$$PODZAG(NMKV) D  Q
 ..W " style="""
 ..D
 ...I $$GRPIC D
 ....W "background-color:white;font-size:"_$$^W3FSZ(14)_";border:1px grey solid;"
 ....I $$^W6 W $$RAD^W3CSM($$RADGR)
 ...
 ...I +$$CURGR=+CDKV D  Q
 ....D PUT^%W1PRM("CURSH",I)
 ....I $$WW6 D  Q
 .....W "color:brown;font-weight:bold"
 ....W "color:"_$$FGCURGR^W3CSS_";font-weight:bold"
 ...
 ...W "color:"_$$FGGROUP^W3CSS($$COLOR^W3CSS)_";font-weight:bold;cursor:pointer"
 ..W """ "
 W ">"
   N SP S SP=" "
   I $$GRPIC S SP=$$NBSP^%L1FRM(1)
   W SP_$$H2U^%L1FRM(NMKV)_SP
 W "     </span>"
 W "  </td>",!
 Q
 ;
 ;
CELLSP(COLGR) ;
 I $$WW6 Q 7
 Q $S(COLGR<15:5,COLGR<20:3,1:1)
 ;
PODZAG(NMKV)
 I $E($$SPA^%L1FRM(NMKV),1,2)="--" Q 1
 Q 0
 ;
SIDKVZ ;
 D ^W3SIDKVZ
 Q
 ;
KKVZ(N) K @KVZ@(N)
 Q
 ;
INV(KVZ,GL,KV) ;
 D INV^W3SIDKVZ(KVZ,GL,KV)
 Q
 ;
 ;
INIT ;
 D LCOD
 ;
 S KOT(1)=" zeveaw "
 S KOT(2)=" mihixt "
 S KOT(3)=" mihq "
 S KOT(4)=" dpn hext "
 S KOT(5)=" zetqez "
 ;
 S SH1(1)=1
 S SH1(2)=1
 S SH1(3)=1
 S SH1(4)=1
 ;
 S GL="^[$$^W3MAIN]TMPTF($$^%W1JB,TF)"
 S KVZ=$$^W4PARCAT K MTXT
 I $D(@$$^W4GL("P1TFR"))=11,$G(@$$^W4GL("P1TFR")) S KVZ=$$^W4GL("P1TFR") ;--- TAFRIT JOMI
 Q
 ;
 ;
WW6()
 I $$WW^W6 Q 1
 Q 0
 ;
CRSUG N NCRSUG N N,SUG ;------- ^PAR --> ^PARCAT
 N P1DZ S P1DZ=+$H ;$$^W4DZ
 K @$$^W4PARCAT
 ;
 S N="" F  S N=$O(@$$^W4GL("PAR")@(N)) Q:N=""  D
 .I $$NOPAR^W4PRTVW(N) Q
 .I $G(W3PRTPC)="DLV",$$NOMSL^W4THUM(N) Q
 .I $G(W3PRTPC)="CSR",$$NOMSD^W4THUM(N) Q
 .I '$$^W6,$G(NMB),$$^W4MSL(NMB),$$NOMSL^W4THUM(N) Q
 .I '$$^W6,$G(NMB),$$^W4MSD(NMB),$$NOMSD^W4THUM(N) Q
 .I $$^W6,$$NOKIOSK^W4THUM(N) Q
 .I $$^W6,$D(@$$^W4GL("W6PAR"))>9,'$D(@$$^W4GL("W6PAR")@(N)) Q
 .D
 ..S SUG=+$$SUG^W4P(N) Q:'SUG
 ..Q:$$NOSUG(SUG,P1DZ)
 ..S @$$^W4PARCAT@(SUG,N)=""
 Q
 ;
 ;
NOSHAA(SUG,DT) ;
 N NOSHAA S NOSHAA=0
 N KV S KV=SUG
 N IDT S IDT=$$^%L1DC(DT,8) I IDT>0,IDT<6 S IDT=12345
 ;
 N SHAA S SHAA=$G(@$$^W4GL("W3SUG")@(KV,IDT,"SHAA"))
 I SHAA'="" S NOSHAA=$$NOSHAA1(SHAA)
 ;
 Q NOSHAA
 ;
 ;
NOSHAA1(A) ;
 N SHAA1,SHAA2
 N NOSHAA S NOSHAA=0
 S SHAA1=$P(A,"-"),SHAA2=$P(A,"-",2)
 ;
 N SEC1,SEC2
 S SEC1=SHAA1*3600+($P(SHAA1,":",2)*60)
 S SEC2=SHAA2*3600+($P(SHAA2,":",2)*60)
 I SEC2<SEC1,SEC2<22000 S SEC2=SEC2+86400
 N NMB,SM S NMB=$$GETP^%W1PRM("NMB")
 S SM=1800
 I $$^W4MSD(NMB) S SM=0
 I $P($H,",",2)+SM<SEC1 S NOSHAA=1
 I $P($H,",",2)+SM>SEC2 S NOSHAA=1
 Q NOSHAA
 ;
 ;
HEAD ;
 I '$D(JB),$D(%ARG("JB")) S JB=%ARG("JB")
 Q:$$^W3MENU
 I '$$DLVWEB^W4DLVCSR Q:$$CLOSEORD(JB)  ;
 I $$GETP^%W1PRM("ELPOS"),$$GETP^%W1PRM("HZM")>0,$$CLOSE^W4HZMST($$GETP^%W1PRM("HZM")) Q
 ; ------------------------ FROM ^W3SETHD
 ;
 N I,T,R,HD,FLD,REG
 S T=$$T^W3HZHD
 S R=$$R^W3HZHD
 S HD=""
 ;
 F I=1:1:80 S $P(HD,"~",I)="#"
 ;
 F I=1:1:$L(T,";") D
 .S FLD=$P(T,";",I) I FLD?.P Q
 .S:FLD[":" FLD=$P(FLD,":")
 .S REG=$$SPA^%L1FRM($P(R,";",I))
 .I $D(@FLD) D
 ..N ZN S ZN=$$FLD(FLD,REG)
 ..N IND S IND=$$IND^W3HZHD(FLD)
 ..S $P(HD,"~",IND)=ZN
 ;
 D PUT^%W3DEB("W3HZTFR-HEAD","CODE=CODE")
 I '$G(CODE) S CODE=$TR($$GET^%W1PRM("NMB"),"!-","")
 S CODE=$P(CODE,"~")
 S $P(HD,"~",27)=$S($G(CODE):CODE,1:$TR($G(NMB),"!-",""))
 ;
 S $P(HD,"~",30)=JB
 ;
 I $L($G(PELE)),$G(PELE)'="-",$G(PELE)'="#" S $P(HD,"~",32)=$G(PELE)
 ;
 I $P(HD,"~",6)'?2N1":"2N D
 .S $P(HD,"~",6)=$P(HD,"~",42)_":"_$P(HD,"~",43)
 ;
 ;;S ^AA("W3HZTFR","HD")=HD
 F I=1:1:$L(HD,"~") D
 .I $P(HD,"~",I)="#" Q
 .;;I $P(HD,"~",I)?1P,$P(HD,"~",I)'="`" Q  ; ---  LEV 22/01/17 -> COMMENT
 .I $P(HD,"~",I)["0-." Q
 .I $P(HD,"~",I)["0-:" Q
 .I I=9,$P($G(@$$^W3TMPORD@(JB)),"~",I)["!" Q  ; -- DMSH VVEDEN RANEE VRUCHNUYU
 .S $P(@$$^W3TMPORD@(JB),"~",I)=$P(HD,"~",I)
 ;
 N CITY,STREET,HOME,DMSH
 S CITY=$P(HD,"~",31)
 S STREET=$P(HD,"~",3)
 S HOME=$P(HD,"~",15)
 ;
 N TOT S TOT=$$TOTORD^W3HZMST(JB)
 S DMSH=$P(HD,"~",9)
 ;;S ^AA("W3HZTFR-HEAD","DMSH")=DMSH
 ;
 I $$ONLINE^W4DLVCSR,CITY'="",$TR(CITY," ","")'="TAKEAWAY" D
 .S CITY=$$INVH^%L1FRM(CITY)_":"_$$INVH^%L1FRM(STREET)_":"_HOME
 .I $$DLVWEB^W4DLVCSR!($$DMSHMSD^W3HZMST(JB)="") D
 ..S DMSH=$$DMSH(CITY)
 ..S $P(@$$^W3TMPORD@(JB),"~",9)=DMSH
 .S $P(@$$^W3TMPORD@(JB),"~",33)=$$MHMIN(CITY)
 .S $P(@$$^W3TMPORD@(JB),"~",37)=$$MHCNC(CITY)
 ;
 N HNH S HNH=$$HNH^W3HZMST(JB)
 D
 .D PUT^%W3DEB("W3HZTFR-HEAD","NOCHNDLV=NOCHNDLV")
 .I $G(NOCHNDLV) Q
 .N HNHAH S HNHAH=$$AHUZ^W3HZMST(JB)
 .;
 .I 'HNH!($J(TOT*HNHAH*.01,1,1)=$J(HNH,1,1)) D
 ..S AH=$S($D(@$$^W4TMPORD)=11:HNHAH,1:$$AHUZ)
 ..D PUT^W3HZMST(JB,"AHUZ",AH)
 ..D PUT^W3HZMST(JB,"HNH",$J(TOT*AH*.01,2,2))
 ;
 D PUT^W3HZMST(JB,"TSHL",$J(TOT-HNH+DMSH,2,2))
 N DMSHMSD S DMSHMSD=$$DMSHMSD^W3HZMST(JB) ;;'["!"
 ;;S ^AA("W3HZTFR-HEAD","DMSHMSD")=DMSHMSD
 I DMSHMSD'["!" D
 .D PUT^W3HZMST(JB,"DMSH",DMSH)
 ;
MKR ;
 ;;I $$GET^%W1PRM("MSL") S $P(@$$^W3TMPORD@(JB),"~",51)=2 ; -- MAKOR - MISHLOHIM
 ;;I $$GET^%W1PRM("REST") S $P(@$$^W3TMPORD@(JB),"~",51)=3 ; -- MAKOR - REST
 ;;S ^AA("HD2")=HD
 ;
 N TMPORD S TMPORD=$G(@$$^W3TMPORD@(JB))
 ;;S ^AA("W3HZTFR-HEAD","TMPORD")=TMPORD
 ;
 I $$GETP^%W1PRM("HZM")>0 D
 .N HZM S HZM=$$GETP^%W1PRM("HZM")
 .N ST S ST=$G(@$$^W4ORD@(HZM))
 .S $P(ST,"\",28)=$$IR^W4HZMST(HZM)
 .D PUT^%W1PRM("ORDHDOLD",ST)
 ;
 D PUT^%W1PRM("ORDHD",TMPORD)
 D PUT^%W3DEB("W3HZTFR-HEAD","HD=HD & TMPORD=TMPORD")
 Q
 ;
 ;
FLD(F,RG) ;
 N ST,ST1,IND S ST=$TR($G(@F),$C(160),"")
 I $E(ST)="?" S ST=$E(ST,2,255)
 N FL S FL=0,ST1=ST,IND=""
 ;
 I RG="H",$$^%W1LNG="H" D
 .S ST1=""
 .N J F J=1:1:$L(ST) D
 ..I $E(ST,J)="&",$E(ST,J+1)="#" S FL=1,J=J+1 Q
 ..I FL,$E(ST,J)=";" S FL=0 S:IND>1392&(IND<(1392+123)) ST1=ST1_$C(IND-1392) S IND="" Q
 ..I FL S IND=IND_$E(ST,J) Q
 ..S ST1=ST1_$E(ST,J)
 .S ST1=$$INVH^%L1FRM(ST1)
 ;
 I ST1="0-.0-.0-" S ST1="-"
 I ST1="0-:0-" S ST1="-"
 I RG="T" S ST1=$$TS^%L1TIME(ST)
 Q ST1
 ;
 ;
DMSH(IR,SUM) ;
 I '$G(JB) Q ""
 D PUT^%W3DEB("W3HZTFR-DMSH","IR=IR & SUM=SUM")
 ;
 N GL S GL=""
 I $$ONLINE^W4DLVCSR S GL=$$^W3ORD
 ;
 N DMSHMSD S DMSHMSD=$$DMSHMSD^W3HZMST(JB,GL)
 I $$CLOSEORD(JB) Q DMSHMSD
 I $$HZMLAK^W3HZMST(JB,GL)?1"W"1N.N Q DMSHMSD
 ;
 N TSH S TSH=$$TSH^W3HZMST(JB,GL)
 N TOT S TOT=$$TOTORD^W3HZMST(JB,"",GL)
 ;
 I $$GET^%W1PRM("TAW")!($G(IR)="")!($G(IR)="TAKEAWAY") D:DMSHMSD  Q 0
 .D PUT^W3HZMST(JB,"DMSH",0)
 .D PUT^W3HZMST(JB,"TSHL",TSH-DMSHMSD)
 ;
 N DMS S DMS=DMSHMSD
 ;
 N MHCNC S MHCNC=$$MHCNC^W3SP(IR)
 I MHCNC>0,TOT'<MHCNC,DMSHMSD D  Q 0
 .D PUT^W3HZMST(JB,"DMSH","0^"_DMSHMSD)
 .D PUT^W3HZMST(JB,"TSHL",TSH-DMSHMSD)
 ;
 I 'DMS,DMS'["!",$$GETP^%W1PRM("AZRPLGN") D  I DMS'="" Q DMS
 .N PRM S PRM=$$GETP^%W1PRM("AZRPLGN")
 .N MAP,AZ S MAP=$P(PRM,";"),AZ=$P(PRM,";",2)
 .I MAP=""!(AZ="") Q
 .S DMS=$$DLVDMS^W3AZRIDK(MAP,AZ)
 .I DMS'="" D PUT^W3HZMST(JB,"DMSH",DMS_"!")
 ;
 I '$D(@$$^W3TMPORD@(JB))!(DMSHMSD="") Q $$DMS^W3SP(IR)
 ;
 Q DMSHMSD
 ;
 ;
DMS1 ;
 I '$D(SUM) S DMS=$$DMSH^W3HZMST(JB_"!") Q
 S DMS=$$DMSH^W3HZMST(JB_"!","^[$$^W3MAIN]TMPORD",SUM) Q
 Q
 ;
DMSH1(PRM) ;
 D PUT^%W3DEB("W3HZTFR-DMSH1","PRM=PRM")
 N SUM,CITY
 S SUM=$P(PRM,"~")
 S CITY=$$CLEAR^%L1FRM($$CNWEB^%L1FRM($P(PRM,"~",2)))
 I $D(@$$^W4GL("P1IR"))<10 D
 .S CITY=$$INVH^%L1FRM($P(CITY,":"))
 Q $$DMSH(CITY,SUM)
 ;
MHCNC(IR) ;
 Q $$MHCNC^W3SP($G(IR))
 ;
MHMIN(IR) ;
 Q $$MHMIN^W3SP($G(IR))
 ;
GETMH(IR) ;
 I $G(IR)="" Q " "
 D PUT^%W3DEB("W3HZTFR-GETMH","IR0=IR")
 S IR=$$CLEAR^%L1FRM($$CNWEB^%L1FRM(IR))
 D PUT^%W3DEB("W3HZTFR-GETMH","IR=IR")
 N TXT S TXT=" "
 I $$MHMIN(IR) S TXT=TXT_"&nbsp;&nbsp;"_$$^%W1DICT("PRICEMIN",$$MHMIN(IR)_"<>"_$$MTB^W3MENUBT)_"&nbsp;&nbsp;"
 ;
 I $$MHCNC(IR) D
 .N MHCNC S MHCNC=$$MHCNC(IR)_" "_$$MTB^W3MENUBT
 .S TXT=TXT_"&nbsp;&nbsp;"_$$^%W1DICT("PRICECNC",MHCNC)_"&nbsp;&nbsp;"
 ;
 I +$$^%L1DC($$DAT^W3HZMST(JB),3)=+$H!'$$DAT^W3HZMST(JB) D
 .N TM S TM=$$TMARV^W3SP(IR)
 .Q:'TM
 .S TXT=TXT_"&nbsp;&nbsp;"_$$^%W1DICT("ARRIVETIME",TM)_"&nbsp;&nbsp;"
 ;
 Q TXT
 ;
 ;
GETMHAZ(IR) ;
 N MHCHC,MHNIN,TM
 I $G(IR)="" Q " "
 D PUT^%W3DEB("W3HZTFR-GETMHAZ","IR0=IR")
 S IR=$$CLEAR^%L1FRM($$CNWEB^%L1FRM(IR))
 D PUT^%W3DEB("W3HZTFR-GETMHAZ","IR=IR")
 N TXT S TXT=" "
 N AZRPLGN S AZRPLGN=$$GETP^%W1PRM("AZRPLGN")
 I 'AZRPLGN Q $$GETMH(IR)
 ;
 N MAP,AZ S MAP=$P(AZRPLGN,";"),AZ=$P(AZRPLGN,";",2)
 ;
 N MTB S MTB=$$MTB^W3MENUBT
 S MHMIN=$$MHMIN^W3SP(IR)
 I MHMIN S TXT=TXT_"&nbsp;&nbsp;"_$$^%W1DICT("PRICEMIN",MHMIN_"<>"_MTB)_"&nbsp;&nbsp;"
 ;
 I MHCNC D
 .S MHCNC=MHCNC_" "_MTB
 .S TXT=TXT_"&nbsp;&nbsp;"_$$^%W1DICT("PRICECNC",MHCNC)_"&nbsp;&nbsp;"
 ;
 I TM D
 .S TXT=TXT_"&nbsp;&nbsp;"_$$^%W1DICT("ARRIVETIME",TM)_"&nbsp;&nbsp;"
 Q TXT
 ;
 ;
AHUZ(STAM) ;
 N AH,AH1,CODL
 I $$CLOSEORD(JB) Q +$$AHUZ^W3HZMST(JB,$$^W3ORD)
 S AH1=0 I $$ONLINE^W4DLVCSR S AH1=$$AHUZ^W3PRM ; --- DOP HNH
 ;
 I $$MKR^W3HZMST(JB)=10 S AH1=0 ; -- TENBIS
 I $$MKR^W3HZMST(JB)=55 S AH1=0 ; -- C/PH
 I $$MKR^W3HZMST(JB)=4 S AH1=0 ; -- S/O
 ;
 D  ; --------- COUPONS
 .N OK,MVC S OK=0,MVC=""
 .N I F I=1:1 Q:'$D(@$$^W4TMPORD@(I))  D  Q:OK
 ..S MVC=$$MVC^W3HZMST(JB,I)
 ..I MVC["COUP:" S OK=1
 .I OK S AH1=0
 ;
 I $$^W3PRCOFR(JB) S AH1=0 ; -- HAZAAT MAHIR NURIT
 I $$DLVWEB^W4DLVCSR S AH1=0 ; -- CALL CENTER ???
 ;
 I $G(CODE) S CODL=CODE
 I '$G(CODE),'$D(@$$^W3TMPORD@(JB)) S CODL=$$GET^%W1PRM("CODE")
 I '$G(CODE),$D(@$$^W3TMPORD@(JB)) S CODL=$$CODE^W3HZMST(JB)
 I '$G(CODL) S CODL=$$GET^%W1PRM("CODE")
 I CODL["~" S CODL=$P(CODL,"~")
 ;
 I CODL["!" S CODL=$P(CODL,"!")
 ;
AHTV Q:'$G(CODL) +$G(AH1)
 S AH=$$AH^W3L(CODL)
 I AH="",$D(@$$GLA^W3L@(CODL)) D
 .S AH=$$AH^W3L(CODL,$$GLA^W3L)
 N CODLR S CODLR=$G(@$$^W4GL("P1EZL")@(CODL))
 I 'AH,CODLR S AH=$$AH^W3L(CODLR,$$GLA^W3L)
 ;
 I $$COMP^W3L(CODL)'="",$G(@$$^W4GL("AHCOMP")@($$COMP^W3L(CODL))) S AH=@$$^W4GL("AHCOMP")@($$COMP^W3L(CODL))
 ;
 I $$TAKEAWAY^W3HZMST(JB),$$DLV^W4DLVCSR D
 .S AHTAW=$$TAWMSLH^W4PRM
 .I AHTAW>AH S AH=AHTAW
 ;
 I 'AH,$G(@$$^W4PRM@("HNHAU")) S AH=^("HNHAU")
 ;
 Q ($G(AH1)+AH)
 ;
 ;
CLOSEORD(JB) Q $$CLOSE^W3HZMST(JB)
 ;
BDKDTTM(JB,DAT,SHAA) ;
 Q:'$$CLOSEORD(JB)  Q:$$^W3MENU
 Q:$D(@$$^W4TMPORD)=11
 ;
 S OK=1 D
 .N VD S VD=$$^W3VLDDT(DAT)
 .I VD<1 D  S OK=0 Q
 .. W "<script>",!
 .. N CMSG S CMSG=$S((VD=-6!(VD=-7))&($$^%W1LNG="H"):"SHABAT",VD<-1:"DAYOUT",1:"INVALIDDATE")
 .. W " MsgA("""_CMSG_""","""")",!
 .. W " parent.parent.hd.ddfocus()",!
 .. W "</script>",!
 .
 .N VT S VT=$$^W3VLDTM(DAT,SHAA)
 .I VT<1 D  S OK=0 Q
 .. W "<script>",!
 .. N CMSG S CMSG=$S(VT=0:"TIMEOUT",1:"INVALIDTIME")
 .. W " MsgA("""_CMSG_""","""")",!
 .. W " parent.parent.hd.hrfocus()",!
 .. W "</script>",!
 Q OK
 ;
CRTMPTF ;
 N (JB,%ARG,%REM,TF)
 D INIT
 ;
 I KVZ[$$^W4PARCAT D
 .N P1HZTF S P1HZTF=""
 .D CRSUG
 ;
 I $D(@$$^W4GL("W3TFRM")@(JB))=11,@$$^W4GL("W3TFRM")@(JB) D
 .S KVZ=$$^W4GL("W3TFRM")_"(JB)" ;-- MISSADOT
 ;
 N N S N="" F  S N=$O(@KVZ@(N)) Q:N=""  I $D(@KVZ@(N))<10 D KKVZ(N)
 ;
 ;--------------- SIDUR KVUZOT
 D SIDKVZ K SH0L
 Q
 ;
 ;
CURGR(STAM) ;
 N KV
 S KV=$$GET^%W1PRM("CDKV")
 I $$^W6ARG,KV<1 Q ""
 Q KV
 ;
FIRSTGR(STAM) D GLTF I '$D(@GLTF@($$^%W1JB,1,1)) Q " "
 D LCOD
 N N,OK S N="",OK=0,CDKV=" "
 F  S N=$O(@GLTF@($$^%W1JB,1,N)) Q:N=""  D  Q:OK
 .N A S A=$G(^(N))
 .S CDKV=$$CDKV(A)
 .S NMKV=$$SPA^%L1FRM($E(A,1,$L(A)-LCOD+1))
 .Q:$$PODZAG(NMKV)
 .I $$^W6ARG,CDKV<1 Q
 .S OK=1
 Q CDKV
 ;
CDKV(A) ;
 N CDKV,LCOD D LCOD
 S CDKV=$TR($E(A,$L(A)-LCOD+1,$L(A))," ","")
 Q CDKV
 ;
GLTF ;
 S GLTF="^[$$^W3MAIN]TMPTF"
 Q
 ;
LCOD ;
 S LCOD=5 I $G(@$$^W4PRM@("SCANER")) S LCOD=8
 Q
 ;
NOSUG(KV,DT) ;
 I $G(KV)="" Q 0
 I '$$^W4VWGR(KV) Q 1
 N W3SUG S W3SUG=$G(@$$^W4GL("W3SUG")@(KV))
 I $G(W3PRTPC)="DLV",W3SUG=0!(W3SUG=2) Q 1
 I $G(W3PRTPC)="CSR",W3SUG=0!(W3SUG=3) Q 1
 I $D(W3PRTPC) Q 0
 I $$GETP^%W1PRM("W4BO") Q 0
 ;
 I $G(NMB),$$^W4MSL(NMB),W3SUG=0!(W3SUG=2) Q 1
 I $G(NMB),$$^W4MSD(NMB),W3SUG=0!(W3SUG=3) Q 1
 ;
 I '$D(DT) S DT=+$H
 ;
 I $$GET^%W1PRM("TFR"),(","_$G(@$$^W4GL("W3SUG")@(KV,"TFR"))_",")'[(","_$$GET^%W1PRM("TFR")_",") Q 1
 ;
 I $$NOSHAA(KV,DT) Q 1
 N DAYS S DAYS=$G(@$$^W4GL("W3SUG")@(KV,"DAYS"))
 I DAYS'="",'$E(DAYS),$$^%L1DC(DT,8) Q 1
 N NOPOS S NOPOS=$P($G(@$$^W4GL("PARSUG")@(KV,1)),"\",8) I NOPOS?.P Q 0
 I ("^"_NOPOS_"^")[("^"_$$^W4MYDVN_"^") Q 1
 Q 0
 ;
 ;
DOP(MIN) ;
 Q $TR($J(MIN,2)," ",0)
 ;
BURSA(CODE) ;
 S CODE=$TR(CODE,"-!&,.","")
 I $G(CODE)="" Q 0
 I $D(@$$^W4GL("P1EZLI")@(77000,CODE)) Q 1
 I $D(@$$^W4GL("P1EZLI")@(77000,"03"_CODE)) Q 1
 I $D(@$$^W4GL("P1EZLI")@("030377000",CODE)) Q 1
 I $D(@$$^W4GL("P1EZLI")@("030377000","03"_CODE)) Q 1
 I $$LKH^W3L(CODE)["-dqxea" Q 1
 I $$COMP^W3L(CODE)["dqxea" Q 1
 Q 0
 ;
BUTGR(I,CUR) ;
 N GLTF D GLTF
 N A S A=$G(@GLTF@($$^%W1JB,1,I))
 S CDKV=$$CDKV(A)
 S NMKV=$$NMKV(A)
 I NMKV?.P Q "&nbsp;"
 N WH S WH=$G(@$$GLPRM^W4BGBODY@($$CLRCSR^W4BGBODY,"BTNWH"))
 N DOP S DOP=""
 N COLOR
 S COLOR=$S(CUR:$$FGCURGR^W3CSS,1:$$FGGROUP^W3CSS($$COLOR^W3CSS))
 Q $$ROUNDTB^%W1JS("att"_I,$$H2U^%L1FRM(NMKV),"",$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(11)_";color:"_COLOR_";width:100%",DOP)
 ;
BUT(PRM)
 N I,CUR
 S I=$P(PRM,";")
 S CUR=$P(PRM,";",2)
 Q $$BUTGR(I,CUR)
 ;
NMKV(A) ;
 D LCOD
 Q $$SPA^%L1FRM($E(A,1,$L(A)-LCOD+1))
 ;
 ;
CLEARCOLOR(COLOR) ;
 N PIC
 I COLOR["url(" D  Q PIC
 .S PIC=$P($P(COLOR,"url(",2),")")
 .S PIC=$E(PIC,2,$L(PIC)-1)
 ;
 I COLOR[":" Q $P(COLOR,":",2)
 ;
 Q COLOR
 ;
 ; 
STLCUR(STAM) ;
 Q " style=""background-image:url('w4hez1.png');background-repeat:no-repeat;cursor:pointer;color:brown;font-weight:bold;padding:10px;"" "
 ;
GRPIC(STAM) ; 
 Q $$GRPIC^W3PRM 
 ;
RADGR(STAM) ; 
 Q 7 
 ;
ENG() 
 Q $$^%W1LNG="E" 
 ;
FNTSZ() ;
 ;;I '$$^W6 Q "" 
 I $$ENG Q "font-size:"_$$^W3FSZ(14)
 Q "font-size:"_$$^W3FSZ(12)
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
