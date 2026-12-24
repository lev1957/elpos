W4SHOWKV(PRM,PROC) ; [ 08.08.18 18:03 ] [ 08.04.18 04:13 ] [ 15.06.15 16:32 ] [
 I PRM="N" D  Q
 .N NN,II S NN="",II=0
 .F  S NN=$O(@$$^W4GL("PARSUG")@(NN)) Q:NN=""  D @PROC
 ;
 D ^W4ABCKVZ
 ;
 N TMPABC S TMPABC=$$TMPABC^W4ABCKVZ
 N N,II S N="",II=0 F  S N=$O(@TMPABC@(N)) Q:N=""  D
 .S NN=$G(^(N)) Q:NN=""
 .D @PROC
 Q
 
 
 
