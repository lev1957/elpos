W4DEFMDP(MDP,NMB) ; [ 07.06.23 16:01 ] [ 20.07.15 11:48 ] [ 09.06.15 19:47 ] 
 N MP,US,US1,US2,I,J,K,OK S OK=0
 F I=1:1:$L(MDP,";") D  Q:OK
 .S MP=$P($P(MDP,";",I),":"),US=$P($P(MDP,";",I),":",2)
 .
 .S US1="" F J=1:1:$L(US,",")  D
 ..S US2=$P(US,",",J)
 ..I US2'["-" S US1=US1_US2_"," Q
 ..I $E(US2)?1N.N D  Q
 ...F K=+US2:1:$P(US2,"-",2) S US1=US1_K_","
 ..F K=$E(US2,2):1:$P(US2,"-",2) S US1=US1_$E(US2)_K_","
 .I $E(US1,$L(US1))="," S US1=$E(US1,1,$L(US1)-1)
 .
 .I $G(NMB) F J=1:1:$L(US1,",") D  I OK S MDP=MP Q
 ..S US2=$P(US1,",",J)
 ..I US2="TAW"!(US2="TAWM"),$G(HZM),$$TAKEAWAY^W4HZMST(HZM) S OK=1 Q
 ..I US2="TAW",$G(NMB),$$TAW^W4DLPK(NMB) S OK=1 Q
 ..I US2="TAWM",$G(NMB),$$TAKEAWAY^W4HZMST(HZM) S OK=1 Q
 ..I US2="TAWM",$G(NMB),'$$TAKEAWAY^W4HZMST(HZM) S OK=0 Q
 ..I US2="MO",$$^W4MSL(NMB),'$$TAKEAWAY^W4HZMST(HZM) S OK=1 Q
 ..I US2="M",$$^W4MSL(NMB) S OK=1 Q
 ..I $E(US2)="T",$E(US2,2,10),$E(US2,2,10)=NMB S OK=1 Q
 ..I $E(US2)="S",$E(US2,2,10),$E(US2,2,10)=$$SUGS^W4L(NMB) S OK=1 Q
 ..I $E(US2)="U",$E(US2,2,10),$G(@$$^W4MAIN("VRMSU")@(NMB))=$E(US2,2,10) S OK=1 Q
 .Q:OK
 .
 .I (","_US1_",")[(","_$$^W4MYDVN_",")!(US1="") S MDP=MP,OK=1 Q
 Q MDP
 
