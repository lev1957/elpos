W4MDP(MDP) ;     [ 16.09.20 15:21 ] [ 31.05.20 14:16 ] [ 23.09.19 15:35 ] 
 K %MDP,%MDS
 Q:$G(MDP)=""  S MDP=+MDP
 S PRINT=$$PRINT(MDP) Q:PRINT=""
 S MDPS=$$MDPS(PRINT) Q:MDPS=""
 S MDPBEEP=$$BEEP(MDP)
 S MDPETEK=$$ETEK(MDP)
 G T
 ;
TV(MDPS) ;
T S %MDP("BEEP")=""
 S MDPS=+MDPS,GWPC=40
 S (%MDP("B"),%MDP("N"),%MDP("R"),%MDP("RL"),%MDP("I"),%MDP("IE"),%MDP("U"),%MDP("UE"),%MDP("P"),%MDP("BEEP"),%MDP("CUT"),%MDP("PRG"),%MDP("PG"))=""
 ;
 I MDPS=1 D  ; -- CITIZEN 3530
 .;;S %MDP("B")=$C(30),%MDP("N")=$C(31),%MDP("R")=$C(18),%MDP("RL")=""
 .S %MDP("B")=$C(27,33,41)
 .S %MDP("N")=$C(27,33,9)
 .S %MDP("R")=$C(27,114,49)
 .S %MDP("RL")=$C(27,114,48)
 .S %MDP("P")=$C(7),%MDP("BEEP")="",%MDP("CUT")=$C(10,10,10,29,86,48)
 .S (GWPC,%MDP("GWPC"))=40,%MDP("PRG")=$C(10,10,10,10,10,10)
 .S %MDP("PG")=%MDP("PRG")
 .S %MDP("U")="",%MDP("UE")=""
 .S %MDP("I")="",%MDP("IE")=""
 ;
 I MDPS=2 D  ;-- STAR-24
 .S %MDP("B")=$C(14),%MDP("N")=$C(20),%MDP("R")=$C(27,52),%MDP("RL")=$C(27,53)
 .S %MDP("P")=$C(29),%MDP("BEEP")="",%MDP("CUT")=""
 .S %MDP("PRG")=$C(10,10,10,10,10,10),%MDP("PG")=%MDP("PRG")
 .S %MDP("U")="",%MDP("UE")=""
 .S %MDP("I")="",%MDP("IE")=""
 .S (GWPC,%MDP("GWPC"))=22
 ;
 I MDPS=3 D  ;-- CITIZEN 3540,3541
 .S %MDP("B")=$C(14),%MDP("N")=$C(15),%MDP("R")=$C(19),%MDP("RL")=""
 .S %MDP("P")=$C(7),%MDP("BEEP")=$C(30),%MDP("CUT")=$C(27,80,0)
 .S (GWPC,%MDP("GWPC"))=40,%MDP("PRG")=$C(10,10,10,10,10,10)
 .S %MDP("PG")=%MDP("PRG")_%MDP("CUT")
 .S %MDP("U")="",%MDP("UE")=""
 .S %MDP("I")="",%MDP("IE")=""
 ;
 I MDPS=4 D  ; -- SENOR
 .S %MDP("B")=$C(27,87,49),%MDP("N")=$C(27,87,48)
 .S %MDP("R")="",%MDP("RL")="",%MDP("P")=$C(27,112,50,50)
 .S %MDP("CUT")=$C(27,105),(GWPC,%MDP("GWPC"))=40
 .S %MDP("PRG")=$C(10,10,10,10,10,10),%MDP("PG")=%MDP("PRG")_%MDP("CUT")
 .S %MDP("U")="",%MDP("UE")=""
 .S %MDP("I")="",%MDP("IE")=""
 ;
 I MDPS=5 D  ;-- CITIZEN 90,240
 .S %MDP("B")=$C(27)_"W1",%MDP("N")=$C(27)_"W0",%MDP("R")="",%MDP("RL")=""
 .S %MDP("P")="",%MDP("CUT")=$C(12),(GWPC,%MDP("GWPC"))=80
 .S %MDP("PRG")=$C(10,10,10,10,10,10),%MDP("PG")=$C(12)
 .S %MDP("U")="",%MDP("UE")=""
 .S %MDP("I")="",%MDP("IE")=""
 ;
 I MDPS=6!(MDPS=9) D  ; --- 9 --- LE MADBEKOT ARUHOT
 .N BIGFONT S BIGFONT=$G(@$$^W4PRM@("BIGFONT"))
 .I $D(%BIGFONT) S BIGFONT=%BIGFONT
 .D
 ..I BIGFONT=1 D BIGFONT1 Q
 ..I BIGFONT=2 D BIGFONT2 Q
 ..I BIGFONT=3 D BIGFONT3 Q
 ..D BIGFONT0 Q
 .
 .S %MDP("R")="",%MDP("RL")=""
 .S %MDP("U")=$C(27,45,50),%MDP("UE")=$C(27,45,48)
 .S %MDP("I")=$C(29,66,1),%MDP("IE")=$C(29,66,0)
 .
 .S %MDP("P")=$C(27)_"p"_$C(0)_"14",%MDP("CUT")=$C(27)_"m"
 .S %MDP("BEEP")=$S($G(MDPBEEP):$C(27)_"p"_$C(1)_$C(64)_$C(255),1:"")
 .S (GWPC,%MDP("GWPC"))=40,%MDP("PRG")=$C(10,10,10,10,10,10)
 .S %MDP("PG")=%MDP("PRG")_%MDP("CUT") ;-- CBM 230/231
 ;
 I MDPS=7 D
 .S %MDP("R")="",%MDP("RL")="",%MDP("P")="",%MDP("CUT")=$C(12)
 .S %MDP("B")=$C(27)_"(s3B",%MDP("N")=$C(27)_"(s0B"
 .S (GWPC,%MDP("GWPC"))=80,%MDP("PRG")=$C(10,10,10,10,10,10),%MDP("PG")=$C(12)
 .S %MDP("COND")=$C(27)_"(s16H",%MDP("NOCOND")=$C(27)_"(s10H"
 ;
 I MDPS=8 D
 .S %MDP("B")=$C(27,33,40)
 .S %MDP("N")=$C(27,33,8)
 .S %MDP("BB")=$C(27,33,40)
 .
 .S %MDP("R")="",%MDP("RL")=""
 .S %MDP("U")=$C(27,45,50),%MDP("UE")=$C(27,45,48)
 .S %MDP("I")=$C(29,66,1),%MDP("IE")=$C(29,66,0)
 .
 .S %MDP("P")=$C(27)_"p"_$C(0)_"14",%MDP("CUT")=$C(29,86,48)
 .S %MDP("BEEP")=$S($G(MDPBEEP):$C(27,67,3,3,2),1:"")
 .S (GWPC,%MDP("GWPC"))=40,%MDP("PRG")=$C(10,10,10,10,10,10)
 .S %MDP("PG")=%MDP("PRG")_%MDP("CUT") ;-- CBM 230/231
 ;
 I '$D(%MDP("BB")) S %MDP("BB")=$G(%MDP("B"))
 Q
 ;
 ;
