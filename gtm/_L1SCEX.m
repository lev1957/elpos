%L1SCEX(GLOB) ;                                                 [ 03.11.03 13:22 ] [ 02.04.02  8:53 AM ] [ 01.04.02  1:55 PM ]
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%HBRY,GLOB,%L2,%L1SCPC) D ^%L1C
 I GLOB["^TREPK(" S %GET="^TREPK zeidl leki `l laelb my" D N^%L1GET Q
 K ^TREPK($P),PRM
 I $D(%L1SCPC("EXCEL","FRM")) D FRM
 S I1=1,PRM(I1)="~"
 S N="" F  S N=$O(%L2("FF",1,N),-1) Q:N=""  D
 .S A=%L2("FF",1,N)
 .S TYP=$S($P(A,",")="T"!($P(A,",")="TP"):"H",$P(A,",")=9&($L(A,",")>2):"N",1:"E")
 .S DL=$S($P(A,",",2)[":":$P($P(A,":",2),",",1,2),1:$P(A,",",2)_",0")
 .S PRM(I1)=PRM(I1)_TYP_","_DL_"*"
 I $L(PRM(I1))>1 S PRM(I1)=$E(PRM(I1),1,$L(PRM(I1))-1)
 S I1=2 S PRM(I1)="!*"_$G(%L1SCPC("EXCEL"))
 S I2=0,FLI=0,I3=0
 S N="" F  S N=$O(@GLOB@(N)) Q:N=""  D
 .S A=$G(^(N)),SMB=$E(A,$L(A)),A1=$E(A,1,$L(A)-1)
 .I SMB="^" D  Q  ;-- TOP HEADER
 ..I '$D(%L1SCPC("EXCEL","NOSP1")) S A="?"_$$SP1^%L1FRM($$INVHBW^%L1FRM(A1))
 ..I $D(%L1SCPC("EXCEL","NOSP1")) S A="?"_$$INVHBW^%L1FRM(A1)
 ..D SV1(A)
 .
 .I SMB="=" D  Q  ;-- BOTTOM HEADER
 ..I A1?.P1"-"."-".P S FLI=1-FLI Q
 ..S A2=$$SPA^%L1FRM($$INVHBW^%L1FRM(A1))
 ..S A="&"_A2
 ..I FLI,A1?.P1":".E1":".P S A="&&"_$TR(A1,":","*")
 ..D SV1(A)
 .
 .I SMB="!" D  ;-- GROUP HEADER
 ..S I3=I3+1
 ..S KOT(I3)="" S A2=$$SPA^%L1FRM(A)
 ..F J=2:1:$L(A2,":")-1 S KOT(I3)=$P(A2,":",J)_"*"_KOT(I3)
 .
 .I SMB="@" D SV2(A1)  ; -- NORMAL LINE
 ;
 S %L1SCEX=""  D ^%L1PCEX
 Q
SV1(A) ;
 S I1=I1+1,PRM(I1)=A
 Q
SV2(A) ;
 S I2=I2+1
 S A2="" F J=1:1:$L(A,"*") S A2=$$SPA^%L1FRM($P(A,"*",J))_"*"_A2
 S ^TREPK($P,I2)=$E(A2,1,$L(A2)-1)
 Q
FRM ;
 N FLSHP,N,NEXT,A,A1,SMB
 S FLSHP=0
 S N="" F  S N=$O(@GLOB@(N)) Q:N=""  D
 .S NEXT=$O(@GLOB@(N)) I NEXT'="" S NEXT=$G(^(NEXT))
 .I $E(NEXT,1,$L(NEXT))="^" S NEXT=$E(NEXT,1,$L(NEXT)-1)
 .S A=$G(^(N)),SMB=$E(A,$L(A)),A1=$E(A,1,$L(A)-1)
 .I SMB="^" D  Q  ;-- TOP HEADER
 ..I A1?.P1"-".P,NEXT[%L1SCPC("EXCEL","DLM") S FLSHP=FLSHP+1 I FLSHP<3 K @GLOB@(N) Q
 ..I FLSHP=1 S @GLOB@(N)=$TR(A1,%L1SCPC("EXCEL","DLM"),":")_"!"
 ..I FLSHP=2 S @GLOB@(N)=$TR(A1,%L1SCPC("EXCEL","DLM"),"*")_"@"
 ..I FLSHP=3 S @GLOB@(N)=$TR(A1,%L1SCPC("EXCEL","DLM"),":")_"="
 I $D(%L1SCPC("EXCEL","FF")) M %L2("FF",1)=%L1SCPC("EXCEL","FF")
 Q
