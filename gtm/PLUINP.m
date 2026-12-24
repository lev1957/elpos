PLUINP ; [ 04/24/2002   2:19 AM ]
 S TS=$C(68) F J=69:1:94 S TS=TS_$C(J)
 S TS0=$C(96) F J=97:1:122 S TS0=TS0_$C(J)
 S TS1=$C(224) F J=225:1:250 S TS1=TS1_$C(J)
 S TSS=$C(128) F J=129:1:154 S TSS=TSS_$C(J)
 S TSE=$C(64) F J=65:1:90 S TSE=TSE_$C(J)
 S NOMIN=+$G(^PL("NOMIN1")) ; ASUR -I
 S NOMIN2=+$G(^PL("NOMIN2")) ; ASUR  -II
 S NOMINH=+$G(^PL("NOMINH")) ; ASUR -%
 S NOITRA=+$G(^PL("NOITRA")) ; LO LATET ITRA LE MADPESET
 S PRMAM=+$G(^PL("MAM"))
 S ROMOLD=+$G(^PL("ROMOLD"))
 S ROMOLDK=+$G(^PL("ROMOLDK"))
 S SHIDUR=+$G(^PL("SHIDUR")) ; SHIDUR B MUMPS
 S PICUL=+$G(^PL("PICUL")) ; SHIDUR B MUMPS
 S PNB=+$G(^PL("NUM")) ;------- PRINT PLU WITH NUMBER
 S DLL=+$G(^PL("DLL"))
 S NML=$S(PNB:20,1:10) ;KAMUT OTIOT BSHEM
 S PLSUM=1 ;+$G(^PL("SUM"))
 S GIRSAD=+$G(^PL("GIRSAD"))
 S DOS='(+$G(^PL("NODOS")))
 S PATHM=$G(^PL("PATHM")) ;PATH LE SER KUPA
 S PLTOTM=+$G(^PL("TOT"))
 S TMISH=+$G(^PL("TM"))
 S GWOD=+$G(^PL("GWOD"),10)
 S CREAT=+$G(^PL("CREAT"))
 S MRK=+$G(^MERKAZ) ;,NOMIN=1,PLSUM=1
 ;S:MRK=1000 MRK=0
 S MRKC=$G(^MERKAZ("C")) S:'MRKC MRKC=MRK
 S FLAG=$G(^FLAG)
 S LAN=$G(^PL("LAN"),1) I LAN>1 S %XMSG(0)=LAN
 S LPLN=8
 S FLSIKS=+$G(^PL("SIKS"))
 S MATB=+$G(^PL("MATB"))
 S DMKSH=+$G(^PL("MKSH"))
 S DMSG=+$G(^PL("MSG"))
 S CARD=+$G(^PL("CARD"))
 S USER=$G(^PL("USER"),1)
 S PRKPT=+$G(^PL("KPT"))
 S ZKPT=+$G(^PL("ZKPT"))
 S MHLS=+$G(^PL("MHLS"),1000)
 S MHLC=+$G(^PL("MHLC"),100)
 S UCIKP=$ZG
 D HZG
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
 S MNAME("V1")="hxkxyi"
 S MNAME("V3")="qxpiic"
 S MNAME("V4")="AM.EXP"
 S MNAME("V5")="ine`l"
 S MNAME("VD")="`""k lawzd"
 S MNAME("FD")="fn lawzd"
 S MNAME("GD")="wy lawzd"
 Q
HZG ;
 I '$G(^PL("ULAM")) S ULAM=1
 S GLHZG=$S($G(^PL("ULAM")):"^HZG(+$G(DATHZG),+$G(ULAM),+$G(NZG))",1:"^HZG(+$G(DATHZG),+$G(NZG))")
 S GLHZG0=$S($G(^PL("ULAM")):"^HZG(+$G(DATHZG),+$G(ULAM))",1:"^HZG(+$G(DATHZG))")
 Q
