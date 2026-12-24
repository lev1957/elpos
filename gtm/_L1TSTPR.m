%L1TSTPR(N,ADDR) ; [ 30.11.09 19:12 ] [ 19.11.09 15:46 ] [
 N $ZT
 N CMD
 N FLOUT S FLOUT="/usr/local/mumps/prn"_N_".out"
 C FLOUT:(DELETE)
 K ^tstprn($J)
 S CMD="nmap -sP -q --max_rtt_timeout 200 -n -oX "_FLOUT_" "_ADDR_" > /dev/null"
 ZSY CMD
 N OK,I S OK=1,I=0
 I $$^%L1ZOS(10,FLOUT)<0 G ETP
 S $ZT="S $ZT="""",zr=$R ZG "_$ZL_":ETP^P1PC"
 O FLOUT:(READONLY:REWIND) U FLOUT
 F  R A Q:$ZEOF  S I=I+1,^tstprn($J,I)=A
 C FLOUT
 N STAT S STAT=""
 F I=1:1 Q:'$D(^tstprn($J,I))  D  Q:$L(STAT)
 .N A S A=$G(^(I)) Q:A=""
 .I A["<status state"  D
 ..S STAT=$P(A,"=",2)
 ..S STAT=$P(STAT,"""",2)
 ..S STAT=$$FUNC^%UCASE(STAT)
 I STAT="DOWN" S OK=0
 K ^tstprn($J)
ETP Q OK
