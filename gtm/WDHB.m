WDHB(TX) ; [ 07.09.26 10:05 ] [ 
 I $G(TX)="" Q ""
 S TX=$$SPA^%L1FRM(TX)
 I TX="" Q ""
 S TX=$$RPL^%L1FRM(TX,"""","\""")
 Q $$D2U^%L1CNV(TX)
