W4NEWHZN(HZW,HZM,NOPRINT) ; [ 07.08.18 16:44 ] [ 24.08.16 14:26 ] [ 09.08.16 19:48 ] 
 N (HZW,HZM,%REM,NOPRINT,P1HZOP)
 D PUT^%W3DEB("W4NEWHZ","HZW=HZW & HZM=HZM & NOPRINT=NOPRINT")
 I '$G(HZW) S ER=-.5 G ERHZM
 S JB=+HZW
 D TMPORD
 ;
 I $D(@TMPORD)<10,$D(^[$$^W3MAIN]TMPORDB(HZW))>9 D
 .M @TMPORD=^[$$^W3MAIN]TMPORDB(HZW)
 ;
 I '$D(@TMPORD) S ER=-1 G ERHZM
 ;
 I '$P($G(@TMPORD),"~"),$$NMB^W4TMPHD D
 .S @TMPORD=$$GET^W4TMPHD
 .S $P(@TMPORD,"~",11)=$$CALC^W3HZMST(HZW)
 ;
 I $D(@TMPORD)'=11 S ER=-2 G ERHZM
 ;
 I $$GETP^%W1PRM("MSDFROM") D
 .D PUT^%W1PRM("MSDFROMSAVED",1)
 .S @TMPORD@("MSD")=$$GETP^%W1PRM("MSDFROM")
 .S $P(@TMPORD,"~",51)=99
 ;
 D ^W4IN
 S %SCRN="P1HZMS"
 ;
 S NEWHZ=0
 ;
 ;
 I $G(HZM)<1 S HZM=$$NEW^W4KLNEW,NEWHZ=1 D
 .S $P(@TMPORD,"~",29)=$$^%L1DC(P1DZ,1)
 .S $P(@TMPORD,"~",12)="" ; -- SHULAM
 .S $P(@TMPORD,"~",17)="" ; -- SHULAM B-AKAFA
 .K @TMPORD@("GIBCB")
 .M @TMPORD@("GIBCB","HNH1")=@TMPORD@("CB","HNH1")
 .K @TMPORD@("CB")
 .I $D(@TMPORD@("GIBCB")) D
 ..M @TMPORD@("CB")=@TMPORD@("GIBCB")
 ..K @TMPORD@("GIBCB")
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
 I HZM>0 D
 .D ^W4HZGT(HZM)
 .N I,I1 S (I,I1)=0
 .S I1=$$COLSH0^W3HZMST(JB)
 .S LASTI=$O(@THZ1@(9999),-1)
 .I $$COLSH0^W4HZMST(HZM)'>I1 K @THZ1 S LASTI=0 Q
 ;
 N A,B,C,C1,I S A=$G(@TMPORD) Q:A="" -3
 ;
 I $P(A,"~",21)=5 S $P(A,"~",21)=8 ;  -- CIBUS
 S $P(A,"~",27)=$TR($P(A,"~",27),"-!","")
 ;
 S TSHL=$P(A,"~",11)
 ;
 S @THZ=$TR($P(A,"~",1,29),"~","\")
 ;
 S $P(@THZ,"\",22)=$P(A,"~",38) ; -- % HNH
 S $P(@THZ,"\",30)=$P(A,"~",60) ; -- HZMLAK
 ;
 ;-----------------------------------
 S (CD,CDT,CDTO,CDT2,NM,NMT,NMT2,CMNT,CMNT2,LN0,C,C1)=""
 K N2I
 ;
 D MN^W4MANA
 ;
 S I=0,I0=0,I1=LASTI
 S N="" F  S N=$O(@TMPORD@(N)) Q:N=""  I N D  S LN0=$G(@TMPORD@(N))
 .S CO=C,C=$G(^(N))
 .
 .I $P(C,"~")=0 D  Q
 ..;
 ..I $D(TMPNEW),I0>1 D TMPNEW2ORD(I0)
 ..K TMPNEW,QNDIF
 ..N CMHN,PRKILL S CMHN="",SH2=0
 ..
 ..S CD=$P(C,"~",2),NM=$$SPA^%L1FRM($P(C,"~",3))
 ..S NM=$$CNWEB^%L1FRM(NM)
 ..S MH=$P(C,"~",4),CM=$P(C,"~",5)
 ..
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
 ...I $P(C,"~",6) S CMHN=CMNT,CMNT="" Q
 ...;;S CMNT="{"_$$^W4CLRCMN(CMNT)_"}"
 ...S CMNT=$$^W4CLRCMN(CMNT)
 ..
 ..I $D(@TMPORD@("MVFROM",N)) D
 ...N A S A=$G(^(N))
 ...S CMNT=$$^W4CLRCMN(CMNT)_$$CMMV(A)
 ..
 ..S TSF=0,SUM=MH*CM
 ..S N1=N F  S N1=$O(@TMPORD@(N1)) Q:N1=""  I N1 Q:$P($G(^(N1)),"~")=0  D
 ...N D S D=$G(^(N1)) Q:D=""
 ...N CMT S CMT=$P(D,"~",5)
 ...N MHT S MHT=$P(D,"~",4)
 ...N SUMT I $$^W4MULTY!'$$^W4EZAT(CD) D
 ....S SUMT=MHT*CM*$S(CMT["*":$P(CMT,"*",2),1:CMT)
 ...I '$$^W4MULTY,$$^W4EZAT(CD) D
 ....S SUMT=MHT*$S(CMT["*":CMT*$P(CMT,"*",2),1:CMT)
 ...I CM<0,MHT>0,SUMT>0 S SUMT=-SUMT
 ...S TSF=TSF+SUMT
 ...;;W !,"D="_D_"  CM="_CM_"  CMT="_CMT_"  TSF="_TSF
 ..
 ..I $G(@TMPORD@(N,"MANA")) D
 ...N MANA S MANA=$G(^("MANA")) I 'MANA!'$L($G(MN(MANA))) Q
 ...I CMNT[$G(MN(MANA)) Q
 ...S CMNT=CMNT_$G(MN(MANA))
 ..;
 ..S @THZ1@(I)=CD_"\\"_NM_"\"_MH_"\"_CM_"\"_TSF_"\"_(CM*MH+TSF)_"\"_CMNT_"\"
 ..S $P(@THZ1@(I),"\",9)=$G(@TMPORD@(N,"GLIST"))
 ..I $P(C,"~",14) D  ; -- PRINTER
 ...S $P(^(I),"\",11)=$P(C,"~",14)
 ..I $L($P(C,"~",17)) D  ; -- MVC2 ( SUM )
 ...S $P(^(I),"\",14)=$P(C,"~",17)
 ..
 ..S N2I(N)=I
 ..D SETNOMOD(I,C)
 ..D SETPRPC(I)
 ..
 ..I $G(AHST) D
 ...S I=I1+1,I1=I1+1
 ...N SUMA S SUMA=SUM+TSF I NOTSFMVC S SUMA=SUM
 ...S @THZ1@(I)="-"_+AHST_"%\\\\\\"_$J(SUMA*AHST*-.01,2,2)_"\"_CMHN_"\\@@!\\"_NOTSFMVC
 .
 .
 .I $P(C,"~")=1 D  S C1=C Q  ; --------------- TOSAFOT OR AI ------------
 ..N NMT,CMNT
 ..S CDT=$P(C,"~",2),NMT=$$SPA^%L1FRM($P(C,"~",3))
 ..S NMT=$$CNWEB^%L1FRM(NMT)
 ..S NMT=$TR(NMT,"\*","/X")
 ..Q:CDT=""  S CDTO=CDT
 ..I $E(CDT)="A" Q
 ..S MHT=$P(C,"~",4),CMT=$P(C,"~",5)
 ..I CMT["*" S CMT=$P(CMT,"*")*$P(CMT,"*",2)
 ..;
 ..I CDT["-C",$P(LN0,"~")=0 D  Q  ; -- HEARA LE PARIT ROSHI
 ...S CMNT=$P($G(@THZ1@(I0)),"\",8)
 ...S $P(@THZ1@(I0),"\",8)=$E($$SETCMNT(CMNT,NMT),1,255)
 ..;
 ..I '$$^W4EZAT(CD) D SAVETSF
 ..
 ..I $$^W4EZAT(CD) D SAVEAIN1
 .I $P(C,"~")=2,$L($G(C1)) D SAVEAIN2 ; --------------- TOSAFOT LEVEL 2 ---------
 ;
 D SETQN1
 ;
 I $D(TMPNEW),$G(I0) D TMPNEW2ORD(I0)
 ;
 S NMB=$P($G(@THZ),"\") I NMB="" S ER=-4 G ERHZM
 ;
 S N="" F  S N=$O(@TMPORD@(N)) Q:N=""  I N?1U.E,N'="DEL" D  ;--- SERVICE INFORMATION
 .I N="BIT"!(N="MRG")!(N="TS")!(N="ST")!(N="MVFROM")!(N="HNH")!(N="HNHP")!(N="MVTO")!(N="TS") D  Q
 ..N NS S NS="" F  S NS=$O(@TMPORD@(N,NS)) Q:NS=""  D
 ...Q:'$G(N2I(NS))
 ...M @THZ@(N,N2I(NS))=@TMPORD@(N,NS)
 ...M @THZ@(N,N2I(NS),"O2T")=NS
 .M @THZ@(N)=@TMPORD@(N)
 ;
 K @THZ@("DEL")
 N GLORD D GLORD^W4HZMST
 ;
 I '$D(@TMPORD@("FIRE")),HZM>0 K @GLORD@("FIRE"),@THZ@("FIRE")
 ;
 S HZM=$$ZAP(HZW,HZM)
 I $$^W4MM D SVW3ORD(HZM)
 Q HZM
 ;
 ;
ZAP(HZW,HZM) ;
 ;
 S HZM=$$^W4PUTHZ(HZW,HZM) I 'HZM G ERHZM
 I $$GETP^%W1PRM("MSDFROM"),HZM>0 S ^P1HZ(HZM,"MSD")=$$GETP^%W1PRM("MSDFROM")
 ;
 I $$MLZBGPAR^W4PRM D
 .S @$$^W4GL("P1MLZ")@(HZM)=$$MKBL^W3HZMST(HZW)
 I '$$MLZBGPAR^W4PRM D
 .S @$$^W4GL("P1MLZ")@(HZM)=$$GET^%W1PRM("MLZR")
 ;
 D PUT^W4HZMST(HZM,"HNH",$$HNH^W4PAYVW(HZM))
 ;
 D PUT^W4HZMST(HZM,"PELE",$$PELE^W3HZMST(HZW))
 D PUT^W4HZMST(HZM,"IR",$$CITY^W3HZMST(HZW))
 D PUT^W4HZMST(HZM,"HRAED",$$CMHD^W3HZMST(HZW))
 ;;D PUT^W4HZMST(HZM,"FIRE",$$FIRE^W3HZMST(HZW))
 ;
 I $L($$COMP^W3HZMST(HZW)) D
 .D PUT^W4HZMST(HZM,"MAZMIN",$$NAME^W3HZMST(HZW))
 .D PUT^W4HZMST(HZM,"NAME",$$COMP^W3HZMST(HZW))
 ;
 I HZM>0,$$TAWM^W4DLPK(NMB) D
 .D PUT^W4HZMST(HZM,"NAME",$$HRAED^W4HZMST(HZM))
 .D PUT^W4HZMST(HZM,"IR","TAKEAWAY")
 ;
 N GLORD D GLORD^W4HZMST
 S (GLBV,GLBV1)=GLORD
 S @GLBV@("CIBCARD")=$G(CIBCARD)
 ;;I $$POS^W4MTAW S NOPRINT=1
 ;
 I '$G(NOPRINT) D ^W4HZM(HZM,JB) ; ---- PRINT ORDER !!!!
 I $G(NOPRINT) D ^W4NOMOD(HZM) ; ---- NO PRINT ORDER !!!!
 ;
 D ^W4GIBHZ(HZM)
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
 ;-------------------------------------------------------------------------
 N CMNT
 I CDT["-A" Q
 ;
 I CDT["-C" D  Q  ; -- HEARA LE TOSEFET
 .Q:'CDT
 .I '$$NOMODC(C),$$NOMODC(CO),$$QNDIF(CO) Q
 .N CDT1 S CDT1=$P(CDT,"-C")
 .S CMNT=$P($G(@THZ1@(I,CDT1)),"\",4)
 .S $P(@THZ1@(I0,CDT1),"\",4)=$E($$SETCMNT(CMNT,NMT),1,255)
 .N LAST S LAST=$O(@THZ1@(I0,CDT1,9999),-1)
 .I LAST,$D(@THZ1@(I0,CDT1,LAST)),$G(^(LAST))'["\@@" S $P(@THZ1@(I0,CDT1,LAST),"\",6)=CMNT
 ;
 N QNDIF S QNDIF=$$QNDIF(C)
 I 'CMT,'QNDIF,$P(QNDIF,";",2)="",CDT'["-" Q
 ;
 I QNDIF D  Q  ; -- QNDIF
 .N CMT1 S CMT1=CMT I CMT["*" S CMT1=CMT*$P(CMT,"*",2)
 .N CMTO S CMTO=$S(QNDIF["*":$P(CMT,"*")_"*"_($P(CMT,"*",2)-$P(QNDIF,"*",2)),1:CMT1-QNDIF)
 .N IN0 S IN0=I0
 .N CMTN S CMTN=CMT
 .S @THZ1@(I0,CDT)=NMT_"\"_MHT_"\"_CMTN_"\"_$$MANA(N)_"\"
 .;
 .S N2I(N)=I0_"-"_CDT
 .I CMTO S @THZ1@(I0,CDT,1)=CDT_"\"_NMT_"\"_CMTO_"\\\"_$$MANA(N)_"\"_MHT_"\\\"_$$NOMOD(C)
 .D SETNOMOD1(I0,CDT,C)
 .D SETPRPCT(I0,CDT)
 .N CMNTT,MANA S CMNTT=$P(QNDIF,";",2),MANA=$$MANA(N)
 .I $L(MANA),CMNTT'[MANA S CMNTT=CMNTT_MANA
 .S TMPNEW(CDT)=NMT_"\"_MHT_"\"_+QNDIF_"\"_CMNTT_"\"
 ;
 I '$D(@THZ1@(I0,CDT)) S @THZ1@(I0,CDT)=NMT_"\"_MHT_"\"_CMT_"\"_$$MANA(N)_"\"
 D
 .N LAST S LAST=$O(@THZ1@(I0,CDT,9999),-1)+1
 .S @THZ1@(I0,CDT,LAST)=CDT_"\"_NMT_"\"_CMT_"\\\"_$$MANA(N)_"\"_MHT
 ;
 D SETNOMOD1(I0,CDT,C)
 D SETPRPCT(I0,CDT)
 S N2I(N)=I0_"-"_CDT_"-1"
 Q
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
 .S $P(@THZ1@(I0,CD1,SH2),"\",6)=NMT_$S('$L(CMNT):"",1:" "_CMNT)
 ;
 N STT2
 S STT2=CDT_"\"_NMT_"\"_CMT_"\\\\"_MHT
 ;
 I $D(@TMPORD@("MVFROM",N)) D
 .N A S A=$G(^(N))
 .S $P(STT2,"\",6)=$$^W4CLRCMN($P(STT2,"\",6))_$$CMMV(A)
 ;
 I $D(@TMPORD@(N,"MANA")) D
 .I $P(STT2,"\",6)[$$MANA(N) Q
 .S $P(STT2,"\",6)=$P(STT2,"\",6)_$$MANA(N)
 ;
 S GLIST=$G(@TMPORD@(N,"GLIST"))
 S $P(STT2,"\",9)=GLIST
 ;
 I '$D(@THZ1@(I0,CDT)) D
 .S @THZ1@(I0,CDT)=NMT_"\"_MHT_"\\"_$$MANA(N)
 .D SETNOMOD1(I0,CDT,C)
 .D SETPRPCT(I0,CDT)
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
 Q:CDT2=""  S CDTO2=CDT2
 I $E(CDT2)="A" Q
 S CDT=$P(CDT,"-")
 ;
 I CDT2["-C",$L(CDT) D  Q  ; -- HEARA LE TOSEFET
 .N SHL S SHL=$O(@THZ1@(I0,CDT,99999),-1) Q:'SHL
 .N CMNT S CMNT=$P($G(@THZ1@(I0,CDT,SHL)),"\",6)
 .I $L($G(@THZ1@(I0,CDT,SHL)))>255 Q
 .I (" "_CMNT_" ")[(" "_$$SPA^%L1FRM(NMT2)_" ") Q
 .S $P(@THZ1@(I0,CDT,SHL),"\",6)=NMT2_$S('$L(CMNT):"",1:" "_CMNT)
 ;
 S MHT2=$P(C,"~",4),QNT2=$$SPA^%L1FRM($P(C,"~",5))
 I QNT2["*" S QNT2=$P(QNT2,"*")*$P(QNT2,"*",2)
 I 'QNT2 S QNT2=1
 ;
 ;
 N MAIN S MAIN=$P(C,"~",15)
 N CDM S CDM=$P(MAIN,"^",2)
 I CDM,CDM'=CDT,CDM'["-C" D
 .S CDT=CDM
 .N NMT,MHT,QNT
 .I '$D(@THZ1@(I0,CDM)) D
 ..S NMT=$P(MAIN,"^",3)
 ..S NMT=$$CNWEB^%L1FRM(NMT)
 ..S MHT=$P(MAIN,"^",4)
 ..S CMT=$P(MAIN,"^",5)
 ..D SAVEAIN1
 ..I $L($P(MAIN,"^",7)) D
 ...N CDT
 ...S CDT=CDM_"-C0"
 ...S NMT=$$CNWEB^%L1FRM($P(MAIN,"^",7))
 ...D SAVEAIN1
 ;
 I $D(@THZ1@(I0,CDT))#2,'$D(@THZ1@(I0,CDT,1)) D
 .N A S A=@THZ1@(I0,CDT)
 .S NMT=$P(A,"\")
 .S MHT=$P(A,"\",2)
 .S CMT=$P(A,"\",3)
 .D SAVEAIN1
 .I $L($P(A,"\",4)) D
 ..S CDT=CDT_"-C0"
 ..S NMT=$P(A,"\",4)
 ..D SAVEAIN1
 ;
 S STT2="\\"_QNT2_"\"_CDT2_"\"_NMT2_"\\"_MHT2_"\"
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
 ...I $L($P(A,"\")) S QNT=QNT+$P(A,"\",3)
 ..I QNT S $P(@THZ1@(I0,CDT),"\",3)=QNT
 Q
 ;
 ;
SETSH2(STT) ;
 N SH2
 S SH2=$O(@THZ1@(I0,CDT,9999),-1)+1
 S @THZ1@(I0,CDT,SH2)=STT
 D SETNOMOD2(I0,CDT,SH2,C)
 D SETPRPCT2(I0,CDT,SH2)
 S N2I(N)=I0_"-"_CDT_"-"_SH2
 Q
 ;
 ;
TMPORD S TMPORD="^[$$^W3MAIN]TMPORD(HZW)"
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
KORD(HZM) ;
 K @$$^W4THZ
 K @$$^W4THZ1
 ;
 N NMB S NMB=$$NMB^W3HZMST(HZM)
 I NMB D ^W4KLNEW(NMB,HZM)
 D KORD^W4TMPORD(HZM)
 K ^[$$^W3MAIN]TMPORDB(HZM)
 K @$$^W4MAIN("TMPORDO")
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
 N I F I=1:1:$L(CMNT,";") I $$SPA^%L1FRM($P(CMNT,";",I))=NMT S OK=1 Q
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
 .S CMNT=$P(A,"\",4)
 .S IN01=I0
 .N IND S IND=$O(@THZ1@(IN01,CDT,99999),-1)+1
 .S @THZ1@(IN01,CDT,IND)=CDT_"\"_NMT_"\"_QND_"\\\"_CMNT_"\"_MHT_"\\\"
 .D SETPRPCT2(IN01,CDT,IND)
 ;
 K TMPNEW
 Q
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
SVW3ORD(HZM) ;
 N CODTS S CODTS=$$CODTS^W4HZMST(HZM)
 S $P(@TMPORD,"~",21)=CODTS
 S $P(@TMPORD,"~",34)="[ "_$$^W3SHOWTS(CODTS)_" -a mley "_HZM_" `ed xewn zpnfd 'qn ] "_$P(@TMPORD,"~",34)
 S @TMPORD@("HZMKR")=HZM
 ;
 L +@$$^W3ORD:2
 N ORD S ORD=$$^%W1SsID("W4NEWHZ")
 L -@$$^W3ORD
 D PUT^W3ORDVW(JB,ORD)
 Q
 ;
ERHZM ;
 N IND
 S IND=$TR($H,",","-")
 M @$$^W4MAIN("TMPORDER")@(IND,HZW)=@$$^W3TMPORD@(HZW)
 M @$$^W4MAIN("TMPORDBER")@(IND,HZW)=^[$$^W3MAIN]TMPORDB(HZW)
 N ERHZM S ERHZM=$G(ER)_";"_$P($G(HZM),";",2)_";"_$G(HZW)
 D SETER(IND,ERHZM)
 Q ERHZM
 ;
SETER(IND,ERHZM) ;
 S ^ERHZM($$^W4DZ,"W4NEWHZ",IND)=ERHZM
 Q
 
 
 
 
 
 
 
 
 
 
 
