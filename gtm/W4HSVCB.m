W4HSVCB ;              [ 15.12.25 02:39 ] [ 04.12.25 13:03 ] [ 16.09.25 10:58 ] 
 ;  INPUT : DAT
 ;------------------ KABALOT MI- LAKOHOT MI- K ------------------------------
CB(VT) ;
 Q:$D(HFK)  ; -- FROM ^W4HSVFK
 I VT="F" D ZAP(TN("CB"),SUM,HSB("F"),0,0,SUM,NHSB,0,0,TD,0,DAT1,DAT1,"onefn "_TD_" dlaw")
 I VT="GM",$D(HSB("GM")),SUM S:'$G(DATPR) DATPR=DAT1 D ZAP(TN("CB"),SUM,HSB("GM"),0,0,SUM,NHSB,0,0,TD,0,DAT1,$J($TR(DATPR,"./",""),6),"onefn wiy "_TD_" dlaw")
 I VT="G"!(VT="GO") S:'$G(DATPR) DATPR=DAT1 D ZAP(TN("CB"),SUM,HSB("G"),0,0,SUM,NHSB,0,0,TD,0,DAT1,$J($TR(DATPR,"./",""),6),"iegc wiy "_TD_" dlaw")
 I VT="B" D ZAP(TN("CB"),SUM,HSB("BANK"),0,0,SUM,NHSB,0,0,TD,0,DAT1,$J($TR(DATPR,"./",""),6),"zi`wpa dxard "_TD_" dlaw")
 I VT="I" D ZAP(TN("CB"),SUM,HSB("IK"),0,0,SUM,NHSB,0,0,TD,0,DAT1,DAT1,"hxk`xyi "_TD_" dlaw")
 I VT="J" D ZAP(TN("CB"),SUM,HSB("JK"),0,0,SUM,NHSB,0,0,TD,0,DAT1,DAT1,"dfie "_TD_" dlaw")
 I VT="K" D ZAP(TN("CB"),SUM,HSB("KK"),0,0,SUM,NHSB,0,0,TD,0,DAT1,DAT1,"qxpiic "_TD_" dlaw")
 I VT="L" D ZAP(TN("CB"),SUM,HSB("LK"),0,0,SUM,NHSB,0,0,TD,0,DAT1,DAT1,"AM.EXP "_TD_" dlaw")
 I VT="M" D ZAP(TN("CB"),SUM,HSB("MK"),0,0,SUM,NHSB,0,0,TD,0,DAT1,DAT1,"JCB "_TD_" dlaw")
 I VT="N" D ZAP(TN("CB"),SUM,HSB("NK"),0,0,SUM,NHSB,0,0,TD,0,DAT1,DAT1,"ine`l "_TD_" dlaw")
 I VT="O" D ZAP(TN("CB"),SUM,HSB("KK"),0,0,SUM,NHSB,0,0,TD,0,DAT1,DAT1,"mewcx`w "_TD_" dlaw")
 I VT="MK" D ZAP(TN("CB"),SUM,HSB("MKR"),0,0,SUM,NHSB,0,0,TD,0,DAT1,DAT1,"xewn qn iekip")
 I VT="Q" D ZAP(TN("CB"),SUM,HSB("FI"),0,0,SUM,NHSB,0,0,TD,0,DAT1,DAT1,"tipihi "_TD_" dlaw")
 Q
 ;
