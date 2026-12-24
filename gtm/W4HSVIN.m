W4HSVIN ; --> HSB(),TN(),PATH,FILE,MRK   [ 16.09.25 11:03 ] [ 04.02.25 11:40 ] [ 03.02.25 16:20 ] 
 N I,N
 D ^%L1TS ;;K @$$^W4MAIN("TMPS111"),@$$^W4MAIN("S222") ; -- 04/02/25 -> COMMENT
 S REG=$$^W4HSVREG
 S MRK=+$G(^MERKAZ)
 ;
 S HSB("F")=$G(@$$^W4PL@("HSV","MZMK"))
 I $G(@$$^W4PL@("MATB")) D
 .S N="" F  S N=$O(@$$^W4GL("P1SUGM")@(N)) Q:N=""  I N?1N.N D
 ..S HSB("F",N)=$G(@$$^W4PL@("HSV","MTB",N))
 ;
 S HSB("GO")=$G(@$$^W4PL@("HSV","CHKK"))
 S HSB("G")=HSB("GO")
 S HSB("GB")=$G(@$$^W4PL@("HSV","CHKKM"))
 ;;S:'$G(HSB("GM")) HSB("GM")=HSB("G")
 S HSB("I")=$G(@$$^W4PL@("HSV","ISR")) ;
 S HSB("J")=$G(@$$^W4PL@("HSV","VISA")) ;
 S HSB("K")=$G(@$$^W4PL@("HSV","DINERS")) ;
 S HSB("L")=$G(@$$^W4PL@("HSV","AMEXP")) ;
 S HSB("M")=$G(@$$^W4PL@("HSV","JCB")) ;
 S HSB("N")=$G(@$$^W4PL@("HSV","ALPHA")) ;
 S HSB("O")=$G(@$$^W4PL@("HSV","KK")) ;
 S HSB("Q")=$G(@$$^W4PL@("HSV","FI")) ;
 S HSB("T")=$G(@$$^W4PL@("HSV","TIP")) ;
 S HSB("Z")=$G(@$$^W4PL@("HSV","Z")) ;
 ;
 S HSB("IK")=$G(@$$^W4PL@("HSV","ISRK")) ;
 S HSB("JK")=$G(@$$^W4PL@("HSV","VISAK")) ;
 S HSB("KK")=$G(@$$^W4PL@("HSV","DINERSK")) ;
 S HSB("LK")=$G(@$$^W4PL@("HSV","AMEXPK")) ;
 S HSB("MK")=$G(@$$^W4PL@("HSV","JCBK")) ;
 S HSB("NK")=$G(@$$^W4PL@("HSV","ALPHAK")) ;
 S HSB("OK")=$G(@$$^W4PL@("HSV","KKK")) ;
 S HSB("QK")=$G(@$$^W4PL@("HSV","FIK")) ;
 S HSB("ZK")=$G(@$$^W4PL@("HSV","ZK")) ;
 ;
 S HSB("KN")=$G(@$$^W4PL@("HSV","HKNIJOT"))
 S HSB("MAMKN")=$G(@$$^W4PL@("HSV","MAMT"))
 S HSB("MH")=$G(@$$^W4PL@("HSV","HMHIROT"))
 S HSB("MAMMH")=$G(@$$^W4PL@("HSV","MAMI"))
 S HSB("NOMAM")=$G(@$$^W4PL@("HSV","NOMAM"))
 S HSB("ZC")=$G(@$$^W4PL@("HSV","HZICMH"))
 S HSB("MAMZC")=$G(@$$^W4PL@("HSV","HZICMHM"))
 S HSB("MKR")=$G(@$$^W4PL@("HSV","HNKMM"))
 ;
 S HSB("KUPA")=$G(@$$^W4PL@("HSV","KUPA"))
 S HSB("BANK")=$G(@$$^W4PL@("HSV","BANK"))
 ;
 K TN
 F I="HMK","HML","HMZ","CB","HMS","HMSB","TSH","HFMZ","HFTP","HFCH","HFIJ","HFVJ","HFDJ","HFAEJ","HFJCJ","HFALJ","HFIA","HFVA","HFDA","HFAEA","HFJCA","HFALA","HFZ" D
 .S TN(I)=$G(@$$^W4PL@("HSV","TN",I))
 ;
 S PATH=$G(@$$^W4PL@("HSV","PATH"))
 I $L(PATH),$E(PATH,$L(PATH))'="/" S PATH=PATH_"/"
 ;
 N DOP S DOP=$S($G(REG)=2:"",1:$G(REG))
 S DOP=DOP_"-"_$S($G(REG)=2:DAT,1:$E(DAT,3,6))
 ;
 S FILE=PATH_"H"_DOP
 ;
 I '$G(MRK) S GLBL=$$^W4GL("TOT")_"(DAT)"
 I $G(MRK) S GLBL=$$^W4GL("TOT")_"(DAT,MRK)"
 I $$HSVZ^W4PRM S GLBL=$$^W4GL("Z1")_"(DAT,NP)"
 Q
 
 
 
 
 
 
 
 
 
