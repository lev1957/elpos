%L1SCA ; [ 15.03.19 11:21 ] [ 09/16/97  5:35 PM ]
A I '$D(^SCR(%SCRN)) Q
 N HB S HB=0
 S %AI=$S(%TYPCRT["PC":"A",1:"AV")
 X %chista,%XCL I $G(^SCR(%SCRN))="H" S HB=1
 K ^SCR(%SCRN,%AI) N ST,ST1,SMB1,SMB2
 F %I=1:1 Q:'$D(^SCR(%SCRN,%I))  D
 .;;S ST=$S(HB:$TR($TR(^(%I),%TES1,%TES2),%TEN,%THB),1:^(%I))
 .S ST=$S(HB:$$W^%L1C(^(%I)),1:^(%I))
 .I ST'["{",ST'["}",ST'["[",ST'["]",ST'["#" D W Q
 .S SMB1="{",SMB2="}" D FIG S SMB1="[",SMB2="]" D FIG
 .I ST["#" S %W1=0,ST1=$P(ST,"#") D  S ST=ST1
 ..F %II=2:1:$L(ST,"#") S %W1='%W1  S:%W1 ST1=ST1_%CLI_" "_$P(ST,"#",%II) S:'%W1 ST1=ST1_" "_$C(27,91,48,109)_$S($D(%CL0):%CL0,1:"")_$P(ST,"#",%II)
 .D W
 I $D(^SCR(%SCRN,"G","RB")) D
 .N Y1,Y2,X1,X2,I,J
 .S J=0 F I="Y1","X1","Y2","X2" S J=J+1 S @I=$P(^("RB"),",",J)
 .I X2<X1 S X=X1,X2=X1,X1=X
 .F %I=Y1,Y2 S $E(^SCR(%SCRN,%AI,%I-1),X1,X2)=$J("",X2-X1+1)
 .N %ST S %ST=$G(^SCR(%SCRN,"G","STG"))
 .I %ST'="" S %ST2=$P(%ST,":")_" " F %J=2:1:X2-1 S %A=$P(%ST,":",%J) S %A=$TR($J("",$L(%A))," ","-") Q:$L(%ST2)+$L(%A)>X2  S %ST2=%ST2_%A_" "
 .S $E(^SCR(%SCRN,%AI,^SCR(%SCRN,"G","VG")-1),X1,X2)=$S(%ST2'="":$E(%ST2,X1,X2),1:$TR($J("",X2-X1+1)," ","-"))
 .F %I=Y1+1:1:Y2-1 S $E(^SCR(%SCRN,%AI,%I-1),X1,X2)=$TR($E($G(^SCR(%SCRN,%AI,%I-1)),X1,X2),"\:","  ")
 .Q
 F %I=1:1 Q:'$D(^SCR(%SCRN,%AI,%I))  S ^SCR(%SCRN,%AI,%I)=$$ESC^%L1FRM(^SCR(%SCRN,%AI,%I),%I+1)
 Q
W S ^SCR(%SCRN,%AI,%I)=ST
 Q
FIG N P1,P2
 F  S P1=$F(ST,SMB1) S:'P1 P1=1000 S P2=$F(ST,SMB2) S:'P2 P2=1000 Q:P1+P2=2000  D
 .I P1<P2 S $E(ST,P1-1,P1+1)="   " Q
 .S $E(ST,P2-3,P2-1)="   "
 Q
 
