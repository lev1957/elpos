W4BC(CD,PRINT) ; [ 01.12.24 21:27 ] [ 
 D ^%L1TS
 I '$G(PRINT),$G(@$$^W4PRM@("BCPRINT")) S PRINT=^("BCPRINT")
 ;
 ;;D CLSNBC^W4MDBPC(PRINT)
 D OPSNBC^W4MDBPC(PRINT)
 S TXT=$$SHEM^W4P(CD)
 S TXT=$$HBR^%L1FRM(TXT,24)
 S TXT=$$SPA^%L1FRM(TXT)
 S TXT=$TR(TXT,TS0,TS1)
 S TXT=$J("",(30-$L(TXT)\2))_TXT
 ;
 S CD=$TR($J(CD,12)," ",0)
 ;
 S ST=$C(27,51,30)
 S ST=ST_$C(27,36,120,0)
 S ST=ST_$C(29,72,3,29,102,0,29,119,3,29,104,180)
 ;
 S ST=ST_$C(29,107,2)_CD_$C(0,10)
 S ST=ST_$C(10,10,10,10,10)
 S ST=ST_$C(27,33,57)_TXT_$C(10)
 D SETPC^W4MDBPC(PRINT,ST)
 D CLSNBC^W4MDBPC(PRINT)
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
