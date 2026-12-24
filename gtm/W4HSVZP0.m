W4HSVZP(TN,SH1,H1,SH2,H2,SZ1,Z1,SZ2,Z2,TD1,TD2,DAT1,DAT2,TXT,TZ,HBMAS) ; [ 14.12.25 08:21 ] [ 04.12.25 13:04 ] [ 03.12.25 15:41 ] 
 ;;W "TXT="_TXT_" TD1="_TD1_"  TD2="_TD2_"  SH1="_SH1_"  SH2="_SH2,!
 I '(SH1+SH2)&'(SZ1+SZ2) Q
 ;
 I $G(@$$^W4PRM@("HSVOLD")),TD2'=0 D  ; -- 15/12/21
 .N TD S TD=TD1,TD1=TD2,TD2=TD
 ;
 N I F I="H1","H2","Z1","Z2" I $TR(@I," ","")=0 S @I=""
 ;
 I DAT1["/"!(DAT1[".") S DAT1=$TR($$^%L1DC(DAT1,1),"/.","")
 I DAT2["/"!(DAT2[".") S DAT2=$TR($$^%L1DC(DAT2,1),"/.","")
 I DAT1?8N S DAT1=$E(DAT1,1,4)_$E(DAT1,7,8)
 I DAT2?8N S DAT2=$E(DAT2,1,4)_$E(DAT2,7,8)
 ;
 I $$NEWHSV^W4PRM D  G MI
 .S ST=$TR($J(TN,3),TS0,TSS)_$$HBR^%L1FRM(TD1,9)
 .S ST=ST_$$HBR^%L1FRM(TD2,9)_DAT1_DAT2
 .S ST=ST_$J("",8) ; -- CODE TAMHIR ??
 .S ST=ST_$J("NIS",5) ; -- ??
 .S ST=ST_$TR($$HBR^%L1FRM(TXT,250),TS0,TSS)
 .S ST=ST_$J($TR(H1,TS0,TSS),15)_$J($TR(H2,TS0,TSS),15)
 .S ST=ST_$J($TR(Z1,TS0,TSS),15)_$J($TR(Z2,TS0,TSS),15)
 .S ST=ST_$J(SH1,12,2)_$J(SH2,12,2)_$J(SZ1,12,2)_$J(SZ2,12,2)
 .S ST=ST_$J(0,12,2)_$J(0,12,2)_$J(0,12,2)_$J(0,12,2) ; HOVA & ZHIUT BE MATBEA ZAR
 .S ST=ST_$J("",10)_"000000000"; -- TAARIH 3 & ASMAHTA 3
 .S ST=ST_$J(0,13,3)
 .S ST=ST_$J("",50) ; -- FILE ???
 .S ST=ST_$J("",50) ; -- HEAROT NOSAFOT
 .S ST=ST_$J("",50) ; -- HEAROT NOSAFOT2
 .S ST=ST_$J("",9) ; -- SNJF
 .I $G(TZ)="" S TZ="000000000"
 .S ST=ST_$J($G(TZ),9) ; -- ESEK MURSHE
 .S ST=ST_$J("0",9) ; -- ASM 4
 .S ST=ST_$J("0",9) ; -- ASM 5
 .S ST=ST_$J("",10) ; -- DAT 4
 .S ST=ST_$J("",10) ; -- DAT 5
 .S ST=ST_$J($G(HBMAS),250) ; -- MISPAR HAKZAA
 .D S2
 ;
 ;
 I $$^W4HSV180 D  ; --------- 180
 .S ST=$TR($J(TN,3),TS0,TSS)_$$HBR^%L1FRM(TD1,5)_DAT1
 .S ST=ST_$$HBR^%L1FRM(TD2,5)_DAT2
 .S ST=ST_"  $ "_$TR($$HBR^%L1FRM(TXT,21),TS0,TSS)
 .S ST=ST_$J($TR(H1,TS0,TSS),8)_$J($TR(H2,TS0,TSS),8)
 .S ST=ST_$J($TR(Z1,TS0,TSS),8)_$J($TR(Z2,TS0,TSS),8)
 .S ST=ST_$J(SH1,12,2)_$J(SH2,12,2)_$J(SZ1,12,2)_$J(SZ2,12,2)
 .S ST=ST_$J(0,12,2)_$J(0,12,2)_$J(0,12,2)_$J(0,12,2)
 .D S2
 ;
 I $$^W4HSV90 D  G MI ; ----- 90
 .I SH1,H1'?.P D ST90(H1,SH1,"H") D S2
 .I SH2,H2'?.P D ST90(H2,SH2,"H") D S2
 .I SZ1,Z1'?.P D ST90(Z1,SZ1,"Z") D S2
 .I SZ2,Z2'?.P D ST90(Z2,SZ2,"Z") D S2
 ;
MI I '$$^W4HSV180 G END
 ;---------------------------- ERRORS PROTOCOL --------------
 ;
 S IND=$O(@$$^W4MAIN("S222")@(99999),-1)
 S IND=$J(IND,3)
 I (H1=""!(H1=0))&(H2=""!(H2=0)) D
 .D S1(" daeg oeayg xqeg : "_IND_" dxey")
 ;
 I (Z1=""!(Z1=0))&(Z2=""!(Z2=0)) D
 .D S1(" zekf oeayg xqeg : "_IND_" dxey")
 ;
 I (SH1+SH2)'=(SZ1+SZ2) D
 .D S1(" ( "_$J(SZ1+SZ2,2,2)_" ) zekf k""dq deey `l ( "_$J(SH1+SH2,2,2)_" ) daeg k""dq : "_IND_" dxey")
 ;
 I SH1&SZ1&SZ2!(SH1&SH2&SZ1),TN?.P D
 .D S1(" drpez cew xqeg : "_IND_" dxey")
 ;
END Q
 ;
 ;
ST90(HS,SH,PR) ;
 S HS=$TR(HS,TS0,TSS)
 S ST=$S(PR="H":$J(HS,8),1:$J("",8))_$S(PR="Z":$J(HS,8),1:$J("",8))
 S ST=ST_$$HBR^%L1FRM(TD1,5)_DAT1_$$HBR^%L1FRM(TD2,5)_DAT2
 S ST=ST_$J(SH,12,2)_"  $ "
 S ST=ST_$TR($$HBR^%L1FRM(TXT,21),TS0,TSS)_$J(0,12,2)_" "
 Q
 ;
S1(TXT)
 N IND S IND=$O(@$$^W4MAIN("TMPS111")@(99999),-1)+1
 S @$$^W4MAIN("TMPS111")@(IND)=$J(TXT,78)
 Q
 ;
S2 ;
 N IND
 S IND=$O(@$$^W4MAIN("S222")@(99999),-1)+1
 S @$$^W4MAIN("S222")@(IND)=ST
 Q
 
 
 
 
 
 
 
 
 
 
