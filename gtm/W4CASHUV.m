W4CASHUV(DAT) ; [ 30.03.16 14:14 ] [ 27.12.14 08:05 ] [ 23.12.14 06:36 ] 
 N (DAT,%REM,JB)
 S JB=1028
 S %REM="82.80.131.69"
 S DT=$$^%L1DC(DAT,3)
 S II=$O(^W4TRAN(901,99999),-1)
 S NS=$O(^TRANL(9999999),-1)+1
 S HZ="" F  S HZ=$O(^P1H(DT,HZ)) Q:HZ=""  D
 .Q:'$D(^P1HZ(HZ,"CB","V"))
 .S IND="" F  S IND=$O(^P1HZ(HZ,"CB","V",IND)) Q:IND=""  D
 ..S NCA=$P(^(IND),"*",2)
 ..S STRIN=$G(^(IND,"STRIN"))
 ..U 0 W !,HZ
 ..;
 ..S ST=$$^W4STRINW(STRIN)
 ..S STA=$P(ST,"~",2)
 ..I +STA D
 ...S STRIN="B"_NCA_"C"_$P(STRIN,"C",2)
 ...S STRIN=$$PUTCA(STRIN,"T",1116)
 ...S STRIN=$$PUTCA(STRIN,"E",1111111)
 ...S ST=$$^W4STRINW(STRIN)
 ...S STA=$P(ST,"~",2)
 ..
 ..W " -- "_STA," ",$G(^KOD(+STA)),!
 ..;;W "  ST="_ST,!
 ..I $L($P(ST,"~",5)) D
 ...W " -- OK",!
 ...S II=II+1 W "II="_II,!
 ...S ^W4TRAN(901,II)=$P(ST,"~",5) D  Q
 ....N TR S TR=$$W2T^W4TRAN($P(ST,"~",4))
 ....S ^TRAN(901,II)=901_$TR($J(II,3)," ",0)_$E(TR,7,500)
 ....S ^TRANL(NS,901,II)=901_$TR($J(II,3)," ",0)_$E(TR,7,500)
 ...S ^TRAN(901,II)=901_$TR($J(II,3)," ",0)_$E($P(ST,"~",5),7,500)
 Q
 ;
 ;
PUTCA(ST,LET,VL,FROM,TO)
 N A,A1,PREF,POST,VLN S A=$P(ST,LET,2)
 S PREF=$P(ST,LET,1)
 S VLN="" F J=1:1:$L(A) Q:$E(A,J)?1U  S VLN=VLN_$E(A,J)
 S POST=$E(A,J,255)
 I $G(FROM),$G(TO) S $E(VLN,FROM,TO)=VL
 E  S VLN=VL
 S A1=PREF_LET_VLN_POST
 Q A1
 