BIGFONT0 ;
 S %MDP("B")=$C(27,33,40)
 S %MDP("N")=$C(27,33,8)
 S %MDP("BB")=$C(27,33,56)
 Q
 ;
BIGFONT1 ;
 S %MDP("B")=$C(27,33,41)
 S %MDP("N")=$C(27,33,8)
 S %MDP("BB")=$C(27,33,57)
 Q
 ;
BIGFONT2 ;
 S %MDP("N")=$C(27,33,8)
 N LNG S LNG="" ;;$C(27,29,116,13)
 S %MDP("B")=LNG_$C(27,33,49)
 S %MDP("BB")=LNG_$C(27,33,57)
 Q
 ;
BIGFONT3 ;
 S %MDP("B")=$C(27,33,56)
 S %MDP("N")=$C(27,33,8)
 S %MDP("BB")=$C(27,33,56)
 Q
 ;
PRINT(MDPN) ;
 I $G(MDPN)="" Q ""
 N ST,G D MDPI
 N PRN S PRN=$P($P(ST,"\",3),"-")
 S PRN=$P(PRN,":")
 S PRN=$P(PRN,",")
 S PRN=$P(PRN,";")
 I PRN="" Q 0
 Q PRN_"-"_MDPN
 ;
MDPS0(MDPN) ;
 I $G(MDPN)="" Q ""
 N ST,G D MDPI
 Q $P(ST,"\",1)
 ;
MDPS(PRINT) ;
 N (JB,%ARG,PRINT)
 N MDPS,OK S MDPS=6,OK=0
 N N S N="" F  S N=$O(@$$^W4PRM@("MDP",N)) Q:N=""  S A=$G(^(N)) D  Q:OK
 .I PRINT,+$P(A,"\",3)=+PRINT S MDPS=$P(A,"\"),OK=1
 I OK Q MDPS
 ;
 N DEV S DEV=PRINT
 I $G(DEV)="" Q $$DFLTS
 N SUG S SUG=$P($G(@$$^W4DEV@(DEV,"H")),"\",2)
 I SUG="",$P($G(@$$^W4DEV@(+DEV,"H")),"\",2) D
 .S SUG=$P($G(@$$^W4DEV@(+DEV,"H")),"\",2)
 I SUG="" Q $$DFLTS
 Q SUG
 ;
 ;
MDPS1(DEV) ;
 N MDPS S MDPS=$$MDPS(DEV)
 Q $G(@$$^W4MDPSUG@(MDPS))
 ;
DFLTS(STAM) Q 6
 ;
TEUR(MDPN) ;
 I $G(MDPN)="" Q ""
 N ST,G D MDPI
 Q $P(ST,"\",4)
 ;
BEEP(MDPN) ;
 I $G(MDPN)="" Q ""
 N ST,G D MDPI
 Q $P(ST,"\",5)
 ;
ETEK(MDPN) ;
 I $G(MDPN)="" Q ""
 N ST,G D MDPI
 Q $P(ST,"\",6)
 ;
FIRE(MDPN) ;
 I $G(MDPN)="" Q ""
 N ST,G D MDPI
 Q $P(ST,"\",7)
 ;
NIFRAD(MDPN) ;
 I $G(MDPN)="" Q ""
 N ST,G D MDPI
 I $G(@G@("NIFRAD"))="" Q ""
 Q $P(ST,"\",@G@("NIFRAD"))
 ;
MDPI ;
 S G=$$BG^W4SCR_"""P1MDP"",""G"",""NAME"")"
 S ST=$G(@$$^W4PRM@("MDP",MDPN))
 Q
 ;
HZ(MDP) ; 
 K %MDP,%MDS
 Q:$G(MDP)=""  S MDP=+MDP
 S PRINT=$$PRINT(MDP) Q:PRINT=""
 S MDPS=$$MDPS0(MDP) Q:MDPS=""
 S MDPBEEP=$$BEEP(MDP)
 S MDPETEK=$$ETEK(MDP)
 G T
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
