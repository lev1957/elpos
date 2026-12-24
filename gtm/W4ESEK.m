W4ESEK ; [ 27.07.16 12:53 ] [ 15.06.10 15:52 ] [ 17.12.09 12:24 ] 
GET ;
 S NAME=$$H2U^%L1FRM($G(@$$^W4PL@("ESEK",1)))
 S KTOV=$$H2U^%L1FRM($G(@$$^W4PL@("ESEK",2)))
 S TEL=$G(@$$^W4PL@("ESEK",3))
 S MURSH=$G(@$$^W4PL@("ESEK",4))
 S SNIF=$G(@$$^W4PL@("SNIF"))
 S LOGO=$G(@$$^W4PL@("LOGO"))
 Q
SAVE(PARAM) ;
 N (JB,%ARG,%REM,PARAM)
 D PUT^%W3DEB("W4ESEK-SAVE","PARAM=PARAM")
 F II=1:1:$L(PARAM,";") D
 .N COUP S COUP=$P(PARAM,";",II)
 .N A,B S A=$P(COUP,"="),B=$P(COUP,"=",2)
 .Q:$E(A)'?1A  S @A=$$CNWEB^%L1FRM(B)
 ;
 K @$$^W4PL@("ESEK")
 S @$$^W4PL@("ESEK",1)=$$INVH^%L1FRM($G(NAME))
 S @$$^W4PL@("ESEK",2)=$$INVH^%L1FRM($G(KTOV))
 S @$$^W4PL@("ESEK",3)=$G(TEL)
 S @$$^W4PL@("ESEK",4)=$G(MURSH)
 S @$$^W4PL@("SNIF")=$G(SNIF)
 S @$$^W4PL@("LOGO")=$G(LOGO)
 I $$^%L1MRK S @$$^W4GL("MRKZ")@($$^%L1MRK)=@$$^W4PL@("ESEK",1)
 Q 1
 
 
 
