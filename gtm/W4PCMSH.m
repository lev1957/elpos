W4PCMSH ;   [ 18.08.21 12:18 ] [ 09.03.20 09:41 ] [ 18.09.17 12:50 ] 
 N (JB,%REM,%ARG,DAT,P1X,DOCH,DISP,SGIRATJOM,MEK)
 D PUT^%W3DEB("W4PCMSH","P1X=P1X&DOCH=DOCH&DISP=DISP")
 I $G(P1X),P1X>1,P1X<5 Q  ;-- DOCH KASPI BILVAD
 Q:$G(DOCH)=""
 N DOCH1 S DOCH1=DOCH N DOCH S DOCH=$S(DOCH1="Y":"X",1:DOCH1)
 ;;I '$G(@$$^W4PRM@(DOCH,"HZM")),'$G(@$$^W4PRM@(DOCH,"HSB")),'$G(@$$^W4PRM@(DOCH,"TSH")) Q
 D ^W4IN,^W4MDPPC,^%L1TS
 S GLBL=$S('MRK:$$^W4GL("TOT")_"(DAT)",1:$$^W4GL("TOT")_"(DAT,MRK)")
 I $D(SGIRATJOM),DOCH="Z" S GLBL=$$^W4GL("Z1")_"(DAT,NZ)" I MEK="" S NZ=$G(@$$^W4GL("Z"))+1
 S (SPDN,SBTL,SSHER,SHNH,SSOAD,SHZM,STIP)=0
 S (SSHERHB,SHNHHB,SZICHB,SPDNHB,SBTLHB,SHSB)=0
 S (SHERHB,HNHHB,ZICHB,PDNHB,BTLHB,HSB)=0
 S STZ="" D STZ
 I '$G(DISP) S STZ=$J("",10)_%MDP("B")_$S(DOCH1="Z":"- Z - ",DOCH1="Y":"- Y -",1:"- X -")_%MDP("N") D STZ
 S %TIM=$ZD($H,"24:60") S STZ=%TIM_" "_$$^%L1DC($H,1)_" xewn zwtd jix`z" D STZ
 S STZ="" D STZ
 S SM1=10
 S STZ=$$^%L1DC(DAT,1)_" - l migily g""ec " D STZ
 D KAV
 S SM1=6
 F I=1:1 Q:'$D(@$$^W4MAIN("TEMP")@(I))  D
 .S ST=^(I)
 .D PRS^%L1FRM(ST,"PSL\NAME\PDN\SHER\BTL\HNH\HZM\TIP\ZIC\PDNHB","\")
 .I $G(P1X("PSL")),+$G(P1X("PSL"))'=+PSL Q
 .I 'PSL Q
 .S SBTL=SBTL+BTL,SSHER=SSHER+SHER,SHNH=SHNH+HNH,SHZM=SHZM+HZM
 .S SM1=1,STZ=$G(%MDP("B"))_$$HBR^%L1FRM(NAME,12)_" "_$J(PSL,5)_$G(%MDP("N")) D STZ K SM1
 .;
 .I $G(@$$^W4PRM@(DOCH,"HZM"))!$G(P1X("PSL")) D
 ..S SM1=9
 ..S STZ="      zepnfd itl g""ec " D STZ
 ..D KAV
 ..S STZ=$J(PDN,8,2)_" : melyzl" D STZ S SPDN=SPDN+PDN
 ..S STZ=$J(BTL,8,2)_" : milehia" D STZ
 ..S STZ=$J(HNH,8,2)_" : zegpd" D STZ
 ..S STZ=$J(SHER,8,2)_" : gelyn inc" D STZ
 ..I '$$TIPNO^W4TIPPD($$^%L1DC($G(DAT),1)) S STZ=$J(TIP,8,2)_" : "_$$TIPPS^W4TOT("") D STZ
 ..S STZ=$J(ZIC,8,2)_" : miiekif" D STZ
 ..;;S STZ=$J(PDN+BTL+HNH+ZIC-SHER,8,2)_" : ehexa k""dq" D STZ
 ..S STZ="" D STZ
 ..S STZ=$J(HZM,8)_" : zepnfd zenk" D STZ
 ..S STZ="" D STZ
 .;
 .I $G(@$$^W4PRM@(DOCH,"HSB"))!$G(P1X("PSL")) D
 ..N PDNHB,SHERHB,BTLHB,HNHHB
 ..S STZ="   zeipeayg itl g""ec " D STZ
 ..D KAV S CHSB=0
 ..N DD S DD=$$^%L1DC(DAT,4) S N=""
 ..F  S N=$O(@$$^W4GL("P1HBI")@(DD,N)) Q:N=""  I N>0,$G(^(N)) S HZ=+$G(@$$^W4GL("P1HB")@(N)) I HZ>0 S ML=$P($G(@$$^W4ORD@(HZ,"TM")),"\") I +ML=+PSL S CHSB=CHSB+1 S:$G(@$$^W4GL("P1HBI")@(DD,N))="^" CHSB=0
 ..F  S N=$O(@$$^W4GL("P1HB2I")@(DD,N)) Q:N=""  I N>0,$G(^(N)) S HZ=+$G(@$$^W4GL("P1HB2")@(N)) I HZ>0 S ML=$P($G(@$$^W4GL("P1HZ")@(HZ,"TM")),"\") I +ML=+PSL S CHSB=CHSB+1 ;; S:$G(@$$^W4GL("P1HB2I")@(DD,N))="^" CHSB=0
 ..S PDNHB=0 F II="F","G","V","Z" S PDNHB=PDNHB+$G(@GLBL@(II,1,PSL))
 ..I '$G(@$$^W4PRM@("TOTNA")) S PDNHB=PDNHB+$G(@GLBL@("H",1,PSL))
 ..I '$$^W4TIPMIN S PDNHB=PDNHB-$G(@GLBL@("T",1,PSL))
 ..S SHERHB=$G(@GLBL@("DMSH",1,PSL))
 ..S BTLHB=$G(@GLBL@("BIT",1,PSL))
 ..S HNHHB=$G(@GLBL@("MIN",1,PSL))+$G(@GLBL@("MIN2",1,PSL))
 ..S STZ=$J(PDNHB,8,2)_" : ehp mileawz" D STZ S SPDNHB=SPDNHB+PDNHB
 ..S STZ=$J(SHERHB,8,2)_" : gelyn inc" D STZ S SSHERHB=SSHERHB+SHERHB
 ..S STZ=$J(BTLHB,8,2)_" : milehia" D STZ S SBTLHB=SBTLHB+BTLHB
 ..S STZ=$J(HNHHB,8,2)_" : zegpd" D STZ S SHNHHB=SHNHHB+HNHHB
 ..I '$$TIPNO^W4TIPPD($$^%L1DC($G(DAT),1)) S STZ=$J(TIP,8,2)_" : "_$$TIPPS^W4TOT("") D STZ S STIP=STIP+TIP
 ..S STZ=$J(ZIC,8,2)_" : miiekif" D STZ
 ..S STZ="" D STZ
 ..S STZ=$J(CHSB,8)_" : zeipeayg zenk" D STZ S SHSB=SHSB+CHSB
 ..S STZ="" D STZ
 .;
 .I $G(@$$^W4PRM@(DOCH,"TSH"))!$G(P1X("PSL")) D
 ..S STZ=" melyz irvn` itl g""ec " D STZ
 ..D KAV
 ..S STZ=$J($G(@GLBL@("F",1,PSL)),8,2)_" : onefn" D STZ
 ..I $$^W4TIPMIN S STZ=$J($G(@GLBL@("T",1,PSL)),8,2)_" :"_$$TIPPS^W4TOT("") D STZ
 ..S STZ=$J($G(@GLBL@("G",1,PSL)),8,2)_" :  wiy" D STZ
 ..S STZ=$J($G(@GLBL@("Z",1,PSL)),8,2)_" : yelz" D STZ
 ..S STZ=$J($G(@GLBL@("V",1,PSL)),8,2)_" :  `""k "_$J($G(@GLBL@("V#",1,PSL)),3,0) D STZ
 ..S STZ=$J($G(@GLBL@("H",1,PSL)),8,2)_" : dtwd "_$J($G(@GLBL@("H#",1,PSL)),3,0) D STZ
 ..S STZ="" D STZ
 ..N SUMMH S SUMMH=$G(@GLBL@("F",1,PSL))+$G(@GLBL@("G",1,PSL))+$G(@GLBL@("Z",1,PSL))+$G(@GLBL@("V",1,PSL))+$G(@GLBL@("H",1,PSL))-$S('$$^W4TIPPD($$^%L1DC($G(DAT),1)):$G(@GLBL@("T",1,PSL)),1:"")
 ..S STZ=$J(SUMMH,8,2)_" : zexikn k""dq" D STZ
 ..I $G(@$$^W4PRM@("TOTNA")) S STZ=$J(SUMMH-$G(@GLBL@("H",1,PSL)),8,2)_" : ehp oeict k""dq" D STZ
 ..S STZ="" D STZ
 ..I $$TIPMIN^W4TIPPD($$^%L1DC($G(DAT),1)) D
 ...S STZ=$J($G(@GLBL@("T",1,PSL)),8,2)_" : "_$$TIPPS^W4TOT("") D STZ
 ..S STZ="" D STZ
 .I $G(@$$^W4PRM@(DOCH,"LKH")) D LKH^W4PCMLZ(PSL)
 ;
 S STZ="" D STZ
 I $G(@$$^W4PRM@(DOCH,"HZM")),'$D(P1X("PSL")) D
 .S STZ=" :  zepnfd itl k""dq" D STZ
 .D KAV
 .S STZ=$J(SHZM,8)_" : zepnfd zenk" D STZ
 .S STZ=$J(SPDN,8,2)_" : melyzl k""dq" D STZ
 .S STZ=$J(SSHER,8,2)_" : gelyn inc k""dq" D STZ
 .S STZ=$J(SHNH,8,2)_" : zegpd k""dq" D STZ
 .S STZ=$J(SBTL,8,2)_" : milehia k""dq" D STZ
 .S STZ="" D STZ K SM1
 ;
 I $G(@$$^W4PRM@(DOCH,"HSB")),'$D(P1X("PSL")) D
 .S STZ=" : zeipeayg itl k""dq" D STZ
 .D KAV
 .S STZ=$J(SHSB,8)_" : zeipeayg zenk" D STZ
 .S STZ=$J(SPDNHB,8,2)_" : mley k""dq" D STZ
 .S STZ=$J(SSHERHB,8,2)_" : zexy inc k""dq" D STZ
 .S STZ=$J(SHNHHB,8,2)_" : zegpd k""dq" D STZ
 .S STZ=$J(SBTLHB,8,2)_" : milehia k""dq" D STZ
 .I '$$TIPNO^W4TIPPD($$^%L1DC($G(DAT),1)) D
 ..S STZ=$J(STIP,8,2)_" : "_$$TIPPS^W4TOT("")_" k""dq" D STZ
 Q
 ;
STZ ;
 D ^W4PCST(STZ,DISP)
 Q
KAV S STZ=$J("",6)_$TR($J("",23)," ","-") D STZ Q
 
 
 
 
 
