W4BZBRA(VM) ; [ 30.07.26 19:16 ] [ 14.12.25 16:36 ] [ 07.12.25 16:10 ] 
 N (JB,%ARG,%REM,VM)
 S VM=$G(VM)
 D ^%L1TS
 S FILE="/tmp/BZBRA"
 ;;I $$BOLET(VM) S FILE="/mnt/mishkal/plu.txt"
 I $$BOLET(VM) S FILE="/home/gtmuser/app/mumps/1/mishkal/plu.txt"
 ;
 O FILE:(NEW:REWIND:WRITE)
 S GLPAR=$$^W4GL("PAR")
 ;
 S N="" F  S N=$O(@GLPAR@(N)) Q:N=""  D
 .N A S A=$G(^(N))
 .I $$BOLET(VM),'$$MSK^W4P(N) Q
 .S SHEM=$$SHEM^W4P(N)
 .S SHEM=$$HBR^%L1FRM(SHEM,20)
 .;;S SHEM=$$INVH^%L1FRM(SHEM)
 .S SHEM=$TR(SHEM,TS0,TSS)
 .S MSK=$$MSK^W4P(N) S:MSK="k" MSK=1
 .;;S N1=$E(N,$L(N)-5,$L(N))
 .Q:$L(+N)>6
 .S N1=+N
 .S ST=$TR($J(N1,13)," ",0)_" "_SHEM_" "_+MSK_" "
 .S MH=$P(A,"**",2)
 .S ST=ST_$$NUM(MH,6)_" "
 .S MHAL=MH ;$$MHAL^W4P(N)
 .S ST=ST_$$NUM(MHAL,6)_" "
 .S DEP=$$DEP^W4P(N)
 .S ST=ST_$TR($J(DEP,2)," ",0)
 .U FILE W ST,!
 ;
 C FILE
 ;
 I $$BOLET(VM) ZSY "sudo unix2dos "_FILE
 Q
 ;
NUM(RKV,LN)
 S RKV=$J(RKV,LN,2)
 S RKV=$TR(RKV,".","")
 Q $TR($J(RKV,LN)," ",0)
 ;
BOLET(VM) ;
 I $G(VM)=1 Q 1
 Q 0
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
