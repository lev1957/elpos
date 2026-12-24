W4MSGDLG ; [ 18.09.22 14:00 ] [ 
 Q
 ;
OPTIONS(STIN) ;
 N I,OPT,STOU S STOU=""
 F I=1:1:$L(STIN,"~") D
 .S OPT=$P(STIN,"~",I)
 .S STOU=STOU_"<option value="""_I_""" >"_$$H2U^%L1FRM(OPT)_"</option>"  
 Q STOU
