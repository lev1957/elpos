W4GFTZ ; [ 29.12.26 21:16 ] [ 27.12.26 20:30 ] [ 16.12.26 02:43 ] 
 N (JB,%ARG,%REM)
 S DZ=$$^W4DZ
 S HZW=$$^%W1SsID("W4GFTZ")
 ;
 S MLK(51)="20555"
 S MLK(52)=""
 S MLK(53)=""
 ;
 S AHVT(51)="11"
 S AHVT(52)="0"
 S AHVT(53)="0"
 ;
 K @$$^W3TMPORD@(HZW)
 S TMP=$$^W4MAIN("TMPGFT") K @TMP
 ;
 N NZ S NZ=$G(@$$^W4GL("Z"))+1
 I $G(@$$^W4GL("W4GFTZ")@(DZ,NZ)) Q
 ; 
 S TMPORD=$$^W3TMPORD_"("_HZW_")"
 K TSH,SUM S (TSH,SUM)=0
 ;
 S N="" F  S N=$O(@$$^W4REF@(DZ,N)) Q:N=""  D
 .S A=$G(^(N))
 .I A[",^" K @TMP
 .I $$HZM^W4MSD(N) Q
 .S N1="" F  S N1=$O(@$$^W4ORD@(N,"CB","V",N1)) Q:N1=""  I N1 D
 ..S ST=$G(^(N1)) Q:ST=""
 ..Q:'$$GIFT^W4VT(ST)
 ..S VT=$$VT^W4VT(ST) Q:VT=""
 ..Q:'$$AH(VT)
 ..;;S MH=$J($P(ST,"*",7)*$$AH(VT)/(100+$$AH(VT)),2,2)
 ..S MH=$J($P(ST,"*",7)*$$AH(VT)*.01,2,2)
 ..S QN=-1
 ..S SUM=QN*MH,TSH(VT)=$G(TSH(VT))+SUM
 ..D CRCD(VT,QN,N,MH)
 .
 .N VT S VT="" F  S VT=$O(TSH(VT)) Q:VT=""  D
 ..I '$G(TSH(VT)) Q
 ..K @TMPORD M @TMPORD=@TMP@(VT) K @TMP@(VT)
 ..S HZMS=$$^W4NEWHZ(HZW,-1,1) Q:HZMS<1
 ..I '$G(MLK(VT)) Q
 ..S @$$^W4ORD@(HZMS,"ASR")=TSH(VT)
 ..S @$$^W4ORD@(HZMS,"GFTZ")=$H
 ..S $P(@$$^W4ORD@(HZMS),"\",27)=MLK(VT)
 ..D ASR^W4TSAUTO(HZMS)
 .
 ;
 S @$$^W4GL("W4GFTZ")@(DZ,NZ)=$H
END K @$$^W3TMPORD@(HZW),@TMP
 Q
 ;
 ;
CRCD(VT,QN,HZMKR,MH) ;
 N (JB,VT,QN,HZMKR,MH,MLK,TMP)
 I '$D(MLK(VT)) Q
 ;
 I '$D(@TMP@(VT)) D
 .S $P(HD,"~",1)=MLK(VT)
 .S $P(HD,"~",3)="aegx"
 .S $P(HD,"~",15)=1
 .S $P(HD,"~",9)="0!"
 .S $P(HD,"~",31)="xir"
 .S $P(HD,"~",4)=$ZD($H,"DD.MM.YY  24:60")
 .S $P(HD,"~",5)=$ZD($H,"DD.MM.YY")
 .S $P(HD,"~",6)=$ZD($H,"24:60")
 .S $P(HD,"~",27)="" ; ***
 .S $P(HD,"~",18)=$G(@$$^W4PRM@("WEB","MKBL"))
 .S $P(HD,"~",21)=4
 .S $P(HD,"~",51)=60
 .S $P(HD,"~",80)=1
 .S @TMP@(VT)=HD
 ;
 S CD=$$MVT(VT)
 ;
 S NM=$$SHEM(VT)
 S ST="0~"_CD_"~"_NM_"~"_MH_"~"_QN
 S CMST="" I $G(HZMKR) S CMST="FROM "_HZMKR
 S $P(ST,"~",7)=CMST
 S SH=$O(@TMP@(VT,99999),-1)+1
 S @TMP@(VT,SH)=ST
 Q
 ;
 ;
MVT(VT) ; 
 Q "GIFT"_VT 
 ;
SHEM(VT) ; 
 I VT=51 Q "GIFT SWISH" 
 I VT=52 Q "GIFT PAPA"
 I VT=53 Q "GIFT FINITONE"
 Q ""
 ;
AH(VT) ;
 Q $G(AHVT(VT))
 ;
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

