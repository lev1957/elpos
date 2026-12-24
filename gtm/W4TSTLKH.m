W4TSTLKH(LKH) ; [ 21.05.25 22:18 ] [ 18.05.25 21:08 ] [ 13.02.17 05:31 ] 
 S LKH=$$CNWEB^%L1FRM(LKH)
 N LK S LK=$TR(LKH,"-!$& ","")
 I LK'?10N&($E(LK,1,2)="05"),$$PAPJ^W4PRM!$G(@$$^W4PRM@("TEL10")) Q "NO10"
 ;
 I $$COUNTRY^W3PRM="IS",LK?7N,'$$DC^W4L(LK)!$D(@$$^W4PRM@("KDM")) D  Q LK
 .N KDM S KDM=$$KDM^W3PRM
 .N I F I="02","03","04","08","09" D  Q:KDM
 ..I $$DC^W4L(I_LK) S KDM=I
 .S LK=KDM_LK
 ;
 Q "OLD"
 
 
 
 
 
