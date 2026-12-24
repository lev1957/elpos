W3FSZ(SZ,MIN) ; [ 11.05.26 09:35 ] [ 02.09.25 19:51 ] [ 23.05.25 08:52 ] 
 I '$D(SZ) S SZ=14
 N SZ0 S SZ0=SZ
 ;
 D
 .I SZ<12,$$GETP^%W1PRM("REST")!$$SFC^W3CSS,'$$^W4TABLET S SZ=SZ+1
 .I SZ<13,$$1700^W4WDSCR S SZ=SZ+1
 .I SZ<12,$$^W4TABLET=1 S SZ=SZ-1
 .I SZ>13,$$^W4TABLET=1 S SZ=SZ-1
 .;
 .I $$^W4TABLET=1 S SZ=SZ+$G(@$$^W4PRM@("DOPSZTAB"))
 .I $$^W4TABLET=2 S SZ=SZ+14+$G(@$$^W4PRM@("DOPSZTEL"))
 .;
 .I $G(%ARG("ZAG")) S SZ=SZ+$G(@$$^W4PRM@("ZAG","DOPFSZ"),6)
 .;
 .I $G(%ARG("MAIL"))!$G(%ARG("FAX")) S SZ=SZ-1
 .I $$MM^W4PRM,$$GETP^%W1PRM("FAXHTM") S SZ=SZ+2
 .;
 .I $D(W3FAXHTM("SNDMAIL")) S SZ=SZ-1
 ;
M N DOP S DOP="" I $$WDSCR<1201,SZ0>13 S DOP=";font-weight:600"
 I $$^%W1LNG="H" Q $S($$WDSCR>1200:SZ_"pt",1:(SZ-1-$G(MIN))_"pt")_DOP
 Q $S($$WDSCR>1200:(SZ-1)_"pt",1:(SZ-2)_"pt")_DOP ; -- ENGLISH
 ; 
WDSCR(STAM) ; 
 N WDSCR
 S WDSCR=$$^W4WDSCR
 I WDSCR Q WDSCR
 Q 1768
 ;
SMALL(STAM) ; 
 Q 0
 Q $$^W4SMALL
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
