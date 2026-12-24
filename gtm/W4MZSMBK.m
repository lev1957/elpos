W4MZSMBK(HZM,PRBIT,NOM) ; [ 19.08.25 02:54 ] [ 26.12.24 09:39 ] [ 05.12.24 19:59 ] 
 N (JB,%ARG,%REM,HZM,PRBIT,NOM,RES)
 S RES=0
 S URL=$G(@$$^W4PRM@("MZSM","URL"))
 I URL="" S URL="https://posapi.damkasys.co.il/api/v1/coc/payment"
 S SID=$G(@$$^W4PRM@("MZSM","SID"))
 S (SUM,TIP,ODEF)=0
 ;
 I '$G(NOM) S N="" F  S N=$O(@$$^W4ORD@(HZM,"CB","MZ",N)) Q:N=""  I N D
 .D SUM(HZM,N)
 .I $G(PRBIT) K @$$^W4ORD@(HZM,"CB","MZ",N)
 ;
 I $G(NOM) D SUM(HZM,NOM)
 ;
 S ORD=HZM_"~"_JB_"~"_DV_"~"_MLZ_"~"_-ODEF_"~"_-TIP_"~"_$G(NOM)
 ;
 S SUM=SUM-ODEF-TIP
 S SUM=SUM*100
 I SUM<0 S SUM=-SUM
 ;
 S PSW=$G(@$$^W4PRM@("CODEMZSM"),1111)
 S CMD="curl -m 60 -s -w ""%{http_code}"" --location '"_URL_"?orderId="_ORD_"&amount="_SUM_"&secretKey="_SID_"&request=withdraw&code="_PSW_"'"
 S CMD=CMD_" -o /dev/null"
 S H1=+$H,H2=$P($H,",",2)
 S DZ=$$^W4DZ
 S GLPR=$$^W4GL("W4MZSM")
 S @GLPR@(H1,H2,"CMD")=CMD
 ;
 ZSY CMD
 ;
 U 0 R RES:3 
 S @GLPR@(H1,H2,"ZSY")=$ZSY
 S @GLPR@(H1,H2,"RES")=RES
 Q
 ; 
 ; 
SUM(HZM,N)
 N A
 S A=$G(^(N))
 S A=$G(@$$^W4ORD@(HZM,"CB","MZ",N))
 S SUM=SUM+A
 S MLZ=$P(A,"*",3)
 S DV=$P(A,"*",4)
 S ODEF=ODEF+$P(A,"*",5)
 S TIP=TIP+$P(A,"*",6)
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
