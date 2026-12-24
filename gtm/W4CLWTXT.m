W4CLWTXT(TXT) ; [ 02.01.22 16:17 ] [ 
 S TXT=$G(TXT)
 N FLD
 N RZD S RZD="~"
 N J F J=1:1:$L(TXT,RZD) D
 .S FLD=$P(TXT,RZD,J)
 .I $$HB(FLD) D
 ..S FLD=$$CLWEB^%L1FRM(FLD)
 ..S $P(TXT,RZD,J)=FLD
 Q TXT
 ;
HB(FLD) ;
 N OK S OK=0
 N NB S NB="""#\'&=;:,%"
 N K F K=1:1:$L(FLD) D  Q:OK
 .N SMB S SMB=$E(FLD,K)
 .I $A(SMB)>95,$A(SMB)<123 S OK=1 Q
 .I NB[SMB,$L(SMB) S OK=1 Q
 Q OK
 
 
 
 
 
 
