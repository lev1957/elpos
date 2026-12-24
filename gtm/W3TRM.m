W3TRM(TOMRK,MSD,MEDAT,ADDAT,MEPAR,ADPAR) ;  [ 19.05.26 15:55 ] [ 12.11.24 18:37 ] [ 12.05.23 06:45 ] 
  N (MSD,MEDAT,ADDAT,MEPAR,ADPAR,%SCKPORT,JB,%ARG,%REM,TOMRK)
  N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
  I $$^%L1FLAG($$^W4flag_"(""TRM"")") Q
  I '$G(^[$$^W3MAIN]flag("TRM")) S ^[$$^W3MAIN]flag("TRM")=$J,^[$$^W3MAIN]flag("TRM","TIME")=$H
  S SF2=0
  S TOMRK=+$G(TOMRK)
  ;;I $$SF^W4PRM S %ARG("TRG")=1
  S %ARG("TRG")=1
  I TOMRK=2,$$SF^W4PRM S SF2=1
  I '$G(MSD) S MSD=1
  ;
  D ^%L1TS
  S DATA=""
  S TRG=$G(%ARG("TRG"))
  I '$G(JB) S JB=$$^%W1SsID("W3TRM")
  ;;N $ZT S $ZT="G SVER^%L1X"
  ;
  S MAXL=4000
  ;
  S MEDAT=$G(MEDAT),ADDAT=$G(ADDAT)
  S MEPAR=$G(MEPAR),ADPAR=$G(ADPAR)
  S D1=$$^%L1DC(MEDAT,3)
  S D2=$$^%L1DC(ADDAT,3)
  ;
  I MEDAT="",ADDAT="",MEPAR="",ADPAR="" S GL=$$GLMSD("PAR") G EXP
  ;
  S GL=$$MAIN("TEMP")
  K @GL
  ;
  S I=0
  S N=D1-1 F  S N=$O(@$$GLMSD("PARPROT")@(N)) Q:N=""  Q:N>D2  D
  .S N1="" F  S N1=$O(@$$GLMSD("PARPROT")@(N,N1)) Q:N1=""  D
  ..S A=^(N1)
  ..S PAR=$P(A,"\") I MEPAR,PAR<MEPAR Q
  ..I ADPAR,PAR>ADPAR Q
  ..I $$NOSHOW1(PAR) Q
  ..I $P(A,"\",2)="=" Q
  ..I $P(A,"\",2)="-" S B=$P(A,"\",4)
  ..S I=I+1 I $P(A,"\",2)=">" S @$$MAIN("TEMP")@(PAR)=""
  ;
 ;
EXP ;
 N PATHP,FN,N,N1,PAR,PATHP,SET,ST,VP
 S KOLMAX=$G(@$$^W4PRM@("KOLMAX"))
 ;
 K @$$MAIN("MMM")
 K @$$VRM,@$$MAIN("KVUZA")
 ;
 S SH=0
 N UR0
 S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 .S UR0=1
 .I $$NOSHOW1(N) Q
 .S SHOW='$$NOSHOW(N)
 .S ST="ITEM_DETS,"_N_","_$$HB($$SHEM(N))_","_SHOW_","_$J($$MH(N),2,2)
 .
 .S VP=$$VP(N)
 .
 .S VP1=$P(@$$GLMSD("PAR")@(N),"**",5) ; SUG
 .S ST=ST_","_VP_","_KOLMAX_","_$$SHEML(N)_"***" D W
 .
 .I VP1>0,$D(@$$GLMSD("PARSUG")@(VP1)) D
 ..I $$NOSHOWGR(VP1) Q
 ..S SHK=$ZP(@$$MAIN("KVUZA")@(VP1,""))+1
 ..S @$$MAIN("KVUZA")@(VP1,SHK,N)=""
 .
 .S UR0=0
 .I VP=1 S ST0="ITEM_ADDONS,"_N,ST="" D  ; -- PARIT - TOSAFOT
 ..S N1="" F  S N1=$O(@$$GLMSD("P1EZI")@(N,N1)) Q:N1=""  D
 ...I $$NOSHOW1(N1) Q
 ...D BDKL
 ...S ST=ST_","_N1
 ..D WST
 .
 .I 'VP,VP1,$D(@$$GLMSD("P1EZKI")@(VP1)) D
 ..S ST0="ITEM_ADDONS,"_N,ST="" D  ; -- PARIT - TOSAFOT
 ...S N1="" F  S N1=$O(@$$GLMSD("P1EZKI")@(VP1,N1)) Q:N1=""  D
 ....I $$NOSHOW1(N1) Q
 ....D BDKL
 ....S ST=ST_","_N1
 ...D WST
 .
 .K @$$MAIN("VRMEZT")
 .
 .I VP=2 S ST0="ITEM_AI,"_N,ST="" D  ; -- PARIT - KVUZAT TOSAFOT
 ..S N1="" F  S N1=$O(@$$GLMSD("P1EZT")@(N,N1)) Q:N1=""  D
 ...S NP=+$G(^(N1))
 ...S @$$MAIN("VRMEZT")@(N,NP)=N1
 ..S NP="" F  S NP=$O(@$$MAIN("VRMEZT")@(N,NP)) Q:NP=""  D
 ...S N1=$G(^(NP)) Q:N1=""
 ...D BDKL
 ...S ST=ST_","_N1
 ..D WST
 .K @$$MAIN("VRMEZT")
 .
 .K @$$MAIN("VRMEZA")
 .I VP=3 S ST0="ITEM_AI,"_N,ST="" D  ; -- ARUHA ISKIT
 ..S N1="" F  S N1=$O(@$$GLMSD("P1EZA")@(N,N1)) Q:N1=""  D
 ...S NP=+$G(^(N1))
 ...S @$$MAIN("VRMEZA")@(N,NP)=N1
 ..S NP="" F  S NP=$O(@$$MAIN("VRMEZA")@(N,NP)) Q:NP=""  D
 ...S N1=$G(^(NP)) Q:N1=""
 ...D BDKL
 ...S ST=ST_","_N1
 ..D WST
 .K @$$MAIN("VRMEZA")
 .
 .I VP=4 S ST0="ITEM_ADDONS,"_N,ST="" D  ; -- RAV BRERA
 ..S N1="" F  S N1=$O(@$$GLMSD("P1EZR")@(N,N1)) Q:N1=""  D
 ...I $$NOSHOW1(N1) Q
 ...D BDKL
 ...S ST=ST_","_N1
 ..D WST
 ..S N1="" F  S N1=$O(@$$GLMSD("P1EZR")@(N,N1)) Q:N1=""  D
 ...S N2="" F  S N2=$O(@$$GLMSD("P1SBR")@(N2)) Q:N2=""  I $$ISNUM^%L1FRM(N2) D
 ....Q:$G(@$$GLMSD("P1SBR")@(N2))?.P  Q:$D(@$$MAIN("MMM")@(N1,N2))
 ....S ST="ITEM_REMARKS,"_N1_","_N2_","_$$HB(@$$GLMSD("P1SBR")@(N2))
 ....S ST=ST_"***" D W
 ....S @$$MAIN("MMM")@(N1,N2)=N
 .
 .I $D(@$$GLMSD("P1EZH")@(N)),'$D(@$$GLMSD("P1EZRI")@(N)) D
 ..S N1="" F  S N1=$O(@$$GLMSD("P1EZH")@(N,N1)) Q:N1=""  D
 ...Q:'$D(@$$GLMSD("P1CODH")@(N1))
 ...S ST="ITEM_REMARKS,"_N
 ...S ST=ST_","_N1_","_$$HB($G(@$$GLMSD("P1CODH")@(N1)))
 ...S ST=$E(ST,1,509)_"***" D W
 .
 .I $D(@$$GLMSD("QNDEF")@(N))>9 D
 ..S ST0="ITEM_QNDEF,"_N,ST="" D  ; -- ADD QN DFLT
 ...S N1="" F  S N1=$O(@$$GLMSD("QNDEF")@(N,N1)) Q:N1=""  D
 ....S QN=+$G(^(N1)) Q:'QN  ;Q:QN'?1N.N
 ....I $$NOSHOW1(N1) Q
 ....D BDKL
 ....S ST=ST_","_N1_"-"_QN
 ...D WST
 .
 ;
 S UR0=1
 S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 .I $$NOSHOW1(N) Q
 .S ST="ITEM_DESC,"_N
 .N DESC,DESC0 S (DESC,DESC0)=""
 .N N1 S N1="" F  S N1=$O(@$$GLMSD("L1TIP")@("MTK",N,N1)) Q:N1=""  D
 ..S DESC0=$$DESC(N,N1)_" "_DESC0
 .I DESC0[" == " S DESC0=$P(DESC0," == ",2) Q:DESC0=""
 .S DESC0=$$SPA^%L1FRM(DESC0)
 .S DESC=$$CLRDLM^%L1FRM(DESC0,"[[","]]")
 .N PRM S PRM=$P($P(DESC0,"[[",2),"]]")
 .S ST=ST_",1,"_$$HB(DESC)_"***"
 .D W
 ;
 S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 .I $$NOSHOW1(N) Q
 .S ST="ITEM_DESC_ENG,"_N
 .N DESC,DESC0 S (DESC,DESC0)=""
 .N N1 S N1="" F  S N1=$O(@$$GLMSD("L1TIP")@("MTK",N,N1)) Q:N1=""  D
 ..S DESC0=$$DESC(N,N1)_" "_DESC0
 .S DESC0=$$SPA^%L1FRM(DESC0) Q:DESC0'[" == "
 .I DESC0[" == " S DESC0=$P(DESC0," == ",1) Q:DESC0=""
 .S DESC=$$CLRDLM^%L1FRM(DESC0,"[[","]]")
 .N PRM S PRM=$P($P(DESC0,"[[",2),"]]")
 .S ST=ST_",1,"_$$HL^W3PRTPC(DESC)_"***"
 .D W
 ;----------------- ADDONS PRICES -------
 N ST0
 S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 .I $$NOSHOW1(N) Q
 .S ST0="ITEM_ADDONS_PRC,"_N
 .
 .S VP=$$VP(N)
 .
 .S UR0=0
 .
 .I VP=1 D  Q  ; -- PARIT - TOSAFOT
 ..S N1="" F  S N1=$O(@$$GLMSD("P1EZI")@(N,N1)) Q:N1=""  D
 ...I $$NOSHOW1(N1) Q
 ...S ST=ST0_","_N1_","_$J($$MH(N1),2,2)_"***" D W
 .
 .K @$$MAIN("VRMSETA")
 .I VP=2 D  Q  ; -- PARIT - KVUZAT TOSAFOT ; N1 - SETIM
 ..S N1="" F  S N1=$O(@$$GLMSD("P1EZT")@(N,N1)) Q:N1=""  D
 ...I $$ISNUM^%L1FRM(N1) S ST=ST0_","_N1_","_$J($$MH(N1),2,2)_"***" D W Q
 ...S NSET=$E(N1,2,9) Q:NSET=""
 ...K @$$MAIN("VRMSETA")
 ...S N2="" F  S N2=$O(@$$GLMSD("P1SETA")@(NSET,N2)) Q:N2=""  D
 ....S NP=$G(^(N2)) Q:'NP
 ....S @$$MAIN("VRMSETA")@(NSET,NP)=N2
 ...S NP="" F  S NP=$O(@$$MAIN("VRMSETA")@(NSET,NP)) Q:NP=""  D
 ....S N2=$G(^(NP)) Q:'N2
 ....I $$NOSHOW1(N2) Q
 ....S ST=ST0_","_N2_","_$J($G(@$$GLMSD("MHT")@(N,N2)),2,2)_"***" D W
 .
 .K @$$MAIN("VRMSETA")
 .S UR0=0
 .I VP=3 D  Q  ; -- ARUHA ISKIT
 ..S N1="" F  S N1=$O(@$$GLMSD("P1EZA")@(N,N1)) Q:N1=""  D
 ...I $$ISNUM^%L1FRM(N1) S ST=ST0_","_N1_","_$J($$MH(N1),2,2)_"***" D W Q
 ...S NSET=$E(N1,2,9) Q:NSET=""
 ...K @$$MAIN("VRMSETA")
 ...S N2="" F  S N2=$O(@$$GLMSD("P1SETA")@(NSET,N2)) Q:N2=""  D
 ....S NP=$G(^(N2)) Q:'NP
 ....S @$$MAIN("VRMSETA")@(NSET,NP)=N2
 ...S NP="" F  S NP=$O(@$$MAIN("VRMSETA")@(NSET,NP)) Q:NP=""  D
 ....S N2=$G(^(NP)) Q:'N2
 ....I $$NOSHOW1(N2) Q
 ....S ST=ST0_","_N2_","_$J($G(@$$GLMSD("MHT")@(N,N2)),2,2)_"***" D W
 .
 .K @$$MAIN("VRMSETA")
 .I VP=4 D  Q  ; -- RAV BRERA
 ..S N1="" F  S N1=$O(@$$GLMSD("P1EZR")@(N,N1)) Q:N1=""  D
 ...I $$NOSHOW1(N1) Q
 ...S ST=ST0_","_N1_",0.00,***" D W
 ;
 ;
 I $D(@$$GLMSD("P1CODH")) S N=99999999 D
 .S N1="" F  S N1=$O(@$$GLMSD("P1CODH")@(N1)) Q:N1=""  D
 ..S ST="ITEM_REMARKS,"_N
 ..S ST=ST_","_N1_","_$$HB($G(@$$GLMSD("P1CODH")@(N1)))
 ..S ST=$E(ST,1,509)_"***" D W
 ;
 S UR0=0
 I $D(@$$GLMSD("P1SETA")) D
 .S SET="" F  S SET=$O(@$$GLMSD("P1SETA")@(SET)) Q:SET=""  I $$ISNUM^%L1FRM(SET) D
 ..S SHEM=$P($G(@$$GLMSD("P1SETA")@(SET)),"\") I SHEM?.P S SHEM=SET_" hq"
 ..S KAM=+$P($G(@$$GLMSD("P1SETA")@(SET)),"\",2) I KAM<1 S KAM=1
 ..S ST="ITEM_SETS,A"_SET_","_KAM
 ..K @$$MAIN("VRMSETA")
 ..S N1="" F  S N1=$O(@$$GLMSD("P1SETA")@(SET,N1)) Q:N1=""  D
 ...N NP S NP=$G(^(N1)) Q:'NP
 ...S @$$MAIN("VRMSETA")@(SET,NP)=N1
 ..S NP="" F  S NP=$O(@$$MAIN("VRMSETA")@(SET,NP)) Q:NP=""  D
 ...S N1=$G(^(NP)) Q:'N1
 ...I $$NOSHOW1(N1) Q
 ...D BDKL
 ...S ST=ST_","_N1
 ..S ST=ST_"***" D W
 ..
 ..S ST="ITEM_DETS,A"_SET_","_$$HB(SHEM)_",1, , ,"_$P($G(@$$GLMSD("P1SETA")@(SET)),"\",2)
 ..S ST=ST_"***" D W
 ;
 I $D(@$$GLMSD("P1SETM")) D  ;-- SET PRITIM LE MIVCA
 .S SET="" F  S SET=$O(@$$GLMSD("P1SETM")@(SET)) Q:SET=""  I $$ISNUM^%L1FRM(SET) D
 ..S ST="ITEM_SETS,S"_SET_","_KOLMAX
 ..S N1="" F  S N1=$O(@$$GLMSD("P1SETM")@(SET,N1)) Q:N1=""  D
 ...I $$NOSHOW1(N1) Q
 ...D BDKL
 ...S ST=ST_","_N1
 ..S ST=ST_"***" D W
 ..S SHEM=$P($G(@$$GLMSD("P1SETM")@(SET)),"\") I SHEM?.P S SHEM=SET_" rvan hq"
 ..S ST="ITEM_DETS,S"_SET_","_$$HB(SHEM)_",1, , , "
 ..S ST=ST_"***" D W
 ;
 I $D(@$$GLMSD("P1MVC")@(1))=11 D
 .S N="" F  S N=$O(@$$GLMSD("P1MVC")@(1,N)) Q:N=""  D
 ..S ST="SALE_DETS_1"
 ..N A S A=$G(^(N)) Q:$P(A,"\",14)=1
 ..S MEJOM=$P(A,"\",8),ADJOM=$P(A,"\",9)
 ..S MESHAA=$P(A,"\",9),ADSHAA=$P(A,"\",11) D MEAD
 ..S ST=ST_",1,"_$$^%L1MRK_","_$P(A,"\",7)_","_MEJOM_","_ADJOM
 ..S ST=ST_","_MESHAA_","_ADSHAA_","_$P(A,"\",1)_","_$P(A,"\",3)_","_$P(A,"\",4)_","_$P(A,"\",17)_","_$P(A,"\",6)
 ..S ST=ST_","_$TR($P(@$$GLMSD("P1MVC")@(1),"\"),"/.","")_","_$TR($P(@$$GLMSD("P1MVC")@(1),"\",2),"/.","")
 ..S ST=ST_",1_"_N_","_$P(@$$GLMSD("P1MVC")@(1),"\",12)_"***" D W
 ;
 I $D(@$$GLMSD("P1MVC")@(2))=11 D
 .S N="" F  S N=$O(@$$GLMSD("P1MVC")@(2,N)) Q:N=""  D
 ..S ST="SALE_DETS_2"
 ..N A S A=$G(^(N)) Q:$P(A,"\",12)=1
 ..S MEJOM=$P(A,"\",6),ADJOM=$P(A,"\",7)
 ..S MESHAA=$P(A,"\",8),ADSHAA=$P(A,"\",9) D MEAD
 ..S ST=ST_",1,"_$$^%L1MRK_","_$P(A,"\",5)_","_MEJOM_","_ADJOM_","_MESHAA_","_ADSHAA
 ..S ST=ST_","_$P(A,"\")_","_$P(A,"\",2)_","_$P(A,"\",15)_","_$P(A,"\",4)
 ..S ST=ST_",KOLMAX,"_$TR($P(@$$GLMSD("P1MVC")@(2),"\"),"/.","")_","_$TR($P(@$$GLMSD("P1MVC")@(2),"\",2),"/.","")
 ..S ST=ST_",2_"_N_","_$P(@$$GLMSD("P1MVC")@(2),"\",10)_"***" D W
 ;
 I $D(@$$GLMSD("P1MVC")@(3))=11 D
 .S N="" F  S N=$O(@$$GLMSD("P1MVC")@(3,N)) Q:N=""  D
 ..S ST="SALE_DETS_3"
 ..N A S A=$G(^(N)) Q:$P(A,"\",14)=1
 ..S MEJOM=$P(A,"\",8),ADJOM=$P(A,"\",9)
 ..S MESHAA=$P(A,"\",10),ADSHAA=$P(A,"\",11) D MEAD
 ..S ST=ST_",1,"_$$^%L1MRK_","_$P(A,"\",7)_","_MEJOM_","_ADJOM
 ..S ST=ST_","_MESHAA_","_ADSHAA_","_$P(A,"\",1)_","_$P(A,"\",3)_","_$P(A,"\",4)_","_$P(A,"\",17)_","_$P(A,"\",6)
 ..S ST=ST_","_$TR($P(@$$GLMSD("P1MVC")@(3),"\"),"/.","")_","_$TR($P(@$$GLMSD("P1MVC")@(3),"\",2),"/.","")
 ..S ST=ST_",3_"_N_","_$P(@$$GLMSD("P1MVC")@(3),"\",12)_"***" D W
 ;
 ;
 I $D(@$$GLMSD("W3PARM")@(1))>9 D
 .N N S N="" F  S N=$O(@$$GLMSD("W3PARM")@(1,N)) Q:N=""  I $D(^(N,"SHAA")) D
 ..N A,ST,MEJOM,ADJOM,MESHAA,ADSHAA
 ..S A=$G(^("SHAA"))
 ..S ST="ITEM_HOURS"
 ..S MEJOM=1,ADJOM=7
 ..S MESHAA=$P(A,"-",1)
 ..S ADSHAA=$P(A,"-",2)
 ..S ST=ST_",1,"_MEJOM_","_ADJOM_","_N
 ..S ST=ST_","_MESHAA_","_ADSHAA
 ..S ST=ST_"***" D W
 ;
 K @$$MAIN("MMMK")
 K @$$MAIN("MMMP")
 ;
 I $D(@$$GLMSD("P1KVZSID")) D
 .N NKV,PAR
 .S NKV="" F  S NKV=$O(@$$GLMSD("P1KVZSID")@(NKV)) Q:NKV=""  D
 ..S KV=$G(^(NKV)) Q:KV=""
 ..I $$NOSHOWGR(KV) Q
 ..N KV1 S KV1=$G(@$$GLMSD("PARSUG")@(KV))
 ..I KV1="" Q
 ..I $D(@$$MAIN("KVUZA")@(KV))<10 Q
 ..S ST="ITEM_KVUZA,"_KV_","_$$HB(KV1)
 ..S @$$MAIN("MMMK")@(KV)=""
 ..D SIDPRT(KV)
 ..S ST=ST_"***" D W
 ;
 ; ---------- IF NOT ^P1KVZSID --------------------------------
 I $D(@$$MAIN("KVUZA")) S N1="" D
 .F  S N1=$O(@$$MAIN("KVUZA")@(N1)) Q:N1=""  D
 ..I $D(@$$MAIN("MMMK")@(N1)) Q
 ..I $$NOSHOWGR(N1) Q
 ..S ST="ITEM_KVUZA,"_N1_","_$$HB(@$$GLMSD("PARSUG")@(N1))
 ..D SIDPRT(N1)
 ..S ST=ST_"***" D W
 ..Q
 ..
 ..S ST="ITEM_KVUZA,"_N1_","_$$HB(@$$GLMSD("PARSUG")@(N1)) D
 ...S N3="" F  S N3=$O(@$$MAIN("KVUZA")@(N1,N3)) Q:N3=""  D
 ....S N2="" F  S N2=$O(@$$MAIN("KVUZA")@(N1,N3,N2)) Q:N2=""  D BDKL S ST=ST_","_N2
 ...S ST=ST_"***" D W
 ;
NL ;
 I $D(@$$GLMSD("PARNL")) D
 .S N1="" F  S N1=$O(@$$GLMSD("PARNL")@(N1)) Q:N1=""  D
 ..S A=^(N1),MESHAA=$P(A,"\"),ADSHAA=$P(A,"\",2)
 ..S MEJOM=$P(A,"\",3),ADJOM=$P(A,"\",4)
 ..S ST="ITEM_HLOCK,"_N1_","_MESHAA_","_ADSHAA_","_MEJOM_","_ADJOM,STKOT=ST
 ..S N2="" F  S N2=$O(@$$GLMSD("PARNL")@(N1,N2)) Q:N2=""  D
 ...D BDKL
 ...S ST=ST_","_N2
 ..S ST=ST_"***" D W
 ;
 I $D(@$$GLMSD("P1KVZSID")) S STKOT="POZ_KVUZA," D
 .S N1="",N2=""
 .F  S N1=$O(@$$GLMSD("P1KVZSID")@(N1)) Q:N1=""  S N2=$G(@$$GLMSD("P1KVZSID")@(N1)) I $G(N2) D
 ..I $$NOSHOWGR(N2) Q
 ..S ST=STKOT_N1_","_N2_","_"***" D W
 ;
 D
 .N A,N,GL,ST S GL=$$GLMSD("W4MSGSIT") Q:$D(@GL)<10
 .S N="" F  S N=$O(@GL@(N)) Q:N=""  D
 ..S A=$G(^(N)) Q:'$P(A,"\",6)
 ..N TX S TX=$P(A,"\")
 ..S TX=$$RPL^%L1FRM(TX,"%60","`")
 ..S A=$$HB(TX)_"\"_$P(A,"\",2,255)
 ..S A=$TR(A,"\",",")
 ..I $E(A,$L(A))="," S A=$E(A,1,$L(A)-1)
 ..S ST="MSG_SITE,"_N_","_A_"***" D W
 ;
 I TRG D ^W3TRG(MSD)
 ;
 D TRN
 ;
END K @$$MAIN("VRM")
 K @$$MAIN("MMM"),@$$MAIN("MMMP"),@$$MAIN("MMMK")
 K @$$MAIN("KVUZA")
 Q
 ;
 ;
SIDPRT(KV) ;
 N UR0 S UR0=1
 N NP S NP="" F  S NP=$O(@$$GLMSD("P1PARSID")@(KV,NP)) Q:NP=""  D
 .N PAR S PAR=$G(^(NP))
 .N SUG S SUG=$P($G(@$$GLMSD("PAR")@(PAR)),"**",5)
 .Q:SUG'=KV  Q:$$NOSHOW1(PAR)
 .D BDKL
 .S ST=ST_","_PAR
 .I $D(@$$MAIN("MMMP")@(PAR)) Q
 .S @$$MAIN("MMMP")@(PAR)=""
 Q:$D(@$$GLMSD("P1PARSID")@(KV))
 ;
 S N3="" F  S N3=$O(@$$MAIN("KVUZA")@(KV,N3)) Q:N3=""  D
 .S PAR="" F  S PAR=$O(@$$MAIN("KVUZA")@(KV,N3,PAR)) Q:PAR=""  D
 ..I $D(@$$MAIN("MMMP")@(PAR)) Q
 ..Q:$$NOSHOW1(PAR)
 ..D BDKL S ST=ST_","_PAR
 ;
 Q
 ;
TRN ; -------------- SHIDUR LE MISHLOHIM ---------
 N ITEM,WVW,RZD,N,N1,ST,DIR,I,J
 K @$$TRM@("ER")
 S TID=""
 ;
 S DIR=$$DIR(MSD)
 ;
 S MREST=$$GETREST(MSD)
 I MREST?.P S MREST=MSD
 ;
 S IND1=$G(%ARG("IND1")) I 'IND1 S IND1=+$H
 S IND2=$G(%ARG("IND2")) I 'IND2 S IND2=$P($H,",",2)
 ;
 I $G(@$$TRM@("DEB")) D
 .M @$$TRM@(IND1,IND2,"VRM",TOMRK)=@$$VRM
 ;
 I 'TRG D
 .N J F J=1:1:$L(MREST,",")  S REST=$P(MREST,",",J)  I REST D
 ..D TRN2R(REST,"IT","TR",0,TOMRK)
 ;
 I TRG D
 .D TRN2R(MSD,"IT","TR",1,TOMRK)
 .D TRN2R(MSD,"LKH","TRL",1,TOMRK)
 .D TRN2R(MSD,"GEO","TRG",1,TOMRK)
 Q
 ;
 ;
TRN2R(REST,PRFX,IND,TRG,TOMRK)
 N A,J,FN,SH,WVW,N,N1,ST,CMD,CON
 S FN=$$FN(PRFX_"_"_REST)
 ;
 C FN:DELETE
 O FN:(WRITE:NEWVERSION) S SH=0
 ;
 I $G(TRG) U FN W "data="
 ;
 S WVW="W1" D ^%L1TS
 ;
 S N="" F  S N=$O(@$$VRM@(IND,N)) Q:N=""  D
 .S ST="" ;
 .S N1="" F  S N1=$O(@$$VRM@(IND,N,N1)) Q:N1=""  D
 ..N A S A=$G(^(N1))
 ..I A[">>>" D
 ...;
 ...I $E(A,$L(A)-2,$L(A))=">>>" S A=$E(A,1,$L(A)-3)
 ...I A[">>>" S A=$P(A,">>>",2)
 ..S ST=ST_A
 ..I $E(ST,$L(ST)-2,$L(ST))'="***" Q
 ..D @WVW S ST=""
 ;
 S ST="END_FILE***" D @WVW
 C FN
 ;
 ;;K @$$VRM
 ;
 I 'TOMRK S HTTP="https://www.mishlohim.co.il/rashad/UpdateMenu.aspx"
 I TOMRK S HTTP=$G(@$$MRK("W4MRK")@(TOMRK,"MAIN"))
 ;
 I $G(TRG) D  G CMDMENU
 .N DOP
 .I $L($G(PRFX)) S DOP=$G(@$$MRK@(TOMRK,PRFX))
 .I $E(HTTP,$L(HTTP))'="/" S HTTP=HTTP_"/"
 .S HTTP=HTTP_DOP
 .S CMD="curl -s -k """_HTTP_""" --data-urlencode data@"_FN
 ;
 S CMD="curl -s """_HTTP_""" -F "_PRFX_"_"_REST_".DAT=@"_FN
 S CMD=CMD_" | xmllint --format --encode cp862 - "
 ;
CMDMENU S:$G(PRFX)="" PRFX=" "
 S IND1=$G(%ARG("IND1"),+$H)
 S IND2=$G(%ARG("IND2"),$P($H,",",2))
 ;
 S @$$TRM@(IND1,IND2,"CMDMENU",TOMRK,PRFX)=$G(CMD)
 ;
 S @$$TRM@(IND1,IND2,"RES","MENU",TOMRK,PRFX)="IN PROGRESS"
 S CON="MSL"
 O CON:(COMMAND=CMD:READONLY)::"PIPE"
 ;
 I $ZSY D  G ETRN2R
 .S @$$TRM@(IND1,IND2,"RES","MENU",TOMRK,PRFX)="ER\"_$ZSY_"\"_$H
 ;
 S OK=$$READ(CON)
 S @$$TRM@(IND1,IND2,"RES","MENU",TOMRK,PRFX)="OK\"_OK_"\"_$H
 ;
ETRN2R C CON
 ;
 Q
 ;
 ;
GLMSD(GLREF) Q "^["""_$$UCI(MSD)_"""]"_GLREF
 ;
FN(FN) Q $$DIR(MSD)_FN_".dat"
 ;
SHEM(CD) Q $P($G(@$$GLMSD("PAR")@(CD)),"**")
 ;
SHEML(CD) Q $P($G(@$$GLMSD("PAR")@(CD)),"**",14)
 ;
MH(CD) Q $P($G(@$$GLMSD("PAR")@(CD)),"**",2)
 ;
DESC(CD,NOM) ;
 Q $TR($G(@$$GLMSD("L1TIP")@("MTK",CD,NOM)),",",";")
 ;
DESCHB(CD,NOM)
 N ST S ST=$$DESC(CD,NOM)
 S ST=$P(ST," == ",2)
 Q ST
 ;
DESCENG(CD,NOM)
 N ST S ST=$$DESC(CD,NOM)
 S ST=$P(ST," == ",1)
 Q ST
 ;
VP(N) ;
 N VP S VP=0
 I $D(@$$GLMSD("P1EZA")@(N)) S VP=3
 E  I $D(@$$GLMSD("P1EZT")@(N)) S VP=2
 E  I $D(@$$GLMSD("P1EZI")@(N)) S VP=1
 E  I $D(@$$GLMSD("P1EZR")@(N)) S VP=4
 Q VP
 ;
W1 U FN W ST,!
 Q
W N FLD,IND
 S FLD=$P(ST,",")
 S IND=$S(FLD="ITEM_DETS":1,FLD="ITEM_BRANCH":2,FLD="ITEM_ADDONS":3,FLD="ITEM_AI":4,FLD="ITEM_SETS":5,FLD="ITEM_REMARKS":6,FLD["SALE":7,FLD="ITEM_KVUZA":8,FLD="ITEM_HLOCK":9,FLD="POZ_KVUZA":10,1:11)
 S SH=SH+1,@$$VRM@("TR",IND,SH)=ST
 Q
W2 ;
 X %SCKPORT("USE") W ST,!
 Q
W3 ;
 X %SCKPORT("USE") W ST
 Q
WST
 I $G(ST)="" Q
 S ST=ST0_ST_"***" D W
 Q
 ;
MEAD ;
 I 'MEJOM,'ADJOM S MEJOM=1,ADJOM=7
 I MEJOM,'ADJOM S ADJOM=MEJOM
 S:'MEJOM MEJOM=1 S:'ADJOM ADJOM=7
 S:'MESHAA MESHAA="0000"
 S:'ADSHAA ADSHAA=2359
 S MESHAA=$TR(MESHAA,":",""),ADSHAA=$TR(ADSHAA,":","")
 S MESHAA=$TR($J(MESHAA,2)," ",0)
 S ADSHAA=$TR($J(ADSHAA,2)," ",0)
 I $L(MESHAA)=2 S MESHAA=MESHAA_"00"
 I $L(ADSHAA)=2 S ADSHAA=ADSHAA_"00"
 I ADSHAA=2400 S ADSHAA=2359
 Q
 ;
HB(TXT) ;;Q $TR($$INVHBW^%L1FRM($TR(TXT,",","")),TS0,TS1)
 Q $TR($$^%W1H2U($TR(TXT,","," ")),TS0,TS1)
 ;
NOSHOW(PAR) ;
 N SUG,ST S ST=$G(@$$GLMSD("PAR")@(PAR))
 S SUG=$P(ST,"**",5)
 I SUG,$$NOSHOWGR(SUG) Q 1
 I $G(TOMRK),$G(@$$GLMSD("W4PRTSND")@(PAR,TOMRK))=0 Q 1
 Q $$NOSHOW1(PAR)
 ;
NOSHOW1(PAR) ;
 I $P($G(@$$GLMSD("W3PAR")@(PAR)),"\")=0 Q 1
 I $$NOMSL^W4THUM(PAR) Q 1
 Q 0
 ;
NOSHOWGR(GR) ;
 I '$G(GR) Q 1
 I $G(@$$GLMSD("W3SUG")@(GR))=0 Q 1
 I $G(@$$GLMSD("W3SUG")@(GR))=2 Q 1
 I $G(TOMRK),$G(@$$GLMSD("W4KVZSND")@(GR,TOMRK))=0 Q 1
 Q 0
 ;
UCI(MSD) ;
 Q $G(^[$$^W3MAIN]UCI(MSD))
 ;
DIR(MSD) ;
 Q $ZPARSE($$UCI(MSD),"DIR")
 ;
GETREST(MSD) ;
 N MREST,N
 S MREST=""
 S N="" F  S N=$O(^[$$^W3MAIN]W3MSL2M(N)) Q:N=""  D
 .I $G(^(N))=MSD S MREST=MREST_N_","
 Q $E(MREST,1,$L(MREST)-1)
 ;
GETVL(A,EL) ;
 S ZN=$P(A,"<"_EL_">",2)
 S ZN=$P(ZN,"</"_EL_">")
 Q $$SPA^%L1FRM(ZN)
 ;
READ(CON)
 D ^%L1TS
 N I,OK S OK=0
 U CON S I=0
 D
 .N TMP,A
 .S TMP=$$MAIN("TMPMSL")
 .N NOM S NOM=$O(@TMP@(999999),-1)+1
 .N C R *C:20 Q:C<0
 .S C=$C(C)
 .F  R A Q:$ZEOF  D  Q:OK
 ..I $L(C) S A=C_A S C=""
 ..S I=I+1,@TMP@(NOM,I)=$TR($E(A,1,1400),TSS,TS0)
 ..I A["<div>" D
 ...R A I $$SPA^%L1FRM(A)="OK" S OK=1
 ..I A["upload_ok" S OK=1
 Q OK
 ;
TRNPIC ;
 N N,GL,UR0 S UR0=1
 S GL=$$GLMSD("PAR")
 S N="" F  S N=$O(@GL@(N)) Q:N=""  I $$TRNPICP(MSD,N)
 Q
 ;
TRNPICP(MSD,N)
 N FLPIC,LPIC,CMD,CON,OK,J,OK
 I $$NOSHOW1(N) Q 1
 S MREST=$$GETREST(MSD) I MREST="" Q 0
 S FLPIC=$$PICL^W4P(N) I FLPIC="" Q 1
 S LPIC=$P(FLPIC,"/",$L(FLPIC,"/")) I LPIC="" Q 1
 I LPIC'["pic" Q 1
 ;
 S OK=1
 F J=1:1:$L(MREST,",") S REST=$P(MREST,",",J) I REST S OK=$$TRNPIC2R(REST)
 Q OK
 ;
TRNPIC2R(REST)
 N CMD,CON,J
 S CMD="curl -s -T """_FLPIC_""" "
 S CMD=CMD_"""https://www.mishlohim.co.il/Rashad/PutImage.ashx?"
 S CMD=CMD_"businessID="_REST
 S CMD=CMD_"&fileName="_LPIC_""""
 ;
 S @$$TRM@("CMDPIC",LPIC)=CMD
 ;
 S CON="MSLPIC"
 ;
 O CON:(COMMAND=CMD:READONLY)::"PIPE"
 ;
 I $ZSY D  C CON Q 0
 .S @$$TRM@("ER","PIC",LPIC)=$ZSY_"\"_$H
 ;
 S OK=$$READ(CON) C CON
 ;
 S @$$TRM@("CMDPIC",LPIC,"OK")=OK
 ;
 I $D(W3MSLPIC) D
 .N SH
 .D TMP^W3MSLPIC
 .S SH=$O(@TMP@(999999),-1)+1
 .S @TMP@(SH)=LPIC_" - "_$S(OK:"OK",1:"NOK")
 Q 1
 ;
VRM(STAM) ;
 Q "^[$$^W3MAIN]VRM($J)"
 ;
MAIN(GLB) ;
 Q "^[$$^W3MAIN]"_GLB_"($J)"
 ;
W4MAIN(GLB) ;
 Q "^[$$^W3MAIN]"_GLB_"($J)"
 ;
BDKL ;
 I $L(ST)>MAXL D  S ST=">>>"
 .S ST=ST0_ST_">>>" D W
 Q
 ;
NOFILTER(STAM) ;
 I $G(TRG) Q 1
 Q 0
 ;
SEND(JB) ; 
 N MSD S MSD=$$GETP^%W1PRM("MSD") Q:MSD=""
 ;
 I $D(@$$MRK)<10 D  Q
 .D ^W3TRM("",MSD)
 .K ^[$$^W3MAIN]flag("TRM")
 ;
 S %ARG("IND1")=+$H
 S %ARG("IND2")=$P($H,",",2)
 ;
 N MRK S MRK="" F  S MRK=$O(@$$MRK@(MRK)) Q:MRK=""  D
 .D ^W3TRM(MRK,MSD)
 ;
 K ^[$$^W3MAIN]flag("TRM")
 Q
 ;
TRM(STAM) ; 
 Q $$^W4GL("W3TRM") 
 ;
MRK(STAM) ; 
 Q $$GLMSD("W4MRK") 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
