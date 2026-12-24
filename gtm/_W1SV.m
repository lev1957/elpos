%W1SV(%MC,%PRM) ; [ 22.12.13 13:44 ] [
 N %I,%FLD,%RG,%VL,%A,%A1,%J,%SMB
 F %I=1:1:$L(%MC,"~") D
 .S %FLD=$P(%MC,"~",%I)
 .S %RG=$P(%FLD,"!",2),%FLD=$P(%FLD,"!")
 .S %VL=$TR($P(%PRM,"~",%I),$C(160)_"?","")
 .S %VL=$$CLEAR^%L1FRM(%VL)
 .S %VL=$$CNWEB^%L1FRM(%VL)
 .I %RG="H"&($$^%W1DIR="RTL") S %VL=$$INVH^%L1FRM(%VL)
 .S %A=$$SPA^%L1FRM(%VL)
 .S %A1="" F %J=1:1:$L(%A) D
 ..S %SMB=$E(%A,%J)
 ..I $A(%SMB)<32!($A(%SMB)>122) Q
 ..S %A1=%A1_%SMB
 .S @%FLD=%A1
 Q
