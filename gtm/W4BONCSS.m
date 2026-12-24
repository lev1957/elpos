W4BONCSS ; [ 20.12.22 20:13 ] [ 21.11.22 17:16 ] [ 06.10.22 10:40 ] 
 Q
NORMFONT() ;
 I '$$1024^W4WDSCR Q "font-family : otzar"
 Q "font-family : OpenSansHebrew-Regular"
 I $$1024^W4WDSCR Q "font-family : Arial;"
 I $$1024^W4WDSCR,$$^W4MYDVN'=1 Q "font-family : Tahoma;"
 Q "font-family : otzar"
 ;
BOLDFONT() ;
 I '$$1024^W4WDSCR Q "font-family : otzar"
 Q "font-family : OpenSansHebrew-Bold"
 I $$1024^W4WDSCR Q "font-family : Arial;"
 I $$1024^W4WDSCR,$$^W4MYDVN'=1 Q "font-family : Tahoma;"
 Q "font-family : otzar"
 ;
HDFONTSIZE()
 I $$TAHOMA Q "font-size:14px"
 I $$OPENHEBREW Q "font-size:"_$$OPNSZ_"px"
 Q "font-size:"_$S($$1024^W4WDSCR:18,1:20)_"px"
 ;
TBLFONTSIZE()
 I $$TAHOMA Q "font-size:12px"
 I $$ARIAL Q "font-size:13px"
 I $$OPENHEBREW Q "font-size:"_$$OPNSZ_"px"
 Q "font-size:"_$S($$1024^W4WDSCR:14,1:17)_"px"
 ;
KBFONTSIZE()
 I $$TAHOMA Q "font-size:"_$$OPNSZ_"px"
 I $$ARIAL Q "font-size:18px"
 I $$OPENHEBREW Q "font-size:"_$S($$1024^W4WDSCR:"22px",1:"26px")
 Q "font-size:"_$S($$1024^W4WDSCR:20,1:26)_"px"
 ;
DOPFONTSIZE()
 Q "font-size:"_$S($$1024^W4WDSCR:"20px",1:"23px")
 ;
ORDFONTSIZE()
 I $$TAHOMA Q "font-size:12px"
 I $$ARIAL Q "font-size:13px"
 I $$OPENHEBREW Q "font-size:"_$$OPNSZ_"px"
 Q "font-size:"_$S($$1024^W4WDSCR:15,1:17)_"px"
 ;
TAHOMA() ;
 I $$NORMFONT["Tahoma" Q 1
 Q 0
 ;
ARIAL() ;
 I $$NORMFONT["Arial" Q 1
 Q 0
 ;
OPENHEBREW() ;
 I $$NORMFONT["OpenSansHebrew" Q 1
 Q 0
 ;
OTZAR() ;
 I $$NORMFONT["otzar" Q 1
 Q 0
 ;
OTZAR24() ;
 I $$OTZAR&$$1024^W4WDSCR Q 1
 Q 0
 ;
ORDARRTOP()
 N A S A=$$GETP^%W1PRM("WDSCR")
 N HG S HG=$P(A,";",2)
 ;;I 'HG Q 550
 Q (HG-80)
 ;
ORDARRBACK()
 N A S A=+$$^W4WDSCR
 Q (A-68)
 ;
WDDOPKAV() ;
 I $$OPENHEBREW Q 24
 Q 28
 ;
OPNSZ() ; 
 Q 14  ; -- WAS 14
 ;
COLORV() ; 
 Q "#534e93"
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
