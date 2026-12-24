%L1REF(GLB) ;       [ 06.07.01  1:35 PM ] [
 K %L1REF
 N GLB1,N1,N2,N3
 S N1="" F  S N1=$O(@GLB@(N1)) Q:N1=""  D
 .I $O(@GLB@(N1,""))="" S %L1REF("^"_N1)=""
 .S N2="" F  S GLB1="^"_N1_"(""" S N2=$O(@GLB@(N1,N2)) Q:N2=""  D  S GLB1=$E(GLB1,1,$L(GLB1)-2)_")",%L1REF(GLB1)=""
 ..S N3="" F  S N3=$O(@GLB@(N1,N2,N3)) Q:N3=""  D
 ...I $D(^(N3,2)) S GLB1=GLB1_^(2)_""","""
 Q
