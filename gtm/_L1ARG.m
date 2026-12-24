%L1ARG(ST) ; [ 27.08.14 11:22 ] [
 K %ARG
 F J=1:1:$L(ST,"&") D
 .S IND=$P($P(ST,"&",J),"=") Q:IND=""
 .S VL=$P($P(ST,"&",J),"=",2)
 .I IND="JB" S JB=VL Q
 .S %ARG(IND)=VL
 Q
