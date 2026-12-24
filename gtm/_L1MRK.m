%L1MRK(DUMP) ; [ 18.06.15 16:44 ] [ 14.03.10 14:02 ] [ 29.10.06 18:40 ]
 I $ZGBLDIR["/client." Q 0
 I $G(^MERKAZ) Q ^MERKAZ
 ;;I $G(^[$$^%L1GLD]PLUK)["MLY",$G(^[^UCI("MLG")]STAT("MLY","EM","MRKZ")) Q ^("MRKZ")
 Q +$E($G(@$$^W4PRM@("ASH","MASOF")),1,7)
 ;
NAME(MRK) ;
 Q:$G(MRK)="" ""
 Q $G(^MRKZ(MRK))
