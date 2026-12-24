W4NEWHZ(HZW,HZM,NOPRINT) ; [ 29.05.24 13:57 ] [ 27.05.24 16:14 ] [ 02.01.24 15:22 ] 
 N (HZW,HZM,%REM,NOPRINT,P1HZOP)
 S JB=+$G(HZW)
 ;
 S NMB=$$NMB^W3HZMST(JB)
 I NMB'<1,$$^W4POSMSK(NMB)!($G(HZM)["M") D  Q HZM_$S(HZM["M":"",1:"M")
 .S HZM=$$SAVE^W4POSMSK(+$G(HZM))
 ;
 S CURREST=""
 I $$MM^W4PRM,$$GETP^%W1PRM("CURREST") D
 .S CURREST=$$GETP^%W1PRM("CURREST")
 ;
 D PUT^%W3DEB("W4NEWHZ","HZW=HZW & HZM=HZM & NOPRINT=NOPRINT")
 I '$G(HZW) Q -.5
 ;
 D TMPORD,TMPORDB
 ;
 I $G(^DEBUG("TMPORDA")) D
 .S DT=$$^W4DZ
 .K ^[$$^W3MAIN]TMPORDA(DT-100)
 .S IA=$O(^[$$^W3MAIN]TMPORDA(DT,999999),-1)+1
 .M ^[$$^W3MAIN]TMPORDA(DT,IA)=@TMPORD
 .S ^[$$^W3MAIN]TMPORDA(DT,IA,"HZM")=$G(HZM)_"\"_$G(HZW)_"\"_$G(NOPRINT)_"\\"_$G(%REM)
 .M ^[$$^W3MAIN]TMPORDBA(DT,IA)=@TMPORDB
 .S ^[$$^W3MAIN]TMPORDBA(DT,IA,"HZM")=$G(HZM)_"\"_$G(HZW)_"\"_$G(NOPRINT)_"\\"_$G(%REM)
 ;
 I '$P($G(@TMPORD),"~"),$$NMB^W4TMPHD D
 .S @TMPORD=$$GET^W4TMPHD
 ;
 K @TMPORD@("SCRY")
 ;
 D
 .N ORDHD S ORDHD=$$GETP^%W1PRM("ORDHD") Q:'$P(ORDHD,"~")
 .N NMB S NMB=$$NMB^W3HZMST(JB) Q:'NMB
 .;
 .I $$^W4MSL(NMB),$$NAME^W3HZMST(JB)="",'$$COMP^W3PRM D
 ..I NMB'=$P(ORDHD,"~") Q
 ..I '$P(ORDHD,"~")!($P(ORDHD,"~",2)="") Q
 ..I $$STREET^W3HZMST(JB)?.P D  Q
 ...S @TMPORD=ORDHD
 ..S $P(@TMPORD,"~",2)=$P(ORDHD,"~",2)
 .
 .S $P(@TMPORD,"~",11)=$$CALC^W3HZMST(HZW) ; -->
 ;
 I '$D(@TMPORD) S ER=-1 G ERHZM
 I $D(@TMPORD)'=11 S ER=-2 G ERHZM
 ;
 D CHKDMSH
 ;
 I $G(HZM)>0,$D(@$$^W4ORD@(HZM,"BSL")) D
 .N N S N="" F  S N=$O(@$$^W4ORD@(HZM,"BSL",N)) Q:N=""  D
 ..I N'="INVPC",N'="PAY" K ^(N)
 ;
 S FIRSTST=$G(@TMPORD@(1))
 ;
 I $E($$HZMLAK^W3HZMST(HZW))'="W" D ^W4TIKHZ(HZW)
 ;
 I $$GETP^%W1PRM("MSDFROM"),'$G(CURREST) D
 .D PUT^%W1PRM("MSDFROMSAVED",1)
 .S @TMPORD@("MSD")=$$GETP^%W1PRM("MSDFROM")
 .S $P(@TMPORD,"~",51)=99
 ;
 I CURREST S @TMPORD@("MSD")=CURREST
 ;
 I $$GETP^%W1PRM("MIMUSHPZM"),'$D(@TMPORD@("MIMUSHPZM")) D
 .S @TMPORD@("MIMUSHPZM")=$$GETP^%W1PRM("MIMUSHPZM")
 .D KILL^%W1PRM("MIMUSHPZM")
 ;
 D ^W4IN
 S %SCRN="P1HZMS"
 ;
 S NEWHZ=0
 K @TMPORD@("NEW")
 ;
 I $G(HZM)<1,$G(HZM)>-2 S HZM=$$NEW^W4KLNEW,NEWHZ=1 D
 .S $P(@TMPORD,"~",29)=$$^%L1DC(P1DZ,1)
 .S $P(@TMPORD,"~",12)="" ; -- SHULAM
 .S $P(@TMPORD,"~",17)="" ; -- SHULAM B-AKAFA
 .K @TMPORD@("GIBCB")
 .M @TMPORD@("GIBCB","HNH1")=@TMPORD@("CB","HNH1")
 .K @TMPORD@("CB")
 .
 .I $D(@TMPORD@("GIBCB")) D
 ..M @TMPORD@("CB")=@TMPORD@("GIBCB")
 ..K @TMPORD@("GIBCB")
 .
 .K @TMPORD@("CBOLD")
 .K @TMPORD@("S")
 ;
 ;
 S ER=0
 ;
 S %REM=$$GET^%W1PRM("REM")
 D THZ(JB)
 K @THZ,@THZ1
 ;
 S LASTI=0
 ;
 K @THZ,@THZ1 S LASTI=0
 ;
 N A,B,C,C1,I S A=$G(@TMPORD) Q:A="" -3
 ;
 D PUT^%W3DEB("W4NEWHZ","A=A")
 I $P(A,"~",21)=5 S $P(A,"~",21)=8 ;  -- CIBUS
 S $P(A,"~",27)=$TR($P(A,"~",27),"-!","")
 ;
 S TSHL=$P(A,"~",11)
 ;
 S @THZ=$TR($P(A,"~",1,29),"~","\")
 ;
 S HNAH=$P(A,"~",38)
 S HNH=$P(A,"~",8)
 S DMSH=$P(A,"~",9)
 S $P(@THZ,"\",22)=HNAH
 ;
 I HNAH>1,HNH<1&(HNH>-1),TSHL'<0,(TSHL-DMSH+HNH)*HNAH*.01>1 D
 .S $P(@THZ,"\",8)=$J(HNAH*(TSHL-DMSH+HNH)*.01,2,2)
 ;
 S $P(@THZ,"\",30)=$P(A,"~",60) ; -- HZMLAK
 S $P(@THZ,"\",33)=$P(A,"~",77) ; -- MKRNOM
 ;
 I $L($P(A,"~",51)) D  ; MAKOR
 .S @THZ@("MKRDLV")=$P(A,"~",51)
 ;
 I $L($P(A,"~",76)) D  ; MAKOR1
 .S @THZ@("MKRDLV1")=$P(A,"~",76)
 ;
 I $L($P(A,"~",56)) D  ; EMAIL
 .S @THZ@("EMAIL")=$P(A,"~",56)
 ;
 I $L($P(A,"~",57)) D  ; MIKUD
 .S @THZ@("MIKUD")=$P(A,"~",57)
 I $L($P(A,"~",58)) D  ; FAX
 .S @THZ@("FAX")=$P(A,"~",58)
 I $L($P(A,"~",59)) D  ; TELB
 .S @THZ@("TELB")=$P(A,"~",59)
 I $L($P(A,"~",63)) D  ; ADSHAA
 .S @THZ@("ADSHAA")=$P(A,"~",63)
 I $L($P(A,"~",74)) D  ; KINDORD
 .S @THZ@("KINDORD")=$P(A,"~",74)
 ;
 ;-----------------------------------
 S (CD,CDT,CDTO,CDT2,NM,NMT,NMT2,CMNT,CMNT2,LN0,C,C1)=""
 K N2I
 ;
 D MN^W4MANA
 ;
 S MSD=$$MSD
 ;
 S I=0,I0=0,I1=LASTI,ERQN=0
 ;
 S N="" F  S N=$O(@TMPORD@(N)) Q:N=""  I N D  S LN0=$G(@TMPORD@(N))
 .S CO=C,C=$G(^(N))
 .S NODEL=0
 .F JJ="BIT","MRG","MVTO","MVFROM","TS","FROM" I $D(@TMPORD@(N,JJ)) S NODEL=1
 .
 .I $P(C,"~")=0 D  Q
 ..I $$SUPER^W3PRM S $P(C,"~",12)="@@"
 ..S ERQN=0
 ..S (CDT,NMT,MHT,MHT0,HNT,CMT,HDST)=""
 ..I $D(TMPNEW),I0>1 D TMPNEW2ORD(I0)
 ..K TMPNEW,QNDIF
 ..N CMHN,PRKILL S CMHN="",SH2=0
 ..;
 ..S CD=$P(C,"~",2),NM=$$SPA^%L1FRM($P(C,"~",3))
 ..I $E(CD)="A" Q
 ..I CD'[">",MSD,$$MM^W4PRM S CD=MSD_">"_CD
 ..S NM=$$CNWEB^%L1FRM(NM)
 ..S MH=$P(C,"~",4),CM=$P(C,"~",5)
 ..;;I CD?1N.N.".".N,'CM S ERQN=1 Q
 ..S I=I1+1,I1=I1+1
 ..S A0=$G(@THZ1@(I)) K @THZ1@(I) S @THZ1@(I)=A0
 ..
 ..S I0=I
 ..
 ..N AHST S AHST=$P(C,"~",6)
 ..N NOTSFMVC S NOTSFMVC=$P(C,"~",8)
 ..S CMNT=""
 ..
 ..I $L($P(C,"~",7)) D  ;-- COMMENT
 ...S CMNT=$P(C,"~",7)
 ...;;I $P(C,"~",6) S CMHN=CMNT,CMNT="" Q
 ...S CMNT=$$^W4CLRCMN(CMNT)
 ..
 ..I $D(@TMPORD@("MVFROM",N)) D
 ...N A S A=$G(^(N))
 ...S CMNT=$$^W4CLRCMN(CMNT)
 ...N CMMV S CMMV=$$CMMV(A)
 ...I CMNT'[$P(CMMV," ") S CMNT=CMNT_" "_CMMV
 ..
 ..I $$MANA^W4PRM,$G(CD),'$D(@TMPORD@(N,"MANA")),$$DEFMANA^W4P(CD) D
 ...S @TMPORD@(N,"MANA")=$$DEFMANA^W4P(CD)
 ..;
 ..S TSF=0,SUM=MH*CM,TSFHN=0
 ..; -------------------------- HISHUV TSF
 ..S N1=N F  S N1=$O(@TMPORD@(N1)) Q:N1=""  I N1 Q:$P($G(^(N1)),"~")=0  D
 ...N D S D=$G(^(N1)) Q:D=""
 ...N LV S LV=$P(D,"~",1)
 ...N CMT S CMT=$P(D,"~",5)
 ...N MHT S MHT=$P(D,"~",4)
 ...N HNT S HNT=$P(D,"~",6)
 ...I HNT,'$$^W4PRTBH(N1) S MHT=MHT*(100-HNT)*.01
 ...
 ...N SUMT
 ...S SUMT=MHT*$$^W4QNR(CMT)
 ...I CM<0,MHT>0,SUMT>0 S SUMT=-SUMT
 ...S TSF=TSF+SUMT
 ...I '$$^W4PRTBH(N1) S TSFHN=TSFHN+SUMT
 ...;;W !,"D="_D_"  CM="_CM_"  CMT="_CMT_"  TSF="_TSF
 ..
 ..I $G(@TMPORD@(N,"MANA")) D
 ...N MANA S MANA=$G(^("MANA"))
 ...I CMNT[$G(MN(MANA)) Q
 ...S CMNT=CMNT_$G(MN(MANA))
 ..;
 ..S @THZ1@(I)=CD_"\\"_NM_"\"_MH_"\"_CM_"\"_TSF_"\"_(CM*MH+TSF)_"\"_CMNT_"\"
 ..S $P(@THZ1@(I),"\",9)=$G(@TMPORD@(N,"GLIST"))
 ..I $P(C,"~",14) D  ; -- PRINTER
 ...S $P(^(I),"\",11)=$P(C,"~",14)
 ..S $P(^(I),"\",12)=NOTSFMVC
 ..S $P(^(I),"\",13)=$P(C,"~",16)
 ..S $P(^(I),"\",14)=$P(C,"~",17) ; -- MVC2
 ..
 ..S N2I(N)=I
 ..D SETNOMOD(I,C)
 ..D SETPRPC(I)
 ..
 ..I $G(AHST) D
 ...S I=I1+1,I1=I1+1
 ...N SUMA S SUMA=SUM+TSFHN I NOTSFMVC S SUMA=SUM
 ...
 ...S @THZ1@(I)="-"_+AHST_"%\\\\\\"_$J(SUMA*AHST*-.01,2,2)_"\"_CMHN_"\\@@!\\"_NOTSFMVC
 .
 .I $P(C,"~"),ERQN Q
 .I $P($G(LN0),"~")=0,$P(C,"~")>0,$P(C,"~",2)["-C",+$P(LN0,"~",2)'=+$P(C,"~",2) Q
 .I $P($G(LN0),"~"),$P(C,"~")>0,$P(C,"~",2)["-C",$P(LN0,"~",2)["-C" Q
 .;
 .I $P(C,"~")=1 D  S C1=C Q  ; --------------- TOSAFOT OR AI ------------
 ..N NMT,CMNT
 ..S CDT=$P(C,"~",2),NMT=$$SPA^%L1FRM($P(C,"~",3))
 ..S NMT=$$CNWEB^%L1FRM(NMT)
 ..S NMT=$TR(NMT,"\*","/X")
 ..Q:CDT=""
 ..I $E(CDT)="A" S:$E(CDT,2,20)>999 HDST=$E(CDT,2,20)_"^"_$P(C,"~",3) Q
 ..I CDT'[">",MSD,$$MM^W4PRM S CDT=MSD_">"_CDT
 ..S CDTO=CDT
 ..S (MHT,MHT0)=$P(C,"~",4),CMT=$P(C,"~",5),HNT=$P(C,"~",6)
 ..S CMT=$$^W4QNR(CMT)_$$DOP(CMT)
 ..;
 ..I CDT["-C",$P(LN0,"~")=0 D  Q  ; -- HEARA LE PARIT ROSHI
 ...S CMNT=$P($G(@THZ1@(I0)),"\",8)
 ...S $P(@THZ1@(I0),"\",8)=$E($$SETCMNT(CMNT,NMT),1,255)
 ..
 ..D
 ...I '$$^W4EZAT(CD),'$$CHILDS(N) D SAVETSF Q  ; --- LEV 19/01/16 ( Q )
 ...D SAVEAIN1
 .
 .I $P(C,"~")=2,$L($G(C1)) D SAVEAIN2 ; --------------- TOSAFOT LEVEL 2 ---------
 ;
 D SETQN1
 ;
 I $D(TMPNEW),$G(I0) D TMPNEW2ORD(I0)
 ;
 S NMB=$P($G(@THZ),"\") I NMB="" S ER=-4 G ERHZM
 ;
 S N="" F  S N=$O(@TMPORD@(N)) Q:N=""  I N?1U.E,N'="DEL" D  ;--- SERVICE INFORMATION
 .I N="BIT"!(N="MRG")!(N="TS")!(N="ST")!(N="MVFROM")!(N="HNHP")!(N="HNH")!(N="MVTO")!(N="RESTTO")!(N="FROM") D  Q
 ..N NS S NS="" F  S NS=$O(@TMPORD@(N,NS)) Q:NS=""  D
 ...Q:'$G(N2I(NS))
 ...M @THZ@(N,N2I(NS))=@TMPORD@(N,NS)
 ...M @THZ@(N,N2I(NS),"O2T")=NS
 .
 .M @THZ@("FIRE")=@TMPORD@("FIRE")
 .
 .I N="EMAIL"!(N="MIKUD")!(N="FAX")!(N="TELB")!(N="ADSHAA") Q
 .
 .M @THZ@(N)=@TMPORD@(N)
 ;
 K @THZ@("DEL")
 N GLORD D GLORD^W4HZMST
 ;
 ;;I '$D(@TMPORD@("FIRE")),HZM>0 K @GLORD@("FIRE"),@THZ@("FIRE")
 ;
 S HZM=$$ZAP(HZW,HZM)
 I $D(@$$^W4ORD@(HZM,"W4TIKHZ")) D
 .S @$$^W4GL("W4TIKHZ")@(HZM)=$H
 ;
 I $G(^DEBUG("TMPORDA")),$G(DT),$G(IA) D
 .S $P(^[$$^W3MAIN]TMPORDA(DT,IA,"HZM"),"\",4)=HZM
 ;
 I $$^W4MM D SVW3ORD(HZM)
 Q HZM
 ;
 ;
ZAP(HZW,HZM) ;
 S HZM=$$^W4PUTHZ(HZW,HZM) I 'HZM S ER=-6 G ERHZM
 ;
 I $$GETP^%W1PRM("MSDFROM"),HZM>0 D
 .S @$$^W4ORD@(HZM,"MSD")=$$GETP^%W1PRM("MSDFROM")
 ;
 I $$MLZBGPAR^W4PRM D
 .S @$$^W4GL("P1MLZ")@(HZM)=$$MKBL^W4HZMST(HZM)
 ;
 I '$$MLZBGPAR^W4PRM D
 .S @$$^W4GL("P1MLZ")@(HZM)=$$GETP^%W1PRM("MLZR")
 ;
 G SETL ; *** *************************************  27/05/24 
 ;
 I '$G(%ARG("W3NEWHZN")) D
 .N PELE S PELE=$TR($$PELE^W3HZMST(HZW),"\","-")
 .I PELE'="" D
 ..D PUT^W4HZMST(HZM,"PELE",PELE)
 ;
 D PUT^W4HZMST(HZM,"IR",$TR($$CITY^W3HZMST(HZW),"\","/"))
 ;
 D
 .N CMHD S CMHD=$$CMHD^W3HZMST(HZW)
 .N NMB S NMB=$$NMB^W4HZMST(HZM)
 .;;I CMHD?.P,NMB,$G(@$$^W4GL("P1HL")@(NMB,HZM,"LKHN"))'?.P S CMHD=^("LKHN")
 .D PUT^W4HZMST(HZM,"HRAED",CMHD)
 .I NMB S @$$^W4GL("P1HL")@(NMB,HZM,"LKHN")=CMHD
 ;
 D PUT^W4HZMST(HZM,"FIRE",$$FIRE^W3HZMST(HZW))
 ;
 I $L($$COMP^W3HZMST(HZW)) D
 .D PUT^W4HZMST(HZM,"MAZMIN",$$NAME^W3HZMST(HZW))
 .D PUT^W4HZMST(HZM,"NAME",$$COMP^W3HZMST(HZW))
 ;
 I HZM>0,$$TAWM^W4DLPK(NMB) D
 .D PUT^W4HZMST(HZM,"NAME",$$HRAED^W4HZMST(HZM))
 .D PUT^W4HZMST(HZM,"IR","TAKEAWAY")
 ;
SETL ;
 I $$^W4MSL(NMB) D
 .N CITY,STREET,HOME,FLAT,FLOOR,ENTRANCE,MIKUD
 .N ST S ST="CITY,STREET,HOME,FLAT,FLOOR,ENTRANCE,MIKUD"
 .N J F J=1:1:$L(ST,",") X "S @$P(ST,"","",J)=$$"_$P(ST,",",J)_"^W3HZMST(HZW)"
 .I CITY'="TAKEAWAY" D
 ..N IND S IND=$$SP(CITY)_"\"_$$SP($G(STREET))_"\"_$$SP($G(HOME))_"\"_$$SP($G(FLAT))_"\"_$$SP($G(FLOOR))_"\"_$$SP($G(ENTRANCE))_"\"_$$SP($G(MIKUD))
 ..S @$$^W4GL("LKH")@(NMB,"A",IND)=""
 ;
 N GLORD D GLORD^W4HZMST
 S (GLBV,GLBV1)=GLORD
 S @GLBV@("CIBCARD")=$G(CIBCARD)
 ;;I $$POS^W4MTAW S NOPRINT=1
 ;
 I $$MM^W4PRM D
 .I $$HZM^W4MSL(HZM),$$FUTUREDT^W4HZMIT(HZM) Q
 .Q:$$MM^W4PRM=2
 .N MSD S MSD=$$MSDHZM^W4HZMST(HZM) Q:'MSD
 .I $$ARMFAX^W3R(MSD) Q
 .D SEND^W4FAXHTM(HZM)
 ;
 D
 .I '$G(NOPRINT) D  Q  ; *** LEV 28/12/17
 ..I $$GETP^%W1PRM("SBMORD"),$$VVMSK^W4PRM D KILL^%W1PRM("SBMORD") Q
 ..I '$$^W4USHZPC(HZM) Q
 ..I $$HZM^W4MSL(HZM),$$DLYPRN^W4PRM D ^W4HZM(HZM,JB) Q
 ..;
 ..;;J TV^W4HZM(HZM,JB_".1")
 ..D TV^W4HZM(HZM,JB)
 .
 .I $G(NOPRINT)=1 D ^W4NOMOD(HZM) Q  ; ---- NO PRINT ORDER BUT SIGN @@ ( NOPRINT=2 - NO SIGN )
 ;
GIB ;
 D ^W4GIBHZ(HZM)
 ;
 Q HZM
 ;
 ;
SAVETSF ;
 ; INPUT :
 ;   N   - INDEX IN ^TMPORD
 ;   C   - TEK STR ^TMPORD
 ;   CO  - PREDYD STR ^TMPORD
 ;   CDT - COD TOSEF
 ;   NMT - SHEM TOSEF
 ;   MHT - MAHIR TOSEF
 ;   I0  - NOM ST V ^P1HZ
 ;
 ;   LINK - BDIKA SHE YESH KESHER BEIN PARIT LE TOSAFOT
 ;-------------------------------------------------------------------------
 N CMNT
 I CDT="" Q
 I CDT["-A" Q
 ;
 I CDT["-C" D  Q  ; -- HEARA LE TOSEFET
 .Q:'CDT
 .I '$$NOMODC(C),$$NOMODC(CO),$$QNDIF(CO) Q
 .N CDT1 S CDT1=$P(CDT,"-C") Q:CDT1=""
 .I '$$LINK($G(I0),CDT1),'$G(NODEL) Q
 .I '($D(@THZ1@(I0,CDT1))#2) Q
 .S CMNT=$P($G(@THZ1@(I0,CDT1)),"\",4)
 .S $P(@THZ1@(I0,CDT1),"\",4)=$E($$SETCMNT(CMNT,NMT),1,255)
 .I $D(@THZ1@(I0,CDT1,1)),$G(^(1))'["\@@" S $P(@THZ1@(I0,CDT1,1),"\",6)=CMNT
 ;
 N QNDIF S QNDIF=$$QNDIF(C)
 I 'CMT,'QNDIF,$P(QNDIF,";",2)="",CDT'["-" Q
 ;
 I '$$LINK($G(I0),CDT),'$G(NODEL) Q
 ;
 I QNDIF D  Q  ; -- QNDIF
 .N CMT1 S CMT1=CMT I CMT["*" S CMT1=$$^W4QNR(CMT)_$$DOP(CMT)
 .N CMTO S CMTO=$S(QNDIF["*":$P(CMT,"*")*($P(CMT,"*",2)-$P(QNDIF,"*",2)),1:CMT1-QNDIF)
 .N IN0 S IN0=I0
 .N CMTN S CMTN=CMT
 .S @THZ1@(I0,CDT)=NMT_"\"_MHT_"\"_CMTN_"\"_$$MANA(N)_"\"
 .S $P(@THZ1@(I0,CDT),"\",$$NRZ)=N
 .D SETHD(I0,CDT,C)
 .;
 .S N2I(N)=I0_"-"_CDT
 .I CMTO S @THZ1@(I0,CDT,1)=CDT_"\"_NMT_"\"_CMTO_"\\\"_$$MANA(N)_"\"_MHT_"\\\"_$$NOMOD(C)
 .D SETNOMOD1(I0,CDT,C)
 .D SETPRPCT(I0,CDT)
 .N CMNTT,MANA S CMNTT=$P(QNDIF,";",2),MANA=$$MANA(N)
 .I $L(MANA),CMNTT'[MANA S CMNTT=CMNTT_MANA
 .S TMPNEW(CDT)=NMT_"\"_MHT_"\"_+QNDIF_"\"_CMNTT_"\"
 ;
 S @THZ1@(I0,CDT)=NMT_"\"_MHT_"\"_CMT_"\"_$$MANA(N)_"\"
 S $P(@THZ1@(I0,CDT),"\",$$NRZ)=N
 D SETHD(I0,CDT,C)
 ;
 D SETNOMOD1(I0,CDT,C)
 D SETPRPCT(I0,CDT)
 S N2I(N)=I0_"-"_CDT
 Q
 ;
 ;
NRZ(STAM) ;
 Q $$NRZ^W4N2V
 ;
 ;
SAVEAIN1 ;
 I '$L($G(CDT)) Q
 ;
 I CDT["-C" D  Q  ; -- HEARA LE TOSEFET
 .N SH2 ;
 .N CD1 S CD1=$P(CDT,"-") Q:CD1=""
 .S SH2=$O(@THZ1@(I0,CD1,99999),-1) Q:'SH2
 .N CMNT S CMNT=$P($G(@THZ1@(I0,CD1,SH2)),"\",6)
 .I $L($G(@THZ1@(I0,CD1,SH2)))>255 Q
 .I (" "_CMNT_" ")[(" "_NMT_" ") Q
 .I '($D(@THZ1@(I0,CD1,SH2))#2) Q
 .S $P(@THZ1@(I0,CD1,SH2),"\",6)=NMT_$S('$L(CMNT):"",1:" "_CMNT)
 ;
 I '$$LINK($G(I0),CDT),'$G(NODEL) Q
 N STT2
 S STT2=CDT_"\"_NMT_"\"_CMT_"\\\\"_MHT
 ;
 I $G(HNT) D
 .S MHT0=MHT
 .I '$$^W4PRTBH(CDT) S MHT=$J(MHT*(100-HNT)*.01,2,2)
 .S $P(STT2,"\",7)=MHT
 ;
 I $D(@TMPORD@("MVFROM",N)) D
 .N A S A=$G(^(N))
 .S $P(STT2,"\",6)=$$^W4CLRCMN($P(STT2,"\",6))
 .I $P(STT2,"\",6)'[$P($$CMMV(A)," ") D
 ..S $P(STT2,"\",6)=$P(STT2,"\",6)_" "_$$CMMV(A)
 ;
 I $D(@TMPORD@(N,"MANA")) D
 .S $P(STT2,"\",6)=$P(STT2,"\",6)_$$MANA(N)
 ;
 S GLIST=$G(@TMPORD@(N,"GLIST"))
 S $P(STT2,"\",9)=GLIST
 ;
 I '$D(@THZ1@(I0,CDT)) D
 .S @THZ1@(I0,CDT)=NMT_"\"_MHT_"\\"_$$MANA(N)
 .D SETHD(I0,CDT,C)
 .I $G(N) S $P(@THZ1@(I0,CDT),"\",$$NRZ)=N
 .D SETNOMOD1(I0,CDT,C)
 .;;D SETPRPCT(I0,CDT) ; -- 25/11/16 *** LEV
 .S N2I(N)=I0_"-"_CDT
 ;
 D SETSH2(STT2)
 ;
 Q
 ;
 ;
SAVEAIN2 ;
 N CDT2,NMT2,CMNT2,QNT2,MHT2
 S CDT2=$P(C,"~",2),NMT2=$$SPA^%L1FRM($P(C,"~",3))
 S NMT2=$$CNWEB^%L1FRM(NMT2)
 Q:CDT2=""
 I $E(CDT2)="A" Q
 S CDT=$P(CDT,"-") I CDT="" Q
 I CDT2'[">",MSD,$$MM^W4PRM S CDT2=MSD_">"_CDT2
 S CDTO2=CDT2
 ;
 I CDT2["-C" D  Q  ; -- HEARA LE TOSEFET
 .N SHL S SHL=$O(@THZ1@(I0,CDT,99999),-1) Q:'SHL
 .N CMNT S CMNT=$P($G(@THZ1@(I0,CDT,SHL)),"\",6)
 .I '($D(@THZ1@(I0,CDT,SHL))#2) Q
 .I $L($G(@THZ1@(I0,CDT,SHL)))>255 Q
 .I (" "_CMNT_" ")[(" "_$$SPA^%L1FRM(NMT2)_" ") Q
 .S $P(@THZ1@(I0,CDT,SHL),"\",6)=NMT2_$S('$L(CMNT):"",1:" "_CMNT)
 ;
 ;
 S MHT2=$P(C,"~",4),QNT2=$$SPA^%L1FRM($P(C,"~",5))
 N DOP S DOP=$$DOP(QNT2)
 ;
 I QNT2["*" D
 .S QNT2=$$^W4QNR(QNT2)
 .S QNT2=$P(QNT2,"|")
 .S QNT2=$P(QNT2,":")
 .S QNT2=QNT2_DOP
 ;
 I 'QNT2 S QNT2=1
 ;
 ;
 N MAIN S MAIN=$P(C,"~",15)
 N CDM S CDM=$P(MAIN,"^",2)
 I CDM'[">",MSD,$$MM^W4PRM S CDM=MSD_">"_CDM
 ;
 I CDM,CDM'=CDT D
 .S CDT=CDM
 .N NMT,MHT,QNT
 .
 .I '$D(@THZ1@(I0,CDM)) D
 ..S NMT=$P(MAIN,"^",3)
 ..S NMT=$$CNWEB^%L1FRM(NMT)
 ..S MHT=$P(MAIN,"^",4)
 ..S CMT=$P(MAIN,"^",5)
 ..S HNT=$P(MAIN,"^",6)
 ..D SAVEAIN1
 ..
 ..I $L($P(MAIN,"^",7)) D
 ...N CDT
 ...S CDT=CDM_"-C0"
 ...S NMT=$P(MAIN,"^",7)
 ...S NMT=$$CNWEB^%L1FRM(NMT)
 ...D SAVEAIN1
 ;
 S STT2="\\"_QNT2_"\"_CDT2_"\"_NMT2_"\\"_MHT2_"\"
 I '$$LINK2(CDT,CDT2),'$G(NODEL) Q
 ;;I '$$LINK2^W4ISLINK(CD,CDT2),'$G(NODEL) Q
 D SETSH2(STT2)
 Q
 ;
 ;
SETQN1 ;
 N A,I0,CDT,SH2,QNT
 S I0="" F  S I0=$O(@THZ1@(I0)) Q:I0=""  D
 .S CDT="" F  S CDT=$O(@THZ1@(I0,CDT)) Q:CDT=""  D
 ..S QNT=0
 ..S SH2="" F  S SH2=$O(@THZ1@(I0,CDT,SH2)) Q:SH2=""  D
 ...S A=$G(^(SH2))
 ...N QNT3 S QNT3=$P(A,"\",3)
 ...I QNT3["*" S QNT3=$$^W4QNR(QNT3)
 ...I $L($P(A,"\")) S QNT=QNT+QNT3
 ..I QNT S $P(@THZ1@(I0,CDT),"\",3)=QNT
 Q
 ;
 ;
SETSH2(STT) ;
 N SH2 Q:CDT=""
 S SH2=$O(@THZ1@(I0,CDT,9999),-1)+1
 ;
 N PRMANA,CMNT S PRMANA=$$MANA^W4PRM
 N MANA0 S MANA0=$$^W4DEFMN($P($G(@THZ1@(I0,CDT)),"\",4))
 ;
 I PRMANA S CMNT=$P(STT,"\",6) I '$$^W4DEFMN(CMNT),MANA0 D
 .S $P(STT,"\",6)=$P(STT,"\",6)_" "_$$GETI^W4DEFMN(MANA0)
 ;
 S @THZ1@(I0,CDT,SH2)=STT
 I $G(HNT) S @THZ1@(I0,CDT,SH2,"HNT")=HNT_";"_$G(MHT0)
 ;
 D SETNOMOD2(I0,CDT,SH2,C)
 ;;D SETPRPCT2(I0,CDT,SH2) ; --- 25/11/16 *** LEV
 S N2I(N)=I0_"-"_CDT_"-"_SH2
 Q
 ;
 ;
TMPORD S TMPORD="^[$$^W3MAIN]TMPORD(HZW)"
 Q
TMPORDB S TMPORDB="^[$$^W3MAIN]TMPORDB(HZW)"
 Q
 ;
THZ(JB) ;
 S WB=$$WB(JB)
 S THZ=$$^W4THZ
 S THZ1=$$^W4THZ1
 Q
 ;
WB(HZW) Q "JB"_HZW
 ;
KORD(HZM) ; --- HZM=JB
 K @$$^W4THZ
 K @$$^W4THZ1
 ;
 N NMB S NMB=$$NMB^W3HZMST(HZM)
 I NMB D ^W4KLNEW(NMB,HZM)
 D KORD^W4TMPORD(HZM)
 K ^[$$^W3MAIN]TMPORDB(HZM)
 K ^[$$^W3MAIN]TMPORDN(HZM)
 K @$$^W4MAIN("TMPORDO")
 K @$$^W4MAIN("TMPORD0")
 K @$$^W4MAIN("TMPOP")
 K @$$^W4MAIN("TMPOAI")
 D KILL^%W1PRM("HZM")
 Q
 ;
LVI(IND) ;
 N ST S ST=$G(@TMPORD@(IND))
 Q $P(ST,"~")
 ;
QNDIF(C) Q $P(C,"~",11)
 ;
NOMODC(C) I $P(C,"~",13)'="HZ" Q 0
 Q 1
 ;
NOMOD(C) Q $P(C,"~",12)
 ;
PRN(C) Q $P(C,"~",14)
 ;
SETNOMOD(I,C) ;
 S $P(@THZ1@(I),"\",10)=$$NOMOD(C)
 Q
 ;
SETNOMOD1(I,CDT,C) ;
 S $P(@THZ1@(I,CDT),"\",10)=$$NOMOD(C)
 Q
 ;
SETNOMOD2(I,CDT,SH2,C) ;
 S $P(@THZ1@(I,CDT,SH2),"\",10)=$$NOMOD(C)
 Q
 ;
CMMV(A) ;
 Q "<"_$P(A,";",2)_"y "_$P(A,";")
 ;
SETCMNT(CMNT,NMT) ;
 I $G(NMT)="" Q $G(CMNT)
 S CMNT=$$SPA^%L1FRM(CMNT)
 S NMT=$$SPA^%L1FRM(NMT)
 I CMNT=""!(CMNT=NMT) Q NMT
 I (" "_CMNT_" ")[(" "_NMT_" ") Q CMNT
 I $$MV^W4CLRCMN(NMT),$L(CMNT) Q $$^W4CLRCMN(CMNT)_";"_NMT
 I $$MV^W4CLRCMN(CMNT) Q NMT_" "_CMNT
 N OK S OK=0
 N I F I=1:1:$L(CMNT,";") I $$SPA^%L1FRM($P(CMNT,";",I))=$$SPA^%L1FRM(NMT) S OK=1 Q
 I OK Q CMNT
 Q NMT_";"_CMNT
 ;
 ;
TMPNEW2ORD(I0) ;
 ;
 N IN0,IN01,PR0 S PR0=0,IN0=0
 ;
 N CDT S CDT="" F  S CDT=$O(TMPNEW(CDT)) Q:CDT=""  D
 .N A S A=TMPNEW(CDT) Q:A=""
 .;
 .N NMT,MHT,QND,CMNT
 .S NMT=$P(A,"\")
 .S MHT=$P(A,"\",2)
 .S QND=$P(A,"\",3)
 .I QND["*" S QND=$$^W4QNR(QND)
 .S CMNT=$P(A,"\",4)
 .S IN01=I0
 .N IND S IND=$O(@THZ1@(IN01,CDT,99999),-1)+1
 .S @THZ1@(IN01,CDT,IND)=CDT_"\"_NMT_"\"_QND_"\\\"_CMNT_"\"_MHT_"\\\"
 .D SETPRPCT2(IN01,CDT,IND)
 ;
 K TMPNEW
 Q
 ;
 ;
MANA(SH) ;
 D TMPORD
 N A S A=$G(@TMPORD@(SH))
 N MANA S MANA=$G(@TMPORD@(SH,"MANA"))
 N LV,CD S LV=$P(A,"~"),CD=$P(A,"~",2)
 I 'MANA,LV=1,$E(CD)'="A",CD'["-C" S MANA=$$MANAEZA(SH,TMPORD)
 I 'MANA Q ""
 D MN^W4MANA
 Q $G(MN(MANA))
 ;
 ;
MANAEZA(SH,TMPORD) ;
 Q $$^W4DMANA(SH,TMPORD)
 ;
SETPRPC(SH) ;
 I $$NOPC(SH) S $P(@THZ1@(SH),"\",10)="@@@"
 Q
SETPRPCT(SH,CDT) ;
 I $$NOPC(SH) S $P(@THZ1@(SH,CDT),"\",10)="@@@"
 Q
SETPRPCT2(SH,CDT,IND) ;
 I $$NOPC(SH) S $P(@THZ1@(SH,CDT,IND),"\",10)="@@@"
 Q
 ;
NOPC(SH) ;
 I $D(@THZ1@("BIT",SH))&'$G(@$$^W4PRM@("HZMBIT")) Q 1
 I $P($G(@THZ1@("BIT",SH)),"*",5)["xar"&'$G(@$$^W4PRM@("HZMHV")) Q 1
 I $P($G(@THZ1@(SH)),"\",8)?.E1"<"1N.N1"y ".E,'$G(@$$^W4PRM@("HZMHV")) Q 1
 Q 0
 ;
 ;
SVW3ORD(HZM) ;
 N CODTS,NMTS S CODTS=$$CODTS^W4HZMST(HZM),NMTS=""
 D
 .N LNG S LNG="E"
 .S NMTS=$$^W3SHOWTS(CODTS)
 ;
 S $P(@TMPORD,"~",21)=CODTS
 S $P(@TMPORD,"~",34)="[ "_NMTS_" -a mley "_HZM_" `ed xewn zpnfd 'qn ] "
 S @TMPORD@("HZMKR")=HZM
 ;
 L +@$$^W3ORD:2
 N ORD S ORD=$$^%W1SsID("W4NEWHZ")
 L -@$$^W3ORD
 N DLV,FAX,MSD
 ;
 I $$AUTOFAX^W4PRM D
 .S MSD=$$MSD I MSD D
 ..S FAX=$TR($$FAX^W3R(MSD),"-","")
 ..I $L(FAX)>6 S DLV=ORD_";F;"_FAX_";"_HZM
 ;
 S %ARG("HZMKR")=HZM
 D PUT^W3ORDVW(JB,ORD)
 Q
 ;
 ;
MSD(STAM) ;
 N MSD S MSD=$G(@TMPORD@("MSD"))
 N SHIFT S SHIFT=$G(@$$^W4PRM@("WEB","RESTSHIFT"))
 I MSD,SHIFT,(MSD-SHIFT) Q (MSD-SHIFT)
 S MSD=$G(@TMPORD@("MSDTO"))
 Q MSD
 ;
ERHZM ;
 N IND
 S IND=$P($H,",",2)
 M @$$^W4MAIN("TMPORDER")@($$^W4DZ,IND,HZW)=@$$^W3TMPORD@(HZW)
 M @$$^W4MAIN("TMPORDBER")@($$^W4DZ,IND,HZW)=^[$$^W3MAIN]TMPORDB(HZW)
 N ERHZM S ERHZM=$G(ER)_";"_$P($G(HZM),";",2)_";"_$G(HZW)
 D SETER(IND,ERHZM)
 Q ERHZM
 ;
SETER(IND,ERHZM) ;
 S ^ERHZM($$^W4DZ,"W4NEWHZ",IND)=$G(ERHZM)
 Q
 ;
DOP(QN) ;
 Q $$DOP^W4PIZZA(QN)
 ;
LINK(I0,CDT)
 I $G(@$$^W4PRM@("NOCHKLINK")) Q 1
 I '$G(I0)!($G(CDT)="") Q 1
 I $G(HZM),$$HZMLAK^W4HZMST(HZM)["W" Q 1
 I $G(HZW),$G(HZW),$$HZMLAK^W3HZMST(HZW)["W" Q 1
 ;
 N ERT S ERT=0
 N PAR S PAR=$P($G(@THZ1@(I0)),"\")
 I PAR,'$$^W4ISLINK(PAR,CDT) S ERT=1
 Q 'ERT
 ;
LINK2(CDT,CDT2) ;
 I $G(@$$^W4PRM@("NOCHKLINK")) Q 1
 I '$G(CDT)!($G(CDT2)="") Q 1
 I $G(HZM),$$HZMLAK^W4HZMST(HZM)["W" Q 1
 I $G(HZW),$G(HZW),$$HZMLAK^W3HZMST(HZW)["W" Q 1
 Q $$^W4ISLINK(CDT,CDT2,1)
 ;
SDVN2I(I) ;
 N NN,NI S NN=""
 F  S NN=$O(N2I(NN)) Q:NN=""  D
 .I N2I(NN)'<I D
 ..S NI=N2I(NN)+1
 ..I N2I(NN)?1N.N S N2I(NN)=N2I(NN)+1 Q
 ..S $P(N2I(NN),"-")=NI
 Q
 ;
CHILDS(N) ;
 N N2,OK,C1,END S N2=N S OK=0,END=0
 F  S N2=$O(@TMPORD@(N2)) Q:N2=""  D  Q:END  Q:OK
 .S C1=$G(^(N2))
 .I $P(C1,"~")<2,$P(C1,"~",2)'["-C" S END=1 Q
 .I $P(C1,"~")>1 S OK=1
 Q OK
 ;
CHKDMSH ; 
 N HD,NMB S HD=$G(@TMPORD)
 S NMB=$P(HD,"~") Q:'$$^W4MSL(NMB)
 N DMO S DMO=$P($G(@TMPORD),"~",9)
 ;;S ^AA("W4NEWHZ-CHKDMSH","DMO")=DMO
 N NT S NT=$P($G(@TMPORD),"~",11)-DMO+$P($G(@TMPORD),"~",8)
 ;;S ^AA("W4NEWHZ-CHKDMSH","NT")=NT
 ;
 I 'NT&(DMO>0) D
 .S $P(@TMPORD,"~",9)=0
 .S $P(@TMPORD,"~",11)=$P(@TMPORD,"~",11)-DMO
 Q
 ;
SP(TX) ; 
 Q $$SPA^%L1FRM(TX) 
 ;
SETHD(I0,CDT,C) ; 
 I $L($P(C,"~",18)) D  Q
 .S $P(@THZ1@(I,CDT),"\",18)=$P(C,"~",18)
 ;
 I $L($G(HDST)) D
 .S $P(@THZ1@(I,CDT),"\",18)=HDST
 .S HDST=""
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
