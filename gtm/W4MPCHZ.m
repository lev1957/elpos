W4MPCHZ ; [ 28.12.26 17:18 ] [ 22.12.26 10:10 ] [ 20.12.26 13:28 ] 
 N (JB,%ARG,%REM)
 S DZ=$$^W4DZ
 S HZW=$$^%W1SsID("W4MPCHZ")
 ;
 K @$$^W3TMPORD@(HZW)
 S TMPORD1="^|$$^W3MAIN|TMPORD1(JB)" K @TMPORD1
 S TMPORD2="^|$$^W3MAIN|TMPORD2(JB)" K @TMPORD2
 ;
 N NZ S NZ=$G(@$$^W4GL("Z"))+1
 I $G(@$$^W4GL("W4MPZ")@(DZ,NZ)) Q
 ; 
 S N="" F  S N=$O(@$$^W4REF@(DZ,N)) Q:N=""  D
 .S A=$G(^(N))
 .I A[",^" K @TMPORD1,@TMPORD2 K @$$^W3TMPORD@(HZW)
 .I $$HZM^W4MSD(N) Q
 .S ZIC=0
 .S HZMKR=$$I^W4DEL(N) I HZMKR,$D(@$$^W4GL("W4ZIC")@(N,HZMKR)) S ZIC=HZMKR
 .D CRORD(N,ZIC)
 ;
 ;
 I $D(@TMPORD1)>9 D
 .K @$$^W3TMPORD@(HZW)
 .M @$$^W3TMPORD@(HZW)=@TMPORD1 K @TMPORD1
 .S HZMS=$$^W4NEWHZ(HZW,-1,1)
 .I HZMS<1 Q
 .S @$$^W4ORD@(HZMS,"MPCHZ")=$H
 .S @$$^W4GL("W4MPCHZ")@($$^W4DZ,"MP",HZMS)=$H
 .;;W "MP: "_HZMS,! ; ***
 .
 .S @$$^W4ORD@(HZMS,"ASR")=$$TSHL^W4HZMST(HZMS)
 .D ASR^W4TSAUTO(HZMS)
 ;
 I $D(@TMPORD2)>9 D
 .K @$$^W3TMPORD@(HZW)
 .M @$$^W3TMPORD@(HZW)=@TMPORD2 K @TMPORD2
 .S HZMS=$$^W4NEWHZ(HZW,-1,1)
 .I HZMS<1 Q
 .S @$$^W4ORD@(HZMS,"MPCHZ")=$H
 .S @$$^W4GL("W4MPCHZ")@($$^W4DZ,"CP",HZMS)=$H
 .;;W "CP: "_HZMS,! ; ***
 .
 .S @$$^W4ORD@(HZMS,"ASR")=$$TSHL^W4HZMST(HZMS)
 .D ASR^W4TSAUTO(HZMS)
 .;
 ;
 S @$$^W4GL("W4MPZ")@(DZ,NZ)=$H
END K @$$^W3TMPORD@(HZW),@TMPORD1,@TMPORD2
 Q
 ;
 ;
CRORD(N,HZMKR) ;
 N N0,N1,N2,ST,CD,MH,QN
 S N0=N
 N MIN S MIN=0 I $G(HZMKR) S MIN=1,N=HZMKR
 ;
 S N1="" F  S N1=$O(@$$^W4ORD@(N,N1)) Q:N1=""  I N1 D
 .S ST=$G(^(N1)) Q:ST=""
 .S CD=$P(ST,"\") Q:'CD
 .S MH=$P(ST,"\",4)
 .S QN=$P(ST,"\",5)
 .I ZIC S QN=-QN
 .I $$MP(CD) D CRCD(CD,0,QN,N0,1)
 .I $$COUP(CD) D CRCD(CD,0,QN,N0,2)
 .
 .S N2=""  S N2=$O(@$$^W4ORD@(N,N1,N2)) Q:N2=""  I N2 D 
 ..S STT=$G(^(N2))
 ..I $$MP(N2)!$$COUP(N2) D
 ...S MHT=$P(STT,"\",2)
 ...S QNT=$P(STT,"\",3)
 ...I ZIC S QNT=-QNT
 ...I $$MP(N2) D CRCD(N2,1,QNT,N0,1)
 ...I $$COUP(N2) D CRCD(N2,1,QNT,N0,2)
 Q
 ;
 ;
CRCD(CD,LV,QN,HZMKR,PR) ;
 N (JB,CD,LV,MH,QN,HZMKR,PR,TMPORD1,TMPORD2)
 I PR=1 S TMPORD=TMPORD1
 E  S TMPORD=TMPORD2
 ;
 I '$D(@TMPORD) D
 .;;S HD=$S(PR=1:$$MPTBL,1:$$COUPTBL)
 .S $P(HD,"~",1)=$S(PR=1:$$MPLK,1:$$COUPLK)
 .S $P(HD,"~",3)="aegx"
 .S $P(HD,"~",15)=1
 .S $P(HD,"~",9)="0!"
 .S $P(HD,"~",31)="xir"
 .S $P(HD,"~",4)=$ZD($H,"DD.MM.YY  24:60")
 .S $P(HD,"~",5)=$ZD($H,"DD.MM.YY")
 .S $P(HD,"~",6)=$ZD($H,"24:60")
 .S $P(HD,"~",27)=$S(PR=1:$$MPLK,1:$$COUPLK)
 .S $P(HD,"~",18)=$G(@$$^W4PRM@("WEB","MKBL"))
 .S $P(HD,"~",21)=4
 .S $P(HD,"~",51)=60
 .S $P(HD,"~",80)=1
 .S @TMPORD=HD
 ;
 S NM=$$SHEM^W4P(CD)
 S MH=$$MH^W4P(CD)
 S ST="0~"_CD_"~"_NM_"~"_MH_"~"_QN
 S CMST="" I $G(HZMKR) S CMST="FROM "_HZMKR I LV S CMST=CMST_" ["_LV_"]" 
 S $P(ST,"~",7)=CMST
 S SH=$O(@TMPORD@(99999),-1)+1
 S @TMPORD@(SH)=ST
 Q
 ;
 ;
MP(CD)
 N SUG S SUG=$$SUG^W4P(CD) Q:SUG=""
 I SUG'=$$MPSUG Q 0
 Q 1 
 ;
MPSUG() ;
 Q 23
 ;
MPTBL() ;
 Q 999
 ;
MPLK() ;
 Q 9999
 ;
COUP(CD)
 N SUG S SUG=$$SUG^W4P(CD) Q:SUG=""
 I SUG'=$$COUPSUG Q 0
 Q 1 
 ;
COUPSUG() ;
 Q 52
 ;
COUPTBL() ;
 Q 998
 ;
COUPLK() ;
 Q 20015
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

