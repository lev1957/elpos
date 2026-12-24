W3ANSLKM ; [ 05.07.26 11:53 ] [ 28.09.25 06:44 ] [ 26.09.25 09:17 ] 
 N (JB,%ARG)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 M ^W3ANSLKM(+$H,$P($H,",",2),"ARG")=%ARG
 ;
 S SH=0,ST=""
 S DLM=$$DLM
 S GL=$$GL
 ;
 S FUNC=$G(%ARG("FUNC"))
 I FUNC="" Q
 S MSDR=$G(%ARG("MSDR")) I MSDR="" Q
 S MSD=$G(%ARG("MSD")) I MSD="" Q
 S FDB=$G(%ARG("FDB")) Q:FDB=""
 S FDB=$$CNWEB^%L1FRM(FDB)
 ;
 I FUNC="SETLKH" D
 .S LK=$$GET(FDB,"CODE",DLM) Q:LK=""
 .;;S ^AA("W3ANSLKM","ST")=ST
 .S ST=$$RPL^%L1FRM(FDB,"%20"," ")
 .S LKH1=$$GET(FDB,"LKMNAME",DLM)
 .;;S ^AA("W3ANSLKM","LKH1")=LKH1
 .Q:LKH1?.P
 .D
 ..I '$D(@GL@(LK)) S @GL@(LK)=ST D GIB(LK) Q
 ..D UPD(ST,DLM,MSDR,MSD)
 .
 .S ST=$G(@GL@(LK))
 .W "<CustomData>"_$$SP(ST)_"</CustomData>",!
 .D PROT("CUSTOMDATA",ST)
 ;
 I FUNC="GETLKH" D  W $$SP(ST),!
 .S ST=""
 .S LK=$$GET(FDB,"CODE",DLM) Q:LK=""
 .S ST=$G(@GL@(LK))
 .W "<CustomData>"_$$SP(ST)_"</CustomData>",!
 .D PROT("CUSTOMDATA",ST)
 ;
 I FUNC="UPD" D UPD(FDB,DLM,MSDR,MSD)
 ;
 I FUNC="SRCH" D SRCH(FDB,DLM,MSDR)
 Q
 ;
 ;
GET(ST,RKV,DLM);
 I $G(DLM)="" S DLM=$$DLM
 N VL
 S ST=DLM_ST_DLM
 S VL=$P($P(ST,DLM_RKV_"=",2),DLM)
 Q VL
 ;
GETL(LK,RKV,DLM)
 I $G(DLM)="" S DLM=$$DLM
 I $G(MSDR)="" S MSDR=$$MSDR
 N GL S GL=$$GL
 N ST S ST=$G(@GL@(LK))
 Q $$GET(ST,RKV,DLM);
 ;
GL() ;
 Q "^|$$^W3MAIN|WLKMNET(MSDR)"
 ;
GL0() ;
 Q "^|$$^W3MAIN|WLKMNET0(MSDR)"
 ;
 ;
UPD(FDB,DLM,MSDR,MSD)
 N (JB,%ARG,FDB,DLM,MSDR,MSD)
 I $G(DLM)="" S DLM=$$DLM
 ;
 S LK=$$GET(FDB,"CODE",DLM) Q:LK=""
 S GL=$$GL
 N STOLD S STOLD=$G(@GL@(LK))
 S FDB=$$DELRKV(FDB,"CODE",DLM)
 ;
 F I=1:1:$L(FDB,DLM) D
 .S COUPL=$P(FDB,DLM,I)
 .S NM=$P(COUPL,"=")
 .S VL=$P(COUPL,"=",2)
 .I NM="LKMNKD" S VL0=VL,VL=+VL
 .S OK=0
 .I NM?1U.E D
 ..F J=1:1:$L(STOLD,DLM) D
 ...S NMOLD=$P($P(STOLD,DLM,J),"=")
 ...I NMOLD=NM D
 ....S STOLD=$P(STOLD,DLM,1,J-1)_DLM_NM_"="_VL_DLM_$P(STOLD,DLM,J+1,$L(STOLD,DLM))
 ....I NM="LKMNKD" D SETLKMNKD(LK,MSD,VL0)
 ....S OK=1
 ..I 'OK S STOLD=STOLD_DLM_NM_"="_VL I NM="LKMNKD" D SETLKMNKD(LK,MSD,VL0)
 ;
 S @GL@(LK)=STOLD D GIB(LK)
 W "<CustomData>"_$$SP(STOLD)_"</CustomData>",!
 D PROT("CUSTOMDATA",STOLD)
 Q
 ;
 ;
