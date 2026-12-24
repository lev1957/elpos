W3HZTFR ; [ 21.05.08 12:26 ] [ 20.05.08 21:46 ] [ 19.04.08 19:04 ]
 N (JB,%ARG,MSD,CODE,NMB,PELE,NAME,STREET,CITY,HOME,FLAT,ENTRANCE,FLOOR,COMMENT,DAT,SHAA,TXT)
 I $G(TXT)'="BACK" K TXT
 D KILL^%W3DEB("W3HZTFR")
 S MSD=$$GET^%W1PRM("MSD")
 S:'$D(NMB) NMB=""
 I $G(CODE) D
 .I $L($G(NMB))<4!'NMB S NMB=$$NMB^W3HZMST(JB)
 .I $L($G(NMB))<4!'$G(NMB) S NMB=$$GET^%W1PRM("NMB")
 .I $L($G(NMB))<4!'NMB,$G(CODE) S NMB=$TR($P($P(CODE,"!"),"~"),"-","")
 .I $G(NMB),$L(NMB)>3 D PUT^%W1PRM("NMB",NMB)
 ;
 D PUT^%W3DEB("W3HZTFR","JB=JB & MSD=MSD & CODE=CODE & ARG=[%ARG")
 Q:'$G(JB)
 S GLTF="^[$$^W3MAIN]TMPTF"
 ;;I $G(MSD) S $ZGBLDIR=$$^W3UCI(MSD)
 ;
 S:'$G(DAT) DAT="" S:'$G(SHAA) SHAA=""
 ;
 I $D(@$$^W3TMPORD@(JB,1)) D
 .W "<script>",!
 .W " var term=parent.bot.document.getElementById(""termid"")",!
 .W " if (term !==null && term !==undefined) {term.style.visibility='visible'}",!
 .W "</script>",!
 ;
 D ^P1IN
 ;
BG ;
 S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":ERWB^%L1X"
 D HEAD
BGI D CRTMPTF
 ;
M S SH=1,TF=1,(CWND,CWNDOLD,CWNDOLD(TF))=1,CURTF=TF,FL10=1,(PG,PGOLD(TF))=1
 ;
H D VIEW
 Q
 ;
VIEW ;
 ;;
 ;;I $G(NMB),'$L($G(CITY)) Q
 W "<div align=""right"">",!
 W "<table dir="""_$$^%W1DIR_""" id=""TblTfr"" >",!
 W "  <tr>"
 I $$CDKV^W3PRM W "   <th></th>"
 W "<th style=""font-size:"_$$^W3FSZ_";color:brown"">"_$$^%W1DICT("MENU")_"</th></tr>",!
 ;
 N I F I=1:1 Q:'$D(@GLTF@($$^%W1JB,1,I))  D
 .N A,CDKV S A=$G(^(I)),CDKV=$TR($E(A,$L(A)-LCOD+1,$L(A))," ","")
 .S NMKV=$E(A,1,$L(A)-LCOD+1)
 .W "  <tr>"
 .I $$CDKV^W3PRM W "<td>"_CDKV_"</td>",!
 .D
 ..I $$FAST^W3PRM,'$$^W3MENU D  Q
 ...W "    <td><a href='w3hzprt.jsp?JB="_JB_"&NMB="_NMB_"&CDKV="_CDKV_"'"
 ...W " target=""prt"" id=""A"_I_""" onClick=""TfrClick('"_I_"')"""
 ...W " onMouseOver=""TfrOver('"_I_"')"" onMouseOut=""TfrOut('"_I_"')"" >"
 ...W "<span id=""att"_I_""">"_$$H2U^%L1FRM(NMKV)_"</span></a></td>",!
 ..
 ..W "    <td><a href='w3hzprtn.jsp?JB="_JB_"&NMB="_NMB_"&CDKV="_CDKV_"'"
 ..W " target=""prt"" id=""A"_I_""" onClick=""TfrClick('"_I_"')"""
 ..W " onMouseOver=""TfrOver('"_I_"')"" onMouseOut=""TfrOut('"_I_"')"""
 ..W ">"
 ..W " <span id=""att"_I_""""
 ..I +$$CURGR=+CDKV W " style=""background-color:brown;color:white"""
 ..W ">"_$$H2U^%L1FRM(NMKV)_"</span></a></td>",!
 .
 .W "  </tr>",!
 ;
 W "</table>",!
 W "</div>",!
 Q
SIDKVZ ;
 D ^W3SIDKVZ
 Q
KKVZ K @KVZ Q
 ;
INV(KVZ,GL) ;
 D INV^W3SIDKVZ(KVZ,GL)
 Q
INIT ;
 S LCOD=5 I $G(^[$$^%W1UCI(JB)]P1PRM("SCANER")) S LCOD=8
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
 S KVZ="^[$$^%W1UCI(JB)]PARCAT($$^%W1JB,N)" K MTXT
 I $D(^[$$^%W1UCI(JB)]P1TFR)=11,$G(^[$$^%W1UCI(JB)]P1TFR) S KVZ="^[$$^%W1UCI(JB)]P1TFR(N)" ;--- TAFRIT JOMI
 Q
 ;
