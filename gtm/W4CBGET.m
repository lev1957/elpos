W4CBGET(NOM) ; [ 09.12.24 11:18 ] [ 08.12.24 12:59 ] [ 02.08.18 10:38 ] 
 N KLIN,LK,LK0
 S KLIN=$$^W4GL("KLIN")_"(""CB"")"
 S LK=$G(@KLIN@(NOM)) Q:LK=""
 K W4CB
 N STCB
 S STCB=$G(@$$^W4GL("KLF")@(LK,"CB",NOM))
 S W4CB("LKH")=LK
 S W4CB("LKHNAME")=$$LKHNAME(LK,NOM)
 S W4CB("FOR")=$G(@$$GLCB(LK,NOM)@("FOR"))
 M W4CB("PAID")=@$$GLCB(LK,NOM)@("PAID")
 S W4CB("PAID")=$$SUMCBPAID(LK,NOM) ;
 M W4CB("TLMN")=@$$GLCB(LK,NOM)@("TLMN")
 S W4CB("TOT")=$J($P(STCB,"\",1),2,2)
 S W4CB("MZ")=$J($P(STCB,"\",2),2,2)
 S W4CB("CH")=$J($P(STCB,"\",7),2,2)
 S W4CB("BN")=$J($P(STCB,"\",8),2,2)
 .
 S W4CB("CA")=$$CA(LK,NOM)
 ;
 I $G(W4CB("MZ")) S W4CB("SUGTS")=1
 I $G(W4CB("CH")) S W4CB("SUGTS")=$S($G(W4CB("SUGTS")):W4CB("SUGTS")_",2",1:2)
 I $G(W4CB("CA")) S W4CB("SUGTS")=$S($G(W4CB("SUGTS")):W4CB("SUGTS")_",3",1:3)
 I $G(W4CB("BN")) S W4CB("SUGTS")=$S($G(W4CB("SUGTS")):W4CB("SUGTS")_",4",1:4)
 ;
 S W4CB("NIK")=$J($P(STCB,"\",9),2,2)
 S W4CB("TODATE")=$$^%L1DC($P(STCB,"\",4),1)
 S W4CB("DT")=$$^%L1DC(W4CB("TODATE"),3)
 S W4CB("ISSUETIME")=$S($P(STCB,"\",13):$ZD($P(STCB,"\",13),"DD.MM.YY  24:60"),1:W4CB("TODATE"))
 S W4CB("HRA")=$G(@$$^W4GL("KLF")@(LK,"CBP",NOM))
 S W4CB("VCARD")=$G(@$$^W4GL("KLF")@(LK,"CB",NOM,"VC","CARD"))
 S W4CB("VCNAME")=$G(@$$^W4GL("KLF")@(LK,"CB",NOM,"VC","NAME"))
 S W4CB("VCASM")=$G(@$$^W4GL("KLF")@(LK,"CB",NOM,"VC","ASM"))
 ;
 Q
 ;
 ;
LKHNAME(LK,NOM) ;
 N LKHNAME
 N A S A=$G(@$$GLCB(LK,NOM))
 S LKHNAME=$P(A,"\",11)
 I $L($G(@$$GLCB(LK,NOM)@("LKHNAME"))) S LKHNAME=^("LKHNAME")
 I $L($G(@$$GLCB(LK,NOM)@("VC","NAME"))) S LKHNAME=^("NAME")
 I LKHNAME="" S LKHNAME=$$LKH^W4L(LK)
 I LKHNAME="",LK["." D
 .I LK[".99999" S LKHNAME="illk tih" Q
 .N LKT S LKT=$P(LK,".",2)
 .S LKHNAME=$$^W4NAME(LKT)
 Q LKHNAME
 ;
GLCB(STRING,NOM) ;
 Q $$^W4GL("KLF")_"("""_STRING_""",""CB"","_+NOM_")"
 ;
SUMCBPAID(LK,NOM) ;
 N SUMPAID S SUMPAID=0
 ;;I $D(@$$GLCB(LK,NOM)@("PAID"))=1 S SUMPAID=$P(^("PAID"),"\",2)
 ;
 ;;I $D(@$$GLCB(LK,NOM)@("PAID"))>9 D
 .N N S N="" F  S N=$O(@$$GLCB(LK,NOM)@("PAID",N)) Q:N=""  D
 ..N A S A=$G(^(N))
 ..S SUMPAID=SUMPAID+$P(A,"\",2)
 ;
 N GL S GL=$$^W4GL("P1CHB")
 S SUMPAID=$P($G(@GL@(NOM)),"\",4)
 Q SUMPAID
 ;
 ;
PAID1(LK,NOM) ;
 I $D(@$$GLCB(LK,NOM)@("PAID"))=1 Q ^("PAID")
 I $D(@$$GLCB(LK,NOM)@("PAID"))>9 Q $G(@$$GLCB(LK,NOM)@("PAID",1))
 Q ""
 ;
 ;
CA(LK,NOM) ; 
 N CA S CA=0
 N GL S GL=$$^W4GL("KLF")_"("""_LK_""",""CBV"","_NOM_")"
 N N S N="" F  S N=$O(@GL@(N)) Q:N=""  I N D
 .N A S A=$G(^(N))
 .S CA=CA+$P(A,"*",7)
 Q CA
 
 
 
