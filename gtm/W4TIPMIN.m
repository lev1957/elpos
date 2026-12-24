W4TIPMIN(DD) ; [ 02.12.24 11:20 ] [ 28.11.24 17:34 ] [ 26.11.24 14:37 ] 
 ;;I $$NOTIPALL^W4PRM Q 0
 I '$G(DD) S DD=$$^W4DZ
 S DD=$$^%L1DC(DD,3)
 I $$TIPMIN^W4TIPPD($G(DD)) Q 1
 Q 0
 
 
 
 
 
 
 
 
 
 
 
