W4SVLK(HZW,GL) ; [ 13.06.23 17:05 ] [ 29.06.22 07:14 ] [ 28.06.22 19:41 ] 
 N (JB,%ARG,HZW,GL)
 ;
 N T S T=$$T^W3HZHD
 S HD=$G(@GL@(HZW))
 ;
 F J=1:1:$L(HD,"~") D
 .S FLD=$P(T,";",J) Q:FLD=""  Q:$E(FLD)'?1U
 .S FLD=$P(FLD,":")
 .;;W "FLD="_FLD,! H 1
 .S @FLD=$P(HD,"~",J)
 ;
 S NMB1=$$PROCNMB^W3SETHD(NMB)
 I NMB1="" S NMB1=$TR(NMB,"-\*!","")
 ;
 I $L(NMB1)<4 Q
 I $$ISCR^W4L(NMB1) Q
 ;
 N PRM S PRM="LKH="_$$HB(NAME)_"<>"
 I CITY="" S CITY="TAKEAWAY"
 I CITY'="TAKEAWAY" S PRM=PRM_"KTV="_$$HB($G(STREET))_"<>"
 S PRM=PRM_"TELB="_TELB
 
 I CITY'="TAKEAWAY" D
 .S PRM=PRM_"<>DIRA="_$G(FLAT)_"<>KOMA="_$$HB($G(FLOOR))_"<>"
 .S PRM=PRM_"BAIT="_$G(HOME)_"<>CNISA="_$$HB($G(ENTRANCE))_"<>"
 .S PRM=PRM_"IR="_CITY_"<>"
 .S PRM=PRM_"<>MIKUD="_$G(MIKUD)
 ;
 S PRM=PRM_"<>CMNT="_$$HB($G(COMMENT))_"<>"
 S PRM=PRM_"CMNTIN="_$$HB($G(CMNTIN))_"<>"
 S PRM=PRM_"PELE="_$G(PELE)_"<>COMP="_$$HB($G(COMP))_"<>"
 S PRM=PRM_"FAX="_$G(FAX)
 I $L($G(EMAIL)) S PRM=PRM_"<>EMAIL="_$G(EMAIL)
 S PRM=PRM_"<>TZ="_$G(TZ)
 S PRM=PRM_"<>PRIVATE="_$G(KINDORD)
 ;;S ^AA("W4SVLK","PRM")=PRM
 D PUT2^W4L(NMB1,PRM)
 Q
 ;
 ;
HB(RKV) ;
 Q RKV
 
 
 
 
 
 
 
 
 
 
 
