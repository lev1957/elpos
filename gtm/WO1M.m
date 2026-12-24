WO1M(JB,MEDAT,ADDAT,TO) ; [ 21.07.25 14:05 ] [ 29.12.24 12:10 ] [ 15.03.15 14:04 ] 
 N (JB,%ARG,%REM,MEDAT,ADDAT,TO)
 N $ZT S $ZT="S zr=$R X ^ZT  ZG "_$ZL_":SVER^%L1X"
 ;
 S %L1D1=$$^%L1DC(MEDAT,3)
 S %L1D2=$$^%L1DC(ADDAT,3)
 ;
 D PUT^%W1PRM("W4OPF",0)
 ;
 D INIT ; -->HP
 ;
 S @$$^WOG@("TO")=$G(TO)
 S @$$^WOG@("DT1")=%L1D1
 S @$$^WOG@("DT2")=%L1D2
 S @$$^WOG@("DTBG")=+$H
 S @$$^WOG@("TMBG")=$$T^%L1TIME($P($H,",",2))
 ;
 D CRDIR(HP)
 S RN=$$RN
 ;
 ;;W "<br /><br />",!
 ;;W "<div align=""center"">"_$$^%W1DICT("WAIT")_"</div>",!
 ;
 I $G(TO)="W" U 0 W "<OpenFormatContent>",!
 D ^WO1A
 I '$$^W4LKH D ^WO1HZ
 D ^WO1HBK
 D ^WO1TM
 D ^WO1CB
 D ^WO1HB
 ;
 D ^WO1MPRT
 D ^WO1LKH
 ;
 ;-----------------------
 D ^WO1Z
 D OUTIN
 I $G(TO)="W" W "</OpenFormatContent>",!
 ;;I $G(TO)'="W" H 2 D ^WO1REP
END D PUT^%W1PRM("W4OPF",1)
 K @$$^W4GL("WO1FLAG")
 Q
 ;
 ;
CRDIR(HP)
 S WO1DIR0=$G(@$$^WOG@("DIR0"),"/tmp/")
 S WO1DIR="OPENFRMT/"_$TR($E($J(HP,8),1,8)," ",0)_"."_$ZD($H,"YY")_"/"_$ZD($H,"MMDD2460")_"/"
 ;
 I $$^%L1ZOS(10,WO1DIR0_WO1DIR)<0 D
 .ZSY "mkdir -p "_WO1DIR0_WO1DIR
 .;;ZSY "sudo mkdir -p -m 77 "_WO1DIR0_WO1DIR
 .S @$$^WO@("ZSY")=$ZSY
 ;
 S @$$^WOG@("DIR")=WO1DIR
 Q
 ;
RN(STAM) Q $$RN^WO1P
 ;
INIT ;
 ;
 S @$$^W4GL("WO1FLAG")=$G(%REM)
 K @$$^WOG
 K @$$^WO
 K @$$^W4GL("WO1LKH")
 K @$$^W4GL("WO1PAR")
 ;
 N MSD S MSD=$$GET^%W1PRM("MSD")
 ;
 S (@$$^WOG@("HP"),HP)=$$GETHP
 S @$$^WOG@("DIR0")=$$WEBL^W3MAIN_+MSD_"/"
 S @$$^WOG@("DIRW")=$$WEB^W3MAIN_+MSD_"/"
 Q
 ;
GETHP(STAM) ;
 Q $$HP^WO1P
 ;
CRFLDAT ;
 D CRGLFLD
 S VM="" F  S VM=$O(@$$^WOGV@(VM)) Q:VM=""  D
 .S ST=$G(^(VM)) Q:ST=""
 .D CRVMFLD(ST)
 Q
CRGLFLD ;
 D ^WO1GLFLD
 Q
CRVMFLD(ST)
 Q
OUTIN ;
 D ^WO1INI
 Q
 
 
 
 
 
 
 
