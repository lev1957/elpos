W4GETHZ(HZM,TMPORD,PRMDB,PRNOPC) ; [ 29.07.26 09:31 ] [ 17.06.26 10:54 ] [ 15.06.26 14:20 ] 
 ; -- $$^W4ORD --> ^TMPORD
 N (HZM,JB,%ARG,%REM,TMPORD,PRMDB,PRNOPC)
 ;
 N OK S OK=0
 I $G(HZM)["M" D  I OK Q OK
 .K @$$^W4TMPORD
 .M @$$^W4TMPORD=@$$^W4GL("W4TMP")@(+HZM)
 .S OK=1
 ;
 D TMPORD,W4HZM K @TMPORD
 ;
 I $G(%ARG("MSDFROM")) S MSDFROM=%ARG("MSDFROM")
 I $G(%ARG("MSDTO")) S MSDTO=%ARG("MSDTO")
 I $G(%ARG("MSD")) S MSD=%ARG("MSD")
 ;
 I '$$HZAFTPAY^W4PRM D CHKORD(HZM)
 ;
 I '$G(HZM) Q "00000"
 I '$D(@W4HZM) Q -1
 ;;S ^AA("W4GETHZ","W4HZM")=W4HZM
 I $D(@W4HZM)'=11,W4HZM'["," Q -2
 I $D(@W4HZM)<10 Q -2
 D ^W4IN
 ;
 I $$MM^W4PRM,$G(@$$^W4ORD@(HZM,"MSD")) D
 .D PUT^%W1PRM("CURREST",@$$^W4ORD@(HZM,"MSD"))
 ;
 D ^W4CALC(HZM) ; *** LEV 08/07/2016 ( COMMENT )
 ;
 S ER=0
 ;
 ;;D ^W4SETHN1(HZM) ; -- FOR OLD ^P1HZ ; *** LEV 08/07/2016
 ;
 D KOT
 ;
 N N2I
 S I=0,I0=0 S (CD,CDT,CDTO,NM)=""
 N TMPSET D TMPSET K @TMPSET
 ;
 D MN^W4MANA
 N QN1,CMT1,PRMVC2 S PRMVC2=0
 S N="" F  S:N N0=N S N=$O(@W4HZM@(N)) Q:N=""  I N?1N.E D
 .S C=$G(^(N)),CMT1="",PRHDST=0
 .I $D(@TMPSET)>9,I>0 D SETSET K @TMPSET
 .S CD=$P(C,"\",1),NM=$$SPA^%L1FRM($P(C,"\",3))
 .S CD=$$CLRCD(CD)
 .S MH=$P(C,"\",4),CM=$P(C,"\",5)
 .I CM["." S CM=$J(CM,3,3)
 .S CMNT=$P(C,"\",8)
 .;;S CMNT=$$^W4CLRCMN(CMNT) ; -- 11/12/22
 .S GLIST=$P(C,"\",9)
 .S PRN=$P(C,"\",11)
 .S NOTSFMVC=$P(C,"\",12)
 .
 .S MVC2=$P(C,"\",14)
 .S TSF=0,SUM=MH*CM
 .
 .I CD?1"-"1N.N.".".N1"%",I0 D  Q
 ..N CD0 S CD0=$P($G(@TMPORD@(I0)),"~",2)
 ..I '$$CLOSE^W4HZMST(HZM),$$^W4PRTBH(CD0) S CD="-0%"
 ..S $P(@TMPORD@(I0),"~",6)=+$E(CD,2,20)
 ..S $P(@TMPORD@(I0),"~",7)=CMNT
 ..S $P(@TMPORD@(I0),"~",8)=NOTSFMVC
 ..S $P(@TMPORD@(I0),"~",13)="HZ"
 .
 .S I=$$TMPI
 .S I0=I
 .S @TMPORD@(I)="0~"_CD_"~"_NM_"~"_MH_"~"_CM D NOMOD(C)
 .S $P(@TMPORD@(I),"~",14)=PRN
 .S $P(@TMPORD@(I),"~",19)=$P(C,"\",19) ; -- STAGE ( NO MORE 1.25 FROM QN0 )
 .I $L(GLIST) S @TMPORD@(I,"GLIST")=GLIST
 .
 .I $L(MVC2) D
 ..S $P(@TMPORD@(I),"~",17)=MVC2,PRMVC2=1
 ..I '$D(@W4HZM@("MVC2")) S @TMPORD@("MVC2")=1 Q
 ..M @TMPORD@("MVC2")=@W4HZM@("MVC2")
 .;
 .S CMNT=$$CLMANA(CMNT)
 .D SETMANA("CMNT",I)
 .S N2I(N)=I
 .
 .I $$LENCMNT(CMNT) D
 ..I CMNT["{",CMNT'["{{" D  Q:CMNT?.P  ; -- ???
 ...S CMNT=$P(CMNT,"{",2)
 ...S $P(@TMPORD@(I),"~",7)=CMNT
 ...S $P(@TMPORD@(I),"~",13)="HZ"
 ...S CMNT=$P(CMNT,"{")_" "_$P(CMNT,"}",2)
 ..
 ..S I=$$TMPI
 ..S @TMPORD@(I)="1~"_CD_"-C"_$$CDCMNT(CD,CMNT)_"~"_$$CLR(CMNT)
 ..D NOMOD(C)
 .
 .D ^W4N2V(HZM,N)
 .
 .N VRMHZ S VRMHZ=$$^W4MAIN("VRMHZ")
 .
 .S N2V="" F  S N2V=$O(@VRMHZ@(N2V)) Q:N2V=""  I N2V?1N.E D
 ..S N1=$G(^(N2V)) Q:N1=""
 ..N NPSET,NP
 ..N T S T=$G(@W4HZM@(N,N1))
 ..N HDST S HDST=$P(T,"\",18)
 ..;
 ..I HDST>999 S PRHDST=1 D
 ...N STT S STT="1~A"_$P(HDST,"^")_"~"_$P(HDST,"^",2)
 ...D SETNOMODT("STT",T)
 ...N IND S IND=$O(@TMPORD@(99999),-1)+1
 ...S @TMPORD@(IND)=STT
 ...S STT="" ;
 ..
 ..N CDT,NMT,CMNT
 ..S NMT=$$SPA^%L1FRM($P(T,"\"))
 ..S CDT=N1 I $E(CDT,1,2)'="0-" S CDT=$P(CDT,"-")
 ..S CDT=$$CLRCD(CDT)
 ..S MHT=$P(T,"\",2)
 ..N SUGPZ S SUGPZ=$$SUG^W4PIZZA(NM)
 ..S CMT=$P(T,"\",3)
 ..S CMNTT=$P(T,"\",4)
 ..
 ..I SUGPZ D
 ...I CMT?1N.N1"|".E,CMT["+" Q
 ...I CMT?1N.N1":".E,CMT["+" Q
 ...I $$^W4QNR(CMT)<0 Q
 ...N COL,J,SMB S COL="" F J=3:1:6 S SMB=$P(T,"\",J) S:SMB="" SMB="-" S:SMB="+"!(SMB="-") COL=COL_SMB
 ...S CMT=$L(COL,"+")-1_$S(SUGPZ=4:":",1:"|")_COL
 ...S CMNTT=$P(T,"\",8)
 ..;
 ..S CMT=$$STQ(HZM,CD,CM,CMT,1)
 ..S CMT1=$P(CMT,":"),CMT1=$P(CMT,"|")
 ..;
 ..N STT S STT="1~"_CDT_"~"_NMT_"~"_MHT_"~"_$P(CMT,"|",1,2)
 ..D SETNOMODT("STT",T)
 ..;
 ..I $L(CD) S SET=$$SET(CD,CDT) I SET D  G LV2
 ...D SBORKA(CD,SET,STT_"~~"_CMNTT)
 ..;
 ..I $D(@W4HZM@(N,N1))>9 G LV2 ; --- NEW !!! 13/02/13
 ..
 ..S I=$$TMPI
 ..S @TMPORD@(I)=STT D NOMOD(T)
 ..S N2I(N_"-"_CDT)=I
 ..
 ..I $L(CMNTT) D
 ...S CMNTT=$$CLMANA(CMNTT)
 ...D SETMANA("CMNTT",I)
 ..
 ..I $$LENCMNT(CMNTT) D
 ...N STT
 ...N LVO S LVO=$P($G(@TMPORD@(I-1)),"~") S:'LVO LVO=1
 ...S STT=LVO_"~"_CDT_"-C"_$$CDCMNT(CDT,CMNTT)_"~"_$$CLR(CMNTT)
 ...S $P(STT,"~",12)=$P(T,"\",10)
 ...S $P(STT,"~",13)="HZ"
 ...S I=$$TMPI
 ...S @TMPORD@(I)=STT
 ...S N2I(N_"-C"_CDT)=I
 ...D NOMOD(T)
 ..
LV2 ..N GLIST,ITM S ITM="",QN1=""
 ..S N2="" F  S N2=$O(@W4HZM@(N,N1,N2)) Q:N2=""  I N2 D
 ...N T2,LV S T2=$G(^(N2))
 ...N CDT2,NMT2,CMNT2,CDT21,NMT21
 ...S CDT21=$P(T2,"\")
 ...I $E(CDT21,1,2)'="0-" S CDT21=$P(CDT21,"-")
 ...S CDT21=$$CLRCD(CDT21)
 ...S NMT21=$P(T2,"\",2)
 ...S CDT2=$P($P(T2,"\",4),"-")
 ...I $E(CDT2,1,2)'="0-" S CDT2=$P(CDT2,"-")
 ...S CDT2=$$CLRCD(CDT2)
 ...S NMT2=$$SPA^%L1FRM($P(T2,"\",5))
 ...S MHT2=+$P(T2,"\",7),QN2=$P(T2,"\",3)
 ...S CMNT2=$P(T2,"\",6),MANA=""
 ...;
 ...I $L(CDT21) D  Q
 ....S LV=1
 ....S QN1=$$STQ(HZM,CD,CM,QN2,LV)
 ....S CMT1=$P(QN1,":"),CMT1=$P(QN1,"|")
 ....N STT2 S STT2=LV_"~"_CDT21_"~"_NMT21_"~"_MHT2_"~"_$P(QN1,"|",1,2)
 ....
 ....I $D(@W4HZM@(N,N1,N2,"HNT")) D
 .....N HNT S HNT=$G(^("HNT"))
 .....S $P(STT2,"~",4)=$P(HNT,";",2)
 .....S $P(STT2,"~",6)=+HNT
 ....
 ....S ITM=$$^W4ITM(STT2)
 ....I $L($G(CMNT2)) S $P(ITM,"^",7)=CMNT2
 ....D SETNOMODT("STT2",T2)
 ....S GLIST=$$SPA^%L1FRM($P(T2,"\",9))
 ....D SETORD2(LV,STT2,N2)
 ....;;S CMT=QN2
 ....D SETCMNT2(CDT21,CMNT2)
 ...
 ...I CDT2 D  Q
 ....S LV=2
 ....;
 ....I $G(CMT) S QN2=$$STQ(HZM,CD,CMT1,QN2,LV)
 ....
 ....N STT2 S STT2=LV_"~"_CDT2_"~"_NMT2_"~"_MHT2_"~"_$P(QN2,"|",1,2)
 ....I $L($G(ITM)) D SET^W4ITM("STT2",ITM)
 ....D SETNOMODT("STT2",T2)
 ....D SETORD2(LV,STT2,N2)
 ....D SETCMNT2(CDT2,CMNT2)
 .
 .K @$$^W4MAIN("VRMHZ")
 ;
 ;
 I $D(@TMPSET)>9,I>0 D SETSET K @TMPSET ; -- ?
 ;
 N I,I1,A,CDT ;
 ;
 S SRV="" F  S SRV=$O(@W4HZM@(SRV)) Q:SRV=""  I SRV?1U.E D  ; -- SERVIS INFORMATION
 .I $D(@W4HZM@(SRV))#2 S @TMPORD@(SRV)=@W4HZM@(SRV)
 .N N1 S N1="" F  S N1=$O(@W4HZM@(SRV,N1)) Q:N1=""  D
 ..I $D(N2I(N1)),SRV'="PART",SRV'="TB",SRV'="CB" D  Q
 ...N IND S IND=N2I(N1)
 ...M @TMPORD@(SRV,IND)=@W4HZM@(SRV,N1)
 ...I IND,IND?1N.N D
 ....N A S A=$G(@TMPORD@(IND))
 ...K @TMPORD@(SRV,IND,"O2T")
 ..M @TMPORD@(SRV,N1)=@W4HZM@(SRV,N1) Q
 ;
 M @TMPORD@("FIRE")=@W4HZM@("FIRE")
 K @TMPORD@("DEL")
 K @TMPORD@("DELT")
 K @TMPORD@("KINDORD")
 K @TMPORD@("MKRDLV")
 K @TMPORD@("MKRDLV1")
 ;
 I '$G(PRMVC2) K @TMPORD@("MVC2")
 ;
 D ^W4TMPHD
 K @TMPORD@("SDSAK")
 ;
 N OK S OK=1
 ;
 I $$^W4HZMH(HZM) D; -- 29/07/26
 .N N S N="" F  S N=$O(@TMPORD@(N)) Q:N=""  I N D
 ..S $P(^(N),"~",12)=""
 ;
 I $G(PRNOPC) D
 .N N S N="" F  S N=$O(@TMPORD@(N)) Q:N=""  I N D  Q:'OK
 ..N A,CD,MDP,MDP1,J
 ..S A=$G(^(N))
 ..S CD=$P(A,"~",2) 
 ..S MDP=$$PRINT^W4P(CD)
 ..F J=1:1:$L(MDP,";") S MDP1=$P(MDP,";",J) D
 ...I MDP1="G" S MDP1=$$PRINTIG^W3PRMDP(CD)
 ...I +MDP1 S OK=0 Q
 Q OK  ;
 ;
 ;
CLRCD(CD) ;
 I $G(CD)[">" S CD=$P(CD,">",2)
 Q CD
 ;
 ;
CMT2(CM,CMR,CMTR,CMT2)
 D
 .I $G(CMR),CMTR\CMR*CMR=+CMTR D  Q
 ..S CMT2=CMTR\CMR I CMT2<0,CM<0 S CMT2=-CMT2
 Q $G(CMT2)
 ;
STQ(HZM,CD,CM,CMT,LV) ;
 N CMT2,STQ S CMT2=CMT,STQ=""
 I CMT["*" S CMT2=$P(CMT,"*",$L(CMT,"*"))
 N DOP S DOP=$$DOP^W4PIZZA(CMT2)
 I CMT2<0,CM<0 S CMT2=-CMT2
 ;
 N CMR S CMR=$$^W4QNR(CM)
 N CMTR S CMTR=$$^W4QNR(CMT)
 N QN S QN=CM
 ;
 I $G(LV)=1,'$$^W4EZAT(CD),$$MULTY(HZM) D  Q STQ  ; -- TOSAFOT RAGILOT
 .I CMT["*" S STQ=CM_"*"_CMT2_DOP Q
 .S CMT2=$$CMT2(CM,CMR,CMTR,CMT2)
 .S STQ=CM_"*"_CMT2_DOP
 ;
 I '$G(CM)!($G(CM)=1),'$$MULTY(HZM) Q CMT_DOP
 ;
 I $G(LV)=1,$$MULTY(HZM),CMT'["*" D
 .S CMT2=$$CMT2(CM,CMR,CMTR,CMT2)
 .S CMT=CM_"*"_CMT2
 ;
 I $G(LV)=2 D
 .S CMT2=$$CMT2(CM,CMR,CMTR,CMT2)
 .I CMT2 S CMT=CM_"*"_CMT2
 ;
 Q CMT_DOP
 ;
 ;
TMPI(STAM) ;
 D TMPORD
 Q ($O(@TMPORD@(99999),-1)+1)
 ;
 ;
SETCMNT2(CDT2,CMNT2) ;
 N MANA
 ;
 I $L(CMNT2) D
 .S CMNT2=$$CLMANA(CMNT2)
 ;
 S MANA=$P(CMNT2,"\",2)
 S CMNT2=$P(CMNT2,"\")
 ;
 I MANA,'$G(NPSET) D
 .N I S I=$O(@TMPORD@(99999),-1)
 .S MANA=$$MANA($G(CD),MANA)
 .S @TMPORD@(I,"MANA")=MANA
 ;
 I $$LENCMNT(CMNT2),$G(LV) D
 .S STT2=LV_"~"_CDT2_"-C"_+$$CDCMNT(CDT2,CMNT2)_"~"_$$CLR(CMNT2)
 .D SETNOMODT("STT2",T2)
 .S CMNT2="" D SETORD2(LV,STT2,N2)
 Q
 ;
 ;
KOT ;
 D W4HZM
 N A,B,C,I S A=$G(@W4HZM) ; ------- !!!
 S $P(A,"\",60)=$P(A,"\",30)
 S $P(A,"\",77)=$P(A,"\",33)
 ;
 I $P(A,"\") D
 .N LK S LK=$$SPA^%L1FRM($P(A,"\"))
 .S $P(A,"\")=$TR(LK,"-","")
 ;
 S TIME=$P(A,"\",6)
 S $P(A,"\",42)=$P(TIME,":")
 S $P(A,"\",43)=$P(TIME,":",2)
 I $P(A,"\",21)=8 S $P(A,"\",21)=5
 S $P(A,"\",27)=$TR($P(A,"\",27),"-!","")
 S $P(A,"\",38)=$P(A,"\",22)
 I $P(A,"\",38),$P(A,"\",38)'["%" S $P(A,"\",38)=$P(A,"\",38)_"%"
 N HN S HN=$P(A,"\",8)
 ;
 I $$ONLINE^W4DLVCSR,HN,HN'["%" D
 .S $P(A,"\",38)=""
 ;
 I $P(A,"\",8)["%" D
 .N AH S AH=$P(A,"\",8)
 .I AH["=" S AH=$P(AH,"=",2)
 .S $P(A,"\",38)=AH
 .I $P(A,"\",8)'["=" S $P(A,"\",8)=""
 .I $P(A,"\",8)["=" S $P(A,"\",8)=+$P(A,"\",8)
 ;
 S COMP=""
 S B=$G(@W4HZM@("HR2"))
 I $L($P(A,"\",2)),$$COMP^W3PRM!$L($P(B,"\\",5)) D  ; *** 10/08/20
 .S COMP=$P(A,"\",2)
 .S $P(A,"\",47)=COMP
 ;
 S $P(A,"\",34)=$P(B,"\\",6) ; -- HEARA
 S $P(A,"\",31)=$P(B,"\\",4) ; IR
 I $L($P(B,"\\",5)) S $P(A,"\",2)=$P(B,"\\",5) ; *** 10/08/20
 S $P(A,"\",32)=$P(B,"\\",7) ; PELE
 ;
 S CIBCARD=$G(@W4HZM@("CIBCARD"))
 I $L(CIBCARD) D
 .S $P(A,"\",46)=$$^W3ENCR(HZM_";"_CIBCARD)
 ;
 S CREDCARD=$G(@W4HZM@("CREDCARD"))
 I $L(CREDCARD) D
 .S $P(A,"\",48)=$$^W3ENCR(HZM_";"_$P(CREDCARD,"~"))
 .S $P(A,"\",49)=$P(CREDCARD,"~",2)
 .S $P(A,"\",50)=$$^W3ENCR(HZM_";"_$P(CREDCARD,"~",3))
 ;
 S $P(A,"\",51)=$$MKRDLV^W4HZMST(HZM)
 S $P(A,"\",55)=$$PSL^W4HZMST(HZM)
 ;
 S $P(A,"\",56)=$$EMAIL^W4HZMST(HZM)
 S $P(A,"\",57)=$$MIKUD^W4HZMST(HZM)
 S $P(A,"\",58)=$$FAX^W4HZMST(HZM)
 S $P(A,"\",59)=$$TELB^W4HZMST(HZM)
 S $P(A,"\",63)=$$ADSHAA^W4HZMST(HZM)
 S $P(A,"\",70)=$$POOLED^W4HZMST(HZM)
 S $P(A,"\",74)=$$KINDORD^W4HZMST(HZM)
 S $P(A,"\",75)=$G(@W4HZM@("COORD"))
 S $P(A,"\",76)=$$MKRDLV1^W4HZMST(HZM)
 ;
 ;
 S @TMPORD=$TR(A,"\","~")
 ;
 I $P(A,"\",6)?2N1":"2N S $P(@TMPORD,"~",35)=$P(A,"\",6) ; - ZMAN MEUSHAR
 Q
 ;
 ;
SETORD2(LV,STT2,N2) ;
 I $L($G(CMNT2)) S $P(STT2,"~",7)=CMNT2
 I $L($G(GLIST)) S $P(STT2,"~",9)=GLIST
 I $G(NPSET),$G(NP) D SBORKA2(NPSET,NP,STT2,N2) Q
 ;
 S I=$$TMPI
 S @TMPORD@(I)=STT2 D NOMOD(T2)
 ;
 I $L($G(GLIST)) D
 .S @TMPORD@(I,"GLIST")=GLIST
 ;
 S N2I(N_"-"_CDT_"-"_N2)=$$IND(I)
 Q
 ;
 ;
W4HZM I $D(%ARG("GLORD")) S W4HZM=%ARG("GLORD") Q
 N GLORD D GLORD^W4HZMST S W4HZM=GLORD
 Q
 ;
TMPORD I $G(TMPORD)="" S TMPORD="^[$$^W3MAIN]TMPORD(JB)"
 Q
 ;
NOMOD(ST0)
 S $P(@TMPORD@(I),"~",12)=$P(ST0,"\",10)
 S $P(@TMPORD@(I),"~",13)="HZ"
 S $P(@TMPORD@(I),"~",16)=$P(ST0,"\",13)
 Q
 ;
CDCMNT(CD,CMNT) ;  CMNT --> CD
 I $G(CD)=""!($G(CMNT)="") Q ""
 S CMNT=$$SPA^%L1FRM(CMNT)
 N CDCMNT S CDCMNT=""
 N P1CODH S P1CODH=$$^W4GL("P1CODH")
 ;
 N N S N="" F  S N=$O(@P1CODH@(N)) Q:N=""  D  Q:$L(CDCMNT)
 .I $$SPA^%L1FRM($G(^(N)))=CMNT S CDCMNT=N
 I CDCMNT,'$D(@$$^W4GL("P1EZH")@(CD,CDCMNT)) D
 .N SUG S SUG=$$SUG^W4P(CD) I 'SUG S CDCMNT=0 Q
 .I '$D(@$$^W4GL("P1EZHK")@(SUG,CDCMNT)) S CDCMNT=0
 I CDCMNT="" S CDCMNT=0
 Q CDCMNT
 ;
 ;
CLMANA(CMNT) ;
 I '$L($G(CMNT)) Q ""
 N N,MANA S MANA=""
 I '$D(MN) D MN^W4MANA
 ;
 S N="" F  S N=$O(MN(N)) Q:N=""  I $L(MN(N)) D  Q:MANA
 .I CMNT[MN(N) D
 ..S MANA=N ;
 ..S CMNT=$$RPL^%L1FRM(CMNT,MN(N),"")
 Q CMNT_"\"_MANA
 ;
 ;
SET(CD,CDT) ;
 I $G(CD)=""!($G(CDT)="") Q 0
 I $G(PRHDST) Q 0
 N SET,OK S OK=0 ;-- SET="A"+NSET
 N GL S GL=$$GLEZ(CD)
 I GL="" Q 0
 S SET="" F  S SET=$O(@GL@(CD,SET)) Q:SET=""  D  Q:OK
 .Q:$E(SET)'="A"
 .N NSET S NSET=$E(SET,2,6) Q:NSET=""
 .I $D(@$$^W4GLSET(HZM)@(NSET,CDT)) S OK=NSET
 Q OK
 ;
SETNAME(SET) ;
 Q $P($G(@$$^W4GLSET(HZM)@(SET)),"\")
 ;
SETEXIST(I,SET) ;
 I $G(PRHDST) Q 0
 N TMPORD D TMPORD
 N A,OK S OK=0
 N I1 F I1=I:-1:1 S A=$G(@TMPORD@(I1)) Q:$P(A,"~")=0  D  Q:OK
 .I $P(A,"~",2)=("A"_SET) S OK=1
 Q OK
 ;
TMPSET S TMPSET="^[$$^W3MAIN]TMPSET($$^%W1JB)"
 Q
 ;
SBORKA(CD,SET,STT) ; --> NPSET,NP
 I $G(PRHDST) Q
 N TMPSET,CDT,CMNTT D TMPSET
 S CDT=$P(STT,"~",2) Q:CDT=""
 S NPSET=$$NPSET(CD,SET) Q:NPSET=""
 S NP=$G(@$$^W4GLSET(HZM)@(SET,CDT)) Q:NP=""
 I '$D(@TMPSET@(NPSET)) S @TMPSET@(NPSET)=SET
 S @TMPSET@(NPSET,NP)=STT
 S @TMPSET@(NPSET,NP,"IND")=N_"-"_$P(STT,"~",2)
 Q
 ;
NPSET(CD,SET) ;
 I $G(PRHDST) Q 0
 N GL S GL=$$GLEZ(CD) I GL="" Q ""
 I '$D(@GL@(CD,"A"_SET)) Q ""
 N NPSET S NPSET=$G(@GL@(CD,"A"_SET))
 ;;I $G(PRMDB),$P(NPSET,">",2) Q $P(NPSET,">",2); -- 21/01/26 --> COMMENT
 Q +NPSET
 ;
SBORKA2(NPSET,NP,STT2,N2)
 I $G(PRHDST) Q
 N IND S IND=$O(@TMPSET@(NPSET,NP,9999),-1)+1
 S @TMPSET@(NPSET,NP,IND)=STT2
 S @TMPSET@(NPSET,NP,IND,"IND")=N_"-"_$P($G(@TMPSET@(NPSET,NP)),"~",2)_"-"_N2
 Q
 ;
 ;
SETSET ;
 N SET,NP,NP2,STT,STT2,CDT,NPSET
 D TMPSET,TMPORD
 I $G(PRHDST) K @TMPSET Q
 N LAST,IND
 ;
 S NPSET="" F  S NPSET=$O(@TMPSET@(NPSET)) Q:NPSET=""  D
 .S SET=$G(^(NPSET)) Q:SET=""
 .S I=$$TMPI,@TMPORD@(I)="1~A"_SET_"~"_$$SETNAME(SET) D SETNOMOD(I)
 .
 .S NP="" F  S NP=$O(@TMPSET@(NPSET,NP)) Q:NP=""  D
 ..N STT S STT=$G(^(NP))
 ..
 ..I '$O(@TMPSET@(NPSET,NP,"")) D SETST(STT,1) D  Q
 ...S IND=$G(@TMPSET@(NPSET,NP,"IND"))
 ...I IND D
 ....S LAST=$O(@TMPORD@(9999),-1)
 ....S N2I(IND)=$$IND(LAST)
 ..
 ..S NP2="" F  S NP2=$O(@TMPSET@(NPSET,NP,NP2)) Q:NP2=""  I NP2 D
 ...N STT2 S STT2=$G(^(NP2)) D SETST(STT2,2)
 ...S IND=$G(@TMPSET@(NPSET,NP,NP2,"IND"))
 ...I IND D
 ....S LAST=$O(@TMPORD@(9999),-1)
 ....S N2I(IND)=$$IND(LAST)
 ;
 K @TMPSET
 Q
 ;
 ;
SETST(STT,UR) ;
 N GLIST
 S I=$$TMPI
 ;
 N ST S ST=$P(STT,"~",1,6)_"~~"_$P(STT,"~",8,20)
 S GLIST=$$SPA^%L1FRM($P(ST,"~",9))
 S $P(ST,"~",9)=""
 S $P(ST,"~",13)="HZ"
 ;
 I $P(ST,"~",2)["-C",$P($G(@TMPORD@(I-1)),"~",2)["-C" Q
 ;
 S @TMPORD@(I)=ST
 I $L(GLIST) S @TMPORD@(I,"GLIST")=GLIST
 ;
 N CMNTT S CMNTT=$P(STT,"~",7)
 S CMNTT=$$CLMANA(CMNTT)
 ;
 D SETMANA("CMNTT",I)
 ;
 I $$LENCMNT(CMNTT) D
 .N CDT S CDT=$P(STT,"~",2)
 .I $P($G(@TMPORD@(I)),"~",2)[(CDT_"-C") Q
 .S I=$$TMPI
 .S @TMPORD@(I)=$P(STT,"~")_"~"_CDT_"-C"_$$CDCMNT(CDT,CMNTT)_"~"_$$CLR(CMNTT)
 .S $P(^(I),"~",12)=$P(STT,"~",12)
 .S $P(^(I),"~",13)="HZ"
 ;
 Q
 ;
 ;
GLEZ(CD) ;
 N GL S GL=""
 I $D(@$$^W4GL("P1EZA")@(CD)) S GL=$$^W4GL("P1EZA")
 I $D(@$$^W4GL("P1EZT")@(CD)) S GL=$$^W4GL("P1EZT")
 Q GL
 ;
SETNOMOD(I) ;
 S $P(@TMPORD@(I),"~",12)="@@@+"
 S $P(@TMPORD@(I),"~",13)="HZ"
 Q
 ;
SETNOMODT(STR,T) ;
 S $P(@STR,"~",12)=$P(T,"\",10)
 ;;W "STR="_STR,!
 S $P(@STR,"~",13)="HZ"
 S $P(@STR,"~",16)=$P(T,"\",13)
 S $P(@STR,"~",18)=$P(T,"\",18)
 Q
 ;
CLR(TXT) ; -- DEL ; MEUTARIM
 N I,TXT1,FL
 S TXT1="",FL=0
 F I=1:1:$L(TXT) D
 .S FL=$S($E(TXT,I)=";":FL+1,1:0)
 .Q:FL>1
 .S TXT1=TXT1_$E(TXT,I)
 Q TXT1
 ;
 ;
CHKORD(HZM) ;
 N LAST,LAST0
 Q:$G(HZM)<1
 ;
 N NMB S NMB=$$NMB^W4HZMST(HZM)
 I $$^W4MSL(NMB),$D(@$$^W4GL("LKH")@(NMB))'=11 D
 .D HZ2LKH^W4REST(HZM)
 ;
 I $$^W4HZMH(HZM) D  Q  ; !!!!!!!!!!!!!
 .I $D(@$$^W4ORD@(HZM,"BIT")) D
 ..N IND S IND=$O(@$$^W4ORD@(HZM,"BIT","")) Q:'IND
 ..S @$$^W4ORD@(HZM,"DELBID")=$G(@$$^W4ORD@(HZM,"BIT",IND))
 .K @$$^W4ORD@(HZM,"BIT"),@$$^W4ORD@(HZM,"MRG")
 ;
 Q:$$HZM^W4MSL(HZM)
 ;
 D ^W4CLRDBL(HZM)
 ;
 I $D(@$$^W4GL("DBLORD")@(HZM)) Q
 I $D(@$$^W4GL("P1HZDBL")@(HZM)) Q
 I $D(@$$^W4ORD@(HZM,"W4TIKHZ")) Q
 ;
 S LAST=$$COLSH0^W4HZMST(HZM)
 S LAST0=$$COLSH0^W4HZMST(HZM,$$^W4GL("P1HZ0"))
 ;
 I $G(@$$^W4PRM@("RESTHZ0")),LAST<(LAST0-1) D  ; -- 18/11/21 --> COMMENT
 .K @$$^W4GL("P1HZER")@(HZM)
 .M @$$^W4GL("P1HZER")@(HZM)=@$$^W4ORD@(HZM)
 .S @$$^W4GL("P1HZER")@(HZM,"W4GETHZ")=$ZD($H,"DD.MM.YY  24:60")
 .K @$$^W4ORD@(HZM)
 .M @$$^W4ORD@(HZM)=@$$^W4GL("P1HZ0")@(HZM)
 .K @$$^W4ORD@(HZM,"S")
 ;
 Q
 ;
 ;
SETMANA(%AAA,I) ;
 N MANA I $G(@%AAA)="" Q
 S MANA=$P(@%AAA,"\",2),@%AAA=$P(@%AAA,"\")
 S MANA=$$MANA($G(CD),MANA)
 S @TMPORD@(I,"MANA")=MANA
 Q
 ;
MANA(CD,MANA) ;
 ;
 I MANA D
 .I $$NOROMA^W4PRM,$G(CD),$$DD^W4EZT(CD),MANA,MANA'["T" S MANA=MANA_"T"
 Q MANA
 ;
LENCMNT(CMNT) ;
 Q $L($TR($G(CMNT)," ",""))
 ;
IND(I) ;
 I $$CDSTC^W3HZMST(JB,I,TMPORD) S I=I-1
 Q I
 ;
MULTY(HZM,CD) ; 
 I $$^W4MULTY Q 1
 I $$^W4HZMH(HZM) Q 1
 I $$NODLVORD^W4PRM,$$HZM^W4MSL(HZM) Q 1
 I $$WEBORD^W4HZMST(HZM) Q 1
 Q 0 
 ;
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
