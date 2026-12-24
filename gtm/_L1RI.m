%L1RI ;service@greystone.com %RI;19920722 07:40;routine input [ 09.05.06 06:55 ] [ 26.04.06 12:55 ] [ 22.09.03 09:23 ]
 ;Converts mumps routines from a standard routine output (RO)
 ;file to individual *.m files.
 ;possible enhancements:
 ;selection and/or exclusion by list, range and/or wildcard
 ;optional confirmation by routine name
 ;callable entry point
 ;
 w !,"Routine Input Utility - Converts MSM files to *.m files.",!
 i '$d(%zdebug) n $et s $et="zg "_$zl_":ERR^%RI" u $p:(ctrap=$c(3):exc="zg "_$zl_":EXIT^%RI")
 n d,dir,ff,l,r,x,y,%ZD,ff
 s ff=$c(13,12)
 f  d  q:$l(%ZD)
 . r !,"Input file: ",%ZD,!
 . I %ZD="" S %ZD="^"
 . i %ZD="^" q
 . i $e(%ZD)=">" S %ZD="/home/lev/"_$E(%ZD,2,255)
 . i $e(%ZD,1,3)="mu>" S %ZD=$$^%L1ENVAR("gtm_dist")_"/"_$E(%ZD,4,255)
 . i $e(%ZD,1,3)="ml>" S %ZD=$$^%L1ENVAR("gtm_dist")_"/mly/"_$E(%ZD,4,255)
 . i $e(%ZD,1,2)="a>"!($E(%ZD,1,2)="A:")!($E(%ZD,1,2)="a:") S %ZD="/mnt/floppy/"_$E(%ZD,3,255)
 . I %ZD["/mnt/floppy/" D ^%L1FLOP
 . i $zparse(%ZD)="" w "  no such file" s %ZD="" q
 . o %ZD:(readonly:block=2048:record=2044:exception="g noopen"):0
 . i '$t  w !,%ZD," is not available" s %ZD="" q
 . q
noopen . w !,$p($ZS,",",2,999),! c %ZD s %ZD=""
 q:%ZD="^"!(%ZD="")
 u %ZD:exception="zg "_$zl_":eof"
 r x0,y0 u $p w "x0=",x0," y0=",y0
 s dir="" ;;r !,"Output directory : ",dir w !!
 i dir="^" c:%ZD'=$p %ZD u $p:(ctrap="":exc="") q
 s (l,r)=0 u $p w # S ENDR=0,YES=0
cyc u %ZD r x2
 i $l(x2),$e(x2)?1a!($e(x2)="%") d  G:ENDR eof
 . ;warning - loop terminated by exception
 . u $p w !,x2
 . S YES=1 ;R " >",Y S YES=(Y="Y"!(Y="y")) I Y="."!(Y="^") S ENDR=1 Q
 . s x=$tr($e(x2),"%","_")_$p($e(x2,2,8),$c(13))_".m",r=r+1 ;convert % to _
 . ;u $p w !,"x=",x,! h 1
 . I YES o x:(newversion:noreadonly:blocksize=2048:recordsize=2044)
 . f  u %ZD r y q:y=ff!(y=$c(13))  d:YES
 ..s l=l+1 u x w $p(y,$c(13)),!
 . I YES c x
 i $G(yy)'=ff g cyc
eof u $p
 i $l(x),YES c x
 w !!,"Restored ",l," line",$s(l=1:"",1:"s")
 w " in ",r," routine",$s(r=1:".",1:"s.")
 c:%ZD'=$p %ZD u $p:(ctrap="":exc="")
 q
 ;
ERR u $p w !,$p($zs,",",2,99),!
 s $ec=""
 ; Warning - Fall-though
EXIT i $d(%ZD),%ZD'=$p c %ZD
 u $p:(ctrap="":exc="")
 q
