W4PCMLZ ;     [ 25.11.26 13:48 ] [ 02.12.24 11:46 ] [ 06.06.22 18:29 ] 
 N (JB,%REM,%ARG,DAT,P1X,DOCH,SGIRATJOM,MEK,DISP,PRMSD)
 D PUT^%W3DEB("W4PCMLZ","DOCH=DOCH&P1X=P1X&P1MSD=P1MSD")
 I $G(P1X),$G(PRMSD),P1X=2!(P1X>4) Q  ;
 I $G(P1X),'$G(PRMSD),(P1X<5&(P1X>1))!(P1X>6) Q  ;
 N DOCH1 S DOCH1=DOCH N DOCH S DOCH=$S(DOCH1="Y":"X",1:DOCH1)
 Q:$G(DOCH)=""
 K KAZAR I $G(@$$^W4PRM@("KZR")) S KAZAR=""
 I $G(DISP) S NOPC=""
 ;
 D ^W4IN,^W4MDPPC,^%L1TS
 ;
 S GLBL=$S('MRK:$$^W4GL("TOT")_"(DAT)",1:$$^W4GL("TOT")_"(DAT,MRK)")
 ;
 I $D(SGIRATJOM),DOCH="Z" D
 .S GLBL=$$^W4GL("Z1")_"(DAT,NZ)"
 .S NZ=$G(@$$^W4GL("Z"))+1
 ;
 S (SPDN,SBTL,SSHER,SHNH,SSOAD,SHZM,STIP)=0
 S (SHNHCIB,SZIC,SPDN)=0
 ;
 S STZ="" D STZ
 N OV S OV="migily" I $G(PRMSD) S OV="mixvln"
 N SM1 S SM1=10
 I $$SUPER^W3PRM!$$TAW^W4PRM S OV="(zei-) mi`tew"
 I $$HB S STZ=$$^%L1DC(DAT,1)_" - l "_OV_" g""ec " D STZ
 I '$$HB S STZ=$$PCTX("WAITERREPORT","S",$S($G(PRMSD):$$PCTX("WAITERS","S"),1:$$PCTX("COURIERS","S"))) D STZ
 D KAV
 ;
 K @$$^W4MAIN("VRM")
 N VT S VT="" F  S VT=$O(@GLBL@(VT)) Q:VT=""  D
 .S MLZ="" F  S MLZ=$O(@GLBL@(VT,1,MLZ)) Q:MLZ=""  D
 ..I $G(PRMSD),$L(MLZ)<5 Q
 ..I '$G(PRMSD),$L(MLZ)=5 Q
 ..S @$$^W4MAIN("VRM")@(MLZ,VT)=""
 ;
 S SM1=6
 S MLZ="" F III=1:1 S MLZ=$O(@$$^W4MAIN("VRM")@(MLZ)) Q:MLZ=""  I MLZ D
 .I $G(P1X("MLZ")),MLZ'=P1X("MLZ") Q
 .I $G(P1X("MSH")),MLZ'=P1X("MSH") Q
 .S NAME=$S($G(PRMSD):$$^W4NAME(MLZ),1:$G(@$$^W4GL("P1SL")@(MLZ)))
 .S STZ="" D STZ
 .I III>1 D KAVB
 .N SM1 S SM1=1,STZ=$G(%MDP("B"))_$$HBR^%L1FRM(NAME,12)_" "_$J(MLZ,5)_$G(%MDP("N"))
 .D STZ K SM1
 .D KAVB
 .S STZ="" D STZ
 .S MZM=$G(@GLBL@("F",1,MLZ))
 .S SHER=$G(@GLBL@("DMSH",1,MLZ))
 .S BTL=$G(@GLBL@("BIT",1,MLZ))
 .S HNHCIB=$G(@GLBL@("CIBHN",1,MLZ))
 .S TIP=$G(@GLBL@("T",1,MLZ))
 .S HNH=$G(@GLBL@("MIN",1,MLZ))+$G(@GLBL@("MIN2",1,MLZ))-HNHCIB
 .S ZIC=$G(@GLBL@("MIN3",1,MLZ))
 .S SOAD=$G(@GLBL@("SD",1,MLZ))
 .S CHZ=$G(@GLBL@("SHZ",1,MLZ))
 .S SM1=10
 .I $$HB S STZ=$J(MZM,8,2)_" : onefn" D STZ
 .I '$$HB S STZ=$$PCTX("CASH")_" : "_$J(MZM,8,2) D STZ
 .
 .I $G(@$$^W4PL@("MATB")) D
 ..N SM1,SUMMTB,N,I
 ..S SM1=0
 ..S STZ="" D STZ S SUMMTB=0,N="",I=0
 ..F  S N=$O(@GLBL@("MTB",N)) Q:N=""  D
 ...N A S A=$G(@GLBL@("MTB",N,MLZ))
 ...N SHAAR S SHAAR=1 I A S SHAAR=$P(A,"!",2)/A
 ...S I=I+1 S STZ=$J(A*SHAAR,7,2)_" = "_$J(SHAAR,7,3)_" *"_$J(+A,7,2)_" : "_$J($P($G(@$$^W4GL("P1SUGM")@(N)),"\",2),5) D STZ
 ...S SUMMTB=SUMMTB+(A*SHAAR)
 ..S STZ=$J(MZM-SUMMTB,7,2)_$J("",19)_" :   g""y" D STZ
 ..S STZ="" D STZ
 .
 .I $$^W4TIPMIN D
 ..I $$HB S STZ=$J(TIP,8,2)_" : "_$$TIPPS^W4TOT("") D STZ
 ..I '$$HB S STZ=$$TIPPS^W4TOT("")_" : "_$J(TIP,8,2) D STZ
 ..I $$HB S STZ=$J(MZM-TIP,8,2)_" : ehp onefn "_$J("",3) D STZ
 ..I '$$HB S STZ=$$BFSP_$$PCTX("CASHNETTO")_" : "_$J(MZM-TIP,8,2) D STZ
 .
 .I $$HB D
 ..S STZ=$J($G(@GLBL@("G",1,MLZ)),8,2)_" :  wiy" D STZ
 ..S STZ=$J($G(@GLBL@("Z",1,MLZ)),8,2)_" : yelz" D STZ
 ..S STZ=$J($G(@GLBL@("V",1,MLZ))-$G(@GLBL@("GFC",1,MLZ)),8,2)_" :  `""k "_$J($G(@GLBL@("V#",1,MLZ))-$G(@GLBL@("GFC#",1,MLZ)),3,0) D STZ
 ..S STZ=$J($G(@GLBL@("GFC",1,MLZ)),8,2)_" : cx`w htib "_$J($G(@GLBL@("GFC#",1,MLZ)),3,0) D STZ
 ..S STZ=$J($G(@GLBL@("H",1,MLZ)),8,2)_" : dtwd "_$J($G(@GLBL@("H#",1,MLZ)),3,0) D STZ
 ..S STZ="" D STZ
 ..S PDN=$G(@GLBL@("F",1,MLZ))+$G(@GLBL@("G",1,MLZ))+$G(@GLBL@("Z",1,MLZ))+$G(@GLBL@("V",1,MLZ))+$G(@GLBL@("H",1,MLZ))-$S('$$^W4TIPMIN:0,1:$G(@GLBL@("T",1,MLZ)))
 ..S STZ=$J(PDN,8,2)_" : minelyz k""dq" D STZ
 ..S STZ="" D STZ
 .
 .I '$$HB D
 ..S STZ=$$BFSP_$$PCTX("CHECK")_" : "_$J($G(@GLBL@("G",1,MLZ)),8,2) D STZ
 ..S STZ=$$BFSP_$$PCTX("COUPON")_" : "_$J($G(@GLBL@("Z",1,MLZ)),8,2) D STZ
 ..S STZ=$J($G(@GLBL@("V#",1,MLZ))-$G(@GLBL@("GFC#",1,MLZ)),3)_" "_$$PCTX("CREDITCA")_" : "_$J($G(@GLBL@("V",1,MLZ))-$G(@GLBL@("GFC",1,MLZ)),8,2) D STZ
 ..S STZ=$J($G(@GLBL@("GFC#",1,MLZ)),3)_" "_$$PCTX("GIFTCARDS")_" : "_$J($G(@GLBL@("GFC",1,MLZ)),8,2) D STZ
 ..S STZ=$J($G(@GLBL@("H#",1,MLZ)),3)_" "_$$PCTX("CREDIT")_" : "_$J($G(@GLBL@("H",1,MLZ)),8,2) D STZ
 ..S STZ="" D STZ
 ..S PDN=$G(@GLBL@("F",1,MLZ))+$G(@GLBL@("G",1,MLZ))+$G(@GLBL@("Z",1,MLZ))+$G(@GLBL@("V",1,MLZ))+$G(@GLBL@("H",1,MLZ))-$S('$$^W4TIPMIN:0,1:$G(@GLBL@("T",1,MLZ)))
 ..S STZ=$$PCTX("TOTAL")_" : "_$J(PDN,8,2) D STZ
 ..S STZ="" D STZ
 .
 .I $$HB S STZ=$J(BTL,8,2)_" : milehia" D STZ
 .I '$$HB S STZ=$$PCTX("CANCELATIONS")_" : "_$J(BTL,8,2) D STZ
 .S SBTL=SBTL+BTL
 .
 .I $$HB S STZ=$J(HNH,8,2)_" : zegpd" D STZ
 .I '$$HB S STZ=$$PCTX("DISCOUNTS")_" : "_$J(HNH,8,2) D STZ
 .S SHNH=SHNH+HNH
 .
 .I HNHCIB D
 ..I $$HB S STZ=$J(HNHCIB,8,2)_" :'SODEXO' zegpd" D STZ
 ..I '$$HB S STZ=$$PCTX("CIBDISCOUNTS")_" : "_$J(HNHCIB,8,2) D STZ
 ..S SHNHCIB=SHNHCIB+HNHCIB
 .
 .I $$^W4TIPPD($G(DAT)) D
 ..I $$HB S STZ=$J(TIP,8,2)_" : "_$$TIPPS^W4TOT("") D STZ
 ..I '$$HB S STZ=$$TIPPS^W4TOT("")_" : "_$J(TIP,8,2) D STZ
 ..S STIP=STIP+TIP
 .
 .I $$HB S STZ=$J(ZIC,8,2)_" : miekif" D STZ
 .I '$$HB S STZ=$$PCTX("ZIKUIM")_" : "_$J(ZIC,8,2) D STZ
 .
 .I $$HB S STZ=$J(PDN+ZIC+BTL+HNH-$S($G(@$$^W4PRM@("BRTDM")):0,1:SHER),8,2)_" : ehexa k""dq" D STZ
 .I '$$HB S STZ=$$PCTX("TOTALBRUTTO")_" : "_$J(PDN+ZIC+BTL+HNH-$S($G(@$$^W4PRM@("BRTDM")):0,1:SHER),8,2) D STZ
 .S STZ="" D STZ
 .
 .I $$HB S STZ=$J(CHZ,8)_" : zepnfd zenk" D STZ
 .I '$$HB S STZ=$$PCTX("ORDERS")_" : "_$J(CHZ,8) D STZ
 .S SHZM=SHZM+CHZ
 .
 .I $$HB S STZ=$J(SOAD,8)_" : zegewl 'qn" D STZ
 .I '$$HB S STZ=$$PCTX("DINERS")_" : "_$J(SOAD,8) D STZ
 .S SSOAD=SSOAD+SOAD
 .
 .I SOAD D
 ..I $$HB S STZ=$J(PDN/SOAD,8,2)_" : gewll rvenn" D STZ
 ..I '$$HB S STZ=$$PCTX("AVRGDINER")_" : "_$J(PDN/SOAD,8,2) D STZ
 ..S STZ="" D STZ
 .;
 .I $G(@$$^W4PRM@(DOCH,"LKH")) D LKH(MLZ)
 ;
 S STZ="" D STZ
 ;
 Q
 ;
 ;
STZ ;
 D ^W4PCST(STZ,DISP)
 Q
 ;
KAV S STZ=$TR($J("",23)," ","-") D STZ
 Q
KAVB ;
 S SM1=1,STZ=$G(%MDP("B"))_$TR($J("",18)," ","-")_$G(%MDP("N")) D STZ
 Q
 ;
LKH(MLZ) ;
 S STZ="" D STZ
 I $$HB S STZ=" zegewl itl "_MLZ_$S($L(MLZ)<5:" gily ",1:" xvln ") D STZ
 I '$$HB S STZ=$$PCTX("WAITERPERCUST","S",$S($L(MLZ)<5:$$PCTX("COURIER","S"),1:$$PCTX("WAITER","S"))_"<>"_MLZ) D STZ
 D KAV
 N LKH,TL S LKH=""
 N SM,SM1
 F  S LKH=$O(@GLBL@("LKH",1,MLZ,LKH)) Q:LKH=""  D
 .N A S A=$G(^(LKH))
 .S STZ=$J(A,7,2)_" "_$$HBR^%L1FRM($$LKH^W4L(LKH),16)_$J(LKH,11)
 .D STZ
 .
 .I $D(@GLBL@("LKH",1,MLZ,LKH))>9 D
 ..S TL="" F  S TL=$O(@GLBL@("LKH",1,MLZ,LKH,TL)) Q:TL=""  D  S STZ="" D STZ
 ...N A S A=$G(^(TL))
 ...I A D
 ....I $$HB S STZ=" g""y "_$J(TL,2)_" ly miyelz "_$J(A,3) D STZ
 ....I '$$HB S STZ=$J(A,3)_" "_$$PCTX("COUPONSOF","S")_" "_$J(TL,2)_" NIS" D STZ
 .
 .I $D(@GLBL@("LKH",1,MLZ,LKH))<10,$$TLUSH^W4L(LKH) D  S STZ="" D STZ
 ..S TL=$$TLUSH^W4L(LKH),KMTL=$J(A/TL,0,0)
 ..I $$HB S STZ=" g""y "_$J(TL,2)_" ly miyelz "_$J(KMTL,3)_" (?)" D STZ
 ..I '$$HB S STZ=$J(KMTL,3)_" "_$$PCTX("COUPONSOF","S")_" "_$J(TL,2)_" NIS" D STZ
 Q
 ;
HB(STAM) ; 
 Q $$^%W1HB 
 ; 
PCTX(KEY,L,PRM) ;
 Q $$^W4PCTX(KEY,$G(L),$G(PRM))
 ;
BFSP(STAM) ;
 Q $J("",4)
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
