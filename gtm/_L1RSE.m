%L1RSE ;GT.M %RSE utility - find every occurrence of a string in one or more routines [ 10.09.07 16:31 ] [ 20.06.07 08:36 ] [ 19.11.05 18:47 ] [
 ;invoke ^%L1RSE to get interaction
 ;invoke CALL^%L1RSE with %ZF - string to find, %ZR - routine array or name, %ZD a device to receive a trail
 ;
 n cnt1,cnt2,cnt3,flen,fnd,gtmvt,h,i,o,out,outd,p,r,rl,sx,tics,x,xn,%ZC,%ZD,%ZF,%ZR
 w !,"Routine Search for Every occurrence",!
 s %ZC=0,(cnt1,cnt2,cnt3)=0,(out,outd)=1
 i '$d(%zdebug) n $et s $et="zg "_$zl_":ERR^%L1RCE" u $p:(ctrap=$c(3):exc="zg "_$zl_":LOOP^%L1RCE")
 d MAIN^%L1RCE
 u $p:(ctrap="":exc="")
 q
CALL i '$l($g(%ZF)) q
 n %ZC,cnt1,cnt2,cnt3,flen,fnd,gtmvt,h,i,o,out,outd,p,r,rl,sx,tics,x,xn n:'$d(%ZD) %ZD
 s %ZD=$g(%ZD),(%ZC,cnt1,cnt2,cnt3,out)=0,outd=$l(%ZD)
 i $d(%ZR)<10 d ^%L1RSEL ; CALL^%RSEL
 d WORK^%L1RCE
 q
JSP N %JSP D JSPDIR G %L1RSE
JSPDIR S %JSP=$$WEBL^W3MAIN
 Q
