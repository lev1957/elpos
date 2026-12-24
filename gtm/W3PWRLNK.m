W3PWRLNK(PRM) ; [ 01.03.23 22:41 ] [ 
 N (JB,PRM)
 ;;S ^AA("W3PWRLNK")=PRM
 S ST0=$P(PRM,"%3F",2,200)
 S ST0=$$RPL^%L1FRM(ST0,"%26amp%3B","%26")
 ;
 S ST1=$P(PRM,"%3F")_"%3F"
 S ST1=$$RPL^%L1FRM(ST1,"w3pwrlnk.jsp","w3orddet.jsp")
 F I=1:1:$L(ST0,"%26") D
 .S WORD=$P(ST0,"%26",I)
 .I WORD'["%25D7",WORD'["PWRLNKID" S WORD=$$FUNC^%UCASE(WORD)
 .S ST1=ST1_WORD_"%26"
 Q $E(ST1,1,$L(ST1)-3)
 
