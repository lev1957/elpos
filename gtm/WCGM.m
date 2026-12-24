WCGM(ER) ; [ 09.09.10 08:36 ] [ 06.09.10 09:37 ] [ 29.08.10 07:35 ]
 I $G(ER)="" Q
 N NMER
 S NMER=$TR($G(@$$^WCMSG@(ER)),"|","-")
 ;
 ;;I $L(NMER) Q ER_" "_$$CLWEB^%L1FRM(NMER)
 I $L(NMER) Q $$CLWEB^%L1FRM(NMER)_" . "_ER
 ;
 Q "*** "_ER
