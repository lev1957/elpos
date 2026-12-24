%GO Global Output Utility
GT.M 24-DEC-2026 12:22:42
^ZT
U $P N $ZT S $ZT="",^er(+$H)=$ZS_"|"_$ZPOS I $ZS'["CTRAP"!$D(^DEB("CTRAP")) U $P D:'$D(%CLI) ^%L1C W #,$ZS,!! ZSHOW "S" W !,%CLI,$ZPOS,%CCL,! ZP @$ZPOS X ^ZT(1) 
^ZT(1)
S zp=$O(^er(+$H,$P,"")) S:+zp=0 zp=1000 X:$P($ZS,",",2)'["^%L1X" ^ZT(2)
^ZT(2)
S (^ZE($P),^er(+$H,$P,zp-1))=$P($ZS,",",2)_"~"_$P($ZS,",",4)_"~"_$G(zr) X ^ZT(3) ;;X:$G(^S2VDB) ^ZT(5)
^ZT(3)
ZSHOW "S":^er(+$H,$P,zp-1) X ^ZT(4) I $D(^DEB("ZHOWV")) ZSHOW "V":^er(+$H,$P,zp-1)
^ZT(4)
I $D(zr)#2 S ^er(+$H,$P,zp-1,"R")=zr
^ZT(5)
O "S2VFIFO":FIFO U "S2VFIFO" W $ZPOS,! U $P


