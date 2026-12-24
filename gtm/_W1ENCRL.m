%W1ENCRL(PRM) ; [ 29.06.16 18:14 ] [ 27.06.15 14:31 ] [ 27.11.14 15:00 ] 
 N ENCR,I,SMB S ENCR=""
 F I=1:1:$L(PRM) D
 .;S SMB=$TR($J($A(PRM,I)-11,3)," ",0)
 .S ENCR=ENCR_$C($A(PRM,I)+1)
 Q ENCR
 ;
DCR(PRM) ;
 N I,SMB,DCR S DCR=""
 F I=1:1:$L(PRM) D
 .S SMB=$C($A(PRM,I)-1)
 .S DCR=DCR_SMB
 ;
 S DCR=$$RPL^%L1FRM(DCR,"$15","%")
 S DCR=$$RPL^%L1FRM(DCR,"$2@","9")
 S DCR=$$RPL^%L1FRM(DCR,"$4A","Z")
 S DCR=$$RPL^%L1FRM(DCR,"$6A","z")
 S DCR=$$RPL^%L1FRM(DCR,"$4a","Z")
 S DCR=$$RPL^%L1FRM(DCR,"$6a","z")
 ;
 Q DCR
 
