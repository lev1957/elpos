W4BIGTM ; [ 03.10.21 09:00 ] [ 19.09.21 13:52 ] [ 26.08.21 19:22 ] 
 N (JB,%ARG,%REM)
 S HZ=$O(@$$^W4MAIN("TMPBIGTM")@("")) Q:HZ=""
 I $G(^(HZ))<($H-1) Q
 Q:'HZ
 S %ARG("MKRYD")=1
 D PC(HZ,%ARG("MKRYD"))
 H 1
 S %ARG("MKRYD")=0
 D PC(HZ,0)
 K @$$^W4MAIN("TMPBIGTM")@(HZ)
 ;
 W "<script>",!
  W "ChangeFontSize(-2)",!
  W "self.print()",!
  W "ChangeFontSize(2)",!
 W "</script>",!
 H 2
 Q
 ;
 ;
PC(HZ,MKR) ;
 N W4BIGTM S W4BIGTM=""
 S %ARG("TM")=1
 S %ARG("PRINT")=1
 D ^W4PCHBP(HZ,MKR)
 ;;I $O(@$$^W4MAIN("TMPBIGTM")@(HZ))!MKR D
 I MKR D
 .W "<p style=""page-break-before:always"">",!
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