CRSUG N NCRSUG N N,SUG
 K ^[$$^%W1UCI(JB)]PARCAT($$^%W1JB)
 S N="" F  S N=$O(^[$$^%W1UCI(JB)]PAR(N)) Q:N=""  D
 .W "PAR="_N,!
 .I $G(^[$$^%W1UCI(JB)]W3PAR(N))=0 Q
 .I $$P1HZTF^P1PARUS(N,$G(NMB)) D
 ..W "PAROK",!
 ..S SUG=+$$SUG^W4P(N) Q:SUG=""  W "SUG="_SUG,! Q:'$D(@$$^W4GL("PARSUG")@(SUG))
 ..W " OK ",!
 ..I $G(^[$$^%W1UCI(JB)]W3SUG(SUG))=0,'$D(W3HZTSF) Q
 ..S ^[$$^%W1UCI(JB)]PARCAT($$^%W1JB,SUG,N)=""
 Q
 ;
HEAD ;
 I '$D(JB),$D(%ARG("JB")) S JB=%ARG("JB")
 Q:$$^W3MENU  Q:$$CLOSEORD(JB)
 N I,T,R,HD,FLD,REG
 S T=$$T^W3HZHD
 S R=$$R^W3HZHD
 S HD=""
 ;
 D
 .S $P(@$$^W3TMPORD@(JB),"~",38)=$$AHUZ
 ;
 F I=1:1:50 S $P(HD,"~",I)="#"
 F I=1:1:$L(T,";") D
 .S FLD=$P(T,";",I) I FLD?.P Q
 .S REG=$$SPA^%L1FRM($P(R,";",I))
 .I $D(@FLD) S $P(HD,"~",I)=$$FLD(FLD,REG)
 ;
 I '$G(CODE) S CODE=$TR($$GET^%W1PRM("NMB"),"!-","")
 S CODE=$P(CODE,"~")
 S $P(HD,"~",27)=$S($G(CODE):CODE,1:$TR($G(NMB),"!-",""))
 S $P(HD,"~",30)=JB
 ;;S $P(HD,"~",31)=$$FLD("CITY","H")
 S CITY=$P(HD,"~",31)
 I CITY'="" D
 .S $P(@$$^W3TMPORD@(JB),"~",9)=$$DMSH(CITY)
 .S $P(@$$^W3TMPORD@(JB),"~",33)=$$MHMIN(CITY)
 .S $P(@$$^W3TMPORD@(JB),"~",37)=$$MHCNC(CITY)
 ;
 S $P(HD,"~",32)=$G(PELE)
 ;;I $P(HD,"~",5)'?2N1"."2N1"."2N D
 .S $P(HD,"~",5)=$P(HD,"~",39)_"."_$P(HD,"~",40)_"."_$P(HD,"~",41)
 I $P(HD,"~",6)'?2N1":"2N D
 .S $P(HD,"~",6)=$P(HD,"~",42)_":"_$P(HD,"~",43)
 F I=1:1:$L(HD,"~") D
 .I $P(HD,"~",I)?.P,$P(HD,"~",I)'="`" Q
 .S $P(@$$^W3TMPORD@(JB),"~",I)=$P(HD,"~",I)
 D PUT^%W3DEB("W3HZTFR-HEAD","HD=HD")
 ;
 Q
 ;
FLD(F,RG) ;
 N ST,ST1,IND S ST=$TR($G(@F),$C(160),"")
 I $E(ST)="?" S ST=$E(ST,2,255)
 N FL S FL=0,ST1=ST,IND=""
 I RG="H",$$^%W1LNG="H" D
 .S ST1=""
 .N J F J=1:1:$L(ST) D
 ..I $E(ST,J)="&",$E(ST,J+1)="#" S FL=1,J=J+1 Q
 ..I FL,$E(ST,J)=";" S FL=0 S:IND>1392&(IND<(1392+123)) ST1=ST1_$C(IND-1392) S IND="" Q
 ..I FL S IND=IND_$E(ST,J) Q
 ..S ST1=ST1_$E(ST,J)
 .S ST1=$$INVH^%L1FRM(ST1)
 Q ST1
 ;
DMSH(IR,SUM) ;
 I $G(IR)="" Q 0
 I '$D(JB) Q 0
 N DMS
 D PUT^%W3DEB("W3HZTFR-DMSH","IR=IR & SUM=SUM")
 I $$CLOSEORD(JB) Q $$DMSH^W3HZMST(JB,"^[$$^%W1UCI(JB)]W3ORD")
 ;
 I '$D(@$$^W3TMPORD@(JB)) Q $$DMS^W3SP(IR)
 I $TR(IR,"-"," ")'=$TR($$CITY^W3HZMST(JB),"-"," ") D  Q DMS
 .;;S $P(@$$^W3TMPORD@(JB),"~",31)=IR
 .D DMS1
 I $$DMSH^W3HZMST(JB)'="" D DMS1 Q DMS
 Q $$DMS^W3SP(IR)
 ;
