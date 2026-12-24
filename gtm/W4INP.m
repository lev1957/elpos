W4INP ; [ 18.11.26 10:51 ] [ 16.09.25 12:07 ] [ 21.04.12 04:54 ] 
 S TS=$C(68) F J=69:1:94 S TS=TS_$C(J)
 S TS0=$C(96) F J=97:1:122 S TS0=TS0_$C(J)
 S TS1=$C(224) F J=225:1:250 S TS1=TS1_$C(J)
 S TSS=$C(128) F J=129:1:154 S TSS=TSS_$C(J)
 S TSE=$C(64) F J=65:1:90 S TSE=TSE_$C(J)
 S NOITRA=+$G(@$$^W4PL@("NOITRA")) ; LO LATET ITRA LE MADPESET
 S AHMAM=+$G(@$$^W4PL@("MAM"))
 S SHIDUR=+$G(@$$^W4PL@("SHIDUR")) ; SHIDUR B MUMPS
 S PICUL=+$G(@$$^W4PL@("PICUL")) ;
 S DLL=+$G(@$$^W4PL@("DLL"))
 S PATHM=$G(@$$^W4PL@("PATHM")) ;PATH LE SER KUPA
 S PLTOTM=+$G(@$$^W4PL@("TOT"))
 S MRK=+$G(^MERKAZ) ;
 S MRKC=$G(@$$^W4GL("MERKAZ")@("C")) S:'MRKC MRKC=MRK
 S LAN=$G(@$$^W4PL@("LAN"),1) I LAN>1 S %XMSG(0)=LAN
 S LPLN=8
 S MATB=+$G(@$$^W4PL@("MATB"))
 S USER=$G(@$$^W4PL@("USER"),1)
 S UCIKP=$ZG
 K MNAME S MNAME("F")="onefn"
 S MNAME("G")="d`gnd"
 S MNAME("H")="i`xy`"
 S MNAME("J")="ipci dfie"
 S MNAME("I")="ipci hxkxyi"
 S MNAME("K")="ipci qxpiic"
 S MNAME("L")="ipci AM.EX."
 S MNAME("D")="lawzd"
 S MNAME("E")="mley"
 S MNAME("S")="ipevig yelz"
 S MNAME("T")="inipt yelz"
 S MNAME("Z")="iekif 'z"
 S MNAME("V2")="dfie"
 N I S I="" F  S I=$O(@$$^W4GL("W4SLK1")@(I)) Q:I=""  D
 .S MNAME("V"_I)=$$^W4VT(I)
 S MNAME("VD")="`""k lawzd"
 S MNAME("FD")="fn lawzd"
 S MNAME("GD")="wy lawzd"
 Q
 

