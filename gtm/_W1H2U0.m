%W1H2U(TXT) ; [ 22.12.12 21:16 ] [ 13.10.07 12:15 ] [ 02.10.07 19:13 ]
 N I,I1,OU,HB,W,W1,PRHB S HB=0
 F I=1:1:$L(TXT) I $$HB($E(TXT,I)) S HB=1 Q
 I 'HB Q TXT
 ;
 S I=$L(TXT)
 S OU="",PRHB=""
CYC S I1=I I $$HB($E(TXT,I)) D
 .S W=""
 .F I1=I:-1:0 Q:$E(TXT,I1)?.P&'$$HB($E(TXT,I1))  D
 ..S W=W_$E(TXT,I1)
 .S OU=OU_W
 .;;I $E(TXT,I1)=">" I $E(TXT,I1-1)="E",$E(TXT,I1-2)="<" Q
 .I $E(TXT,I1)?.P,"{[(<>)]}"'[$E(TXT,I1) S OU=OU_$E(TXT,I1),I1=I1-1
 ;
 I I1=0 G END
 S I=I1
 I $E(TXT,I)=" " S OU=OU_" ",I=I-1 G CYC
 ;
 I '$$HB($E(TXT,I)),")]}"[$E(TXT,I),$$PRHB(I) D  G:I<1 END G CYC
 .S OU=OU_$$SCB($E(TXT,I)),I=I-1
 ;
 I '$$HB($E(TXT,I)),")]}"[$E(TXT,I),'$$PRHB(I) D  G:I<1 END G CYC
 .N W S W=""
 .N SK S SK(")")="("
 .S SK("]")="["
 .S SK("}")="{"
 .F I1=I:-1:1 Q:$E(TXT,I1)=SK($E(TXT,I))  S W=$E(TXT,I1)_W
 .S W=$E(TXT,I1)_W,I=I1-1
 .S OU=OU_W,PRHB=0
 ;
 ;
 I '$$HB($E(TXT,I)),"([{"[$E(TXT,I) D  G CYC
 .S OU=OU_$$SCB($E(TXT,I)),I=I-1
 ;
 S PREN=0,W1=""
 I '$$HB($E(TXT,I)) D
MET .I $E(TXT,I)=">",$E(TXT,I-1)="E",$E(TXT,I-2)="<" D  S OU=OU_W1 Q
 ..S W1="<E>",I=I-3
 ..F I1=I:-1:0 Q:$E(TXT,I1)=">"&($E(TXT,I1-1)="E")&($E(TXT,I1-2)="<")  D
 ...S W1=$E(TXT,I1)_W1
 ..I I1>2 S W1="<E>"_W1,I1=I1-3 Q
 .
 .S W="",PREN=0
 .F I1=I:-1:0 Q:$E(TXT,I1)=" "  Q:$$HB($E(TXT,I1))  Q:$E(TXT,I1)=">"&($E(TXT,I1-1)="E")&($E(TXT,I1-2)="<")  D
 ..S W=$E(TXT,I1)_W
 .S OU=OU_W
 .I $E(TXT,I1)=">",$E(TXT,I1-1)="E",$E(TXT,I1-2)="<" S I=I1 G MET
 .I I1>0,$E(TXT,I1)?.P,$E(TXT,I1)'="" S OU=OU_$$SCB($E(TXT,I1)),I1=I1-1
 I I1>0 S I=I1 G CYC
END Q OU
 ;
HB(SMB) ;
 I $A(SMB)<96 Q 0
 I $A(SMB)>122 Q 0
 Q 1
SCB(SMB) ;
 I SMB="(" Q ")"
 I SMB=")" Q "("
 I SMB="[" Q "]"
 I SMB="]" Q "["
 I SMB="{" Q "}"
 I SMB="}" Q "{"
 I SMB="<" Q ">"
 I SMB=">" Q "<"
 Q SMB
PRHB(I) ;
 N PRHB S PRHB=0
 N J I $E(TXT,I)="" Q 0
 N SK S SK(")")="("
 S SK("]")="["
 S SK("}")="{"
 S SK(">")="<"
 I '$D(SK($E(TXT,I))) Q 0
 F J=I-1:-1:1 Q:$E(TXT,J)=SK($E(TXT,I))  D  Q:PRHB
 .I $$HB($E(TXT,J)) S PRHB=1
 Q PRHB
