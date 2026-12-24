W4SIS(P3SSM,CD) ;                           [ 26.04.26 15:21 ] [ 23.03.26 17:33 ] [ 27.08.24 12:30 ] 
 N (JB,%REM,P3SSM,CD)
 ;
 N I1,SISM S I1=0 I $$NOTST(CD) Q 1
 I CD=1,$G(@$$^W4PRM@("PSW"))="" Q 1
 I CD=2,$G(@$$^W4PRM@("PSW2"))="" Q 1
 S SISM=0 I CD=2,$G(@$$^W4PRM@("PSW2")) S SISM=^("PSW2")
 I CD=3,$G(@$$^W4PRM@("PSW3")) S SISM=^("PSW3")
 I CD=5,$G(@$$^W4PRM@("PSW5")) S SISM=^("PSW5")
 I CD="B" S CD="lehial",SISM=$G(@$$^W4PRM@("PSWBIT")) D NOPSW
 I CD="DELPARTPSW",$G(@$$^W4PRM@("PSW2")) S SISM=^("PSW2")
 I CD="MAXOVD",$G(@$$^W4PRM@("PSW2")) S SISM=^("PSW2")
 I CD="DELORDPSW",$G(@$$^W4PRM@("PSW2")) S SISM=^("PSW2")
 I CD="CRCARDDET",$G(@$$^W4PRM@("PSW2")) S SISM=^("PSW2")
 I CD="PSWDELPY" S SISM=$G(@$$^W4PRM@("PSWDELPY")) D NOPSW
 I CD="PSWSRV" S SISM=$G(@$$^W4GL("W3PRM")@("PSWSRV")) D NOPSW
 I CD="H" S CD="dgpdl",SISM=$G(@$$^W4PRM@("PSWHNH")) D NOPSW
 I CD="HV"!(CD="M") S CD="dxardl",SISM=$G(@$$^W4PRM@("PSWHV"))
 I CD="SISPTM" S CD="dxibn zgiztl",SISM=$G(@$$^W4PRM@("SISPTM"))
 I CD="TIKYAD" D
 .S SISM=$G(@$$^W4PRM@("TIKYAD"))
 .S CD=$S($G(@$$^W4PRM@("TIKYADLV")):^("TIKYADLV"),1:4)
 ;
 I CD="CHNISCR" D  D NOPSW
 .S CD=$G(@$$^W4PRM@("CHNISCR"))
 .S SISM=$G(@$$^W4PRM@("PSW"_CD))
 ;
 I CD="C" S CD="zipci dclwdl",SISM=$G(@$$^W4PRM@("PSWCA"))
 I $G(SISM)="" S SISM=$G(@$$^W4PRM@("PSW2")) S:SISM="" SISM=1009
 S SIS=P3SSM
BDSIS ;
 I $L(SIS)=12 S SIS=+$E(SIS,3,10)
 I $L(SIS)=18 S SIS=+$E(SIS,6,13)
 I $P($G(@$$^W4PL@("BF")),"<>")=$E(SIS) S SIS=$E(SIS,2,20)
 I $P($G(@$$^W4PL@("BF")),"<>",2)=$E(SIS,$L(SIS)) S SIS=$E(SIS,1,$L(SIS)-1)
 I $$^W4SISALL(SIS)'<1 Q 1
 I CD<4,$$^W4SISALL(SIS) Q 1
 ;
 I SISM G BDK
 N I,CD1 S CD1=1 F I=1:1:CD-1 S CD1=CD1*10
 I CD1=1 S CD1=0
 S SISM=$G(@$$^W4PRM@("PSW"))+CD1
BDK I CD=1,$L($G(@$$^W4PRM@("PSW2"))),SIS=@$$^W4PRM@("PSW2") Q 1
 I CD<4,$L($G(@$$^W4PRM@("PSW3"))),SIS=@$$^W4PRM@("PSW3") Q 1
 I $L($G(@$$^W4PRM@("PSW4"))),SIS=@$$^W4PRM@("PSW4") Q 1
 I SIS'=SISM Q 0
 Q 1
NOTST(CD) ;
 I CD="B",$G(@$$^W4PRM@("PSWBIT"))="-" Q 1
 I CD="H",$G(@$$^W4PRM@("PSWHNH"))="-" Q 1
 I CD="C",'$G(@$$^W4PRM@("PSWCA")) Q 1
 I CD="HV",'$G(@$$^W4PRM@("PSWHV")) Q 1
 I CD="SISPTM",'$G(@$$^W4PRM@("SISPTM")) Q 1
 I CD="O",'$G(@$$^W4PRM@("POTH")) Q 1
 Q 0
 ;
NOPSW ;
 I SISM="" S SISM=$G(^("PSW2")),CD=2 Q
 I SISM="-" S SISM=""
 Q
 
 
 
 
 
 
 
 
 
 
 
 
 
 
