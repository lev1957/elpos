W3TRG(MSD) ; [ 12.02.18 09:47 ] [ 04.12.17 23:01 ] [ 21.06.17 17:19 ] 
 N (JB,%ARG,MSD)
 S TRG=$G(%ARG("TRG"))
 K @$$W4MAIN("VRM")@("TRL")
 K @$$W4MAIN("VRM")@("TRG")
 D ^%L1TS
 ;
 S UCI=$$UCI(MSD)
 ;
 S N=999 F  S N=$O(@$$GLMSD("LKH")@(N)) Q:N=""  D WST(N)
 ;
 N GLSUGL S GLSUGL=$$GLMSD("SUGL")
 S N="" F  S N=$O(@GLSUGL@(N)) Q:N=""  D
 .S ST="GRP_CUST,"_N_","_$$HB($G(@GLSUGL@(N)))_","_$G(@GLSUGL@(N,1))
 .S ST=ST_"***" D W("TRL",2)
 ;
 ;;Q:$G(TRG)<4
 ;
 S GLIR=$$GLMSD("P1IR")
 ;
 S N="" F  S N=$O(@GLIR@(N)) Q:N=""  D
 .N A S A=$G(@GLIR@(N,1))
 .D PRS^%L1FRM(A,"DMSH\DLVTIME\SUMCNCDM","\")
 .S ST="CITY_PRM,"_N_","_$$HB($G(@GLIR@(N)))_","_DMSH_","_DLVTIME_","_SUMCNCDM
 .S ST=ST_"***" D W("TRG",1)
 .
 N W3AZR S W3AZR=$$GLMSD("W3AZR")_"(""IS"")"
 S IRI="" F  S IRI=$O(@W3AZR@(IRI)) Q:IRI=""  D
 .S AZ="" F  S AZ=$O(@W3AZR@(IRI,AZ)) Q:AZ=""  D
 ..S CDIR=$$CDIR(IRI) Q:'CDIR
 ..S AZ1=$G(^(AZ))
 ..S A=$G(^(AZ,1))
 ..S DM=$P(A,"\")
 ..S TIME=$P(A,"\",2)
 ..S CNC=$P(A,"\",3)
 ..S OPEN=$P(A,"\",4)
 ..S ST="NBR_CT_PRM,"_CDIR_","_AZ_","_$$HB(AZ1)_","_DM_","_TIME_","_CNC
 ..S ST=ST_"***" D W("TRG",2)
 ;
 N W3AZS S W3AZS=$$GLMSD("W3AZS")_"(""IS"")"
 S CDIR="" F  S CDIR=$O(@GLIR@(CDIR)) Q:CDIR=""  D
 .S IR=$G(^(CDIR))
 .S IRI=$$INVH^%L1FRM(IR) Q:IRI=""
 .S N="" F  S N=$O(@W3AZS@(IRI,N)) Q:N=""  D
 ..S STREETI=$$SPA^%L1FRM($P(N,":"))
 ..S STREET=$$INVH^%L1FRM(STREETI)
 ..S MEBAIT=$$SPA^%L1FRM($P(N,":",2))
 ..S ADBAIT=$$SPA^%L1FRM($P(N,":",3))
 ..S ST="NBR_STREET,"_CDIR_","_$$HB(STREET)_","_MEBAIT_","_ADBAIT
 ..S ST=ST_"***" D W("TRG",3)
 Q
 ;
 ;
W(IND0,IND) ;
 S SH=$O(@$$W4MAIN("VRM")@(IND0,IND,9999999),-1)+1
 S SH=SH+1,@$$W4MAIN("VRM")@(IND0,IND,SH)=ST
 Q
 ;
HB(TXT) Q $TR($$INVHBW^%L1FRM($TR(TXT,",","")),TS0,TS1)
 ;
CDIR(IRI) ;
 N IR,CD S IR=$$INVH^%L1FRM(IRI),CD=""
 S N="" F  S N=$O(@GLIR@(N)) Q:N=""  D  Q:CD
 .I IR=$G(^(N)) S CD=N
 Q CD
 ;
W4MAIN(GLB) ;
 Q "^[$$^W3MAIN]"_GLB_"($J)"
 ;
GLMSD(GLREF) Q "^["""_$$UCI(MSD)_"""]"_GLREF
 ;
UCI(MSD) ;
 Q $G(^[$$^W3MAIN]UCI(MSD))
 ;
WST(N) ; 
 N ST
 I '$$MAZAV^W4L(N) Q
 S ST="CUST_DETS,"_N_","_$$HB($$LKH^W4L(N))_","_$$HB($$LKH^W4L(N))_","_$$TELB^W4L(N)
 S ST=ST_","_$$PELE^W4L(N)_","_$$HB($$IR^W4L(N))_","_$$HB($$KTV^W4L(N))_","_$$HB($$BAIT^W4L(N))
 S ST=ST_","_$$HB($$CNISA^W4L(N))_","_$$HB($$KOMA^W4L(N))_","_$$DIRA^W4L(N)
 N LKDM S LKDM=$S($D(@$$GLMSD("P1LKDM")@(N)):1,1:0)
 N LKHR S LKHR=$G(@$$GLMSD("P1EZL")@(N))
 I LKHR S LKDM=$S($D(@$$GLMSD("P1LKDM")@(LKHR)):1,1:0)
 S ST=ST_","_$$SUGL^W4L(N)_","_+$$ISCR^W4L(N)_","_LKDM
 S ST=ST_","_$$EMAIL^W4L(N)
 S ST=ST_"***"
 D W("TRL",1)
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
