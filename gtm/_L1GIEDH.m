%L1GIEDH ; GLOBAL INDEX EDITOR - BLOCKNOT (HEBREW) ; %GIEDH - GLOBAL NAME [ 05/23/99  4:44 PM ] [ 10/04/95 10:13 AM ]
 L @%GIEDH:2 E  S %SAY="! xg` seqnn uaew mr micaer" X %XMSGV Q
 N (%UPRCOD,%XMSG,%XMSGV,%XMSGN,%CV,%POSIC,%GIEDH) D ^%L1C
 S N="",I=0 K ^S000($P) F  S N=$O(@%GIEDH@(N)) Q:N=""  D  S I=I+1,^S000($P,I)=SS,^S000($P,I,"%TOP")=TOP
 .S SS=$J(N,78) F II=1:1:$L(SS) Q:$E(SS,II)'=" "
 .S TOP=II-($E(SS,II)'=" ")
 S %PRHBR=1 D ^%S2ERG1
 K %Q S %Q("Z")="xenyl",%Q("U")="k",%Q("X")=10,%Q("Y")=23 D ^%S2ASK I 'YES K ^S000($P) L  Q
 K @%GIEDH F I=1:1 Q:'$D(^S000($P,I))  D  I ^(I)'="" S @%GIEDH@(^S000($P,I))=""
 .S SS=^(I) F J=1:1 Q:$E(SS,J)'=" "
 .S ^(I)=$E(SS,J,255)
 L  Q
