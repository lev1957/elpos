W4SISM(MNL,SIS,%DARGA) ;  [ 06.04.22 14:34 ] [ 15.11.14 19:06 ] [ 10.11.14 17:26 ] 
 S MNL=$TR($J(MNL,5)," ",0) I 'MNL Q 0
 I '$D(@$$^W4GNAME@(MNL,1)) Q 0
 I '$D(@$$^W4GL("W4PSWDRG")@(MNL)) Q 0
 I $P(@$$^W4GL("W4PSWDRG")@(MNL),"\")<%DARGA Q 0.5
 I SIS'=$P(@$$^W4GL("W4PSWDRG")@(MNL),"\",2) Q 0
 Q 1
 