DMS1 ;
 I '$D(SUM) S DMS=$$DMSH^W3HZMST(JB) Q
 S DMS=$$DMSH^W3HZMST(JB,"^[$$^W3MAIN]TMPORD",SUM) Q
 Q
DMSH1(PRM) ;
 N SUM,CITY
 S SUM=$P(PRM,"~")
 S CITY=$P(PRM,"~",2)
 I $D(@$$^W4GL("P1IR"))<10 S CITY=$$INVH^%L1FRM(CITY)
 Q $$DMSH(CITY,SUM)
 ;
MHCNC(IR) ;
 I $G(IR)="" Q 0
 Q $$MHCNC^W3SP(IR)
 ;
MHMIN(IR) ;
 I $G(IR)="" Q 0
 Q $$MHMIN^W3SP(IR)
 ;
GETMH(IR) ;
 I $G(IR)="" Q " "
 S IR=$$CNWEB^%L1FRM(IR)
 N TXT S TXT=" "
 I $$MHMIN(IR) S TXT=TXT_"&nbsp;&nbsp;"_$$^%W1DICT("PRICEMIN",$$MHMIN(IR))_"&nbsp;&nbsp;"
 I $$MHCNC(IR) S TXT=TXT_"&nbsp;&nbsp;"_$$^%W1DICT("PRICECNC",$$MHCNC(IR))_"&nbsp;&nbsp;"
 I +$$^%L1DC($$DAT^W3HZMST(JB),3)=+$H!'$$DAT^W3HZMST(JB) D
 .N TM S TM=$$THZ^W3TIME(IR)+10,DK=$G(^[$$^W3MAIN]W1DICT("MINUT",$$^%W1LNG))
 .I TM>60 S TM=TM\60_":"_(TM#60),DK=""
 .S TXT=TXT_"&nbsp;&nbsp;"_$$^%W1DICT("ARRIVETIME",TM_";"_DK)_"&nbsp;&nbsp;"
 Q TXT
 ;
AHUZ(STAM) ;
 N AH,AH1,CODL
 I $$CLOSEORD(JB) Q +$$AHUZ^W3HZMST(JB,"^[$$^%W1UCI(JB)]W3ORD")
 ;
 S AH1=$$AHUZ^W3PRM
 I $G(CODE) S CODL=CODE
 I '$G(CODE),'$D(@$$^W3TMPORD@(JB)) S CODL=$$GET^%W1PRM("CODE")
 I '$G(CODE),$D(@$$^W3TMPORD@(JB)) S CODL=$$CODE^W3HZMST(JB)
 I '$G(CODL) S CODL=$$GET^%W1PRM("CODE")
 I CODL["~" S CODL=$P(CODL,"~")
 ;
 I CODL["!" S CODL=$P(CODL,"!")
AHTV Q:'$G(CODL) +$G(AH1)
 S AH=$$AH^W3L(CODL)
 I AH="",$D(@$$^W4GL("LKHA")@(CODL)) D
 .S AH=$$AH^W3L(CODL,$$^W4GL("LKHA"))
 N CODLR S CODLR=$G(@$$^W4GL("^P1EZL")@(CODL))
 I 'AH,CODLR S AH=$$AH^W3L(CODLR,$$^W4GL("LKHA"))
 Q ($G(AH1)+AH)
 ;
CLOSEORD(JB) Q $$CLOSE^W3HZMST(JB)
 ;
BDKDTTM(JB,DAT,SHAA) ;
 Q:'$$CLOSEORD(JB)  Q:$$^W3MENU
 S OK=1 D
 .N VD S VD=$$^W3VLDDT(DAT)
 .I VD<1 D  S OK=0 Q
 .. W "<script>",!
 .. N CMSG S CMSG=$S((VD=-6!(VD=-7))&($$^%W1LNG="H"):"SHABAT",VD<-1:"DAYOUT",1:"INVALIDDATE")
 .. W " MsgA("""_CMSG_""","""")",!
 .. W " parent.hd.ddfocus()",!
 .. W "</script>",!
 .
 .N VT S VT=$$^W3VLDTM(DAT,SHAA)
 .I VT<1 D  S OK=0 Q
 .. W "<script>",!
 .. N CMSG S CMSG=$S(VT=0:"TIMEOUT",1:"INVALIDTIME")
 .. W " MsgA("""_CMSG_""","""")",!
 .. W " parent.hd.hrfocus()",!
 .. W "</script>",!
 Q OK
 ;
CURGR(STAM) ;
 S KV=$$GET^%W1PRM("CDKV")
 Q KV
 ;
 N TX,CD,KV S TX=$$LAST0^W3HZORD
 S CD=$P(TX,"~",2) I CD="" Q ""
 S KV=$$SUG^W4P(CD)
 Q KV
 ;
CRTMPTF ;
 D INIT
 W "KVZ="_KVZ,!
 I KVZ["^[$$^%W1UCI(JB)]PARCAT" D
 .N P1HZTF S P1HZTF=""
 .D CRSUG
 ;
 N N S N="" F  S N=$O(@KVZ) Q:N=""  I $D(@KVZ)<10 D KKVZ
 ;
 ;--------------- SIDUR KVUZOT
 D SIDKVZ K SH0L
 Q