HBCB ;
 ;------------------------ HESHBONIOT MAS & KABALOT -----------
 ;^HSV(DAT,KUP,LKH,SUGDOC-CABN-SUGPL)=SUMPL
 ;          N   N1 SUGTD   TD    VT    VL
 ;-----------------------------------------
 N N,N1,N2,TD,SUGTD,VT,VL,DATPR,SUM,SUM1,SUM2,NHSB
 ;
 N HSVGL S HSVGL=$$^W4GL("HSV")
 ;
 S N="" F  S N=$O(@HSVGL@(DAT,N)) Q:N=""  D
 .S N1="" F  S N1=$O(@HSVGL@(DAT,N,N1)) Q:N1=""  D
 ..S N2="" F  S N2=$O(@HSVGL@(DAT,N,N1,N2)) Q:N2=""  D
 ...S (TD,TD0)=$P(N2,"-",2),SUGTD=$P(N2,"-",1)
 ...S VT=$P(N2,"-",3),DATPR=$P(N2,"-",4) ; --- CABALOT
 ...
 ...S VL=$G(@HSVGL@(DAT,N,N1,N2))
 ...S SUM=+VL,SUM1=SUM-$P(VL,"\",2),SUM2=$P(VL,"\",2)
 ...
 ...I $L(TD)>5,'$$NEWHSV^W4PRM S TD=$E(TD,$L(TD)-4,$L(TD))
 ...I $L(TD)>9,$$NEWHSV^W4PRM S TD=$E(TD,$L(TD)-8,$L(TD))
 ...
 ...S NHSB=$$DEFNHSB(N1)
 ...
 ...;;I $G(@$$^W4PL@("SNIF"))>1 D
 ....S TD=@$$^W4PL@("SNIF")_$TR($J($E(TD,$L(TD)-3,100),4)," ",0)
 ...
 ...I SUGTD="H"!(SUGTD="HBZ") D  ;------------------ HESBONIT MAS
 ....N TZ,HBMAS
 ....S TZ=$$TZ^W4L(N1)
 ....S HBMAS="" I SUGTD="H",$G(TD0) S HBMAS=$$GETNOM9^W4HBMAS(TD0,"H")
 ....I SUGTD="HBZ",$G(TD0) S HBMAS=$$GETNOM9^W4HBMAS(TD0,"TZ")
 ....
 ....I 'GMAM D  Q
 .....D:SUGTD="HBZ" SWAP
 .....D ZAP(TN("HML"),SUM,NHSB,0,0,SUM,HSB("MH"),0,0,TD,0,DAT1,DAT1,TD_" oeayg",TZ,HBMAS)
 ....;
 ....I $G(@$$^W4PL@("USER"))="MAFINS" D  Q
 .....I 'SUM2 D  Q
 ......I SUGTD="HBZ" D ZAP("ftd",SUM1,90015,0,0,SUM,NHSB,0,0,TD,0,DAT1,DAT1,TD_"iekif zipeayg") Q
 ......D ZAP("td",SUM,NHSB,0,0,SUM,90015,0,0,TD,0,DAT1,DAT1,TD_" n""rn `ll zipeayg")
 .....I SUGTD="H" D ZAP("akd",SUM,NHSB,0,0,SUM1,90011,SUM2,HSB("MAMMH"),TD,0,DAT1,DAT1,TD_" qn zipeayg")
 .....;;I SUGTD="HBZ" D ZAP("fkd",SUM,NHSB,0,0,SUM1,90012,SUM2,HSB("MAMMH"),TD,0,DAT1,DAT1,TD_"iekif qn zipeayg")
 .....I SUGTD="HBZ" D ZAP("fkd",SUM1,90012,SUM2,HSB("MAMMH"),SUM,NHSB,0,0,TD,0,DAT1,DAT1,TD_"iekif qn zipeayg")
 ....;
 ....I HSB("MH")="" S SUM1=0
 ....I HSB("MAMMH")="" S SUM2=0
 ....
 ....I SUGTD="H" D
 .....I '$$NOMAM^W4PRM D  Q
 ......D ZAP(TN("HML"),SUM,NHSB,0,0,SUM1,HSB("MH"),SUM2,HSB("MAMMH"),TD,0,DAT1,DAT1,TD_" qn zipeayg",TZ,HBMAS)
 .....
 .....N SUMMAM S SUMMAM=$J(SUM2*(100+GMAM)/GMAM,2,2)
 .....D ZAP(TN("HML"),SUMMAM,NHSB,0,0,SUMMAM-SUM2,HSB("MH"),SUM2,HSB("MAMMH"),TD,0,DAT1,DAT1," nrn tk wlg "_TD_" qn yg",TZ,HBMAS)
 .....D ZAP("",SUM-SUMMAM,NHSB,0,0,SUM-SUMMAM,HSB("NOMAM"),0,"",TD,0,DAT1,DAT1," nrn ht wlg "_TD_" qn yg",TZ,HBMAS)
 ....
 ....I SUGTD="HBZ" D
 .....D SWAP
 .....I '$G(@$$^W4PRM@("HSVZC")) D
 ......D ZAP(TN("HMZ"),SUM,NHSB,0,0,SUM1,HSB("ZC"),SUM2,HSB("MAMZC"),TD,0,DAT1,DAT1,TD_" iekif qn zipeayg",TZ,HBMAS)
 .....I $G(@$$^W4PRM@("HSVZC")) D
 ......D ZAP(TN("HMZ"),SUM1,NHSB,SUM2,HSB("MAMMH"),SUM,HSB("ZC"),0,0,TD,0,DAT1,DAT1,TD_" iekif qn zipeayg",TZ,HBMAS)
 ...
 ...I SUGTD="D" D CB(VT) ;---------- KABALA
 Q
 ;
 ;
ZAP(TN,SH1,H1,SH2,H2,SZ1,Z1,SZ2,Z2,TD1,TD2,DAT1,DAT2,TXT,TZ,HBMAS) ;--> TD1,TD2 --> TD2,TD1 *** LEV 05/12/15
 D ^W4HSVZP(TN,SH1,H1,SH2,H2,SZ1,Z1,SZ2,Z2,TD1,TD2,DAT1,DAT2,TXT,$G(TZ),$G(HBMAS)) ;
 Q
 ;
DEFNHSB(N) ;
 N NHSB
 S NHSB=$P($G(^LKH(N,1)),"*",1)
 I NHSB S NHSB=+NHSB
 I $$DELIS^W4PRM Q 20001  ; --14/05/25
 I NHSB?.P!(NHSB=0) S NHSB=N
 I $L(NHSB)>8 S NHSB="9"_$E(NHSB,$L(NHSB)-6,255)
 Q NHSB
 ;
SWAP ;
 I SUGTD="HBZ",HSB("MH")=HSB("ZC"),SUM>0 D
 .S SUM=-SUM,SUM1=-SUM1,SUM2=-SUM2
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
