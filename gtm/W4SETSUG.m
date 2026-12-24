W4SETSUG(OV) ; [ 21.03.25 13:45 ] [ 06.02.25 11:11 ] [ 11.01.25 19:11 ] 
 N GR,N,LEVKVZ,OK,SUGS
 S OK=0
 I $$BARMAN(OV)&'$G(@$$^W4PRM@("BARMANALL")) D  Q
 .D TMPS^W4HZGSH K @TMPS@("CURSUG")
 .S SUGS="" F  S SUGS=$O(@$$^W4GL("SUGS")@(SUGS)) Q:SUGS=""  D
 ..N A S A=$G(^(SUGS))
 ..I A'["BAR",A'["xa" Q
 ..D SETSUG^W4HZGSH(SUGS,1)
 Q
 ;
BARMAN(OV) ;
  I $$SUG1^W4LEVSUG(OV)["nxa" Q 1
  I $$SUG1^W4LEVSUG(OV)["BARM" Q 1
  I $D(@$$^W4GL("P1BARMAN")@(OV)) Q 1
  Q 0
  ;
  ;
CASHIER(OV) ;
  I $$GET1^W4LEVPR(N,"MTIP") Q 1
  ;
  I $$SUG1^W4LEVSUG(OV)["`tew" Q 1
  I $$SUG1^W4LEVSUG(OV)["CASHIER" Q 1
  I $$MNL(OV) Q 1
  I $D(@$$^W4GL("P1KUP")@(OV)) Q 1
  Q 0
  ;
  ;
MKBL(OV) ;
  I $$SUG1^W4LEVSUG(OV)["lawn" Q 1
  I $$SUG1^W4LEVSUG(OV)["tlh" Q 1
  I $$MNL(OV) Q 1
  I $$SUG1^W4LEVSUG(OV)["RECEIVER" Q 1
  I $D(@$$^W4PRM@("MKBL",OV)) Q 1
  I $$TAW^W4PRM,$$GET1^W4LEVPR(OV,"MTIP") Q 1
  Q 0
  ;
MNL(OV) ;
 I '$G(OV) Q 0
 I $$SUG1^W4LEVSUG(OV)["ldpn" Q 1
 I $$SUG1^W4LEVSUG(OV)["ledip" Q 1
 I $$SUG1^W4LEVSUG(OV)["dldpd" Q 1
 I $$SUG1^W4LEVSUG(OV)["y""ng`" Q 1
 I $$GET1^W4LEVPR(OV,"TFK")["ldpn",'$$DELIS^W4PRM Q 1
 ;;I $G(@$$^W4GL("W4PSWDRG")@(OV))>2,'$$DELIS^W4PRM Q 1 
 Q 0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
