%L1SPACE ; [ 03.08.06 12:43 ] [ 19.09.04 15:17 ] [
 N %A
 S %A=$$TV
 S %AVK=$P(%A,"\"),%AVA=$P(%A,"\",2)
 S %SP(1)="  %-a iept | (K) wqica iept mewn "
 S %SP(2)="----------------------------------"
 S %SP(3)=$J(%AVA,9,2)_"  |    "_$J(%AVK,8)
 Q
TV(STAM) ;
 N %A,%AVA,%AVK,%FL
 S %FL="l1sp"_$J
 ZSY "df > "_%FL
 O %FL:(REWIND:READONLY)
 U %FL
 R %A,%A
 C %FL:(DELETE)
 S %A=$$SP1^%L1FRM(%A)
 S %AVK=$P(%A," ",4)
 S %AVA=100-$P(%A," ",5)
 Q %AVK_"\"_%AVA
