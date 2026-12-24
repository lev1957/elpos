%L1CNV(%ST) ; [ 10.12.25 14:00 ] [ 08.10.25 13:35 ] [ 18.09.25 16:46 ] 
 N %OU,%J S %OU=""
 N %ST1 S %ST1=$$INVH^%L1FRM(%ST)
 F %J=1:1:$L(%ST1) D
 .S SMB=$A(%ST1,%J)
 .I SMB>95&(SMB<123) S SMB=SMB+1392
 .N UTF S UTF=$$NULL^%L1FRM($$FUNC^%DH(SMB))
 .S UTF=$TR($J(UTF,4)," ",0)
 .S %OU=%OU_"\U"_UTF
 Q $$FUNC^%LCASE(%OU)
 ;
 ;
U2H(%ST,NOUPR) ;
 N %OU,%J,%SMB,%SMB1 S %OU=""
 S %J=0
U2HC S %J=%J+1 I %J>$L(%ST) G U2HE
 I $E(%ST,%J,%J+1)="\u" D  G U2HC
 .S %SMB1=$$FUNC^%HD($$FUNC^%LCASE($E(%ST,%J+2,%J+5)))
 .I %SMB1>1392 S %SMB1=%SMB1-1392
 .S %OU=%OU_$C(+%SMB1)
 .S %J=%J+5
 ;
 I '$G(NOUPR) S %OU=%OU_$$FUNC^%UCASE($E(%ST,%J))
 I $G(NOUPR) S %OU=%OU_$E(%ST,%J)
 G U2HC
 ;
U2HE ;
 Q $$INVH^%L1FRM(%OU)
 ;
UTF2H(%TXT) ;
 N (%TXT) S %OU=""
 F %J=2:1:$L(%TXT,"%u") D
 .S %CD=$P(%TXT,"%u",%J)
 .S %CDD=$$FUNC^%HD(%CD)
 .S %OU=$C(%CDD-1392)_%OU
 Q %OU
 ;
U2D(ST,H2U) ;
 N J,ST1 S J=0,ST1="" 
 S J=0 
U2DC S J=J+1 
 I J>$L(ST) Q ST1
 ;
 I $E(ST,J)=$C(215) D  S J=J+1 G U2DC
 .N SMB S SMB=$C($A(ST,J+1)-48)
 .S ST1=ST1_$S($G(H2U):$$H2U^%L1FRM(SMB),1:SMB)
 ;
 S ST1=ST1_$E(ST,J) G U2DC
 ;
U2DI(ST) ;
 N J,ST1,ST2 S J=0,ST1="",ST2="" 
 S J=0 
U2DCI S J=J+1 
 I J>$L(ST) Q ST1
 I $E(ST,J)=$C(215) S ST2=$C($A(ST,J+1)-48)_ST2 S J=J+1 G U2DCI
 S ST1=ST1_ST2_$E(ST,J) S ST2="" G U2DCI
 ;
D2U(ST) ;
 N J,ST1 S J=0,ST1="" 
 S J=0 
D2UC S J=J+1 
 I J>$L(ST) Q ST1
 I $A(ST,J)>95,$A(ST,J)<123 S ST1=ST1_$C(215)_$C($A(ST,J)+48) G D2UC
 S ST1=ST1_$E(ST,J) G D2UC
 ;
 
 
 
 
 
 
 
 
 
 
 
 
