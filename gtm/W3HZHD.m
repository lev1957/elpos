W3HZHD ; [ 02.01.24 15:32 ] [ 26.12.23 10:55 ] [ 30.11.23 15:32 ] 
 Q  ;
T(STAM) ;
 I $$GETP^%W1PRM("W5ORDDT")="W5ORDDT1" Q "NMB;NAME;COMP;TELB;PELE;EMAIL"
 I $$GETP^%W1PRM("W5ORDDT")="W5ORDDT2" Q "NMB;CITY;STREET;HOME;FLAT;ENTRANCE;FLOOR;COMMENT;DAT:D;SHAA:T;DMSH"
 Q $$T0
 ;
R(STAM) ;
 I $$GETP^%W1PRM("W5ORDDT")="W5ORDDT1" Q ";H;H;;;"
 I $$GETP^%W1PRM("W5ORDDT")="W5ORDDT2" Q ";H;H;;;H;H;H;;;;"
 Q $$R0
 ;
T0(STAM) ;
 ;    1   2     3   4 5    6       7     8   9       13    14   15     16            24     27      31   32    34      38    39      40      41      42        43        47    48        49      50    51    52      53    54   55 56    57   58   59    60      62      63     64   65     67    68     69    70      71   72    73     74     75   76     77
 Q "NMB;NAME;STREET;;DAT;SHAA:T;COMMENT;HNH;DMSH;;;;FLOOR;FLAT;HOME;ENTRANCE;;;;;;;;SOAD;;;CODE;;;;CITY;PELE;;CMHD;;;;AHUZ;DATIDdd;DATIDmm;DATIDyy;SHAAhrid;SHAAmnid;;;;COMP;CREDCARD;CREDMMYY;CREDTZ;MKR;TNBCOMP;TNBCARD;TNBPAY;;EMAIL;MIKUD;FAX;TELB;HZMLAK;;CREDSUM;ADSHAA:T;TZ;CMNTIN;;CASH;CIBPAY;CPPNMB;POOLED;MYDISC;ASR;CPHPAY;KINDORD;COORD;MKR1;MKRNOM"
 ;
R0(STAM) ;
 Q "   ; H  ;  H   ;; D ;   T  ;   H   ;   ;    ;;;;  H  ;    ;    ;    H   ;;;;;;;;    ;;;    ;;;; H  ;    ;;  H ;;;;    ;       ;       ;       ;        ;        ;;;; H  ;;;;;;;;;     ;     ;   ;    ;   H  ;;;   T    ;  ;      ;;    ;      ;      ;     "
 ;
IND(FLD) ; 
 N J,MK,OK S MK=$$T0,OK=0
 F J=1:1:$L(MK,";") D  Q:OK
 .N MKFLD S MKFLD=$$SPA^%L1FRM($P(MK,";",J))
 .I MKFLD[":" S MKFLD=$P(MKFLD,":")
 .I MKFLD=FLD S OK=J
 Q OK 
 ; 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
