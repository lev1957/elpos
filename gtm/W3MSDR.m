W3MSDR ; [ 26.02.23 16:32 ] [ 27.03.22 10:49 ] [ 25.08.19 13:44 ] 
COLOR(MSDR) ;
 I '$G(MSDR) Q "DRW"
 N CLR S CLR=$P($G(^[$$^W3MAIN]W3MSDR(MSDR)),"\",3)
 I CLR="" Q "DRW"
 Q CLR
 ;
COUNTRY(MSDR) ;
 I '$G(MSDR) Q "IS"
 N CNT S CNT=$P($G(^[$$^W3MAIN]W3MSDR(MSDR)),"\",2)
 I CNT="" Q "IS"
 Q CNT
 ;
NAME(MSDR) ;
 I '$G(MSDR) Q ""
 Q $P($G(^[$$^W3MAIN]W3MSDR(MSDR)),"\")
 ;
NAMEU(MSDR) ;
 I '$G(MSDR) Q ""
 Q $$H2U^%L1FRM($$NAME(MSDR))
 ;
LNG(MSDR) ;
 I '$G(MSDR) Q "H"
 N CNT S CNT=$$COUNTRY(MSDR)
 I CNT="" Q "H"
 N LNG S LNG=$P($G(^[$$^W3MAIN]W3CNTRY(CNT)),"\")
 I LNG="" Q "H"
 Q LNG
 ;
MTB(MSDR) ;
 I '$G(MSDR) Q "g""y"
 N CNT S CNT=$$COUNTRY(MSDR)
 I CNT="" Q "g""y"
 N MTB S MTB=$P($G(^[$$^W3MAIN]W3CNTRY(CNT)),"\",2)
 I MTB="" Q "g""y"
 Q MTB
 ;
PSW(MSDR) ;
 I '$G(MSDR) Q ""
 N PSW S PSW=$P($G(^[$$^W3MAIN]W3MSDR(MSDR)),"\",4)
 I PSW="" Q ""
 Q PSW
 ;
EMAIL(MSDR) ;
 I '$G(MSDR) Q ""
 N EMAIL S EMAIL=$P($G(^[$$^W3MAIN]W3MSDR(MSDR)),"\",5)
 I EMAIL="" Q ""
 Q EMAIL
 ;
MKR(MSDR) ;
 I '$G(MSDR) Q ""
 N MKR S MKR=$P($G(^[$$^W3MAIN]W3MSDR(MSDR)),"\",6)
 S MKR=$$MKR^W3MKR(MKR) ; *** -- 25/08/19 LEV
 Q MKR
 ;
STAT(MSDR,MSD) ;
 I '$G(MSDR) Q 1
 I '$G(MSD) Q 0
 N STAT S STAT=+$P($G(^[$$^W3MAIN]W3MSDR(MSDR,MSD)),"\")
 I STAT Q STAT
 N N
 S N="" F  S N=$O(^[$$^W3MAIN]W3MSDR(N)) Q:N=""  D  Q:STAT
 .I $D(^[$$^W3MAIN]W3MSDR(N,MSD)) S STAT=2
 ;
 Q STAT
 ;
 ;
SHLUHA(MSDR,MSD) ;
 I '$G(MSDR) Q ""
 I '$G(MSD) Q ""
 N SHLUHA S SHLUHA=$P($G(^[$$^W3MAIN]W3MSDR(MSDR,MSD)),"\",2)
 Q SHLUHA
 ;
OUTCA(MSDR) ;
 I '$G(MSDR) Q 0
 Q $P($G(^[$$^W3MAIN]W3MSDR(MSDR)),"\",7)
 
