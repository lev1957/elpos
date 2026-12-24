%L1HBR(%A) ; [ 15.03.19 07:10 ] [ 
 S %A=$$RPL^%L1FRM(%A,%CLI,"<%CLI>")
 S %A=$$RPL^%L1FRM(%A,%CCL,"<%CCL>")
 ;;S %A=$TR($TR(%A,%TES1,%TES2),%TEN,%THB)
 S %A=$$W^%L1C(%A)
 S %A=$$RPL^%L1FRM(%A,"<%CLI>",%CLI)
 S %A=$$RPL^%L1FRM(%A,"<%CCL>",%CCL)
 Q %A
 
