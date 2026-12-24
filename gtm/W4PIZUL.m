W4PIZUL(ORD) ; [ 21.01.24 12:13 ] [ 05.06.23 10:25 ] [ 13.08.19 09:40 ] 
 I $$D(ORD)>9 Q 1
 Q 0
 ;
D(ORD)
 I $G(ORD)="" Q 0
 Q $D(@$$^W4GL("W4PIZUL")@(ORD))
 ;
I(HZM) ;
 I $G(HZM)="" Q 0
 Q $G(@$$^W4GL("W4PIZULI")@(HZM))
 ;
DO(ORD) ;
 N (JB,%ARG,%REM,ORD)
 S DAT=$$TRH^W4HZMST(ORD)
 I $$^%L1DC(DAT,3)<$$^W4DZ Q "PASTDATE"
 I $$TSHL^W4HZMST(ORD)'>0 Q "NEGATIV"
 ;
 S GLTMP=$$^W4MAIN("TMP") K @GLTMP S INDHZ=0
 ;
 N I,PAR,OK,DLM S OK=0
 N GL S GL=$$^W4ORD_"(ORD)",DLM="\"
 ;
 S N="",K=0 F  S N=$O(@GL@(N)) Q:N=""  I N D
 .S A=$G(^(N))
 .S A0=$$SETNOMOD(A)
 .S A=$$DELNOMOD(A)
 .
 .I $$DELIM(A) D  Q
 ..S INDHZ=INDHZ+1,K=0
 ..N TM S TM=$$TIME($P(A,"\",8))
 ..S @GLTMP@(INDHZ)=$P(TM,"-")
 ..I $L($P(TM,"-",2)) S @GLTMP@(INDHZ,"ADSHAA")=$P(TM,"-",2)
 .
 .S K=K+1,@GLTMP@(INDHZ,K)=A
 .
 .S N1="" F  S N1=$O(@GL@(N,N1)) Q:N1=""  D
 ..S A1=$G(^(N1))
 ..S A10=$$SETNOMOD(A1)
 ..S A1=$$DELNOMOD(A1)
 ..S @GLTMP@(INDHZ,K,N1)=A1
 ..
 ..S N2="" F  S N2=$O(@GL@(N,N1,N2)) Q:N2=""  D
 ...S A2=$G(^(N2)),A20=$$SETNOMOD(A2)
 ...S A2=$$DELNOMOD(A2)
 ...S @GLTMP@(INDHZ,K,N1,N2)=A2
 ;
 N UCI
 S UCI=$$UCI(JB) Q:UCI=""
 N DT S DT=$P($G(^[UCI]W4LINK(ORD)),"~",4) Q:'DT
 ;
 N WB S WB=$$^W4MYDVN ;"HZW"_HZW
 D THZ^W4NEWHZ(JB)
 D PUT^%W1PRM("THZ",THZ)
 D PUT^%W1PRM("THZ1",THZ1)
 
 F INDHZ=1:1 Q:'$D(@GLTMP@(INDHZ))  D
 .S HZM="ycg"
 .K @THZ,@THZ1
 .S @THZ=$G(@$$^W4ORD@(ORD))
 .S @THZ@("HR2")=$G(@$$^W4ORD@(ORD,"HR2"))
 .N TIME S TIME=$G(@GLTMP@(INDHZ))
 .S $P(@THZ,"\",6)=TIME
 .S $P(@THZ,"\",8)=""
 .S $P(@THZ,"\",9)=""
 .S $P(@THZ,"\",22)=""
 .S $P(@THZ,"\",30)=ORD_" dpnfd levit"
 .;
 .N ADSHAA S ADSHAA=$G(@GLTMP@(INDHZ,"ADSHAA"))
 .I $L(ADSHAA) S @THZ@("ADSHAA")=ADSHAA ;;$$SHIFTSHAA(TIME)
 .M @THZ1=@GLTMP@(INDHZ)
 .S HZM=$$^W4PUTHZ(JB,HZM)
 .S LAST=$O(@$$^W4ORD@(HZM,9999),-1)+1
 .S SUM=$J($$TSHL^W4HZMST(HZM),2,2)
 .S @$$^W4ORD@(HZM,LAST)="0\\"_ORD_" dpnfd daieg\"_SUM_"\-1\\"_-SUM
 .S $P(@$$^W4ORD@(HZM),"\",11)=0
 .S @$$^W4GL("W4PIZUL")@(ORD,HZM)=$H
 .S @$$^W4GL("W4PIZULI")@(HZM)=ORD
 ;
 K:$G(HZM) @THZ
 K @THZ1,@GLTMP
 Q 1
 ;
 ;
DELNOMOD(A) ;
 N SMB S SMB=$P(A,"\",10)
 I SMB["!" Q A
 S SMB=$TR(SMB,"@+","")
 S $P(A,"\",10)=SMB
 Q A
 ;
 ;
SNDISHUR(JB,ORD,ISHUR)
 N (JB,%ARG,ORD,ISHUR)
 S @$$^W4ORD@(ORD,"ISHUR")=$ZD($H,"DD.MM.YY  24:60")
 ;
 S EMAIL="" F  S EMAIL=$O(@$$^W4ORD@(ORD,"SENT2MAIL",EMAIL)) Q:EMAIL=""  D
 .I ISHUR S PRM=ORD_";"_$S($$SF^W4PRM:"Order ",1:"Bid ")_ORD_" is approved;"_EMAIL_";HZMH^"_ISHUR
 .I ISHUR=0 S PRM=ORD_";Order "_ORD_" is canceled;"_EMAIL_";HZMH^"_ISHUR
 .S $P(PRM,";",7)=$G(@$$^W4PRM@("HOWSEND"))
 .S RES=$$EMAILCONT^W4PCHBP(PRM)
 .S @$$^W4GL("W4EMPROT")@($$^W4DZ,ORD,EMAIL)=$H_";"_RES_";"_PRM
 Q
 ;
SETNOMOD(A) ; 
 I $P(A,"\",10)'["@@" S $P(A,"\",10)="@@"
 Q A 
 ;
UCI(JB) ;
 I $$MM^W4PRM Q $$^W3MAIN
 N MSD
 S MSD=$$GETP^%W1PRM("MSD")
 I $G(MSD) S UCI=$$TV^%W1UCI(MSD) Q UCI
 Q $$^%W1UCI(JB)
 ;
DOP(TM)
 Q $$DOP^%L1FRM($P(TM,":"))_":"_$$DOP^%L1FRM($P(TM,":",2))
 ;
TIME(TX) ; 
 N TM,J,TX1 S TM="",J=0
TIMEJ S J=J+1 I J>$L(TX) G TIMEE
 I $E(TX,J)'?1N G TIMEJ
 I $E(TX,J,255)?1N.N1":"2N.E D  G TIMEE
 .N J1 F J1=J+1:1:255 Q:$E(TX,J1)?.A
 .I $E(TX,J1)?.A S J1=J1-1
 .S TX1=$TR($E(TX,J,J1)," ","")
 .N TM1,TM2
 .S TM1=$P(TX1,"-")
 .S TM2=$P(TX1,"-",2)
 .I TM2="" S TM=$$DOP(TM1) Q
 .S TM=$$DOP(TM1)_"-"_$$DOP(TM2)
 .;;S TM=$E(TX,J,J+4)
 .;;S TM=$TR($J($P(TM,":"),2)," ",0)_":"_$TR($J(+$P(TM,":",2),2)," ",0)
 E  G TIMEJ
TIMEE Q TM
 ;
DELIM(A) ;
 N CD S CD=$P(A,"\") I CD="" Q 0
 I '$$DELIM^W4P(CD) Q 0
 N HRP S HRP=$P(A,"\",8)
 I HRP'?.E1N1":"1N.E Q 0
 Q 1
 ;
SHIFTSHAA(TOTIME) ; 
 I TOTIME[":" S TOTIME=TOTIME*3600+($P(TOTIME,":",2)*60) 
 S TOTIME=TOTIME+($$PLUSTIME^W4PRM*60) 
 Q $$T^%L1TIME(TOTIME) 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
