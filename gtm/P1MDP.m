W4MDP(MDP) ;     [ 26.10.09 12:04 ] [ 20.10.09 10:27 ] [ 12.05.09 07:39 ]
 K %MDP,%MDS
 Q:$G(MDP)=""  S MDP=+MDP
 S PRINT=$$PRINT(MDP) Q:PRINT=""
 S MDPS=$$MDPS(MDP) Q:MDPS=""
 S MDPBEEP=$$BEEP(MDP)
 S MDPETEK=$$ETEK(MDP)
 G T
TV(MDPS) ;
T S %MDP("BEEP")=""
 S MDPS=+MDPS,GWPC=40
 I MDPS=1 S %MDP("B")=$C(30),%MDP("N")=$C(31),%MDP("R")=$C(18),%MDP("RL")="",%MDP("P")=$C(7),%MDP("BEEP")="",%MDP("CUT")="",(GWPC,%MDP("GWPC"))=40,%MDP("PRG")=$C(10,10,10,10,10,10),%MDP("PG")=%MDP("PRG") ; CITIZEN 3530
 I MDPS=2 S %MDP("B")=$C(14),%MDP("N")=$C(20),%MDP("R")=$C(27,52),%MDP("RL")=$C(27,53),%MDP("P")=$C(29),%MDP("BEEP")="",%MDP("CUT")="",%MDP("PRG")=$C(10,10,10,10,10,10),%MDP("PG")=%MDP("PRG"),(GWPC,%MDP("GWPC"))=22 ;-- STAR-24
 I MDPS=3 S %MDP("B")=$C(14),%MDP("N")=$C(15),%MDP("R")=$C(19),%MDP("RL")="",%MDP("P")=$C(7),%MDP("BEEP")=$C(30),%MDP("CUT")=$C(27,80,0),(GWPC,%MDP("GWPC"))=40,%MDP("PRG")=$C(10,10,10,10,10,10),%MDP("PG")=%MDP("PRG")_%MDP("CUT") ;-- CITIZEN 3540,3541
 I MDPS=4 S %MDP("B")=$C(27,87,49),%MDP("N")=$C(27,87,48),%MDP("R")="",%MDP("RL")="",%MDP("P")=$C(27,112,50,50),%MDP("CUT")=$C(27,105),(GWPC,%MDP("GWPC"))=40,%MDP("PRG")=$C(10,10,10,10,10,10),%MDP("PG")=%MDP("PRG")_%MDP("CUT") ;SENOR
 I MDPS=5 S %MDP("B")=$C(27)_"W1",%MDP("N")=$C(27)_"W0",%MDP("R")="",%MDP("RL")="",%MDP("P")="",%MDP("CUT")=$C(12),(GWPC,%MDP("GWPC"))=80,%MDP("PRG")=$C(10,10,10,10,10,10),%MDP("PG")=$C(12) ;-- CITIZEN 3540,3541 ;-- CITIZEN 90,240
 I MDPS=6 S %MDP("B")=$C(27,33,40),%MDP("N")=$C(27,33,8) D
 .S %MDP("BB")=$C(27,33,56)
 .S %MDP("R")="",%MDP("RL")=""
 .;;S %MDP("R")=$C(29,66,1), %MDP("RL")=$C(29,66,0)
 .S %MDP("P")=$C(27)_"p"_$C(0)_"14",%MDP("CUT")=$C(27)_"m"
 .S %MDP("BEEP")=$S($G(MDPBEEP):$C(27)_"p"_$C(1)_$C(64)_$C(255),1:"")
 .S (GWPC,%MDP("GWPC"))=40,%MDP("PRG")=$C(10,10,10,10,10,10)
 .S %MDP("PG")=%MDP("PRG")_%MDP("CUT") ;-- CBM 230/231
 I MDPS=7 D
 .S %MDP("R")="",%MDP("RL")="",%MDP("P")="",%MDP("CUT")=$C(12)
 .S %MDP("B")=$C(27)_"(s3B",%MDP("N")=$C(27)_"(s0B"
 .S (GWPC,%MDP("GWPC"))=80,%MDP("PRG")=$C(10,10,10,10,10,10),%MDP("PG")=$C(12)
 .S %MDP("COND")=$C(27)_"(s16H",%MDP("NOCOND")=$C(27)_"(s10H"
 I '$D(%MDP("BB")) S %MDP("BB")=$G(%MDP("B"))
 Q
PRINT(MDPN) ;
 I $G(MDPN)="" Q ""
 N ST,G D MDPI
 Q $P(ST,"\",@G@("PORT"))
MDPS(MDPN) ;
 I $G(MDPN)="" Q ""
 N ST,G D MDPI
 Q $P(ST,"\",@G@("MDPS"))
BEEP(MDPN) ;
 I $G(MDPN)="" Q ""
 N ST,G D MDPI
 Q $P(ST,"\",@G@("BEEP"))
ETEK(MDPN) ;
 I $G(MDPN)="" Q ""
 N ST,G D MDPI
 Q $P(ST,"\",@G@("ETEK"))
TEUR(MDPN) ;
 I $G(MDPN)="" Q ""
 N ST,G D MDPI
 Q $P(ST,"\",4)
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
