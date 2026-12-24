%L1PC3 ;-- POSTFORM - COMPRESS              [ 19.03.02 11:06 AM ] [ 25.11.01  8:59 PM ] [
 ;--- INPUT ^TREPK($P)
 ;--- OUTPUT ^TREPK BLI SIKUMIM MEUTARIM
 S SHG=0,I=0,IT=0,IT1=0 K ^TREPK1($P)
 S N="" F  S N=$O(^TREPK($P,N)) Q:N=""  D:N?1N.N  Q:N=""
 .S A=$G(^(N)) I A=""!(A?1"#"."#") S IT=0 D  Q
 ..;I 'IT1!(A'="") D SET
 ..D SET
 .
 .I $E(A,1,2)'="==",A'?.P,'IT D:IT1  S SHG=SHG+1,COLG=$L(A,"*")
 ..S IT1=0
 ..Q
 ..S N1=$O(^TREPK($P,N)) Q:N1=""  S A1=^(N1)
 ..I A1'?.P S I=I+1,^TREPK1($P,I)=""
 .
 .I $E(A,1,2)'="==" D SET Q
 .
 .I $E(A,1,2)="==" D  S IT=1,SHG=0
 ..I SHG=1 D  S IT1=1 Q
 ...S N=$O(^TREPK($P,N)) Q:N=""
 ..
 ..S A1="" F J=1:1:COLG S A1=A1_"==========*"
 ..S I=I+1,^TREPK1($P,I)=A1
 .
 K ^TREPK($P) M ^TREPK($P)=^TREPK1($P) K ^TREPK1($P)
 Q
SET ;
 S I=I+1,^TREPK1($P,I)=^TREPK($P,N)
 Q
