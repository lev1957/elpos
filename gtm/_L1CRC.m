%L1CRC(%N) ;    [ 20.09.05 16:13 ] [ 11.01.05 12:34 PM ] [ 15.08.01  2:56 PM ]
 I '$D(%L102)!'$D(%L210) D
 .N L102
 .F %I=1:1:255 S L102=$$102(%I),%L102(%I)=L102,%L210(L102)=%I
 N %CRC,%CRC2,%I
 S %CRC=0
 F %I=1:1:$L(%N) I $$CYC($A($E(%N,%I)))
 S %CRC2=$$102(%CRC)
 S %CRC2=$TR($J(%CRC2,16)," ",0)
 Q $C($$210($E(%CRC2,1,8)))_$C($$210($E(%CRC2,9,16)))
 ;
CYC(%CP) ;
 ;--- IN %CRC
 N %C,%CRCOLD,%C2
 S %C=$$^%L1ZB(%CP,255,1)
 F %COUNT=8:-1:1 D
 .S %CRCOLD=%CRC
 .S %CRC=%CRC*2
 .D CRC
 .S %C=%C*2
 .S %C2=$$102(%C)
 .I $E(%C2,$L(%C2)-8) S %CRC=%CRC+1
 .S %C2=$TR($J(%C2,8)," ",0)
 .;I $E(%C2) S %CRC=%CRC+1
 .S %C2=$E(%C2,$L(%C2)-7,$L(%C2))
 .S %C=$$210(%C2)
 .I $$^%L1ZB(%CRCOLD,32768,1) S %CRC=$$^%L1ZB(%CRC,$$^%L1ZH("1021#"),6)
 D CRC
 Q %CRC
 ;
CRC ;
 N %CRC2
 S %CRC2=$$102(%CRC)
 S %CRC2=$E(%CRC2,$L(%CRC2)-15,$L(%CRC2))
 S %CRC=$$210(%CRC2)
 Q
%L12 ;10 --> 2 ;                  [ 15.08.01  1:46 PM ] [ 14.08.01 10:29 AM ] [ 12/13/97 10:39 PM ]
 N (%XMSG,%UPRCOD,%N1,%N2,%ER)
 S %ER=0 I '$D(%N1) S %ER=1 Q
 I %N1'?1N.N S %ER=1 Q
 S N=%N1
I K B S B(1)=1,J=1
C S A=1 F I=1:1 Q:(A*2)>N  S A=A*2 S B(J)=B(J)_0
 S N=N-A I N<2 S J=J+1 S B(J)=N G M
 S J=J+1,B(J)=1 G C
M S B1=0 F J1=1:1:J S B1=B1+B(J1)
 S %N2=B1
 Q
102(%N1) I $D(%L102(%N1)) Q %L102(%N1)
 D %L12 I %ER Q -1
 Q %N2
162(%N1) S @("%N1=$$^%L1ZH("""_%N1_"#"")") D %L12 I %ER Q -1
 Q %N2
210(%N1) ;
 I $D(%L210(%N1)) Q %L210(%N1)
 N %I,%I1 S %I1=-1,%N2=0
 F %I=$L(%N1):-1:1 S %I1=%I1+1 I $E(%N1,%I) S %N2=%N2+(2**%I1)
 Q %N2