SRCH(FDB,DLM,MSDR)
 N (JB,%ARG,FDB,DLM,MSDR)
 I $G(DLM)="" S DLM=$$DLM
 S GL=$$GL
 ;
 F I=1:1:$L(FDB,DLM) D
 .S COUPL=$P(FDB,DLM,I)
 .S NM=$P(COUPL,"=")
 .S NM=$$SPA^%L1FRM(NM)
 .S VL=$P(COUPL,"=",2)
 .S VL=$$SPA^%L1FRM(VL)
 .I NM?1U.E,VL'="" S M(NM)=VL 
 ;
 S ANS=""
 S LK="" F  S LK=$O(@GL@(LK)) Q:LK=""  D
 .S STGL=$G(^(LK)),OK=1
 .F J=1:1:$L(STGL,DLM) D  Q:'OK
 ..S NMGL=$P($P(STGL,DLM,J),"=")
 ..S NMGL=$$SPA^%L1FRM(NMGL)
 ..S VLGL=$P($P(STGL,DLM,J),"=",2)
 ..S VLGL=$$SPA^%L1FRM(VLGL)
 ..I $G(M("LKMNAME"))'="",NMGL="LKMNAME",'$$SRCH^W1SRCH(VLGL,M("LKMNAME"),1) S OK=0 Q
 ..I $G(M("TEL"))'="",NMGL="TEL",M("TEL")'=VLGL,M("PELE")'=VLGL S OK=0 Q
 ..I $G(M("TZ"))'="",NMGL="TZ",M("TZ")'=VLGL S OK=0 Q
 .I OK S ANS=ANS_"CODE="_LK_DLM_STGL_"^"
 ;
 W "<SearchResult>"_$$SP(ANS)_"</SearchResult>",!
 D PROT("SRCHRES",ANS)
 Q
 ;
 ;
DELRKV(STOLD,RKV,DLM) ;
 N (JB,%ARG,STOLD,RKV,DLM)
 ;
 I $G(DLM)="" S DLM=$$DLM
 ;
 F I=1:1:$L(RKV,DLM) D
 .S NM=$P(RKV,DLM,I)
 .S OK=0
 .I NM?1U.E D
 ..F J=1:1:$L(STOLD,DLM) D
 ...S NMOLD=$P($P(STOLD,DLM,J),"=")
 ...I NMOLD=NM D
 ....S STOLD=$P(STOLD,DLM,1,J-1)_DLM_$P(STOLD,DLM,J+1,$L(STOLD,DLM))
 ;
 Q STOLD
 ;
 ;
DELRKVLK(LK,RKV,DLM) ;
 I $G(LK)="" Q ""
 S GL=$$GL
 I $G(DLM)="" S DLM=$$DLM
 N STOLD S STOLD=$G(@GL@(LK))
 I $G(RKV)="" Q STOLD
 S STOLD=$$DELRKV(STOLD,RKV,DLM)
 Q STOLD
 ;
 ;
DELRKVLKS(LK,RKV,DLM) ;
 I $G(LK)="" Q
 I $G(DLM)="" S DLM=$$DLM
 N STOLD S STOLD=$$DELRKVLK(LK,RKV,DLM)
 S @GL@(LK)=STOLD D GIB(LK)
 W "<CustomData>"_$$SP(STOLD)_"</CustomData>",!
 D PROT("CUSTOMDATA",STOLD)
 Q
 ;
SETLKMNKD(LK,MSD,RKV)
 N HZ,BON,H,NKDHZ,NKD
 D PRS^%L1FRM(RKV,"NKD~NKDHZ~BON~HZ~DZ~H","~")
 S @GL@(LK,"LKMNKD",+DZ,+MSD,+HZ)=NKDHZ_"*"_BON_"*"_H
 D GIB(LK)
 Q
 ;
MSDR() ;
 I $G(%ARG("MSDR")) Q %ARG("MSDR")
 Q $$GETP^%W1PRM("MSDR")
 ;
DLM()
 Q "<>"
 ;
GIB(LK) ;
 N GL0 S GL0=$$GL0 
 M @GL0@(LK)=@GL@(LK) 
 Q 
 ;
PROT(TAG,ST) ; 
 I $G(TAG)="" Q
 S ^W3ANSLKM(+$H,$P($H,",",2),TAG)=$E($G(ST),1,3000)
 Q
 ;
SP(ST) ; 
 Q $$RPL^%L1FRM(ST," ","%20") 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
