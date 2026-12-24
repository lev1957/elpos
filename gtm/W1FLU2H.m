W1FLU2H ; [ 15.03.09 18:26 ] [ 06.01.08 12:04 ] [ 29.12.07 11:07 ]
 S FL=$$WEBL^W3MAIN_"parex.jsp"
 K ^W1FLU2H
 O FL:(READONLY:REWIND)
 S $ZT="G CFL"
 F  U FL R A Q:A["<body"
 F  U FL R A Q:A["<table"
 S FLD=0,TR="",ST="",NST=0
 F  U FL R *B Q:$ZEOF  D
 .I $C(B)="<" D  Q
 ..D:$G(FLD)=2 ST S ST="" U FL
 ..S FLD=0 R *B1,*B2
 ..I $C(B1)="t",$C(B2)="r" D TR S TR="",ITD=0,NST=NST+1 Q
 ..I $C(B1)="t",$C(B2)="d" S ITD=ITD+1,FLD=1 Q
 .I $C(B)=">",FLD=1 S FLD=2
 .I $C(B)=">" S ST="" Q
 .I FLD=2 D
 ..S ST=ST_$C(B)
CFL C FL
 D TR
 Q
ST ;
 S ST=$$U2H(ST)
 S TR=TR_ST_"*"
 Q
U2H(ST)
 N ST1,IND,FL
 S ST1="",IND="",FL=0
 S ST=$$RPL^%L1FRM(ST,"&nbsp;","")
 S ST=$$RPL^%L1FRM(ST,"&quot;","""")
 S ST=$$CLEAR^%L1FRM(ST)
 S ST=$$SP1^%L1FRM(ST)
 N J F J=1:1:$L(ST) D
 .I $E(ST,J)="&",$E(ST,J+1)="#" S FL=1,J=J+1 Q
 .I FL,$E(ST,J)=";" S FL=0 S:IND>1392&(IND<(1392+123)) ST1=ST1_$C(IND-1392) S IND="" Q
 .I FL S IND=IND_$E(ST,J) Q
 .S ST1=ST1_$E(ST,J)
 Q ST1
TR S ^W1FLU2H($O(^W1FLU2H(999999),-1)+1)=TR
 Q
